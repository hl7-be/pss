# Radiology - S1 Get Diagnoses - Response - 1.8. Task to propose diagnosis - Chronic or slow progression-ataxia - Prescription Search Support v1.1.0

## Example Task: Radiology - S1 Get Diagnoses - Response - 1.8. Task to propose diagnosis - Chronic or slow progression-ataxia

**status**: Requested

**intent**: option

**code**: Propose a diagnosis

**for**: [ Male, DoB Unknown](Bundle-getrecommendations-data3.md#urn-uuid-30551ce1-5a28-4356-b684-3e639094ad48)

### Inputs

| | | |
| :--- | :--- | :--- |
| - | **Type** | **Value[x]** |
| * | Propose a diagnosis | [Condition Ataxia, slowly progressive or long duration](Bundle-radiology-getdiagnoses-response.md#urn-uuid-72d3ced6-5133-4042-931e-04284c9f4283) |



## Resource Content

```json
{
  "resourceType" : "Task",
  "id" : "cfdfee5b-1db1-43fe-af72-4ea54b4e1a16",
  "status" : "requested",
  "intent" : "option",
  "code" : {
    "coding" : [{
      "system" : "http://hl7.org/fhir/uv/cpg/CodeSystem/cpg-activity-type-cs",
      "code" : "propose-diagnosis",
      "display" : "Propose a diagnosis"
    }]
  },
  "for" : {
    "reference" : "urn:uuid:30551ce1-5a28-4356-b684-3e639094ad48"
  },
  "input" : [{
    "type" : {
      "coding" : [{
        "system" : "http://hl7.org/fhir/uv/cpg/CodeSystem/cpg-activity-type-cs",
        "code" : "propose-diagnosis",
        "display" : "Propose a diagnosis"
      }]
    },
    "valueReference" : {
      "reference" : "urn:uuid:72d3ced6-5133-4042-931e-04284c9f4283"
    }
  }]
}

```
