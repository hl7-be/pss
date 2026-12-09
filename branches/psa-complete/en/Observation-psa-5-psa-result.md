# PSA screening - S5 - Observation: PSA result of 2025-06-10 - Prescription Search Support v1.1.0

## Example Observation: PSA screening - S5 - Observation: PSA result of 2025-06-10

**status**: Final

**category**: Laboratory

**code**: Prostate specific Ag [Mass/volume] in Serum or Plasma

**subject**: [ Male, DoB Unknown](Bundle-psa-5-request.md#urn-uuid-7a0f25f3-64f6-5289-a066-993a39505186)

**effective**: 2025-06-10

**value**: 1.1 ng/mL (Details: UCUM codeng/mL = 'ng/mL')



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "psa-5-psa-result",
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
    "reference" : "urn:uuid:7a0f25f3-64f6-5289-a066-993a39505186"
  },
  "effectiveDateTime" : "2025-06-10",
  "valueQuantity" : {
    "value" : 1.1,
    "unit" : "ng/mL",
    "system" : "http://unitsofmeasure.org",
    "code" : "ng/mL"
  }
}

```
