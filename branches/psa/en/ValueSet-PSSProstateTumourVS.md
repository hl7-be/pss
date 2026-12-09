# PSS Prostate Tumour Diagnoses - Prescription Search Support v1.1.0

## ValueSet: PSS Prostate Tumour Diagnoses (Experimental) 

 **References** 

This value set is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "PSSProstateTumourVS",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/ValueSet/PSSProstateTumourVS",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.48.18"
  }],
  "version" : "1.1.0",
  "name" : "PSSProstateTumourVS",
  "title" : "PSS Prostate Tumour Diagnoses",
  "status" : "draft",
  "experimental" : true,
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
  "description" : "Diagnoses of a prostate tumour. A patient with such a diagnosis is outside the PSA screening recommendation. Draft seed (VS_prostate_tumour), not verified.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "filter" : [{
        "property" : "concept",
        "op" : "is-a",
        "value" : "399068003"
      }]
    },
    {
      "system" : "http://hl7.org/fhir/sid/icpc-2",
      "concept" : [{
        "code" : "Y77",
        "display" : "Malignant neoplasm prostate"
      }]
    }]
  }
}

```
