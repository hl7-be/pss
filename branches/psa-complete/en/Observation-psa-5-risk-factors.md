# PSA screening - S5 - Observation: risk factors - BRCA2 carrier - Prescription Search Support v1.1.0

## Example Observation: PSA screening - S5 - Observation: risk factors - BRCA2 carrier

**status**: Final

**category**: Survey

**code**: Prostate cancer risk factors (GP assessment)

**subject**: [ Male, DoB Unknown](Bundle-psa-5-request.md#urn-uuid-7a0f25f3-64f6-5289-a066-993a39505186)

**effective**: 2026-12-01

**value**: BRCA2 carrier



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "psa-5-risk-factors",
  "status" : "final",
  "category" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
      "code" : "survey"
    }]
  }],
  "code" : {
    "coding" : [{
      "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
      "code" : "psa-risk-factors"
    }]
  },
  "subject" : {
    "reference" : "urn:uuid:7a0f25f3-64f6-5289-a066-993a39505186"
  },
  "effectiveDateTime" : "2026-12-01",
  "valueCodeableConcept" : {
    "coding" : [{
      "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
      "code" : "brca2_carrier"
    }]
  }
}

```
