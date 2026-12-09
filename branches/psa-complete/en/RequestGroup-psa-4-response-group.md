# PSA screening - S4 - Expected RequestGroup (A_DEFER_MON) - Prescription Search Support v1.1.0

## Example RequestGroup: PSA screening - S4 - Expected RequestGroup (A_DEFER_MON)

Profile: [PSS Response Request Group](StructureDefinition-PSSResponseRequestGroup.md)

**identifier**: psa-4-pss-id

**instantiatesCanonical**: [PlanDefinition[https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations|1.1.0]](PlanDefinition-GetRecommendations.md), [Get Screening Recommendations](PlanDefinition-GetScreeningRecommendations.md), [Get PSA Screening Recommendations](PlanDefinition-GetPSARecommendations.md)

**groupIdentifier**: psa-4-pss-id

**status**: Active

**intent**: Proposal

**subject**: [ Male, DoB Unknown](Bundle-psa-4-request.md#urn-uuid-572baaa5-8840-5117-8c69-74a4c61db348)

**authoredOn**: 2026-12-01 09:00:01+0100

> **action****title**: PSA screening**description**: PSA in the last 2 years: PSA-MON-001 applies**code**: PSA in the last 2 years: PSA-MON-001 applies

### Actions

| | | |
| :--- | :--- | :--- |
| - | **TextEquivalent** | **Resource** |
| * | PSA in the last 2 years: PSA-MON-001 applies | [CommunicationRequest: status = active](Bundle-psa-4-response.md#urn-uuid-5a42584a-c152-5584-ae37-6a18387cfa38) |




## Resource Content

```json
{
  "resourceType" : "RequestGroup",
  "id" : "psa-4-response-group",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
  },
  "identifier" : [{
    "value" : "psa-4-pss-id"
  }],
  "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations",
  "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetScreeningRecommendations",
  "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSARecommendations"],
  "groupIdentifier" : {
    "value" : "psa-4-pss-id"
  },
  "status" : "active",
  "intent" : "proposal",
  "subject" : {
    "reference" : "urn:uuid:572baaa5-8840-5117-8c69-74a4c61db348"
  },
  "authoredOn" : "2026-12-01T09:00:01+01:00",
  "action" : [{
    "title" : "PSA screening",
    "description" : "PSA in the last 2 years: PSA-MON-001 applies",
    "code" : [{
      "coding" : [{
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes",
        "code" : "A_DEFER_MON",
        "display" : "PSA in the last 2 years: PSA-MON-001 applies"
      }]
    }],
    "action" : [{
      "textEquivalent" : "PSA in the last 2 years: PSA-MON-001 applies",
      "resource" : {
        "reference" : "urn:uuid:5a42584a-c152-5584-ae37-6a18387cfa38"
      }
    }]
  }]
}

```
