# PSA screening - S7 - Request Bundle - Prescription Search Support v1.1.0

## Example Bundle: PSA screening - S7 - Request Bundle



## Resource Content

```json
{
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
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_psa-7-patient\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient psa-7-patient</b></p><a name=\"psa-7-patient\"> </a><a name=\"hcpsa-7-patient\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSPatient.html\">PSS anonymised Patient</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\"> Male, DoB Unknown</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td>true</td><td style=\"background-color: #f3f5da\" title=\"Known status of Patient\">Deceased:</td><td colspan=\"3\">false</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"The approximate, relevant age of the patient at the time of the search.\"><a href=\"StructureDefinition-PSSRelevantAge.html\">PSS Relevant Patient Age</a></td><td colspan=\"3\">70 years<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codea = 'a')</span></td></tr></table></div>"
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
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_psa-7-risk-factors\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation psa-7-risk-factors</b></p><a name=\"psa-7-risk-factors\"> </a><a name=\"hcpsa-7-risk-factors\"> </a><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category survey}\">Survey</span></p><p><b>code</b>: <span title=\"Codes:{https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes psa-risk-factors}\">Prostate cancer risk factors (GP assessment)</span></p><p><b>subject</b>: <a href=\"Bundle-psa-7-request.html#urn-uuid-60574dff-1a4a-5f9f-839e-c74b87fb5af6\"> Male, DoB Unknown</a></p><p><b>effective</b>: 2026-12-01</p><p><b>value</b>: <span title=\"Codes:{https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes no_pca_risk_factors}\">No prostate cancer risk factors</span></p></div>"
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

```
