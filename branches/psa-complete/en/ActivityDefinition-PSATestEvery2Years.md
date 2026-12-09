# PSA test, every 2 years - Prescription Search Support v1.1.0

## ActivityDefinition: PSA test, every 2 years (Experimental) 

* Metadata: Title
  * ?: PSA test, every 2 years
* Metadata: Version
  * ?: 1.1.0
* Metadata: Identifier
  * ?: urn:oid:2.16.840.1.113883.2.51.22.2.11.5
* Metadata: Status
  * ?: Draft
* Metadata: Experimental
  * ?: true
* Metadata: Jurisdiction
  * ?: Belgium
* Metadata: Steward (Publisher)
  * ?: eHealth Platform
* Metadata: Steward Contact
  * ?: eHealth Platform
* Metadata: Steward Contact
  * ?: Message Structure eHealth
* Metadata: Description
  * ?: Proposal of a PSA test, to be repeated every 2 years.
* Metadata: Resource Kind
  * ?: ServiceRequest
* Metadata: Code
  * ?: Prostate specific Ag [Mass/volume] in Serum or Plasma
* Metadata: Intent
  * ?: Proposal
* Metadata: Timing
  * ?: Once per 2 years
* Metadata: Generated using version 0.5.6 of the sample-content-ig Liquid templates



## Resource Content

```json
{
  "resourceType" : "ActivityDefinition",
  "id" : "PSATestEvery2Years",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/ActivityDefinition/PSATestEvery2Years",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.11.5"
  }],
  "version" : "1.1.0",
  "name" : "PSATestEvery2Years",
  "title" : "PSA test, every 2 years",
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
  "description" : "Proposal of a PSA test, to be repeated every 2 years.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "kind" : "ServiceRequest",
  "code" : {
    "coding" : [{
      "system" : "http://loinc.org",
      "code" : "2857-1",
      "display" : "Prostate specific Ag [Mass/volume] in Serum or Plasma"
    }]
  },
  "intent" : "proposal",
  "timingTiming" : {
    "repeat" : {
      "frequency" : 1,
      "period" : 2,
      "periodUnit" : "a"
    }
  }
}

```
