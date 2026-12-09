# PSA screening - S2 - Observation: risk factors - First-degree relative with prostate cancer diagnosed before 60 - Prescription Search Support v1.1.0

## Example Observation: PSA screening - S2 - Observation: risk factors - First-degree relative with prostate cancer diagnosed before 60

**status**: Final

**category**: Survey

**code**: Prostate cancer risk factors (GP assessment)

**subject**: [ Male, DoB Unknown](Bundle-psa-2-request.md#urn-uuid-d263c8fb-8c81-5848-ba32-a2ec253863ba)

**effective**: 2026-12-01

**value**: First-degree relative with prostate cancer diagnosed before 60



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "psa-2-risk-factors",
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
    "reference" : "urn:uuid:d263c8fb-8c81-5848-ba32-a2ec253863ba"
  },
  "effectiveDateTime" : "2026-12-01",
  "valueCodeableConcept" : {
    "coding" : [{
      "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
      "code" : "fdr_pca_dx_lt60"
    }]
  }
}

```
