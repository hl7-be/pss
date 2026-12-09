# Get Screening Recommendations - Prescription Search Support v1.1.0

## PlanDefinition: Get Screening Recommendations (Experimental) 

* Metadata: Title
  * ?: Get Screening Recommendations
* Metadata: Version
  * ?: 1.1.0
* Metadata: Identifier
  * ?: urn:oid:2.16.840.1.113883.2.51.22.2.34.5
* Metadata: Status
  * ?: Draft
* Metadata: Experimental
  * ?: true
* Metadata: Subject Type
  * ?: [http://hl7.org/fhir/resource-types](http://hl7.org/fhir/R4/codesystem-resource-types.html)#Patient
* Metadata: Jurisdiction
  * ?: Belgium
* Metadata: Steward (Publisher)
  * ?: eHealth Platform
* Metadata: Steward Contact
  * ?: eHealth Platform
* Metadata: Steward Contact
  * ?: Message Structure eHealth
* Metadata: Type
  * ?: [http://terminology.hl7.org/CodeSystem/plan-definition-type](http://terminology.hl7.org/7.5.0/CodeSystem-plan-definition-type.html)#workflow-definition
* Metadata: PlanDefinition Action
* Metadata: Title
  * ?: PSA screening (prostate cancer)
* Metadata: Description
  * ?: Advise whether to offer a prostate-specific antigen (PSA) test.
* Metadata: Code
  * ?: [http://hl7.org/fhir/uv/cpg/CodeSystem/cpg-common-process-cs](http://hl7.org/fhir/uv/cpg/STU2/CodeSystem-cpg-common-process-cs.html)#guideline-based-care
* Metadata: Definition
  * ?: [Get PSA Screening Recommendations](PlanDefinition-GetPSARecommendations.md)
* Metadata: Generated using version 0.5.6 of the sample-content-ig Liquid templates



## Resource Content

```json
{
  "resourceType" : "PlanDefinition",
  "id" : "GetScreeningRecommendations",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetScreeningRecommendations",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.34.5"
  }],
  "version" : "1.1.0",
  "name" : "GetScreeningRecommendations",
  "title" : "Get Screening Recommendations",
  "type" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/plan-definition-type",
      "code" : "workflow-definition"
    }]
  },
  "status" : "draft",
  "experimental" : true,
  "subjectCodeableConcept" : {
    "coding" : [{
      "system" : "http://hl7.org/fhir/resource-types",
      "code" : "Patient"
    }]
  },
  "date" : "2026-12-08T13:03:50+00:00",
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
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "action" : [{
    "title" : "PSA screening (prostate cancer)",
    "description" : "Advise whether to offer a prostate-specific antigen (PSA) test.",
    "code" : [{
      "coding" : [{
        "system" : "http://hl7.org/fhir/uv/cpg/CodeSystem/cpg-common-process-cs",
        "code" : "guideline-based-care"
      }]
    }],
    "definitionCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSARecommendations"
  }]
}

```
