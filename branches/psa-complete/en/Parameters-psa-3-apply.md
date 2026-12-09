# PSA screening - S3 - $apply input parameters - Prescription Search Support v1.1.0

## Example Parameters: PSA screening - S3 - $apply input parameters



## Resource Content

```json
{
  "resourceType" : "Parameters",
  "id" : "psa-3-apply",
  "parameter" : [{
    "name" : "subject",
    "valueString" : "urn:uuid:22a271da-1b4a-5d92-8d8b-168cfda96881"
  },
  {
    "name" : "data",
    "resource" : {
      "resourceType" : "Bundle",
      "id" : "psa-3-request",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle"]
      },
      "type" : "collection",
      "timestamp" : "2026-12-01T09:00:00+01:00",
      "entry" : [{
        "fullUrl" : "urn:uuid:22a271da-1b4a-5d92-8d8b-168cfda96881",
        "resource" : {
          "resourceType" : "Patient",
          "id" : "psa-3-patient",
          "meta" : {
            "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient"]
          },
          "extension" : [{
            "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge",
            "valueAge" : {
              "value" : 45,
              "unit" : "years",
              "system" : "http://unitsofmeasure.org",
              "code" : "a"
            }
          }],
          "active" : true,
          "name" : [{
            "extension" : [{
              "url" : "http://hl7.org/fhir/StructureDefinition/data-absent-reason",
              "valueCode" : "masked"
            }]
          }],
          "gender" : "male",
          "deceasedBoolean" : false
        }
      },
      {
        "fullUrl" : "urn:uuid:52e25ccc-1a44-5c0a-8577-223250787ab9",
        "resource" : {
          "resourceType" : "Observation",
          "id" : "psa-3-risk-factors",
          "status" : "final",
          "category" : [{
            "coding" : [{
              "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
              "code" : "survey"
            }]
          }],
          "code" : {
            "coding" : [{
              "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
              "code" : "psa-risk-factors"
            }]
          },
          "subject" : {
            "reference" : "urn:uuid:22a271da-1b4a-5d92-8d8b-168cfda96881"
          },
          "effectiveDateTime" : "2026-12-01",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
              "code" : "no_pca_risk_factors"
            }]
          }
        }
      }]
    }
  }]
}

```
