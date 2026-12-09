# Antimicrobial - Select green recommendation - Prescription Search Support v1.1.0

## Example Task: Antimicrobial - Select green recommendation

Profile: [PSS Feedback Task](StructureDefinition-FeedbackTask.md)

**groupIdentifier**: 0051510d-79e7-4bc6-a4f5-6b0654b23c03

**status**: Accepted

**intent**: option

**focus**: [MedicationRequest: status = active; intent = option; medication[x] = metronidazole](MedicationRequest-30551ce1-5a28-4356-b684-1e639094ac23.md)

**lastModified**: 2025-05-28 10:10:00+0200



## Resource Content

```json
{
  "resourceType" : "Task",
  "id" : "task-accepted-green-a",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/FeedbackTask"]
  },
  "groupIdentifier" : {
    "value" : "0051510d-79e7-4bc6-a4f5-6b0654b23c03"
  },
  "status" : "accepted",
  "intent" : "option",
  "focus" : {
    "reference" : "MedicationRequest/30551ce1-5a28-4356-b684-1e639094ac23",
    "identifier" : {
      "value" : "J01XD01"
    }
  },
  "lastModified" : "2025-05-28T10:10:00+02:00"
}

```
