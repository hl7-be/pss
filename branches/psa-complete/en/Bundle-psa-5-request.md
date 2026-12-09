# PSA screening - S5 - Request Bundle - Prescription Search Support v1.1.0

## Example Bundle: PSA screening - S5 - Request Bundle



## Resource Content

```json
{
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
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_psa-5-patient\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient psa-5-patient</b></p><a name=\"psa-5-patient\"> </a><a name=\"hcpsa-5-patient\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSPatient.html\">PSS anonymised Patient</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\"> Male, DoB Unknown</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td>true</td><td style=\"background-color: #f3f5da\" title=\"Known status of Patient\">Deceased:</td><td colspan=\"3\">false</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"The approximate, relevant age of the patient at the time of the search.\"><a href=\"StructureDefinition-PSSRelevantAge.html\">PSS Relevant Patient Age</a></td><td colspan=\"3\">58 years<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codea = 'a')</span></td></tr></table></div>"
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
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_psa-5-psa-result\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation psa-5-psa-result</b></p><a name=\"psa-5-psa-result\"> </a><a name=\"hcpsa-5-psa-result\"> </a><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category laboratory}\">Laboratory</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 2857-1}\">Prostate specific Ag [Mass/volume] in Serum or Plasma</span></p><p><b>subject</b>: <a href=\"Bundle-psa-5-request.html#urn-uuid-7a0f25f3-64f6-5289-a066-993a39505186\"> Male, DoB Unknown</a></p><p><b>effective</b>: 2025-06-10</p><p><b>value</b>: 1.1 ng/mL<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codeng/mL = 'ng/mL')</span></p></div>"
      },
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
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_psa-5-risk-factors\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation psa-5-risk-factors</b></p><a name=\"psa-5-risk-factors\"> </a><a name=\"hcpsa-5-risk-factors\"> </a><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category survey}\">Survey</span></p><p><b>code</b>: <span title=\"Codes:{https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes psa-risk-factors}\">Prostate cancer risk factors (GP assessment)</span></p><p><b>subject</b>: <a href=\"Bundle-psa-5-request.html#urn-uuid-7a0f25f3-64f6-5289-a066-993a39505186\"> Male, DoB Unknown</a></p><p><b>effective</b>: 2026-12-01</p><p><b>value</b>: <span title=\"Codes:{https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes brca2_carrier}\">BRCA2 carrier</span></p></div>"
      },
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

```
