# PSS PSA Screening Outcomes - Prescription Search Support v1.1.0

## ValueSet: PSS PSA Screening Outcomes (Experimental) 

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
  "id" : "PSSPSAScreeningOutcomesVS",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/ValueSet/PSSPSAScreeningOutcomesVS",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.48.16"
  }],
  "version" : "1.1.0",
  "name" : "PSSPSAScreeningOutcomesVS",
  "title" : "PSS PSA Screening Outcomes",
  "status" : "draft",
  "experimental" : true,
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
  "description" : "Outcomes of the PSA screening recommendation.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes"
    }]
  }
}

```
