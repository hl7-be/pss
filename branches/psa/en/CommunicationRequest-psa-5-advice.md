# PSA screening - S5 - Expected CommunicationRequest: PSA in the last 2 years: PSA-MON-001 applies - Prescription Search Support v1.1.0

## Example CommunicationRequest: PSA screening - S5 - Expected CommunicationRequest: PSA in the last 2 years: PSA-MON-001 applies

Profile: [PSS Response Communication Request](StructureDefinition-PSSResponseCommunicationRequest.md)

**status**: Active

**subject**: [ Male, DoB Unknown](Bundle-psa-5-request.md#urn-uuid-7a0f25f3-64f6-5289-a066-993a39505186)

### Payloads

| | |
| :--- | :--- |
| - | **Content[x]** |
| * | PSA in the last 2 years: PSA-MON-001 applies |



## Resource Content

```json
{
  "resourceType" : "CommunicationRequest",
  "id" : "psa-5-advice",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseCommunicationRequest"]
  },
  "status" : "active",
  "subject" : {
    "reference" : "urn:uuid:7a0f25f3-64f6-5289-a066-993a39505186"
  },
  "payload" : [{
    "contentString" : "PSA in the last 2 years: PSA-MON-001 applies"
  }]
}

```
