# PSA testing: shared decision-making - Prescription Search Support v1.1.0

## ActivityDefinition: PSA testing: shared decision-making (Experimental) 

* Metadata: Title
  * ?: PSA testing: shared decision-making
* Metadata: Version
  * ?: 1.1.0
* Metadata: Identifier
  * ?: urn:oid:2.16.840.1.113883.2.51.22.2.11.3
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
  * ?: Message to the GP: discuss the benefits and harms of PSA testing with the patient before offering a test.
* Metadata: Resource Kind
  * ?: CommunicationRequest
* Metadata: Code
  * ?: Discuss the benefits and harms of PSA testing with the patient (shared decision-making) before offering a test.
* Metadata: Intent
  * ?: Proposal
* Metadata: Generated using version 0.5.6 of the sample-content-ig Liquid templates



## Resource Content

```json
{
  "resourceType" : "ActivityDefinition",
  "id" : "PSASharedDecisionMaking",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/ActivityDefinition/PSASharedDecisionMaking",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.11.3"
  }],
  "version" : "1.1.0",
  "name" : "PSASharedDecisionMaking",
  "title" : "PSA testing: shared decision-making",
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
  "description" : "Message to the GP: discuss the benefits and harms of PSA testing with the patient before offering a test.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "kind" : "CommunicationRequest",
  "code" : {
    "text" : "Discuss the benefits and harms of PSA testing with the patient (shared decision-making) before offering a test."
  },
  "intent" : "proposal"
}

```
