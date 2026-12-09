# PSS Request Bundle - Prescription Search Support v1.1.0

## Resource Profile: PSS Request Bundle 

**Usages:**

* Examples for this Profile: [Bundle/getdatatocollect-a-data](Bundle-getdatatocollect-a-data.md), [Bundle/getrecommendations-a-data](Bundle-getrecommendations-a-data.md), [Bundle/getrecommendations-data3](Bundle-getrecommendations-data3.md), [Bundle/psa-1-request](Bundle-psa-1-request.md)... Show 8 more, [Bundle/psa-2-request](Bundle-psa-2-request.md), [Bundle/psa-3-request](Bundle-psa-3-request.md), [Bundle/psa-4-request](Bundle-psa-4-request.md), [Bundle/psa-5-request](Bundle-psa-5-request.md), [Bundle/psa-6-request](Bundle-psa-6-request.md), [Bundle/psa-7-request](Bundle-psa-7-request.md), [Bundle/psa-8-request](Bundle-psa-8-request.md) and [Bundle/radiology-getdiagnoses](Bundle-radiology-getdiagnoses.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.fhir.be.pss|current/StructureDefinition/StructureDefinition-PSSRequestBundle.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-PSSRequestBundle.csv), [Excel](../StructureDefinition-PSSRequestBundle.xlsx), [Schematron](../StructureDefinition-PSSRequestBundle.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "PSSRequestBundle",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.42.9"
  }],
  "version" : "1.1.0",
  "name" : "PSSRequestBundle",
  "title" : "PSS Request Bundle",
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
  "description" : "The PSS Request Data Bundle is used to request data from the PSS system.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "cda",
    "uri" : "http://hl7.org/v3/cda",
    "name" : "CDA (R2)"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Bundle",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Bundle",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Bundle",
      "path" : "Bundle"
    },
    {
      "id" : "Bundle.entry",
      "path" : "Bundle.entry",
      "slicing" : {
        "discriminator" : [{
          "type" : "type",
          "path" : "resource"
        }],
        "description" : "Slice on the type of the entry's resource",
        "rules" : "open"
      },
      "min" : 1
    },
    {
      "id" : "Bundle.entry:patient",
      "path" : "Bundle.entry",
      "sliceName" : "patient",
      "short" : "The anonymised patient(s) the data are about",
      "comment" : "At least one patient. The Bundle may hold more than one, for example a mother and her child. The subject parameter of $apply refers to the patient the request is about, which must be one of these.",
      "min" : 1,
      "max" : "*"
    },
    {
      "id" : "Bundle.entry:patient.resource",
      "path" : "Bundle.entry.resource",
      "min" : 1,
      "type" : [{
        "code" : "Patient",
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient"]
      }]
    }]
  }
}

```
