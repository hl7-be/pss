# PSA screening - S3 - Expected CommunicationRequest: Average risk, 45-54: not indicated - Prescription Search Support v1.1.0

## Example CommunicationRequest: PSA screening - S3 - Expected CommunicationRequest: Average risk, 45-54: not indicated

Profile: [PSS Response Communication Request](StructureDefinition-PSSResponseCommunicationRequest.md)

**status**: Active

**subject**: [ Male, DoB Unknown](Bundle-psa-3-request.md#urn-uuid-22a271da-1b4a-5d92-8d8b-168cfda96881)

### Payloads

| | |
| :--- | :--- |
| - | **Content[x]** |
| * | Average risk, 45-54: not indicated |



## Resource Content

```json
{
  "resourceType" : "CommunicationRequest",
  "id" : "psa-3-advice",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseCommunicationRequest"]
  },
  "status" : "active",
  "subject" : {
    "reference" : "urn:uuid:22a271da-1b4a-5d92-8d8b-168cfda96881"
  },
  "payload" : [{
    "contentString" : "Average risk, 45-54: not indicated"
  }]
}

```
