# PSA screening as a computable guideline - Prescription Search Support v1.1.0

## PSA screening as a computable guideline

Demonstration. This page shows PSA screening as a computable guideline, in the levels of [WHO SMART Guidelines](https://smart.who.int/ig-starter-kit/). PSS does not follow SMART Guidelines for now: the PlanDefinition of the PSS service, [GetPSARecommendations](PlanDefinition-GetPSARecommendations.md), stays opaque. The logic comes from a draft decision table and is not clinical guidance.

The [GetPSARecommendations](PlanDefinition-GetPSARecommendations.md) PlanDefinition declares what PSS needs and what it can return, but not how it decides. This page publishes the decision itself, as CQL and a computable PlanDefinition that any FHIR server with clinical reasoning can run.

### From decision table to computable guideline

| | |
| :--- | :--- |
| L1 Narrative guideline | Not published: the source is a draft |
| L2 Operational (decision logic) | The draft PSA routing decision table, tree version`3b30e706-32a0-4e08-9e71-8e6e1f349dce`: 96 rules, one for each combination of inputs, summarised on the[Screening](screening.md)page |
| L3 Machine-readable | The CQL library[PSAScreeningLogic](Library-PSAScreeningLogic.md), the computable PlanDefinition[PSAScreeningRecommendation](PlanDefinition-PSAScreeningRecommendation.md), its ActivityDefinitions, and the questionnaire[PSAScreeningRiskFactors](Questionnaire-PSAScreeningRiskFactors.md) |
| L4 Executable | A FHIR server with clinical reasoning, such as HAPI FHIR:`$apply`on the PlanDefinition evaluates the CQL against the patient's data |

### The decision logic in CQL

Each node of the decision tree is a CQL expression, and each outcome code of [PSSPSAScreeningOutcomes](CodeSystem-PSSPSAScreeningOutcomes.md) is an expression of the same name:

| | | |
| :--- | :--- | :--- |
| N1 | Start trigger: a man aged 45 to 69 without a prostate tumour | `In Trigger Population`(from`Is Male`,`Age In Years`,`Has Prostate Tumour`) |
| N2 | A PSA result from the last 2 years | `Has Recent PSA`, against the parameter`Reference Date` |
| N3 | Elevated risk, from the GP's assessment | `Has Elevated Risk`,`Risk Assessed` |
| N4 | Age band 45-54 or 55-69 | in`A_NOT_INDICATED`and`A_OFFER_GEN` |

The PlanDefinition has one action for each outcome. The action's applicability condition is the CQL expression of that outcome, and its definition is the ActivityDefinition that creates the proposed request:

| | |
| :--- | :--- |
| `A_OFFER_GEN` | A CommunicationRequest (shared decision-making), and a ServiceRequest for a PSA test |
| `A_OFFER_HR` | A ServiceRequest for a PSA test, every 2 years |
| `A_NOT_INDICATED` | A CommunicationRequest: not indicated |
| `A_DEFER_MON` | A CommunicationRequest: PSA in the last 2 years, PSA-MON-001 applies |
| `RISK_ASSESSMENT_NEEDED` | The questionnaire[PSAScreeningRiskFactors](Questionnaire-PSAScreeningRiskFactors.md) |

When no condition is true (`NOT_TRIGGERED`), the RequestGroup has no action.

### What the computable version adds

Making the decision table executable brings up points the table leaves open:

* **Missing risk factor assessment.** The table has rules for "elevated risk: yes" and "no", but not for "not recorded". The computable guideline then asks for the data: the action `RISK_ASSESSMENT_NEEDED` proposes the questionnaire. Each answer becomes an Observation `psa-risk-factors` by [SDC observation-based extraction](https://hl7.org/fhir/uv/sdc/extraction.html#observation-based-extraction) (`$extract`), and a new `$apply` gives the advice. This is one answer to how PSS asks for missing data ([#162](https://github.com/hl7-be/pss/issues/162)).
* **Reference date.** "Recent" is judged against the CQL parameter `Reference Date`, which the EHR sets to `Bundle.timestamp` ([#156](https://github.com/hl7-be/pss/issues/156)).
* **Prostate tumour codes.** The CQL checks the codes of the seed value set. Descendants of the SNOMED CT concept need a terminology server ([#164](https://github.com/hl7-be/pss/issues/164)).
* **Age.** The anonymised patient has no birth date: the CQL uses the relevant age (`PSSRelevantAge`), and falls back on the birth date when there is one.

### Testing

The logic was run on HAPI FHIR 8.10 with clinical reasoning:

* the test scenarios S1 to S8 of the [Screening](screening.md#test-scenarios) page give their expected outcome;
* all 96 rules of the decision table give the outcome of the table, each with a synthetic patient, through `$apply`;
* a patient without a risk factor assessment gets the questionnaire, and after the answer, the advice.

As in PSS, the patient's data travels in the `$apply` call: the `data` parameter holds the Bundle, and `useServerData` is false, so the server uses only what the EHR sends and stores nothing about the patient. The answer to the questionnaire is turned into Observations with `$extract`, which the EHR adds to the data of the next call.

The demo in the folder `demo/psa-l3` of the repository runs this: a HAPI FHIR server and a test page, started with Docker Compose. See its README.

### Differences from the PSS response

The response of a generic `$apply` is not yet a [PSSResponseBundle](StructureDefinition-PSSResponseBundle.md):

* it has no PSS ID: PSS adds the identifier and stores the response;
* the requests have the intent of the ActivityDefinition (`proposal`), where PSS uses `option` for requests within a RequestGroup;
* HAPI does not copy the timing of the ActivityDefinition: the ServiceRequest of `A_OFFER_HR` does not say "every 2 years";
* HAPI does not resolve a `subject` given as a `urn:uuid`, as in the [test scenarios](screening.md#test-scenarios): the demo refers to the Patient as `Patient/[id]`.

