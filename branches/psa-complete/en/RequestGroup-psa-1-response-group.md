# PSA screening - S1 - Expected RequestGroup (A_OFFER_GEN) - Prescription Search Support v1.1.0

## Example RequestGroup: PSA screening - S1 - Expected RequestGroup (A_OFFER_GEN)

Profile: [PSS Response Request Group](StructureDefinition-PSSResponseRequestGroup.md)

**identifier**: psa-1-pss-id

**instantiatesCanonical**: [PlanDefinition[https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations|1.1.0]](PlanDefinition-GetRecommendations.md), [Get Screening Recommendations](PlanDefinition-GetScreeningRecommendations.md), [Get PSA Screening Recommendations](PlanDefinition-GetPSARecommendations.md)

**groupIdentifier**: psa-1-pss-id

**status**: Active

**intent**: Proposal

**subject**: [ Male, DoB Unknown](Bundle-psa-1-request.md#urn-uuid-75dea8ef-d167-53f0-860b-fa5e17f7f2e2)

**authoredOn**: 2026-12-01 09:00:01+0100

> **action****title**: PSA screening**description**: Consider PSA after shared decision-making**code**: Consider PSA after shared decision-making
> **action**
> **id**psa-1-sdm-action
**textEquivalent**: Discuss the benefits and harms of PSA screening with the patient**resource**: [CommunicationRequest: status = active](Bundle-psa-1-response.md#urn-uuid-5ea3e2e1-fef8-5c08-8257-78673db28594)

> **action****textEquivalent**: PSA test, if the patient chooses to be screened

### RelatedActions

| | | |
| :--- | :--- | :--- |
| - | **ActionId** | **Relationship** |
| * | psa-1-sdm-action | After End |

**resource**: [ServiceRequest Prostate specific Ag [Mass/volume] in Serum or Plasma](Bundle-psa-1-response.md#urn-uuid-0939cd05-4f3e-5595-907f-17c6a596f0f7)



## Resource Content

```json
{
  "resourceType" : "RequestGroup",
  "id" : "psa-1-response-group",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
  },
  "identifier" : [{
    "value" : "psa-1-pss-id"
  }],
  "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations",
  "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetScreeningRecommendations",
  "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSARecommendations"],
  "groupIdentifier" : {
    "value" : "psa-1-pss-id"
  },
  "status" : "active",
  "intent" : "proposal",
  "subject" : {
    "reference" : "urn:uuid:75dea8ef-d167-53f0-860b-fa5e17f7f2e2"
  },
  "authoredOn" : "2026-12-01T09:00:01+01:00",
  "action" : [{
    "title" : "PSA screening",
    "description" : "Consider PSA after shared decision-making",
    "code" : [{
      "coding" : [{
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes",
        "code" : "A_OFFER_GEN",
        "display" : "Consider PSA after shared decision-making"
      }]
    }],
    "action" : [{
      "id" : "psa-1-sdm-action",
      "textEquivalent" : "Discuss the benefits and harms of PSA screening with the patient",
      "resource" : {
        "reference" : "urn:uuid:5ea3e2e1-fef8-5c08-8257-78673db28594"
      }
    },
    {
      "textEquivalent" : "PSA test, if the patient chooses to be screened",
      "relatedAction" : [{
        "actionId" : "psa-1-sdm-action",
        "relationship" : "after-end"
      }],
      "resource" : {
        "reference" : "urn:uuid:0939cd05-4f3e-5595-907f-17c6a596f0f7"
      }
    }]
  }]
}

```
