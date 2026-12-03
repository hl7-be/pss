
// In order to retrieve PSS feedback, the authorised user can query by Task.
// (simple task example here)
// or by PSS ID and get everything
// (new fancy query example here)

Instance: radiology-feedback
Title: "Radiology feedback"
InstanceOf: PSSFeedbackBundle
Description: "Feedback Bundle example - Radiology. Posted directly as the body of $feedback; each Task carries the PSS ID in Task.groupIdentifier."
Usage: #example
* identifier.value = "radiology-feedback"
* timestamp = "2025-05-28T10:10:00+02:00"
* type = #collection
//select green recommendation
* entry[+].resource = task-accepted-green-r
* entry[=].fullUrl = "http://pss.example.org/fhir/Task/task-accepted-green-r"
//select orange/red recommendation
* entry[+].resource = task-accepted-orange-r
* entry[=].fullUrl = "http://pss.example.org/fhir/Task/task-accepted-orange-r"
//select other recommendation
* entry[+].resource = task-accepted-other-r
* entry[=].fullUrl = "http://pss.example.org/fhir/Task/task-accepted-other-r"

Instance: task-accepted-green-r
Title: "Radiology - Select green recommendation"
Description: "Prescriber selects a green recommendation"
InstanceOf: FeedbackTask
Usage: #example
* groupIdentifier.value = "test-500089-2025-50060793" // PSS ID
* id = "task-accepted-green-r"
* focus = Reference(30551ce1-5a28-4356-b684-1e639094ad23)
* focus.identifier.value = "114055" // QSI internal code – CT head w/o contrast
* status = #accepted
* intent = #option
* lastModified = "2025-05-28T10:10:00+02:00"

Instance: task-accepted-orange-r
Title: "Radiology - Select orange recommendation"
Description: "Prescriber selects an orange recommendation"
InstanceOf: FeedbackTask
Usage: #example
* groupIdentifier.value = "test-500089-2025-50060793" // PSS ID
* id = "task-accepted-orange-r"
* focus = Reference(30551ce1-5a28-4356-b684-1e639094ad23)
* focus.identifier.value = "114054" // QSI internal code – CT, head, with/without IV contrast
* status = #accepted
* intent = #option
* statusReason.coding = PSSrFeedbackReasons#OtherReason
* statusReason.text = "Some Other Reason"
* lastModified = "2025-05-28T10:10:00+02:00"

Instance: task-accepted-other-r
Title: "Radiology - Select other recommendation"
Description: "Prescriber selects an other recommendation"
InstanceOf: FeedbackTask
Usage: #example
* groupIdentifier.value = "test-500089-2025-50060793" // PSS ID
* id = "task-accepted-other-r"
* focus.display = "MR, cervical spine, wo/w iv contrast"
* focus.identifier.system = $sct
* focus.identifier.value = "42807009"
* status = #accepted
* intent = #option
* statusReason.coding = PSSrFeedbackReasons#OtherReason
* statusReason.text = "Better alternative that was not provided by PSS"
* lastModified = "2025-05-28T10:10:00+02:00"

