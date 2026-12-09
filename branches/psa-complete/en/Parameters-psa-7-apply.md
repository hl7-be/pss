# PSA screening - S7 - $apply input parameters - Prescription Search Support v1.1.0

## Example Parameters: PSA screening - S7 - $apply input parameters



## Resource Content

```json
{
  "resourceType" : "Parameters",
  "id" : "psa-7-apply",
  "parameter" : [{
    "name" : "subject",
    "valueString" : "urn:uuid:60574dff-1a4a-5f9f-839e-c74b87fb5af6"
  },
  {
    "name" : "data",
    "resource" : {
      "resourceType" : "Bundle",
      "id" : "psa-7-request",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle"]
      },
      "type" : "collection",
      "timestamp" : "2026-12-01T09:00:00+01:00",
      "entry" : [{
        "fullUrl" : "urn:uuid:60574dff-1a4a-5f9f-839e-c74b87fb5af6",
        "resource" : {
          "resourceType" : "Patient",
          "id" : "psa-7-patient",
          "meta" : {
            "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient"]
          },
          "extension" : [{
            "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge",
            "valueAge" : {
              "value" : 70,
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
        "fullUrl" : "urn:uuid:5a2b28f1-0144-5394-a158-54d679fdd348",
        "resource" : {
          "resourceType" : "Observation",
          "id" : "psa-7-risk-factors",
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
            "reference" : "urn:uuid:60574dff-1a4a-5f9f-839e-c74b87fb5af6"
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
