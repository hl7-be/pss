# PSA screening - S7 - Expected RequestGroup (NOT_TRIGGERED) - Prescription Search Support v1.1.0

## Example RequestGroup: PSA screening - S7 - Expected RequestGroup (NOT_TRIGGERED)

Profile: [PSS Response Request Group](StructureDefinition-PSSResponseRequestGroup.md)

**identifier**: psa-7-pss-id

**instantiatesCanonical**: [Get PSA Screening Recommendation](PlanDefinition-GetPSAScreeningRecommendation.md)

**groupIdentifier**: psa-7-pss-id

**status**: Active

**intent**: Proposal

**subject**: [ Male, DoB Unknown](Bundle-psa-7-request.md#urn-uuid-60574dff-1a4a-5f9f-839e-c74b87fb5af6)

**authoredOn**: 2026-12-01 09:00:01+0100



## Resource Content

```json
{
  "resourceType" : "RequestGroup",
  "id" : "psa-7-response-group",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
  },
  "identifier" : [{
    "value" : "psa-7-pss-id"
  }],
  "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSAScreeningRecommendation"],
  "groupIdentifier" : {
    "value" : "psa-7-pss-id"
  },
  "status" : "active",
  "intent" : "proposal",
  "subject" : {
    "reference" : "urn:uuid:60574dff-1a4a-5f9f-839e-c74b87fb5af6"
  },
  "authoredOn" : "2026-12-01T09:00:01+01:00"
}

```
