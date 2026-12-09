# PSA screening - S4 - Expected CommunicationRequest: PSA in the last 2 years: PSA-MON-001 applies - Prescription Search Support v1.1.0

## Example CommunicationRequest: PSA screening - S4 - Expected CommunicationRequest: PSA in the last 2 years: PSA-MON-001 applies

Profile: [PSS Response Communication Request](StructureDefinition-PSSResponseCommunicationRequest.md)

**status**: Active

**subject**: [ Male, DoB Unknown](Bundle-psa-4-request.md#urn-uuid-572baaa5-8840-5117-8c69-74a4c61db348)

### Payloads

| | |
| :--- | :--- |
| - | **Content[x]** |
| * | PSA in the last 2 years: PSA-MON-001 applies |



## Resource Content

```json
{
  "resourceType" : "CommunicationRequest",
  "id" : "psa-4-advice",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseCommunicationRequest"]
  },
  "status" : "active",
  "subject" : {
    "reference" : "urn:uuid:572baaa5-8840-5117-8c69-74a4c61db348"
  },
  "payload" : [{
    "contentString" : "PSA in the last 2 years: PSA-MON-001 applies"
  }]
}

```
