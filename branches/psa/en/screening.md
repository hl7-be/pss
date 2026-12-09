# Screening - Prescription Search Support v1.1.0

## Screening

PSS can advise on screening. This version is a proof of concept with one screening guideline, PSA screening for prostate cancer, which the EHR calls directly through its own PlanDefinition.

Draft. The PSA decision logic comes from a draft decision table (tree version `3b30e706-32a0-4e08-9e71-8e6e1f349dce`, INT draft v1). Its outcome labels are shown as authored and are not clinical guidance. The codes and value sets for its inputs are seeds that have not been verified.

### Calling PSA screening

The EHR calls `$apply` on [GetPSAScreeningRecommendation](PlanDefinition-GetPSAScreeningRecommendation.md) to ask "does this patient need PSA screening?". The PlanDefinition is opaque: it declares the data PSA screening needs and the advice it can return, but not the decision logic, which stays in PSS.

Screening does not go through [PSS-3 Get Recommendations](services.md#pss-3-get-recommendations), which is unchanged.

**Current scope and target.** In this proof of concept, each recommendation is called on its own: the EHR decides to call PSA screening. This is not the target. The affirmed target is that PSS knows which recommendation trees to trigger for a patient. Physicians do not know which recommendations to trigger, and finding that out is the purpose of the recommendations themselves and of the CPG layering of strategies and recommendations.

This target is not yet documented in this guide. That this guide describes the radiology, antimicrobiology and screening flows on different pages does not mean that PSS knows how to behave differently in each: PSS only knows what the request tells it. To reach the target, the request needs a payload or a context that steers the choice of recommendations, for example the task the user is performing ([#154](https://github.com/hl7-be/pss/issues/154), [#155](https://github.com/hl7-be/pss/issues/155)).

PSA screening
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

* `RequestGroup.instantiatesCanonical` is `GetPSAScreeningRecommendation`, also when there is no advice. A tester can see from it that PSA screening was evaluated.
* When PSA screening gives advice, `RequestGroup.action` has one action. Its `code` is the outcome code, and its sub-actions point to the proposed requests.
* When there is no advice (`NOT_TRIGGERED`), the RequestGroup has no action.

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
| New PlanDefinition`GetPSAScreeningRecommendation` | The service the EHR calls for PSA screening |
| `PSSResponseRequestGroup.action`changes from 1..1 to 0..* | A response without advice has no action |
| `PSSResponseRequestGroup.instantiatesCanonical`is must support | Shows that PSA screening was evaluated, also when there is no advice |
| `GetRecommendations`,`GetDiagnoses`and`GetDataToCollect`get PSS canonicals (`https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/...`) | Their URLs were CPG example placeholders; responses cite them in`instantiatesCanonical` |
| New code systems and value sets for outcomes, risk factors, prostate tumour and PSA tests | Inputs and outcomes of the decision table |
| [PSSRequest](StructureDefinition-PSSRequest.md):`indication`changes from 1..* to 0..*; new`activeMedications`,`priorResults`and`problemList`, as in the CareSet PSS Clinical Biology | A screening request has no indication, and needs earlier lab results and the problem list |
| [PSSResponse](StructureDefinition-PSSResponse.md):`indication`0..1,`treatmentOptions`0..**, `scoreRating` and `radiationExposure` 0..1, `evidenceSource` 0..** | A screening response has no indication, may have no advice, and its advice has no score or radiation exposure |

These points are open, each in a GitHub issue:

1. **Reference date and recency cutoff.**Confirm that`Bundle.timestamp`is the reference date, and that "recent" means less than 2 years.[#156](https://github.com/hl7-be/pss/issues/156)
1. **SUPPRESS outcomes.**Whether`A_NOT_INDICATED`and`A_DEFER_MON`are shown to the GP or only recorded.`A_NOT_INDICATED`could also be a ServiceRequest with`doNotPerform`= true.[#157](https://github.com/hl7-be/pss/issues/157)
1. **Feedback.**Whether feedback is required for screening advice.[PSS-4 Give feedback](services.md#pss-4-give-feedback)works per action, so each guideline's advice can receive its own feedback.[#158](https://github.com/hl7-be/pss/issues/158)
1. **Consent.**Whether the consent terms cover screening advice.[#159](https://github.com/hl7-be/pss/issues/159)
1. **PSA-MON-001.**`A_DEFER_MON`refers to a monitoring rule that is not yet defined.[#160](https://github.com/hl7-be/pss/issues/160)
1. **Request envelope.**`Parameters`with`subject`and`data`, or the request Bundle on its own.[#161](https://github.com/hl7-be/pss/issues/161)
1. **Missing data.**How PSS asks for missing data, such as the risk factors:[PSS-2 Get Data to Collect](services.md#pss-2-get-data-to-collect)or the CPG`$questionnaire`operation.[#162](https://github.com/hl7-be/pss/issues/162)
1. **CareSet.**Changes needed in the CareSet**PSS Clinical Biology**, including an element for the GP's risk factor assessment.[#163](https://github.com/hl7-be/pss/issues/163)
1. **Terminology.**The prostate tumour, PSA test and risk factor codes are seeds, to check against the codes Belgian EHRs and laboratories send.[#164](https://github.com/hl7-be/pss/issues/164)
1. **Request or plan.**Whether PSS proposes a request for a PSA test, or a plan over time (a CarePlan) for advice that is a schedule, such as`A_OFFER_HR`(every 2 years).[#165](https://github.com/hl7-be/pss/issues/165)

