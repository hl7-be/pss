/*
 * PSA screening - decision logic (SMART Guidelines L3)
 *
 * Source (L2): draft PSA routing decision table, tree version
 * 3b30e706-32a0-4e08-9e71-8e6e1f349dce (INT draft v1). Draft: the outcome labels
 * are shown as authored and are not clinical guidance; the codes are seeds.
 *
 * Nodes of the decision tree:
 *   N1  start trigger: man, aged 45 to 69, no prostate tumour
 *   N2  PSA result on file from the last 2 years -> A_DEFER_MON
 *   N3  elevated risk (GP assessment)            -> A_OFFER_HR
 *   N4  age band 45-54 or 55-69                  -> A_NOT_INDICATED or A_OFFER_GEN
 *
 * Not in the decision table: when the GP has not recorded the risk factor
 * assessment, N3 cannot be decided. RISK_ASSESSMENT_NEEDED is then true, and the
 * PlanDefinition proposes the questionnaire PSAScreeningRiskFactors.
 */
library PSAScreeningLogic version '0.1.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.0.1' called FHIRHelpers

codesystem "LOINC": 'http://loinc.org'
codesystem "SNOMEDCT": 'http://snomed.info/sct'
codesystem "ICPC2": 'http://hl7.org/fhir/sid/icpc-2'
codesystem "PSSScreeningCodes": 'https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes'

code "PSA in Serum or Plasma": '2857-1' from "LOINC" display 'Prostate specific Ag [Mass/volume] in Serum or Plasma'
code "Malignant tumor of prostate": '399068003' from "SNOMEDCT" display 'Malignant tumor of prostate'
code "Malignant neoplasm prostate": 'Y77' from "ICPC2" display 'Malignant neoplasm prostate'
code "PSA risk factors": 'psa-risk-factors' from "PSSScreeningCodes" display 'Prostate cancer risk factors (GP assessment)'
code "BRCA2 carrier": 'brca2_carrier' from "PSSScreeningCodes" display 'BRCA2 carrier'
code "First-degree relative diagnosed before 60": 'fdr_pca_dx_lt60' from "PSSScreeningCodes" display 'First-degree relative with prostate cancer diagnosed before 60'
code "Other risk factors": 'other_pca_risk_factors' from "PSSScreeningCodes" display 'Other prostate cancer risk factors'

// The date against which "recent" is judged: Bundle.timestamp of the request.
// The test scenarios pass 2026-12-01.
parameter "Reference Date" Date default Today()

context Patient

/* ---------- Inputs ---------- */

// The anonymised patient has no birth date: PSS receives the relevant age (PSSRelevantAge).
define "Relevant Age":
  singleton from (
    Patient.extension E
      where E.url = 'https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge'
      return FHIRHelpers.ToQuantity(E.value as FHIR.Age)
  )

define "Age In Years":
  Coalesce(Truncate("Relevant Age".value), AgeInYearsAt("Reference Date"))

define "Is Male":
  Patient.gender.value = 'male'

// Seed value set VS_prostate_tumour. SNOMED CT descendants need a terminology server.
define "Prostate Tumour Diagnoses":
  [Condition: "Malignant tumor of prostate"]
    union [Condition: "Malignant neoplasm prostate"]

define "Has Prostate Tumour":
  exists "Prostate Tumour Diagnoses"

define "PSA Results":
  [Observation: "PSA in Serum or Plasma"] O
    where O.status.value in { 'final', 'amended', 'corrected' }

define "Most Recent PSA Date":
  Max("PSA Results" O return date from FHIRHelpers.ToDateTime(O.effective as FHIR.dateTime))

define "Risk Assessments":
  [Observation: "PSA risk factors"] O
    where O.status.value in { 'final', 'amended', 'corrected' }

define "Recorded Risk Factors":
  "Risk Assessments" O
    return FHIRHelpers.ToConcept(O.value as FHIR.CodeableConcept)

define "Risk Assessed":
  exists "Risk Assessments"

/* ---------- Decision nodes ---------- */

// N1 - start trigger
define "In Trigger Population":
  Coalesce("Is Male", false)
    and Coalesce("Age In Years" in Interval[45, 69], false)
    and not "Has Prostate Tumour"

// N2 - a PSA result from the last 2 years. "Not on file" follows the same route as "not recent".
define "Has Recent PSA":
  Coalesce("Most Recent PSA Date" > "Reference Date" - 2 years, false)

// N3 - elevated risk, from the GP's assessment
define "Has Elevated Risk":
  exists ("Recorded Risk Factors" C
    where C ~ "BRCA2 carrier"
      or C ~ "First-degree relative diagnosed before 60"
      or C ~ "Other risk factors")

/* ---------- Outcomes (codes of PSSPSAScreeningOutcomes) ---------- */

define "A_DEFER_MON":
  "In Trigger Population" and "Has Recent PSA"

define "RISK_ASSESSMENT_NEEDED":
  "In Trigger Population" and not "Has Recent PSA" and not "Risk Assessed"

define "A_OFFER_HR":
  "In Trigger Population" and not "Has Recent PSA" and "Has Elevated Risk"

define "A_NOT_INDICATED":
  "In Trigger Population" and not "Has Recent PSA" and "Risk Assessed" and not "Has Elevated Risk"
    and "Age In Years" in Interval[45, 54]

define "A_OFFER_GEN":
  "In Trigger Population" and not "Has Recent PSA" and "Risk Assessed" and not "Has Elevated Risk"
    and "Age In Years" in Interval[55, 69]

define "NOT_TRIGGERED":
  not "In Trigger Population"

define "Outcome":
  case
    when "NOT_TRIGGERED" then 'NOT_TRIGGERED'
    when "A_DEFER_MON" then 'A_DEFER_MON'
    when "RISK_ASSESSMENT_NEEDED" then 'RISK_ASSESSMENT_NEEDED'
    when "A_OFFER_HR" then 'A_OFFER_HR'
    when "A_NOT_INDICATED" then 'A_NOT_INDICATED'
    when "A_OFFER_GEN" then 'A_OFFER_GEN'
    else null
  end

define "Decision Path":
  case "Outcome"
    when 'NOT_TRIGGERED' then 'N1'
    when 'A_DEFER_MON' then 'N1 > N2'
    when 'RISK_ASSESSMENT_NEEDED' then 'N1 > N2 > N3 (risk factors not recorded)'
    when 'A_OFFER_HR' then 'N1 > N2 > N3'
    else 'N1 > N2 > N3 > N4'
  end
