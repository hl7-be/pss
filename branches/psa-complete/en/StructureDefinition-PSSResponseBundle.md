# PSS Response Bundle - Prescription Search Support v1.1.0

## Resource Profile: PSS Response Bundle 

**Usages:**

* Examples for this Profile: [Bundle/any-service-no-consent-response-response](Bundle-any-service-no-consent-response-response.md), [Bundle/getdatatocollect-a-response](Bundle-getdatatocollect-a-response.md), [Bundle/getrecommendations-a-response](Bundle-getrecommendations-a-response.md), [Bundle/getrecommendations-r-response](Bundle-getrecommendations-r-response.md)... Show 10 more, [Bundle/no-response-response](Bundle-no-response-response.md), [Bundle/psa-1-response](Bundle-psa-1-response.md), [Bundle/psa-2-response](Bundle-psa-2-response.md), [Bundle/psa-3-response](Bundle-psa-3-response.md), [Bundle/psa-4-response](Bundle-psa-4-response.md), [Bundle/psa-5-response](Bundle-psa-5-response.md), [Bundle/psa-6-response](Bundle-psa-6-response.md), [Bundle/psa-7-response](Bundle-psa-7-response.md), [Bundle/psa-8-response](Bundle-psa-8-response.md) and [Bundle/radiology-getdiagnoses-response](Bundle-radiology-getdiagnoses-response.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.fhir.be.pss|current/StructureDefinition/StructureDefinition-PSSResponseBundle.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-PSSResponseBundle.csv), [Excel](../StructureDefinition-PSSResponseBundle.xlsx), [Schematron](../StructureDefinition-PSSResponseBundle.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "PSSResponseBundle",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.42.11"
  }],
  "version" : "1.1.0",
  "name" : "PSSResponseBundle",
  "title" : "PSS Response Bundle",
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
  "description" : "The PSS Response Bundle is used to return data from the PSS system.",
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
      "id" : "Bundle.identifier",
      "path" : "Bundle.identifier",
      "min" : 1
    },
    {
      "id" : "Bundle.timestamp",
      "path" : "Bundle.timestamp",
      "min" : 1
    }]
  }
}

```
