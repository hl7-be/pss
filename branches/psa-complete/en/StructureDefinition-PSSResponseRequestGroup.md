# PSS Response Request Group - Prescription Search Support v1.1.0

## Resource Profile: PSS Response Request Group 

**Usages:**

* Examples for this Profile: [RequestGroup/getrecommendations-a-response-group](RequestGroup-getrecommendations-a-response-group.md), [RequestGroup/getrecommendations-r-response-1](RequestGroup-getrecommendations-r-response-1.md), [RequestGroup/no-response-group](RequestGroup-no-response-group.md), [RequestGroup/psa-1-response-group](RequestGroup-psa-1-response-group.md)... Show 7 more, [RequestGroup/psa-2-response-group](RequestGroup-psa-2-response-group.md), [RequestGroup/psa-3-response-group](RequestGroup-psa-3-response-group.md), [RequestGroup/psa-4-response-group](RequestGroup-psa-4-response-group.md), [RequestGroup/psa-5-response-group](RequestGroup-psa-5-response-group.md), [RequestGroup/psa-6-response-group](RequestGroup-psa-6-response-group.md), [RequestGroup/psa-7-response-group](RequestGroup-psa-7-response-group.md) and [RequestGroup/psa-8-response-group](RequestGroup-psa-8-response-group.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.fhir.be.pss|current/StructureDefinition/StructureDefinition-PSSResponseRequestGroup.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-PSSResponseRequestGroup.csv), [Excel](../StructureDefinition-PSSResponseRequestGroup.xlsx), [Schematron](../StructureDefinition-PSSResponseRequestGroup.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "PSSResponseRequestGroup",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.42.14"
  }],
  "version" : "1.1.0",
  "name" : "PSSResponseRequestGroup",
  "title" : "PSS Response Request Group",
  "status" : "active",
  "date" : "2026-12-09T06:59:50+00:00",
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
  "description" : "All PSS responses contain a PSS RequestGroup conformant to this profile.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "RequestGroup",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/RequestGroup",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "RequestGroup",
      "path" : "RequestGroup",
      "constraint" : [{
        "key" : "pss-rg-1",
        "severity" : "error",
        "human" : "The PSS ID in groupIdentifier is also one of the identifiers of the RequestGroup",
        "expression" : "identifier.where(value = %resource.groupIdentifier.value).exists()",
        "source" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"
      }]
    },
    {
      "id" : "RequestGroup.identifier",
      "path" : "RequestGroup.identifier",
      "short" : "PSS ID (same value as groupIdentifier)",
      "comment" : "Carries the PSS ID, as groupIdentifier does. RequestGroup.identifier identifies this response, as in the FHIR mapping of a CDS Hooks response to a RequestGroup (hookInstance to RequestGroup.identifier). groupIdentifier is the identifier the response shares with the Task that gives feedback on it.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "RequestGroup.instantiatesCanonical",
      "path" : "RequestGroup.instantiatesCanonical",
      "comment" : "The PlanDefinitions that PSS evaluated for this response: the PlanDefinition that was applied and each recommendation it evaluated.",
      "mustSupport" : true
    },
    {
      "id" : "RequestGroup.groupIdentifier",
      "path" : "RequestGroup.groupIdentifier",
      "short" : "PSS ID",
      "comment" : "The PSS ID of the exchange. The EHR sends it back in FeedbackTask.groupIdentifier when it gives feedback on this response. The same PSS ID is also in RequestGroup.identifier.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "RequestGroup.subject",
      "path" : "RequestGroup.subject",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient"]
      }]
    },
    {
      "id" : "RequestGroup.action",
      "path" : "RequestGroup.action",
      "comment" : "One action for each guideline that returns advice. When several guidelines are evaluated in one request (for example all screening recommendations), each one that applies has its own action. When no guideline applies, the RequestGroup has no action."
    },
    {
      "id" : "RequestGroup.action.action",
      "path" : "RequestGroup.action.action",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "RequestGroup.action.action.extension",
      "path" : "RequestGroup.action.action.extension",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "url"
        }],
        "ordered" : false,
        "rules" : "open"
      }
    },
    {
      "id" : "RequestGroup.action.action.extension:structured-rating",
      "path" : "RequestGroup.action.action.extension",
      "sliceName" : "structured-rating",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSStructuredRating"]
      }]
    }]
  }
}

```
