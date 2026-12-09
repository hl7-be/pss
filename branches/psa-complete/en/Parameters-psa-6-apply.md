# PSA screening - S6 - $apply input parameters - Prescription Search Support v1.1.0

## Example Parameters: PSA screening - S6 - $apply input parameters



## Resource Content

```json
{
  "resourceType" : "Parameters",
  "id" : "psa-6-apply",
  "parameter" : [{
    "name" : "subject",
    "valueString" : "urn:uuid:09debbca-6c49-5a57-933b-55f088b713c8"
  },
  {
    "name" : "data",
    "resource" : {
      "resourceType" : "Bundle",
      "id" : "psa-6-request",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle"]
      },
      "type" : "collection",
      "timestamp" : "2026-12-01T09:00:00+01:00",
      "entry" : [{
        "fullUrl" : "urn:uuid:09debbca-6c49-5a57-933b-55f088b713c8",
        "resource" : {
          "resourceType" : "Patient",
          "id" : "psa-6-patient",
          "meta" : {
            "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient"]
          },
          "extension" : [{
            "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge",
            "valueAge" : {
              "value" : 62,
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
        "fullUrl" : "urn:uuid:09b4e8a9-841b-5586-8774-a0eb0620991d",
        "resource" : {
          "resourceType" : "Condition",
          "id" : "psa-6-prostate-cancer",
          "clinicalStatus" : {
            "coding" : [{
              "system" : "http://terminology.hl7.org/CodeSystem/condition-clinical",
              "code" : "active"
            }]
          },
          "verificationStatus" : {
            "coding" : [{
              "system" : "http://terminology.hl7.org/CodeSystem/condition-ver-status",
              "code" : "confirmed"
            }]
          },
          "category" : [{
            "coding" : [{
              "system" : "http://terminology.hl7.org/CodeSystem/condition-category",
              "code" : "problem-list-item"
            }]
          }],
          "code" : {
            "coding" : [{
              "system" : "http://snomed.info/sct",
              "code" : "399068003",
              "display" : "Malignant tumor of prostate"
            }]
          },
          "subject" : {
            "reference" : "urn:uuid:09debbca-6c49-5a57-933b-55f088b713c8"
          },
          "onsetDateTime" : "2024-02-01"
        }
      },
      {
        "fullUrl" : "urn:uuid:eb84eab7-5f9c-52ec-8416-d23f864e4e74",
        "resource" : {
          "resourceType" : "Observation",
          "id" : "psa-6-risk-factors",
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
            "reference" : "urn:uuid:09debbca-6c49-5a57-933b-55f088b713c8"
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
