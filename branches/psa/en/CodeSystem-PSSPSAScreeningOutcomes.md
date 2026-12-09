# PSS PSA Screening Outcomes - Prescription Search Support v1.1.0

## CodeSystem: PSS PSA Screening Outcomes (Experimental) 

This Code system is referenced in the definition of the following value sets:

* [PSS PSA Screening Outcomes](ValueSet-PSSPSAScreeningOutcomesVS.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "PSSPSAScreeningOutcomes",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.16.10"
  }],
  "version" : "1.1.0",
  "name" : "PSSPSAScreeningOutcomes",
  "title" : "PSS PSA Screening Outcomes",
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
  "description" : "Outcomes of the PSA screening recommendation (GetPSAScreeningRecommendation), as defined in the draft PSA routing decision table. The property outcomeType tells whether an outcome is advice to act (ACTION), advice not to act now (SUPPRESS) or a case where the recommendation does not apply (NOT_TRIGGERED). Draft labels, shown as authored; not clinical guidance.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 5,
  "property" : [{
    "code" : "outcomeType",
    "description" : "ACTION | SUPPRESS | NOT_TRIGGERED",
    "type" : "code"
  },
  {
    "code" : "decisionPath",
    "description" : "Nodes of the decision tree passed to reach the outcome",
    "type" : "string"
  }],
  "concept" : [{
    "code" : "NOT_TRIGGERED",
    "display" : "Start trigger not satisfied",
    "definition" : "The recommendation does not apply: the patient is not a man aged 45 to 69 without a prostate tumour. PSS returns no PSA advice.",
    "property" : [{
      "code" : "outcomeType",
      "valueCode" : "NOT_TRIGGERED"
    },
    {
      "code" : "decisionPath",
      "valueString" : "N1"
    }]
  },
  {
    "code" : "A_DEFER_MON",
    "display" : "PSA in the last 2 years: PSA-MON-001 applies",
    "definition" : "A PSA result from the last 2 years is on file: no new screening test; the monitoring rule PSA-MON-001 applies.",
    "property" : [{
      "code" : "outcomeType",
      "valueCode" : "SUPPRESS"
    },
    {
      "code" : "decisionPath",
      "valueString" : "N1 > N2"
    }]
  },
  {
    "code" : "A_OFFER_HR",
    "display" : "Increased risk: offer PSA (repeat every 2 years)",
    "definition" : "The patient has an elevated risk of prostate cancer: offer a PSA test, to be repeated every 2 years.",
    "property" : [{
      "code" : "outcomeType",
      "valueCode" : "ACTION"
    },
    {
      "code" : "decisionPath",
      "valueString" : "N1 > N2 > N3"
    }]
  },
  {
    "code" : "A_NOT_INDICATED",
    "display" : "Average risk, 45-54: not indicated",
    "definition" : "Average risk, aged 45 to 54: a PSA test is not indicated.",
    "property" : [{
      "code" : "outcomeType",
      "valueCode" : "SUPPRESS"
    },
    {
      "code" : "decisionPath",
      "valueString" : "N1 > N2 > N3 > N4"
    }]
  },
  {
    "code" : "A_OFFER_GEN",
    "display" : "Consider PSA after shared decision-making",
    "definition" : "Average risk, aged 55 to 69: consider a PSA test after shared decision-making with the patient.",
    "property" : [{
      "code" : "outcomeType",
      "valueCode" : "ACTION"
    },
    {
      "code" : "decisionPath",
      "valueString" : "N1 > N2 > N3 > N4"
    }]
  }]
}

```
