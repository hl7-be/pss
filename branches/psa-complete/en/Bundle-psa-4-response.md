# PSA screening - S4 - Expected response Bundle (A_DEFER_MON) - Prescription Search Support v1.1.0

## Example Bundle: PSA screening - S4 - Expected response Bundle (A_DEFER_MON)



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "psa-4-response",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle"]
  },
  "identifier" : {
    "value" : "psa-4-response"
  },
  "type" : "collection",
  "timestamp" : "2026-12-01T09:00:01+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:e31b7dde-f6cc-5d46-bc6c-7ca51cdb3c78",
    "resource" : {
      "resourceType" : "RequestGroup",
      "id" : "psa-4-response-group",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"RequestGroup_psa-4-response-group\"> </a><p class=\"res-header-id\"><b>Generated Narrative: RequestGroup psa-4-response-group</b></p><a name=\"psa-4-response-group\"> </a><a name=\"hcpsa-4-response-group\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSResponseRequestGroup.html\">PSS Response Request Group</a></p></div><p><b>identifier</b>: psa-4-pss-id</p><p><b>instantiatesCanonical</b>: <a href=\"PlanDefinition-GetRecommendations.html\">PlanDefinition[https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations|1.1.0]</a>, <a href=\"PlanDefinition-GetScreeningRecommendations.html\">Get Screening Recommendations</a>, <a href=\"PlanDefinition-GetPSARecommendations.html\">Get PSA Screening Recommendations</a></p><p><b>groupIdentifier</b>: psa-4-pss-id</p><p><b>status</b>: Active</p><p><b>intent</b>: Proposal</p><p><b>subject</b>: <a href=\"Bundle-psa-4-request.html#urn-uuid-572baaa5-8840-5117-8c69-74a4c61db348\"> Male, DoB Unknown</a></p><p><b>authoredOn</b>: 2026-12-01 09:00:01+0100</p><blockquote><p><b>action</b></p><p><b>title</b>: PSA screening</p><p><b>description</b>: PSA in the last 2 years: PSA-MON-001 applies</p><p><b>code</b>: <span title=\"Codes:{https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes A_DEFER_MON}\">PSA in the last 2 years: PSA-MON-001 applies</span></p><h3>Actions</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>TextEquivalent</b></td><td><b>Resource</b></td></tr><tr><td style=\"display: none\">*</td><td>PSA in the last 2 years: PSA-MON-001 applies</td><td><a href=\"Bundle-psa-4-response.html#urn-uuid-5a42584a-c152-5584-ae37-6a18387cfa38\">CommunicationRequest: status = active</a></td></tr></table></blockquote></div>"
      },
      "identifier" : [{
        "value" : "psa-4-pss-id"
      }],
      "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations",
      "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetScreeningRecommendations",
      "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSARecommendations"],
      "groupIdentifier" : {
        "value" : "psa-4-pss-id"
      },
      "status" : "active",
      "intent" : "proposal",
      "subject" : {
        "reference" : "urn:uuid:572baaa5-8840-5117-8c69-74a4c61db348"
      },
      "authoredOn" : "2026-12-01T09:00:01+01:00",
      "action" : [{
        "title" : "PSA screening",
        "description" : "PSA in the last 2 years: PSA-MON-001 applies",
        "code" : [{
          "coding" : [{
            "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes",
            "code" : "A_DEFER_MON",
            "display" : "PSA in the last 2 years: PSA-MON-001 applies"
          }]
        }],
        "action" : [{
          "textEquivalent" : "PSA in the last 2 years: PSA-MON-001 applies",
          "resource" : {
            "reference" : "urn:uuid:5a42584a-c152-5584-ae37-6a18387cfa38"
          }
        }]
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:572baaa5-8840-5117-8c69-74a4c61db348",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "psa-4-patient",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_psa-4-patient\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient psa-4-patient</b></p><a name=\"psa-4-patient\"> </a><a name=\"hcpsa-4-patient\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSPatient.html\">PSS anonymised Patient</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\"> Male, DoB Unknown</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td>true</td><td style=\"background-color: #f3f5da\" title=\"Known status of Patient\">Deceased:</td><td colspan=\"3\">false</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"The approximate, relevant age of the patient at the time of the search.\"><a href=\"StructureDefinition-PSSRelevantAge.html\">PSS Relevant Patient Age</a></td><td colspan=\"3\">69 years<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codea = 'a')</span></td></tr></table></div>"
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
    "fullUrl" : "urn:uuid:5a42584a-c152-5584-ae37-6a18387cfa38",
    "resource" : {
      "resourceType" : "CommunicationRequest",
      "id" : "psa-4-advice",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseCommunicationRequest"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"CommunicationRequest_psa-4-advice\"> </a><p class=\"res-header-id\"><b>Generated Narrative: CommunicationRequest psa-4-advice</b></p><a name=\"psa-4-advice\"> </a><a name=\"hcpsa-4-advice\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSResponseCommunicationRequest.html\">PSS Response Communication Request</a></p></div><p><b>status</b>: Active</p><p><b>subject</b>: <a href=\"Bundle-psa-4-request.html#urn-uuid-572baaa5-8840-5117-8c69-74a4c61db348\"> Male, DoB Unknown</a></p><h3>Payloads</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Content[x]</b></td></tr><tr><td style=\"display: none\">*</td><td>PSA in the last 2 years: PSA-MON-001 applies</td></tr></table></div>"
      },
      "status" : "active",
      "subject" : {
        "reference" : "urn:uuid:572baaa5-8840-5117-8c69-74a4c61db348"
      },
      "payload" : [{
        "contentString" : "PSA in the last 2 years: PSA-MON-001 applies"
      }]
    }
  }]
}

```
