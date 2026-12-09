# PSA screening - S8 - Observation: risk factors - No prostate cancer risk factors - Prescription Search Support v1.1.0

## Example Observation: PSA screening - S8 - Observation: risk factors - No prostate cancer risk factors

**status**: Final

**category**: Survey

**code**: Prostate cancer risk factors (GP assessment)

**subject**: [ Female, DoB Unknown](Bundle-psa-8-request.md#urn-uuid-eced7497-82bb-5fce-a5ec-78934dfdb917)

**effective**: 2026-12-01

**value**: No prostate cancer risk factors



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "psa-8-risk-factors",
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
    "reference" : "urn:uuid:eced7497-82bb-5fce-a5ec-78934dfdb917"
  },
  "effectiveDateTime" : "2026-12-01",
  "valueCodeableConcept" : {
    "coding" : [{
      "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
      "code" : "no_pca_risk_factors"
    }]
  }
}

```
