# PSA screening - S3 - Expected RequestGroup (A_NOT_INDICATED) - Prescription Search Support v1.1.0

## Example RequestGroup: PSA screening - S3 - Expected RequestGroup (A_NOT_INDICATED)

Profile: [PSS Response Request Group](StructureDefinition-PSSResponseRequestGroup.md)

**identifier**: psa-3-pss-id

**instantiatesCanonical**: [PlanDefinition[https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations|1.1.0]](PlanDefinition-GetRecommendations.md), [Get Screening Recommendations](PlanDefinition-GetScreeningRecommendations.md), [Get PSA Screening Recommendations](PlanDefinition-GetPSARecommendations.md)

**groupIdentifier**: psa-3-pss-id

**status**: Active

**intent**: Proposal

**subject**: [ Male, DoB Unknown](Bundle-psa-3-request.md#urn-uuid-22a271da-1b4a-5d92-8d8b-168cfda96881)

**authoredOn**: 2026-12-01 09:00:01+0100

> **action****title**: PSA screening**description**: Average risk, 45-54: not indicated**code**: Average risk, 45-54: not indicated

### Actions

| | | |
| :--- | :--- | :--- |
| - | **TextEquivalent** | **Resource** |
| * | Average risk, 45-54: not indicated | [CommunicationRequest: status = active](Bundle-psa-3-response.md#urn-uuid-c3bfef6a-bc66-5c48-a1d6-da9597c34b52) |




## Resource Content

```json
{
  "resourceType" : "RequestGroup",
  "id" : "psa-3-response-group",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
  },
  "identifier" : [{
    "value" : "psa-3-pss-id"
  }],
  "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations",
  "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetScreeningRecommendations",
  "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSARecommendations"],
  "groupIdentifier" : {
    "value" : "psa-3-pss-id"
  },
  "status" : "active",
  "intent" : "proposal",
  "subject" : {
    "reference" : "urn:uuid:22a271da-1b4a-5d92-8d8b-168cfda96881"
  },
  "authoredOn" : "2026-12-01T09:00:01+01:00",
  "action" : [{
    "title" : "PSA screening",
    "description" : "Average risk, 45-54: not indicated",
    "code" : [{
      "coding" : [{
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes",
        "code" : "A_NOT_INDICATED",
        "display" : "Average risk, 45-54: not indicated"
      }]
    }],
    "action" : [{
      "textEquivalent" : "Average risk, 45-54: not indicated",
      "resource" : {
        "reference" : "urn:uuid:c3bfef6a-bc66-5c48-a1d6-da9597c34b52"
      }
    }]
  }]
}

```
