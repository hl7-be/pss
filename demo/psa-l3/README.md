# PSA screening as a computable guideline: demo

PSA screening as a SMART Guidelines L3 artifact, running on a HAPI FHIR server with clinical
reasoning, and a test page to try it. Draft logic from the draft PSA routing decision table
(tree version 3b30e706-32a0-4e08-9e71-8e6e1f349dce): not clinical guidance.

| Level | Artifact |
|---|---|
| L2 decision table | [decision-table.csv](decision-table.csv): the 96 rules, one per combination of inputs |
| L3 logic | [input/cql/PSAScreeningLogic.cql](../../input/cql/PSAScreeningLogic.cql) |
| L3 FHIR artifacts | [input/fsh/screening-l3/PSAScreeningL3.fsh](../../input/fsh/screening-l3/PSAScreeningL3.fsh): Library, PlanDefinition, ActivityDefinitions, Questionnaire |
| L4 execution | HAPI FHIR with clinical reasoning: `PlanDefinition/$r5.apply`, `Library/$evaluate`, `QuestionnaireResponse/$extract` |

## Run it

From the repository root:

```
sushi .
docker compose -f demo/psa-l3/docker-compose.yml up -d --build
```

- Test page: <http://localhost:4200>
- HAPI FHIR: <http://localhost:8096/fhir> (web UI at <http://localhost:8096/>)

The app loads the guideline into HAPI when the server is up: the CQL from `input/cql` and the
artifacts from `fsh-generated/resources`. After editing the CQL, click **Reload guideline**;
after editing the FSH, run `sushi .` first.

Stop with `docker compose -f demo/psa-l3/docker-compose.yml down`.

## The test page

- Pick a scenario (S1 to S8 are the IG test scenarios; S9 has no risk factor assessment), or enter
  the patient's data: sex, age, prostate tumour, last PSA result, the GP's risk factor assessment
  and the reference date.
- **Ask PSS for advice** calls `$r5.apply` on the PlanDefinition, with the patient's data in the
  call (`data`, with `useServerData` = false), as the EHR sends it to PSS. Nothing about the
  patient is stored on the server: it holds only the knowledge artifacts. The page shows the
  outcome and the requests in the RequestGroup.
- **Why: decision trace** shows the value of each CQL expression (`Library/$evaluate`) and the
  rule of the L2 decision table that the input matches, with a check that both agree.
- When the risk factor assessment is missing, PSS returns the questionnaire. Answer it: the page
  turns the QuestionnaireResponse into Observations with `$extract`, adds them to the data, and
  asks PSS again.
- **What happens** animates the exchange as a sequence diagram: EHR, PSS, CQL engine, knowledge
  artifacts. Click a message to see its payload; **Replay** runs it again.
- **FHIR exchange** lists every call with its request and response.

## Automated check

```
python demo/psa-l3/run_demo.py
```

Loads the guideline, runs S1 to S8, checks all 96 rules of the decision table end to end with
`$r5.apply`, and runs the questionnaire loop. Takes a few minutes (each `$apply` evaluates the CQL).
