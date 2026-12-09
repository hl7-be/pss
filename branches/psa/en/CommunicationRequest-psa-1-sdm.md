# PSA screening - S1 - Expected CommunicationRequest: shared decision-making - Prescription Search Support v1.1.0

## Example CommunicationRequest: PSA screening - S1 - Expected CommunicationRequest: shared decision-making

Profile: [PSS Response Communication Request](StructureDefinition-PSSResponseCommunicationRequest.md)

**status**: Active

**subject**: [ Male, DoB Unknown](Bundle-psa-1-request.md#urn-uuid-75dea8ef-d167-53f0-860b-fa5e17f7f2e2)

### Payloads

| | |
| :--- | :--- |
| - | **Content[x]** |
| * | Average risk, aged 55 to 69: discuss the benefits and harms of PSA screening with the patient. Consider a PSA test if the patient chooses to be screened. |



## Resource Content

```json
{
  "resourceType" : "CommunicationRequest",
  "id" : "psa-1-sdm",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseCommunicationRequest"]
  },
  "status" : "active",
  "subject" : {
    "reference" : "urn:uuid:75dea8ef-d167-53f0-860b-fa5e17f7f2e2"
  },
  "payload" : [{
    "contentString" : "Average risk, aged 55 to 69: discuss the benefits and harms of PSA screening with the patient. Consider a PSA test if the patient chooses to be screened."
  }]
}

```
