# Screening - Prescription Search Support v1.1.0

## Screening

PSS can advise on screening: it evaluates the screening guidelines that apply to a patient and returns their advice. The first screening guideline is PSA screening for prostate cancer. Other screening guidelines will be added in the same way.

Draft. The PSA decision logic comes from a draft decision table (tree version `3b30e706-32a0-4e08-9e71-8e6e1f349dce`, INT draft v1). Its outcome labels are shown as authored and are not clinical guidance. The codes and value sets for its inputs are seeds that have not been verified.

### One endpoint for all guidelines

Screening uses the existing [PSS-3 Get Recommendations](services.md#pss-3-get-recommendations) service. The EHR does not call a separate endpoint for each guideline. It calls `$apply` on `GetRecommendations`, and PSS evaluates every guideline that may apply.

The PlanDefinitions follow the layering of the [Clinical Practice Guidelines IG (CPG)](https://hl7.org/fhir/uv/cpg/STU2/): a strategy groups recommendations, and each recommendation is its own PlanDefinition.

| | | |
| :--- | :--- | :--- |
| [GetRecommendations](PlanDefinition-GetRecommendations.md) | Entry point of PSS-3 | the treatment options (radiology, antimicrobiology) and the screening strategy |
| [GetScreeningRecommendations](PlanDefinition-GetScreeningRecommendations.md) | Strategy (`workflow-definition`) | one action for each screening recommendation |
| [GetPSARecommendations](PlanDefinition-GetPSARecommendations.md) | Recommendation (`eca-rule`) | the data PSA screening needs, and the advice it can return |

To add a screening guideline, add a recommendation PlanDefinition and reference it from a new action of `GetScreeningRecommendations`. The entry point and the exchange do not change.

The PlanDefinitions are opaque: they declare inputs and outputs, but not the decision logic, which stays in PSS. Because each layer is a PlanDefinition, `$apply` works on any of them:

* `PlanDefinition/GetRecommendations/$apply` runs all guidelines. This is what an EHR calls.
* `PlanDefinition/GetScreeningRecommendations/$apply` runs all screening guidelines.
* `PlanDefinition/GetPSARecommendations/$apply` runs PSA screening only. Use it to test one guideline on its own.

Screening recommendations through GetRecommendations
### A patient session

The EHR calls `GetRecommendations` when the GP opens a patient record, with the data it has and without an indication. The single call asks PSS "is there anything to do for this patient?". PSS evaluates all guidelines and returns everything that applies, including advice the GP did not ask for, such as "offer a PSA test".

When a guideline lacks data to decide, PSS asks a question. The EHR adds the answer to the data and calls `GetRecommendations` again. When the GP acts on the advice, the EHR sends feedback with the PSS ID.

An EHR could also call `GetPSARecommendations` directly ("does this patient need PSA screening?"). This is not the intended use: the EHR would have to know every guideline and add a call for each new one. Calling one guideline directly is useful for testing.

A patient session: one request for "anything to do"
### Request: the data PSA screening needs

The request is the usual [PSSRequestBundle](StructureDefinition-PSSRequestBundle.md), passed as the `data` parameter of `$apply`. It contains at least one Patient (several are possible, for example a mother and her child); the `subject` parameter refers to the Patient the request is about.

The resources in the Bundle have no address on a server, so each entry has a `urn:uuid` as `fullUrl`, and the resources refer to each other by that `urn:uuid`. The `subject` parameter is the `urn:uuid` of the Patient, for example `urn:uuid:75dea8ef-d167-53f0-860b-fa5e17f7f2e2`. The same applies to the response Bundle, which also contains the Patient its requests refer to.

For PSA screening, the request Bundle holds:

| | | |
| :--- | :--- | :--- |
| Male value-set member? | `Patient.gender`=`male` | [PSSPatient](StructureDefinition-PSSPatient.md) |
| Age in years (band) | `Patient.extension[relevantAge]` | Bands: under 45, 45-54, 55-69, 70 and over |
| Prostate tumour code present? | `Condition.code`in[PSSProstateTumourVS](ValueSet-PSSProstateTumourVS.md) | Absent Condition means No |
| PSA result status | `Observation.code`in[PSSPSATestVS](ValueSet-PSSPSATestVS.md), with`effective[x]` | Not on file, on file and recent, or on file and not recent |
| Elevated risk code present? | `Observation.code`=`psa-risk-factors`, value in[PSSPSARiskFactorsVS](ValueSet-PSSPSARiskFactorsVS.md) | One Observation for each risk factor, or one with`no_pca_risk_factors` |
| Reference date | `Bundle.timestamp` | Date against which "recent" is judged |

A PSA result is **recent** when it is less than 2 years before the reference date. The decision table does not specify this cutoff; the 2 years come from its outcome label. The reference date makes a result reproducible, which matters for testing.

### Response: the advice

The response is the usual [PSSResponseBundle](StructureDefinition-PSSResponseBundle.md) with a [PSSResponseRequestGroup](StructureDefinition-PSSResponseRequestGroup.md):

* `RequestGroup.instantiatesCanonical` lists the PlanDefinitions that PSS evaluated, including guidelines that gave no advice. A tester can see from it that PSA screening was evaluated.
* `RequestGroup.action` has one action for each guideline that gives advice. Its `code` is the outcome code of the guideline, and its sub-actions point to the proposed requests.
* When no guideline gives advice, the RequestGroup has no action.

The outcome codes of PSA screening are in [PSSPSAScreeningOutcomes](CodeSystem-PSSPSAScreeningOutcomes.md):

| | | | |
| :--- | :--- | :--- | :--- |
| `A_OFFER_GEN` | ACTION | Consider PSA after shared decision-making | CommunicationRequest (shared decision-making), then ServiceRequest (PSA test) |
| `A_OFFER_HR` | ACTION | Increased risk: offer PSA (repeat every 2 years) | ServiceRequest (PSA test) repeated every 2 years |
| `A_NOT_INDICATED` | SUPPRESS | Average risk, 45-54: not indicated | CommunicationRequest |
| `A_DEFER_MON` | SUPPRESS | PSA in the last 2 years: PSA-MON-001 applies | CommunicationRequest |
| `NOT_TRIGGERED` | Not triggered | Start trigger not satisfied | No action |

### Test scenarios

Each scenario has the `$apply` input parameters and the expected response. A system passes a scenario when its response has an action whose `code` is the expected outcome, or no PSA action for `NOT_TRIGGERED`. All scenarios use the reference date 2026-12-01. The rule numbers refer to the **Decision table** sheet of the draft table.

The scenarios cover every outcome, the age band limits (45, 54, 55, 69, 70), and a recent PSA result taking precedence over elevated risk (S5). The file `rest-screening.http` in the repository posts each scenario to a running PSS.

| | | | | | | | | |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| S1 | Man, 55 | No | Not on file | None | `A_OFFER_GEN` | 36 | [apply](Parameters-psa-1-apply.md) | [response](Bundle-psa-1-response.md) |
| S2 | Man, 54 | No | 2022-03-15 (not recent) | First-degree relative diagnosed before 60 | `A_OFFER_HR` | 19 | [apply](Parameters-psa-2-apply.md) | [response](Bundle-psa-2-response.md) |
| S3 | Man, 45 | No | Not on file | None | `A_NOT_INDICATED` | 24 | [apply](Parameters-psa-3-apply.md) | [response](Bundle-psa-3-response.md) |
| S4 | Man, 69 | No | 2025-06-10 (recent) | None | `A_DEFER_MON` | 34 | [apply](Parameters-psa-4-apply.md) | [response](Bundle-psa-4-response.md) |
| S5 | Man, 58 | No | 2025-06-10 (recent) | BRCA2 carrier | `A_DEFER_MON` | 33 | [apply](Parameters-psa-5-apply.md) | [response](Bundle-psa-5-response.md) |
| S6 | Man, 62 | Yes | Not on file | None | `NOT_TRIGGERED` | 30 | [apply](Parameters-psa-6-apply.md) | [response](Bundle-psa-6-response.md) |
| S7 | Man, 70 | No | Not on file | None | `NOT_TRIGGERED` | 48 | [apply](Parameters-psa-7-apply.md) | [response](Bundle-psa-7-response.md) |
| S8 | Woman, 60 | No | Not on file | None | `NOT_TRIGGERED` | 84 | [apply](Parameters-psa-8-apply.md) | [response](Bundle-psa-8-response.md) |

### How PSS is extended for screening

These changes are made in this version:

| | |
| :--- | :--- |
| `GetRecommendations`has a second action that references the screening strategy | One endpoint runs treatment and screening guidelines |
| New PlanDefinitions`GetScreeningRecommendations`and`GetPSARecommendations` | CPG layering: new guidelines are added without changing the entry point |
| `PSSResponseRequestGroup.action`changes from 1..1 to 0..* | A response carries one action for each guideline that gives advice, or none |
| `PSSResponseRequestGroup.instantiatesCanonical`is must support | Shows which guidelines were evaluated, including those without advice |
| `GetRecommendations`,`GetDiagnoses`and`GetDataToCollect`get PSS canonicals (`https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/...`) | Their URLs were CPG example placeholders; responses cite them in`instantiatesCanonical` |
| New code systems and value sets for outcomes, risk factors, prostate tumour and PSA tests | Inputs and outcomes of the decision table |
| [PSSRequest](StructureDefinition-PSSRequest.md):`indication`changes from 1..* to 0..*; new`activeMedications`,`priorResults`and`problemList`, as in the CareSet PSS Clinical Biology | A screening request has no indication, and needs earlier lab results and the problem list |
| [PSSResponse](StructureDefinition-PSSResponse.md):`indication`0..1,`treatmentOptions`0..**, `scoreRating` and `radiationExposure` 0..1, `evidenceSource` 0..** | A screening response has no indication, may have no advice, and its advice has no score or radiation exposure |

These points are open, each in a GitHub issue:

1. **What a call to Get Recommendations is for.**In the initial scope, a call meant decision support for a prescription (radiology, antimicrobial). With screening, it is also made when the record is opened. PSS needs to know which: from the presence of an indication (fragile), from an explicit input such as the`userTaskContext`of`$apply`, from the moment of the call and the draft order in the data (as in CDS Hooks), or from separate entry points. Proposed: the EHR sends the task the user is performing (record opened, ordering imaging, prescribing an antimicrobial) in`userTaskContext`, and PSS decides which guidelines apply to it. Also: screening advice during a prescription.[#154](https://github.com/hl7-be/pss/issues/154)
1. **Indication optional.**Confirm one Get Recommendations service with an optional indication.[#155](https://github.com/hl7-be/pss/issues/155)
1. **Reference date and recency cutoff.**Confirm that`Bundle.timestamp`is the reference date, and that "recent" means less than 2 years.[#156](https://github.com/hl7-be/pss/issues/156)
1. **SUPPRESS outcomes.**Whether`A_NOT_INDICATED`and`A_DEFER_MON`are shown to the GP or only recorded.`A_NOT_INDICATED`could also be a ServiceRequest with`doNotPerform`= true.[#157](https://github.com/hl7-be/pss/issues/157)
1. **Feedback.**Whether feedback is required for advice the GP did not ask for.[PSS-4 Give feedback](services.md#pss-4-give-feedback)works per action, so each guideline's advice can receive its own feedback.[#158](https://github.com/hl7-be/pss/issues/158)
1. **Consent.**Whether the consent terms cover advice the prescriber did not ask for.[#159](https://github.com/hl7-be/pss/issues/159)
1. **PSA-MON-001.**`A_DEFER_MON`refers to a monitoring rule that is not yet defined.[#160](https://github.com/hl7-be/pss/issues/160)
1. **Request envelope.**`Parameters`with`subject`and`data`, or the request Bundle on its own.[#161](https://github.com/hl7-be/pss/issues/161)
1. **Missing data.**How PSS asks for missing data, such as the risk factors:[PSS-2 Get Data to Collect](services.md#pss-2-get-data-to-collect)or the CPG`$questionnaire`operation.[#162](https://github.com/hl7-be/pss/issues/162)
1. **CareSet.**Changes needed in the CareSet**PSS Clinical Biology**, including an element for the GP's risk factor assessment.[#163](https://github.com/hl7-be/pss/issues/163)
1. **Terminology.**The prostate tumour, PSA test and risk factor codes are seeds, to check against the codes Belgian EHRs and laboratories send.[#164](https://github.com/hl7-be/pss/issues/164)
1. **Request or plan.**Whether PSS proposes a request for a PSA test, or a plan over time (a CarePlan) for advice that is a schedule, such as`A_OFFER_HR`(every 2 years).[#165](https://github.com/hl7-be/pss/issues/165)

