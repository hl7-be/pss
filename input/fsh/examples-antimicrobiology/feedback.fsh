Instance: task-accepted-green-a
Title: "Antimicrobial - Select green recommendation"
Description: "Prescriber selects a green antimicrobial recommendation"
InstanceOf: FeedbackTask
Usage: #example
* groupIdentifier.value = "0051510d-79e7-4bc6-a4f5-6b0654b23c03" // PSS ID
* id = "task-accepted-green-a"
* focus = Reference(30551ce1-5a28-4356-b684-1e639094ac23)  // e.g. antimicrobial MedicationRequest
* focus.identifier.value = "J01XD01"                        // ATC
* status = #accepted
* intent = #option
* lastModified = "2025-05-28T10:10:00+02:00"

Instance: task-accepted-orange-a
Title: "Antimicrobial - Select orange recommendation"
Description: "Prescriber selects an orange antimicrobial recommendation with a reason"
InstanceOf: FeedbackTask
Usage: #example
//* id = "task-accepted-orange-a"
* groupIdentifier.value = "0051510d-79e7-4bc6-a4f5-6b0654b23c03" // PSS ID
* focus = Reference(30551ce1-5a28-4356-b684-1e639094ad29)  // e.g. another antimicrobial MedicationRequest
* status = #accepted
* intent = #option
* statusReason.coding = PSSaFeedbackReasons#OtherReason
* statusReason.text = "This was the only possible choice, because this patient is alergic to the usual alternative medication"
* lastModified = "2025-05-28T10:15:00+02:00"





Instance: alternative-request
InstanceOf: PSSResponseMedicationRequest
Title: "Antimicrobial - Another option that is not in the recommendations"
Description: "The alternative treatment that is not in the PSS recommendations"
Usage: #example
* status = #active
* intent = #proposal
* medicationCodeableConcept = $atc#G01AC05 "Dequalinium"
* subject = Reference(30551ce1-5a28-4356-b684-2e639094ad48)

* status = #draft
* intent = #proposal





//DELETE ONE OF THESE - Option 1: endpoint can be Task or Bundle
Instance: alternative-request-task
Title: "Antimicrobial - Use another option that is not in the recommendations"
Description: "task indicating the use of another treatment that is not in the PSS recommendations"
InstanceOf: Task
Usage: #example
* groupIdentifier.value = "0051510d-79e7-4bc6-a4f5-6b0654b23c03" // PSS ID
* id = "alternative-request-task"
//* focus = Reference(30551ce1-5a28-4356-b684-1e639094ad29)  // e.g. another antimicrobial MedicationRequest
* status = #accepted
* intent = #option
* statusReason.coding = PSSaFeedbackReasons#FastResults
* statusReason.text = "Alternative treatment proposed due to patient age and need for faster treatment"
* lastModified = "2025-05-28T10:15:00+02:00"

Instance: alternative-request-bundle
InstanceOf: PSSFeedbackBundle
Title: "Feedback - alternative"
Description: "Example of feedback - alternative option."


* entry[+].resource = alternative-request
* entry[=].fullUrl = "urn:uuid:8f3c5b2a-4c3e-4f7d-9a2d-1b6e8c0f2a11"

* entry[+].resource = alternative-request-task
* entry[=].fullUrl = "urn:uuid:2a9d7e10-6c1b-4e5f-b3a8-9f0d4c6e2b33"

* identifier.value = "response1"
* timestamp = "2025-05-20T00:00:00Z"
* type = #collection
// End of Option 1
