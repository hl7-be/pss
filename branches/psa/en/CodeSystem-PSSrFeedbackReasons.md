# PSSr Feedback Code Reasons - Prescription Search Support v1.1.0

## CodeSystem: PSSr Feedback Code Reasons 

This Code system is referenced in the definition of the following value sets:

* [PSS Feedback Code Reasons](ValueSet-PSSFeedbackReasonsVS.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "PSSrFeedbackReasons",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSrFeedbackReasons",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.16.9"
  }],
  "version" : "1.1.0",
  "name" : "PSSrFeedbackReasons",
  "title" : "PSSr Feedback Code Reasons",
  "status" : "active",
  "experimental" : false,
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
  "description" : "Feedback code reasons for PSS radiology",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 7,
  "concept" : [{
    "code" : "Pregnancy",
    "display" : "Contraindicated due to pregnancy"
  },
  {
    "code" : "ImplantIncompatibility",
    "display" : "Not suitable because of an implanted device"
  },
  {
    "code" : "ContrastAllergy",
    "display" : "Patient has allergy to contrast agents"
  },
  {
    "code" : "IncompleteRecommendation",
    "display" : "Recommendation lacked needed clinical details"
  },
  {
    "code" : "WaitingTimeTooLong",
    "display" : "Expected waiting time is too long"
  },
  {
    "code" : "Emergency",
    "display" : "Urgent situation requiring faster action"
  },
  {
    "code" : "OtherReason",
    "display" : "Other reason — which"
  }]
}

```
