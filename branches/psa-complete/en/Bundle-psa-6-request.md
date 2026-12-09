# PSA screening - S6 - Request Bundle - Prescription Search Support v1.1.0

## Example Bundle: PSA screening - S6 - Request Bundle



## Resource Content

```json
{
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
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_psa-6-patient\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient psa-6-patient</b></p><a name=\"psa-6-patient\"> </a><a name=\"hcpsa-6-patient\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSPatient.html\">PSS anonymised Patient</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\"> Male, DoB Unknown</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td>true</td><td style=\"background-color: #f3f5da\" title=\"Known status of Patient\">Deceased:</td><td colspan=\"3\">false</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"The approximate, relevant age of the patient at the time of the search.\"><a href=\"StructureDefinition-PSSRelevantAge.html\">PSS Relevant Patient Age</a></td><td colspan=\"3\">62 years<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codea = 'a')</span></td></tr></table></div>"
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
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Condition_psa-6-prostate-cancer\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Condition psa-6-prostate-cancer</b></p><a name=\"psa-6-prostate-cancer\"> </a><a name=\"hcpsa-6-prostate-cancer\"> </a><p><b>clinicalStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-clinical active}\">Active</span></p><p><b>verificationStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-ver-status confirmed}\">Confirmed</span></p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-category problem-list-item}\">Problem List Item</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 399068003}\">Malignant tumor of prostate</span></p><p><b>subject</b>: <a href=\"Bundle-psa-6-request.html#urn-uuid-09debbca-6c49-5a57-933b-55f088b713c8\"> Male, DoB Unknown</a></p><p><b>onset</b>: 2024-02-01</p></div>"
      },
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
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_psa-6-risk-factors\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation psa-6-risk-factors</b></p><a name=\"psa-6-risk-factors\"> </a><a name=\"hcpsa-6-risk-factors\"> </a><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category survey}\">Survey</span></p><p><b>code</b>: <span title=\"Codes:{https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes psa-risk-factors}\">Prostate cancer risk factors (GP assessment)</span></p><p><b>subject</b>: <a href=\"Bundle-psa-6-request.html#urn-uuid-09debbca-6c49-5a57-933b-55f088b713c8\"> Male, DoB Unknown</a></p><p><b>effective</b>: 2026-12-01</p><p><b>value</b>: <span title=\"Codes:{https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes no_pca_risk_factors}\">No prostate cancer risk factors</span></p></div>"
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

```
