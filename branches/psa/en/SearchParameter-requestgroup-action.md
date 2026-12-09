# requestgroup-action - Prescription Search Support v1.1.0

## SearchParameter: requestgroup-action 



## Resource Content

```json
{
  "resourceType" : "SearchParameter",
  "id" : "requestgroup-action",
  "extension" : [{
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-SearchParameter.identifier",
    "valueIdentifier" : {
      "system" : "urn:ietf:rfc:3986",
      "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.40.1"
    }
  }],
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/SearchParameter/requestgroup-action",
  "version" : "1.1.0",
  "name" : "RequestGroupActionResource",
  "status" : "active",
  "date" : "2026-12-08T15:40:54+00:00",
  "publisher" : "eHealth Platform",
  "contact" : [{
    "name" : "eHealth Platform",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.ehealth.fgov.be/standards/fhir/"
    },
    {
      "system" : "email",
      "value" : "support@be-ehealth-standards.atlassian.net"
    }]
  },
  {
    "name" : "Message Structure eHealth",
    "telecom" : [{
      "system" : "email",
      "value" : "support@be-ehealth-standards.atlassian.net",
      "use" : "work"
    }]
  }],
  "description" : "Resources referenced anywhere in RequestGroup.action[*.].resource (supports one level of nested actions).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "code" : "action",
  "base" : ["RequestGroup"],
  "type" : "reference",
  "expression" : "RequestGroup.action.resource | RequestGroup.action.action.resource | RequestGroup.action.action.action.resource",
  "target" : ["ServiceRequest",
  "MedicationRequest",
  "Procedure",
  "Observation",
  "DiagnosticReport",
  "CommunicationRequest",
  "MedicationDispense",
  "MedicationAdministration",
  "Task"],
  "multipleOr" : true,
  "multipleAnd" : true
}

```
