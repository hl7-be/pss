# PSA screening - S4 - $apply input parameters - Prescription Search Support v1.1.0

## Example Parameters: PSA screening - S4 - $apply input parameters



## Resource Content

```json
{
  "resourceType" : "Parameters",
  "id" : "psa-4-apply",
  "parameter" : [{
    "name" : "subject",
    "valueString" : "urn:uuid:572baaa5-8840-5117-8c69-74a4c61db348"
  },
  {
    "name" : "data",
    "resource" : {
      "resourceType" : "Bundle",
      "id" : "psa-4-request",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle"]
      },
      "type" : "collection",
      "timestamp" : "2026-12-01T09:00:00+01:00",
      "entry" : [{
        "fullUrl" : "urn:uuid:572baaa5-8840-5117-8c69-74a4c61db348",
        "resource" : {
          "resourceType" : "Patient",
          "id" : "psa-4-patient",
          "meta" : {
            "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient"]
          },
          "extension" : [{
            "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge",
            "valueAge" : {
              "value" : 69,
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
        "fullUrl" : "urn:uuid:4fc90965-fc1c-50c8-918c-9f077f242503",
        "resource" : {
          "resourceType" : "Observation",
          "id" : "psa-4-psa-result",
          "status" : "final",
          "category" : [{
            "coding" : [{
              "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
              "code" : "laboratory"
            }]
          }],
          "code" : {
            "coding" : [{
              "system" : "http://loinc.org",
              "code" : "2857-1",
              "display" : "Prostate specific Ag [Mass/volume] in Serum or Plasma"
            }]
          },
          "subject" : {
            "reference" : "urn:uuid:572baaa5-8840-5117-8c69-74a4c61db348"
          },
          "effectiveDateTime" : "2025-06-10",
          "valueQuantity" : {
            "value" : 1.1,
            "unit" : "ng/mL",
            "system" : "http://unitsofmeasure.org",
            "code" : "ng/mL"
          }
        }
      },
      {
        "fullUrl" : "urn:uuid:eed62513-1c36-52ae-beb1-479f5114e1c6",
        "resource" : {
          "resourceType" : "Observation",
          "id" : "psa-4-risk-factors",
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
            "reference" : "urn:uuid:572baaa5-8840-5117-8c69-74a4c61db348"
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
