"""PSA screening as a computable guideline (SMART Guidelines L3) on a HAPI FHIR server.

Run from the repository root, after `sushi .` and with the server of docker-compose.yml up:

    python demo/psa-l3/run_demo.py [--base http://localhost:8096/fhir]

1. Loads the L3 artifacts: the CQL Library (from input/cql), the computable PlanDefinition,
   its ActivityDefinitions, the Questionnaire and the code systems.
2. Runs the IG test scenarios S1-S8 with PlanDefinition/$r5.apply and compares the outcome.
   As in PSS, the patient's data travels in the call (data, useServerData=false): nothing is stored.
3. Checks the logic against all 96 rows of the L2 decision table (decision-table.csv):
   one synthetic patient per row, evaluated end to end with $r5.apply.
4. Shows the questionnaire loop: a patient without a risk factor assessment gets the
   questionnaire; the answer is turned into Observations ($extract), which are added to the data
   of a new $apply that gives the advice.
"""
import argparse
import base64
import csv
import json
import os
import sys
import urllib.error
import urllib.request

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
GEN = os.path.join(ROOT, "fsh-generated", "resources")
PSS = "https://www.ehealth.fgov.be/standards/fhir/pss"
REFERENCE_DATE = "2026-12-01"
SCREENING = f"{PSS}/CodeSystem/PSSScreeningCodes"
OUTCOMES = f"{PSS}/CodeSystem/PSSPSAScreeningOutcomes"

BASE = None


def call(method, path, body=None):
    data = None if body is None else json.dumps(body).encode()
    request = urllib.request.Request(BASE + path, method=method, data=data, headers={
        "Content-Type": "application/fhir+json", "Accept": "application/fhir+json"})
    try:
        with urllib.request.urlopen(request) as response:
            return json.load(response)
    except urllib.error.HTTPError as error:
        text = error.read().decode(errors="replace")
        sys.exit(f"{method} {path} failed with HTTP {error.code}:\n{text[:2000]}")


def put(resource):
    return call("PUT", f"/{resource['resourceType']}/{resource['id']}", resource)


def generated(name):
    with open(os.path.join(GEN, name + ".json"), encoding="utf-8") as f:
        return json.load(f)


def load_artifacts():
    with open(os.path.join(ROOT, "input", "cql", "PSAScreeningLogic.cql"), "rb") as f:
        cql = f.read()
    library = generated("Library-PSAScreeningLogic")
    library["content"] = [{"contentType": "text/cql", "data": base64.b64encode(cql).decode()}]
    put(library)
    names = ["PlanDefinition-PSAScreeningRecommendation", "Questionnaire-PSAScreeningRiskFactors",
             "CodeSystem-PSSScreeningCodes", "CodeSystem-PSSPSAScreeningOutcomes"]
    names += [f[:-5] for f in os.listdir(GEN) if f.startswith("ActivityDefinition-PSA")]
    for name in names:
        put(generated(name))
    print(f"Loaded the Library PSAScreeningLogic and {len(names)} other artifacts")


def data_bundle(resources):
    return {"resourceType": "Bundle", "type": "collection", "timestamp": f"{REFERENCE_DATE}T09:00:00+01:00",
            "entry": [{"fullUrl": f"{r['resourceType']}/{r['id']}", "resource": r} for r in resources]}


def apply(patient_id, resources):
    """$apply with the patient's data in the call (data), as the EHR sends it: nothing is stored."""
    parameters = {"resourceType": "Parameters", "parameter": [
        {"name": "subject", "valueString": f"Patient/{patient_id}"},
        {"name": "data", "resource": data_bundle(resources)},
        {"name": "useServerData", "valueBoolean": False},
        {"name": "parameters", "resource": {"resourceType": "Parameters", "parameter": [
            {"name": "Reference Date", "valueDate": REFERENCE_DATE}]}}]}
    result = call("POST", "/PlanDefinition/PSAScreeningRecommendation/$r5.apply", parameters)
    bundle = result["parameter"][0]["resource"]
    group = bundle["entry"][0]["resource"]
    return bundle, group


def outcome_of(group):
    """The outcome code of the first action, or NOT_TRIGGERED when there is no action."""
    for action in group.get("action", []):
        for coding in action.get("code", [{}])[0].get("coding", []):
            if coding["system"] == OUTCOMES:
                return coding["code"]
            if coding["code"] == "psa-risk-factors":
                return "RISK_ASSESSMENT_NEEDED"
    return "NOT_TRIGGERED"


def describe(bundle):
    lines = []
    for entry in bundle["entry"][1:]:
        r = entry["resource"]
        if r["resourceType"] == "ServiceRequest":
            lines.append(f"ServiceRequest: {r['code']['coding'][0]['display']}")
        elif r["resourceType"] == "CommunicationRequest":
            text = r.get("payload", [{}])[0].get("contentString", "")
            lines.append(f"CommunicationRequest: {text}")
        else:
            lines.append(f"{r['resourceType']}/{r['id']}")
    return "; ".join(lines)


# ---------- 2. IG test scenarios ----------

SCENARIOS = {1: "A_OFFER_GEN", 2: "A_OFFER_HR", 3: "A_NOT_INDICATED", 4: "A_DEFER_MON",
             5: "A_DEFER_MON", 6: "NOT_TRIGGERED", 7: "NOT_TRIGGERED", 8: "NOT_TRIGGERED"}


def scenario_data(n):
    """The request Bundle of the scenario. HAPI does not resolve a subject given as urn:uuid,
    so the urn:uuid references become ResourceType/id."""
    bundle = generated(f"Bundle-psa-{n}-request")
    text = json.dumps(bundle)
    for entry in bundle["entry"]:
        r = entry["resource"]
        text = text.replace(entry["fullUrl"], f"{r['resourceType']}/{r['id']}")
    resources = [e["resource"] for e in json.loads(text)["entry"]]
    return next(r["id"] for r in resources if r["resourceType"] == "Patient"), resources


def run_scenarios():
    print("\n== IG test scenarios (PlanDefinition/PSAScreeningRecommendation/$r5.apply) ==")
    failures = 0
    for n, expected in SCENARIOS.items():
        patient, resources = scenario_data(n)
        bundle, group = apply(patient, resources)
        got = outcome_of(group)
        ok = got == expected
        failures += not ok
        print(f"S{n}  expected {expected:16} got {got:16} {'PASS' if ok else 'FAIL'}  {describe(bundle)}")
    return failures


# ---------- 3. L2 decision table ----------

AGES = {"<45": 40, "45-54": 50, "55-69": 60, ">=70": 75}
PSA_DATES = {"On file (recent)": "2025-06-10", "On file (not recent)": "2022-03-15", "Not on file": None}


def table_patient(row):
    pid = f"dt-{int(row['rule']):02d}"
    subject = {"reference": f"Patient/{pid}"}
    resources = [{
        "resourceType": "Patient", "id": pid,
        "gender": "male" if row["male"] == "Yes" else "female",
        "extension": [{"url": f"{PSS}/StructureDefinition/PSSRelevantAge",
                       "valueAge": {"value": AGES[row["age_band"]], "unit": "years",
                                    "system": "http://unitsofmeasure.org", "code": "a"}}]}]
    if row["prostate_tumour"] == "Yes":
        resources.append({"resourceType": "Condition", "id": f"{pid}-tumour", "subject": subject,
                          "code": {"coding": [{"system": "http://snomed.info/sct", "code": "399068003"}]}})
    if PSA_DATES[row["psa_result"]]:
        resources.append({"resourceType": "Observation", "id": f"{pid}-psa", "status": "final",
                          "subject": subject, "effectiveDateTime": PSA_DATES[row["psa_result"]],
                          "code": {"coding": [{"system": "http://loinc.org", "code": "2857-1"}]},
                          "valueQuantity": {"value": 1.1, "unit": "ng/mL"}})
    risk = "other_pca_risk_factors" if row["elevated_risk"] == "Yes" else "no_pca_risk_factors"
    resources.append({"resourceType": "Observation", "id": f"{pid}-risk", "status": "final",
                      "subject": subject, "effectiveDateTime": REFERENCE_DATE,
                      "code": {"coding": [{"system": SCREENING, "code": "psa-risk-factors"}]},
                      "valueCodeableConcept": {"coding": [{"system": SCREENING, "code": risk}]}})
    return pid, resources


def run_decision_table():
    print("\n== L2 decision table: 96 rules, one synthetic patient each ==")
    with open(os.path.join(os.path.dirname(__file__), "decision-table.csv"), encoding="utf-8") as f:
        rows = list(csv.DictReader(f))
    failures, counts = 0, {}
    for row in rows:
        pid, resources = table_patient(row)
        got = outcome_of(apply(pid, resources)[1])
        counts[got] = counts.get(got, 0) + 1
        if got != row["outcome"]:
            failures += 1
            print(f"rule {row['rule']}: expected {row['outcome']}, got {got}  FAIL")
    print(f"{len(rows) - failures}/{len(rows)} rules give the outcome of the decision table  "
          + ", ".join(f"{k} {v}" for k, v in sorted(counts.items())))
    return failures


# ---------- 4. Questionnaire loop ----------

def run_questionnaire_loop():
    print("\n== Missing data: the risk factor questionnaire ==")
    pid = "psa-9-patient"
    resources = [{"resourceType": "Patient", "id": pid, "gender": "male",
                  "extension": [{"url": f"{PSS}/StructureDefinition/PSSRelevantAge",
                                 "valueAge": {"value": 60, "unit": "years", "system": "http://unitsofmeasure.org", "code": "a"}}]}]
    bundle, group = apply(pid, resources)
    print(f"S9  man aged 60, no PSA, risk factors not recorded -> {outcome_of(group)}: {describe(bundle)}")
    answer = {"resourceType": "QuestionnaireResponse",
              "questionnaire": f"{PSS}/Questionnaire/PSAScreeningRiskFactors", "status": "completed",
              "subject": {"reference": f"Patient/{pid}"}, "authored": f"{REFERENCE_DATE}T09:05:00+01:00",
              "item": [{"linkId": "psa-risk-factors", "answer": [
                  {"valueCoding": {"system": SCREENING, "code": "fdr_pca_dx_lt60"}}]}]}
    print("    GP answers: first-degree relative diagnosed before 60")
    extracted = call("POST", "/QuestionnaireResponse/$extract", {"resourceType": "Parameters", "parameter": [
        {"name": "questionnaire-response", "resource": answer}]})
    for n, entry in enumerate(extracted["entry"]):
        observation = entry["resource"]
        observation["id"] = f"{pid}-answer-{n}"
        resources.append(observation)
    print(f"    $extract -> {len(extracted['entry'])} Observation(s) psa-risk-factors, added to the data")
    bundle, group = apply(pid, resources)
    got = outcome_of(group)
    print(f"    $apply again -> {got}: {describe(bundle)}")
    return 0 if got == "A_OFFER_HR" else 1


def main():
    global BASE
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--base", default="http://localhost:8096/fhir")
    BASE = parser.parse_args().base.rstrip("/")
    load_artifacts()
    failures = run_scenarios() + run_decision_table() + run_questionnaire_loop()
    print(f"\n{'All checks passed' if failures == 0 else f'{failures} check(s) failed'}. "
          f"Browse the server at {BASE.rsplit('/fhir', 1)[0]}/")
    sys.exit(1 if failures else 0)


if __name__ == "__main__":
    main()
