PSS builds on two HL7 standards. Each one covers a different part of the path from a clinical guideline to advice in the EHR:

| Standard | What PSS takes from it |
|---|---|
| [HL7 Clinical Practice Guidelines (CPG)](https://hl7.org/fhir/uv/cpg/STU2/) | The FHIR artifacts: PlanDefinitions for guidelines, the `$apply` operation, and a RequestGroup with the proposals |
| [CDS Hooks](https://cds-hooks.hl7.org/2.0/) | The interaction: the EHR calls at a moment in its workflow, receives advice as cards with suggestions, and reports what the user did with it |
{: .grid}

### Guidelines in PSS

Each guideline is a PlanDefinition, following CPG. PSS PlanDefinitions are opaque: they declare the data a guideline needs (inputs) and the advice it can give (outputs), but not the decision logic. PSS runs the decision logic, for example a decision table whose rules lead to outcome codes such as `A_OFFER_HR`. EHRs call PSS as a service and do not run the logic themselves.

The PlanDefinitions are layered as in CPG. The EHR calls the services. The services evaluate the guidelines: a strategy groups related guidelines, such as all screening guidelines, and each guideline is its own PlanDefinition. A new guideline is added under its strategy, without a change to the service the EHR calls. See [Screening](screening.html) for the screening guidelines.

<figure>
  {% include pss-plandefinitions.svg %}
  <figcaption>The PSS PlanDefinitions</figcaption>
</figure>

The treatment options of Get Recommendations (radiology, antimicrobiology) are an action within `GetRecommendations`, not separate PlanDefinitions.

### The exchange

The exchange follows CPG, in the interaction pattern of CDS Hooks:

* The EHR calls PSS at a moment in its workflow, for example when a patient record is opened or when a prescription is made. It calls the `$apply` operation on the PlanDefinition of a service, such as [Get Recommendations](services.html#pss-3-get-recommendations).
* The request is a `Parameters` resource with `subject`, a reference to the anonymised Patient, and `data`, a [PSSRequestBundle](StructureDefinition-PSSRequestBundle.html) with the Patient and any other FHIR resources PSS needs.
* The response is a [PSSResponseBundle](StructureDefinition-PSSResponseBundle.html) with a [PSSResponseRequestGroup](StructureDefinition-PSSResponseRequestGroup.html). Its actions hold the advice, with proposals in the form of requests with the intent `option`:
  * a proposal to collect data: a Task and the Questionnaire with the data to collect;
  * a proposal to consider a diagnosis: a Task and the Conditions, with verification status provisional;
  * a proposal to give medication: one or more MedicationRequests;
  * a proposal to perform a procedure or test: one or more ServiceRequests;
  * a message to the user: a CommunicationRequest.
* The EHR reports the decision of the user with [`$feedback`](OperationDefinition-feedback.html), referring to the response by its PSS ID.

See [PSS and the CPG $apply operation](services.html#pss-and-the-cpg-apply-operation) for how PSS differs from CPG `$apply`.

### Terms in PSS and in the standards

PSS uses FHIR resources for the whole exchange. CDS Hooks uses its own JSON objects, but base FHIR defines how a CDS Hooks response maps to a RequestGroup ([CDS on FHIR](https://hl7.org/fhir/R4/clinicalreasoning-cds-on-fhir.html)). That mapping lets each PSS term be matched to the terms of both standards:

| PSS | CDS Hooks | CPG / FHIR Clinical Reasoning |
|---|---|---|
| Service (for example PSS-3 Get Recommendations) | CDS Service | Entry-point PlanDefinition (`workflow-definition`), called with `$apply` |
| Guideline (for example PSA screening) | The logic behind the cards of a service | Recommendation PlanDefinition (`eca-rule`) |
| Decision rule and its outcome code (for example `A_OFFER_HR`) | — | Applicability condition and action (not published: PSS PlanDefinitions are opaque) |
| Moment of the call (record opened, prescription) | Hook (`patient-view`, `order-select`, `order-sign`) | `PlanDefinition.action.trigger` (named event); `userTaskContext` of `$apply` |
| Request data ([PSSRequestBundle](StructureDefinition-PSSRequestBundle.html)) | `context` and `prefetch` | `data` of `$apply`, with `subject` |
| PSS ID (`RequestGroup.identifier` and `groupIdentifier`, assigned by PSS) | `hookInstance` (assigned by the EHR, one for each call) | `RequestGroup.identifier` |
| Response ([PSSResponseBundle](StructureDefinition-PSSResponseBundle.html) with RequestGroup) | Response with `cards` | RequestGroup (RequestOrchestration in R5), with an optional GuidanceResponse |
| Advice of one guideline: a `RequestGroup.action`, with the outcome code in `code` | **Card** (`summary`, `detail`, `indicator`, `source`) | `action.title`, `description`, `priority`, `relatedArtifact` |
| Proposed request (ServiceRequest or MedicationRequest, intent `option`) | **Suggestion**, with an action that creates a resource | `action.action`, with a `resource` |
| Message to the user (for example "not indicated") | Card with indicator `info` and no suggestions | Action with a CommunicationRequest |
| Evidence source | `card.source`, `links` | `relatedArtifact`; the `cpg-rationale` extension |
| Question for missing data ([Get Data to Collect](services.html#pss-2-get-data-to-collect): Task and Questionnaire) | Usually a link to a SMART app | `$questionnaire` (CPG 3.0.0 ballot); `cpg-questionnairetask` |
| Feedback: accepted, rejected, or something else chosen | `feedback` with outcome `accepted` or `overridden`, and `overrideReason` | — |
| Feedback refers to the PSS ID (`Task.groupIdentifier`) and the request (`Task.focus`) | `card` uuid and `acceptedSuggestions` ids | — |
| Advice not acted on | *Ignored*: no feedback is sent | — |
| Statistics (consent to be included in statistics) | Analytics from feedback | Computable metric (`cpg-computablemetric`) |
{: .grid}

### What PSS adds

Some parts of PSS have no counterpart in these standards:

* **The PSS ID and stored results.** CPG `$apply` results are transient, and a CDS Hooks response has no identifier of its own. PSS stores each response under its PSS ID, so that it can be consulted later and receive feedback.
* **Feedback.** CPG has no feedback operation. PSS feedback follows the model of CDS Hooks feedback, as FHIR resources (a Task). It adds a way to report an alternative the prescriber chose instead of the proposals.
* **Feedback required.** In CDS Hooks, feedback is optional and advice the user does not act on produces none. PSS requires feedback for each exchange. Whether this also applies to advice the user did not ask for, such as screening, is open ([#158](https://github.com/hl7-be/pss/issues/158)).

These points are open in the alignment:

* how PSS knows what a call is for, for example with the `userTaskContext` of `$apply` ([#154](https://github.com/hl7-be/pss/issues/154));
* how PSS asks for missing data: Get Data to Collect or the CPG `$questionnaire` operation ([#162](https://github.com/hl7-be/pss/issues/162)).
