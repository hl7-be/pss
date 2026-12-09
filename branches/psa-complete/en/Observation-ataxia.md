# Radiology - S1 Get Diagnoses - Request - 1.1. Observed data - Prescription Search Support v1.1.0

## Example Observation: Radiology - S1 Get Diagnoses - Request - 1.1. Observed data

**status**: Final

**code**: Ataxia

**subject**: [ Male, DoB Unknown](Bundle-getrecommendations-data3.md#urn-uuid-30551ce1-5a28-4356-b684-3e639094ad48)

**effective**: 2025-06-02



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "ataxia",
  "status" : "final",
  "code" : {
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "20262006",
      "display" : "Ataxia"
    }]
  },
  "subject" : {
    "reference" : "urn:uuid:30551ce1-5a28-4356-b684-3e639094ad48"
  },
  "effectiveDateTime" : "2025-06-02"
}

```
