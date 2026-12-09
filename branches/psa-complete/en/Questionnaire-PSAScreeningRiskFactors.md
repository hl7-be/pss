# Prostate cancer risk factors (GP assessment) - Prescription Search Support v1.1.0

## Questionnaire: Prostate cancer risk factors (GP assessment) (Experimental) 

*  [Tree view](#tabs-tree) 
*  [Sample Rendering](#tabs-sample) 
*  [Form Logic](#tabs-logic) 

### Test this Questionnaire

### Responses for this Questionnaire

There are currently no QuestionnaireResponse instances for this Questionnaire defined in this IG.



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "PSAScreeningRiskFactors",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/Questionnaire/PSAScreeningRiskFactors",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.35.6"
  }],
  "version" : "1.1.0",
  "name" : "PSAScreeningRiskFactors",
  "title" : "Prostate cancer risk factors (GP assessment)",
  "status" : "draft",
  "experimental" : true,
  "subjectType" : ["Patient"],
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
  "description" : "The GP's assessment of prostate cancer risk factors, needed to decide on PSA screening. Each answer is extracted as an Observation with code psa-risk-factors (SDC observation-based extraction).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "item" : [{
    "extension" : [{
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-observationExtract",
      "valueBoolean" : true
    }],
    "linkId" : "psa-risk-factors",
    "code" : [{
      "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
      "code" : "psa-risk-factors"
    }],
    "text" : "Which prostate cancer risk factors does the patient have?",
    "type" : "choice",
    "required" : true,
    "repeats" : true,
    "answerOption" : [{
      "valueCoding" : {
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
        "code" : "brca2_carrier",
        "display" : "BRCA2 carrier"
      }
    },
    {
      "valueCoding" : {
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
        "code" : "fdr_pca_dx_lt60",
        "display" : "First-degree relative with prostate cancer diagnosed before 60"
      }
    },
    {
      "valueCoding" : {
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
        "code" : "other_pca_risk_factors",
        "display" : "Other prostate cancer risk factors"
      }
    },
    {
      "valueCoding" : {
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
        "code" : "no_pca_risk_factors",
        "display" : "No prostate cancer risk factors"
      }
    }]
  }]
}

```
