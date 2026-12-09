# PSA in the last 2 years - Prescription Search Support v1.1.0

## ActivityDefinition: PSA in the last 2 years (Experimental) 

* Metadata: Title
  * ?: PSA in the last 2 years
* Metadata: Version
  * ?: 1.1.0
* Metadata: Identifier
  * ?: urn:oid:2.16.840.1.113883.2.51.22.2.11.1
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
  * ?: Message to the GP: a PSA result from the last 2 years is on file, so no new screening test; the monitoring rule PSA-MON-001 applies.
* Metadata: Resource Kind
  * ?: CommunicationRequest
* Metadata: Code
  * ?: A PSA result from the last 2 years is on file: no new screening test. The monitoring rule PSA-MON-001 applies.
* Metadata: Intent
  * ?: Proposal
* Metadata: Generated using version 0.5.6 of the sample-content-ig Liquid templates



## Resource Content

```json
{
  "resourceType" : "ActivityDefinition",
  "id" : "PSAMessageDeferMonitoring",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/ActivityDefinition/PSAMessageDeferMonitoring",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.11.1"
  }],
  "version" : "1.1.0",
  "name" : "PSAMessageDeferMonitoring",
  "title" : "PSA in the last 2 years",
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
  "description" : "Message to the GP: a PSA result from the last 2 years is on file, so no new screening test; the monitoring rule PSA-MON-001 applies.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "kind" : "CommunicationRequest",
  "code" : {
    "text" : "A PSA result from the last 2 years is on file: no new screening test. The monitoring rule PSA-MON-001 applies."
  },
  "intent" : "proposal"
}

```
