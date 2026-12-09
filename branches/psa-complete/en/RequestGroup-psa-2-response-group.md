# PSA screening - S2 - Expected RequestGroup (A_OFFER_HR) - Prescription Search Support v1.1.0

## Example RequestGroup: PSA screening - S2 - Expected RequestGroup (A_OFFER_HR)

Profile: [PSS Response Request Group](StructureDefinition-PSSResponseRequestGroup.md)

**identifier**: psa-2-pss-id

**instantiatesCanonical**: [PlanDefinition[https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations|1.1.0]](PlanDefinition-GetRecommendations.md), [Get Screening Recommendations](PlanDefinition-GetScreeningRecommendations.md), [Get PSA Screening Recommendations](PlanDefinition-GetPSARecommendations.md)

**groupIdentifier**: psa-2-pss-id

**status**: Active

**intent**: Proposal

**subject**: [ Male, DoB Unknown](Bundle-psa-2-request.md#urn-uuid-d263c8fb-8c81-5848-ba32-a2ec253863ba)

**authoredOn**: 2026-12-01 09:00:01+0100

> **action****title**: PSA screening**description**: Increased risk: offer PSA (repeat every 2 years)**code**: Increased risk: offer PSA (repeat every 2 years)

### Actions

| | | |
| :--- | :--- | :--- |
| - | **TextEquivalent** | **Resource** |
| * | Offer a PSA test, to be repeated every 2 years | [ServiceRequest Prostate specific Ag [Mass/volume] in Serum or Plasma](Bundle-psa-2-response.md#urn-uuid-710aa180-17af-56b6-974f-d4dc7fa74b79) |




## Resource Content

```json
{
  "resourceType" : "RequestGroup",
  "id" : "psa-2-response-group",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
  },
  "identifier" : [{
    "value" : "psa-2-pss-id"
  }],
  "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations",
  "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetScreeningRecommendations",
  "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSARecommendations"],
  "groupIdentifier" : {
    "value" : "psa-2-pss-id"
  },
  "status" : "active",
  "intent" : "proposal",
  "subject" : {
    "reference" : "urn:uuid:d263c8fb-8c81-5848-ba32-a2ec253863ba"
  },
  "authoredOn" : "2026-12-01T09:00:01+01:00",
  "action" : [{
    "title" : "PSA screening",
    "description" : "Increased risk: offer PSA (repeat every 2 years)",
    "code" : [{
      "coding" : [{
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes",
        "code" : "A_OFFER_HR",
        "display" : "Increased risk: offer PSA (repeat every 2 years)"
      }]
    }],
    "action" : [{
      "textEquivalent" : "Offer a PSA test, to be repeated every 2 years",
      "resource" : {
        "reference" : "urn:uuid:710aa180-17af-56b6-974f-d4dc7fa74b79"
      }
    }]
  }]
}

```
