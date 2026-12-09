# Generic response - PSS not activated- 10.1. RequestGroup - Prescription Search Support v1.1.0

## Example RequestGroup: Generic response - PSS not activated- 10.1. RequestGroup

Profile: [PSS Response Request Group](StructureDefinition-PSSResponseRequestGroup.md)

**identifier**: c174873b-e39a-4eba-aff4-72708dd6c34d

**groupIdentifier**: c174873b-e39a-4eba-aff4-72708dd6c34d

**status**: Active

**intent**: Proposal

> **action**

### Actions

| | | | |
| :--- | :--- | :--- | :--- |
| - | **Title** | **Code** | **Resource** |
| * | PSS niet geactiveerd | Guidance unavailable | [CommunicationRequest: status = active](Bundle-no-response-response.md#urn-uuid-1e6c8c0a-9f7f-4f65-bc16-3a7a5e7b29c2) |




## Resource Content

```json
{
  "resourceType" : "RequestGroup",
  "id" : "no-response-group",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
  },
  "identifier" : [{
    "value" : "c174873b-e39a-4eba-aff4-72708dd6c34d"
  }],
  "groupIdentifier" : {
    "value" : "c174873b-e39a-4eba-aff4-72708dd6c34d"
  },
  "status" : "active",
  "intent" : "proposal",
  "action" : [{
    "action" : [{
      "title" : "PSS niet geactiveerd",
      "_title" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr-BE"
          },
          {
            "url" : "content",
            "valueString" : "PSS non activé"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "code" : [{
        "coding" : [{
          "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/pss-exception-codes",
          "code" : "guidance-unavailable"
        }]
      }],
      "resource" : {
        "reference" : "urn:uuid:1e6c8c0a-9f7f-4f65-bc16-3a7a5e7b29c2"
      }
    }]
  }]
}

```
