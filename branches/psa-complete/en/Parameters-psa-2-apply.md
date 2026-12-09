# PSA screening - S2 - $apply input parameters - Prescription Search Support v1.1.0

## Example Parameters: PSA screening - S2 - $apply input parameters



## Resource Content

```json
{
  "resourceType" : "Parameters",
  "id" : "psa-2-apply",
  "parameter" : [{
    "name" : "subject",
    "valueString" : "urn:uuid:d263c8fb-8c81-5848-ba32-a2ec253863ba"
  },
  {
    "name" : "data",
    "resource" : {
      "resourceType" : "Bundle",
      "id" : "psa-2-request",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle"]
      },
      "type" : "collection",
      "timestamp" : "2026-12-01T09:00:00+01:00",
      "entry" : [{
        "fullUrl" : "urn:uuid:d263c8fb-8c81-5848-ba32-a2ec253863ba",
        "resource" : {
          "resourceType" : "Patient",
          "id" : "psa-2-patient",
          "meta" : {
            "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient"]
          },
          "extension" : [{
            "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge",
            "valueAge" : {
              "value" : 54,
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
        "fullUrl" : "urn:uuid:0cdbdf6e-8bae-5806-b98b-cc37725f30ec",
        "resource" : {
          "resourceType" : "Observation",
          "id" : "psa-2-psa-result",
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
            "reference" : "urn:uuid:d263c8fb-8c81-5848-ba32-a2ec253863ba"
          },
          "effectiveDateTime" : "2022-03-15",
          "valueQuantity" : {
            "value" : 1.1,
            "unit" : "ng/mL",
            "system" : "http://unitsofmeasure.org",
            "code" : "ng/mL"
          }
        }
      },
      {
        "fullUrl" : "urn:uuid:c7a71b68-71cd-53c3-b643-7a2a8a65302f",
        "resource" : {
          "resourceType" : "Observation",
          "id" : "psa-2-risk-factors",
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
            "reference" : "urn:uuid:d263c8fb-8c81-5848-ba32-a2ec253863ba"
          },
          "effectiveDateTime" : "2026-12-01",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
              "code" : "fdr_pca_dx_lt60"
            }]
          }
        }
      }]
    }
  }]
}

```
