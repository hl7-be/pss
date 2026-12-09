# PSA screening - S6 - Expected RequestGroup (NOT_TRIGGERED) - Prescription Search Support v1.1.0

## Example RequestGroup: PSA screening - S6 - Expected RequestGroup (NOT_TRIGGERED)

Profile: [PSS Response Request Group](StructureDefinition-PSSResponseRequestGroup.md)

**identifier**: psa-6-pss-id

**instantiatesCanonical**: [PlanDefinition[https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations|1.1.0]](PlanDefinition-GetRecommendations.md), [Get Screening Recommendations](PlanDefinition-GetScreeningRecommendations.md), [Get PSA Screening Recommendations](PlanDefinition-GetPSARecommendations.md)

**groupIdentifier**: psa-6-pss-id

**status**: Active

**intent**: Proposal

**subject**: [ Male, DoB Unknown](Bundle-psa-6-request.md#urn-uuid-09debbca-6c49-5a57-933b-55f088b713c8)

**authoredOn**: 2026-12-01 09:00:01+0100



## Resource Content

```json
{
  "resourceType" : "RequestGroup",
  "id" : "psa-6-response-group",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
  },
  "identifier" : [{
    "value" : "psa-6-pss-id"
  }],
  "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations",
  "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetScreeningRecommendations",
  "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSARecommendations"],
  "groupIdentifier" : {
    "value" : "psa-6-pss-id"
  },
  "status" : "active",
  "intent" : "proposal",
  "subject" : {
    "reference" : "urn:uuid:09debbca-6c49-5a57-933b-55f088b713c8"
  },
  "authoredOn" : "2026-12-01T09:00:01+01:00"
}

```
