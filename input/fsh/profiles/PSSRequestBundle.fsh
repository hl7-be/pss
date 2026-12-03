Profile: PSSRequestBundle
Title: "PSS Request Bundle"
Description: "The PSS Request Data Bundle is used to request data from the PSS system."
Parent: Bundle

* entry ^slicing.discriminator.type = #type
* entry ^slicing.discriminator.path = "resource"
* entry ^slicing.rules = #open
* entry ^slicing.description = "Slice on the type of the entry's resource"
* entry contains patient 1..*
* entry[patient].resource 1..1
* entry[patient].resource only PSSPatient
* entry[patient] ^short = "The anonymised patient(s) the data are about"
* entry[patient] ^comment = "At least one patient. The Bundle may hold more than one, for example a mother and her child. The subject parameter of $apply refers to the patient the request is about, which must be one of these."

// * entry contains
//     entryPatient 1..1 and
//     entryCondition 0..* and
//     entryServiceRequest 0..* and
//     entryMedicationRequest 0..* and
//    
//              
// * entry[entryPatient].resource only Patient
//
