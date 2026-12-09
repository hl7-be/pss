# PSS Exception Codes - Prescription Search Support v1.1.0

## CodeSystem: PSS Exception Codes 

This Code system is referenced in the definition of the following value sets:

* [PSS Exception ValueSet](ValueSet-pss-exception-valueset.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "pss-exception-codes",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/pss-exception-codes",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.16.6"
  }],
  "version" : "1.1.0",
  "name" : "PSSExceptionCodes",
  "title" : "PSS Exception Codes",
  "status" : "active",
  "experimental" : false,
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
  "description" : "Exception codes for Patient Summary (PSS) processing.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 2,
  "concept" : [{
    "code" : "guidance-unavailable",
    "display" : "Guidance unavailable"
  },
  {
    "code" : "no-consent-found",
    "display" : "User Consent not found"
  }]
}

```
