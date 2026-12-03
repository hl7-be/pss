Profile: PSSResponseMedicationRequest
Title: "PSS Response Medication Request"
Description: "The PSS Response Medication Request is used when the PSS system returns a MedicationRequest"
Parent: CPGMedicationRequest
* subject 1..1
* subject only Reference(PSSPatient)
* intent = #option
* intent ^comment = "PSS returns this request within the PSS RequestGroup. A request within a RequestGroup has the intent option; the RequestGroup itself has the intent proposal."
// * extension contains
//   PSSStructuredRating named structured-rating 0..*

* priority MS
