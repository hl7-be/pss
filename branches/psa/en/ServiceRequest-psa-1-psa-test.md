# PSA screening - S1 - Expected ServiceRequest: PSA test - Prescription Search Support v1.1.0

## Example ServiceRequest: PSA screening - S1 - Expected ServiceRequest: PSA test

Profile: [PSS Response Service Request](StructureDefinition-PSSResponseServiceRequest.md)

**instantiatesCanonical**: [Get PSA Screening Recommendation](PlanDefinition-GetPSAScreeningRecommendation.md)

**status**: Active

**intent**: Option

**code**: Prostate specific Ag [Mass/volume] in Serum or Plasma

**subject**: [ Male, DoB Unknown](Bundle-psa-1-request.md#urn-uuid-75dea8ef-d167-53f0-860b-fa5e17f7f2e2)



## Resource Content

```json
{
  "resourceType" : "ServiceRequest",
  "id" : "psa-1-psa-test",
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
    "reference" : "urn:uuid:75dea8ef-d167-53f0-860b-fa5e17f7f2e2"
  }
}

```
