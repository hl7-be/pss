# PSS Screening Codes - Prescription Search Support v1.1.0

## CodeSystem: PSS Screening Codes (Experimental) 

This Code system is referenced in the definition of the following value sets:

* [PSS PSA Risk Factors](ValueSet-PSSPSARiskFactorsVS.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "PSSScreeningCodes",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.16.11"
  }],
  "version" : "1.1.0",
  "name" : "PSSScreeningCodes",
  "title" : "PSS Screening Codes",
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
  "description" : "Codes for screening data that the EHR sends to PSS and that have no code in a standard terminology yet: the GP's assessment of risk factors. Draft seed codes, not verified.",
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
  "concept" : [{
    "code" : "psa-risk-factors",
    "display" : "Prostate cancer risk factors (GP assessment)",
    "definition" : "Observation code: the risk factors for prostate cancer the GP has recorded for the patient. The value is one of the risk factor codes, or no_pca_risk_factors."
  },
  {
    "code" : "brca2_carrier",
    "display" : "BRCA2 carrier",
    "definition" : "The patient carries a BRCA2 mutation."
  },
  {
    "code" : "fdr_pca_dx_lt60",
    "display" : "First-degree relative with prostate cancer diagnosed before 60",
    "definition" : "A first-degree relative was diagnosed with prostate cancer before the age of 60."
  },
  {
    "code" : "other_pca_risk_factors",
    "display" : "Other prostate cancer risk factors",
    "definition" : "Other risk factors for prostate cancer, as judged by the GP."
  },
  {
    "code" : "no_pca_risk_factors",
    "display" : "No prostate cancer risk factors",
    "definition" : "The GP has assessed the risk factors and recorded none of the above."
  }]
}

```
