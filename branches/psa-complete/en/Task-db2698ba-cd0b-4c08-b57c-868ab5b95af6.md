# Radiology - S1 Get Diagnoses - Response - 1.4. Task to propose diagnosis - Infection - Prescription Search Support v1.1.0

## Example Task: Radiology - S1 Get Diagnoses - Response - 1.4. Task to propose diagnosis - Infection

**status**: Requested

**intent**: option

**code**: Propose a diagnosis

**for**: [ Male, DoB Unknown](Bundle-getrecommendations-data3.md#urn-uuid-30551ce1-5a28-4356-b684-3e639094ad48)

### Inputs

| | | |
| :--- | :--- | :--- |
| - | **Type** | **Value[x]** |
| * | Propose a diagnosis | [Condition Ataxia, infection suspected](Bundle-radiology-getdiagnoses-response.md#urn-uuid-5f3aafb8-643c-4ed5-ad54-199939e7b2d1) |



## Resource Content

```json
{
  "resourceType" : "Task",
  "id" : "db2698ba-cd0b-4c08-b57c-868ab5b95af6",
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
      "reference" : "urn:uuid:5f3aafb8-643c-4ed5-ad54-199939e7b2d1"
    }
  }]
}

```
