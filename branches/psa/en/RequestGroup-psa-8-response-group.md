# PSA screening - S8 - Expected RequestGroup (NOT_TRIGGERED) - Prescription Search Support v1.1.0

## Example RequestGroup: PSA screening - S8 - Expected RequestGroup (NOT_TRIGGERED)

Profile: [PSS Response Request Group](StructureDefinition-PSSResponseRequestGroup.md)

**identifier**: psa-8-pss-id

**instantiatesCanonical**: [Get PSA Screening Recommendation](PlanDefinition-GetPSAScreeningRecommendation.md)

**groupIdentifier**: psa-8-pss-id

**status**: Active

**intent**: Proposal

**subject**: [ Female, DoB Unknown](Bundle-psa-8-request.md#urn-uuid-eced7497-82bb-5fce-a5ec-78934dfdb917)

**authoredOn**: 2026-12-01 09:00:01+0100



## Resource Content

```json
{
  "resourceType" : "RequestGroup",
  "id" : "psa-8-response-group",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
  },
  "identifier" : [{
    "value" : "psa-8-pss-id"
  }],
  "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSAScreeningRecommendation"],
  "groupIdentifier" : {
    "value" : "psa-8-pss-id"
  },
  "status" : "active",
  "intent" : "proposal",
  "subject" : {
    "reference" : "urn:uuid:eced7497-82bb-5fce-a5ec-78934dfdb917"
  },
  "authoredOn" : "2026-12-01T09:00:01+01:00"
}

```
