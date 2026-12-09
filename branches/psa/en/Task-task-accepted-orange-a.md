# Antimicrobial - Select orange recommendation - Prescription Search Support v1.1.0

## Example Task: Antimicrobial - Select orange recommendation

Profile: [PSS Feedback Task](StructureDefinition-FeedbackTask.md)

**groupIdentifier**: 0051510d-79e7-4bc6-a4f5-6b0654b23c03

**status**: Accepted

**statusReason**: This was the only possible choice, because this patient is alergic to the usual alternative medication

**intent**: option

**focus**: [MedicationRequest: status = active; intent = option; medication[x] = Miconazol](MedicationRequest-30551ce1-5a28-4356-b684-1e639094ad29.md)

**lastModified**: 2025-05-28 10:15:00+0200



## Resource Content

```json
{
  "resourceType" : "Task",
  "id" : "task-accepted-orange-a",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/FeedbackTask"]
  },
  "groupIdentifier" : {
    "value" : "0051510d-79e7-4bc6-a4f5-6b0654b23c03"
  },
  "status" : "accepted",
  "statusReason" : {
    "coding" : [{
      "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSaFeedbackReasons",
      "code" : "OtherReason"
    }],
    "text" : "This was the only possible choice, because this patient is alergic to the usual alternative medication"
  },
  "intent" : "option",
  "focus" : {
    "reference" : "MedicationRequest/30551ce1-5a28-4356-b684-1e639094ad29"
  },
  "lastModified" : "2025-05-28T10:15:00+02:00"
}

```
