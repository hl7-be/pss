# PSA screening - S2 - Expected ServiceRequest: PSA test - Prescription Search Support v1.1.0

## Example ServiceRequest: PSA screening - S2 - Expected ServiceRequest: PSA test

Profile: [PSS Response Service Request](StructureDefinition-PSSResponseServiceRequest.md)

**instantiatesCanonical**: [Get PSA Screening Recommendation](PlanDefinition-GetPSAScreeningRecommendation.md)

**status**: Active

**intent**: Option

**code**: Prostate specific Ag [Mass/volume] in Serum or Plasma

**subject**: [ Male, DoB Unknown](Bundle-psa-2-request.md#urn-uuid-d263c8fb-8c81-5848-ba32-a2ec253863ba)

**occurrence**: Once per 2 years



## Resource Content

```json
{
  "resourceType" : "ServiceRequest",
  "id" : "psa-2-psa-test",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseServiceRequest"]
  },
  "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSAScreeningRecommendation"],
  "status" : "active",
  "intent" : "option",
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
  "occurrenceTiming" : {
    "repeat" : {
      "frequency" : 1,
      "period" : 2,
      "periodUnit" : "a"
    }
  }
}

```
