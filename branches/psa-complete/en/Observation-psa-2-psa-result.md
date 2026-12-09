# PSA screening - S2 - Observation: PSA result of 2022-03-15 - Prescription Search Support v1.1.0

## Example Observation: PSA screening - S2 - Observation: PSA result of 2022-03-15

**status**: Final

**category**: Laboratory

**code**: Prostate specific Ag [Mass/volume] in Serum or Plasma

**subject**: [ Male, DoB Unknown](Bundle-psa-2-request.md#urn-uuid-d263c8fb-8c81-5848-ba32-a2ec253863ba)

**effective**: 2022-03-15

**value**: 1.1 ng/mL (Details: UCUM codeng/mL = 'ng/mL')



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "psa-2-psa-result",
  "status" : "final",
  "category" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
      "code" : "laboratory"
    }]
  }],
  "code" : {
    "coding" : [{
      "system" : "http://loinc.org",
      "code" : "2857-1",
      "display" : "Prostate specific Ag [Mass/volume] in Serum or Plasma"
    }]
  },
  "subject" : {
    "reference" : "urn:uuid:d263c8fb-8c81-5848-ba32-a2ec253863ba"
  },
  "effectiveDateTime" : "2022-03-15",
  "valueQuantity" : {
    "value" : 1.1,
    "unit" : "ng/mL",
    "system" : "http://unitsofmeasure.org",
    "code" : "ng/mL"
  }
}

```
