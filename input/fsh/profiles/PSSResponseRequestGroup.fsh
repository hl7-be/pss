Profile: PSSResponseRequestGroup
Parent: RequestGroup
Title: "PSS Response Request Group"
Description: "All PSS responses contain a PSS RequestGroup conformant to this profile."
* subject 0..1
* subject only Reference(PSSPatient)
* groupIdentifier 1..1 MS
* groupIdentifier ^short = "PSS ID"
* groupIdentifier ^comment = "The PSS ID of the exchange. The EHR sends it back in FeedbackTask.groupIdentifier when it gives feedback on this response. The same PSS ID is also in RequestGroup.identifier."
* identifier 1..* MS
* identifier ^short = "PSS ID (same value as groupIdentifier)"
* identifier ^comment = "Carries the PSS ID, as groupIdentifier does. RequestGroup.identifier identifies this response, as in the FHIR mapping of a CDS Hooks response to a RequestGroup (hookInstance to RequestGroup.identifier). groupIdentifier is the identifier the response shares with the Task that gives feedback on it."
* obeys pss-rg-1
* instantiatesCanonical MS
* instantiatesCanonical ^comment = "The PlanDefinitions that PSS evaluated for this response: the PlanDefinition that was applied and each recommendation it evaluated."
* action 0..*
* action ^comment = "One action for each guideline that returns advice. When several guidelines are evaluated in one request (for example all screening recommendations), each one that applies has its own action. When no guideline applies, the RequestGroup has no action."
  * action
    * extension contains
      PSSStructuredRating named structured-rating 0..*

Invariant: pss-rg-1
Description: "The PSS ID in groupIdentifier is also one of the identifiers of the RequestGroup"
Severity: #error
Expression: "identifier.where(value = %resource.groupIdentifier.value).exists()"
