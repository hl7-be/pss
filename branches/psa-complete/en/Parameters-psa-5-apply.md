# PSA screening - S5 - $apply input parameters - Prescription Search Support v1.1.0

## Example Parameters: PSA screening - S5 - $apply input parameters



## Resource Content

```json
{
  "resourceType" : "Parameters",
  "id" : "psa-5-apply",
  "parameter" : [{
    "name" : "subject",
    "valueString" : "urn:uuid:7a0f25f3-64f6-5289-a066-993a39505186"
  },
  {
    "name" : "data",
    "resource" : {
      "resourceType" : "Bundle",
      "id" : "psa-5-request",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle"]
      },
      "type" : "collection",
      "timestamp" : "2026-12-01T09:00:00+01:00",
      "entry" : [{
        "fullUrl" : "urn:uuid:7a0f25f3-64f6-5289-a066-993a39505186",
        "resource" : {
          "resourceType" : "Patient",
          "id" : "psa-5-patient",
          "meta" : {
            "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient"]
          },
          "extension" : [{
            "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge",
            "valueAge" : {
              "value" : 58,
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
        "fullUrl" : "urn:uuid:2bbdb8fd-4bf9-5456-b7af-bd65e02797f2",
        "resource" : {
          "resourceType" : "Observation",
          "id" : "psa-5-psa-result",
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
            "reference" : "urn:uuid:7a0f25f3-64f6-5289-a066-993a39505186"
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
        "fullUrl" : "urn:uuid:dafe5588-88e1-528f-b6b9-dff3af597c50",
        "resource" : {
          "resourceType" : "Observation",
          "id" : "psa-5-risk-factors",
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
            "reference" : "urn:uuid:7a0f25f3-64f6-5289-a066-993a39505186"
          },
          "effectiveDateTime" : "2026-12-01",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
              "code" : "brca2_carrier"
            }]
          }
        }
      }]
    }
  }]
}

```
