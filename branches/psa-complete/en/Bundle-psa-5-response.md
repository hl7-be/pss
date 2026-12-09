# PSA screening - S5 - Expected response Bundle (A_DEFER_MON) - Prescription Search Support v1.1.0

## Example Bundle: PSA screening - S5 - Expected response Bundle (A_DEFER_MON)



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "psa-5-response",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle"]
  },
  "identifier" : {
    "value" : "psa-5-response"
  },
  "type" : "collection",
  "timestamp" : "2026-12-01T09:00:01+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:128f2ab1-818d-5628-bf36-acdc4ad217fa",
    "resource" : {
      "resourceType" : "RequestGroup",
      "id" : "psa-5-response-group",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"RequestGroup_psa-5-response-group\"> </a><p class=\"res-header-id\"><b>Generated Narrative: RequestGroup psa-5-response-group</b></p><a name=\"psa-5-response-group\"> </a><a name=\"hcpsa-5-response-group\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSResponseRequestGroup.html\">PSS Response Request Group</a></p></div><p><b>identifier</b>: psa-5-pss-id</p><p><b>instantiatesCanonical</b>: <a href=\"PlanDefinition-GetRecommendations.html\">PlanDefinition[https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations|1.1.0]</a>, <a href=\"PlanDefinition-GetScreeningRecommendations.html\">Get Screening Recommendations</a>, <a href=\"PlanDefinition-GetPSARecommendations.html\">Get PSA Screening Recommendations</a></p><p><b>groupIdentifier</b>: psa-5-pss-id</p><p><b>status</b>: Active</p><p><b>intent</b>: Proposal</p><p><b>subject</b>: <a href=\"Bundle-psa-5-request.html#urn-uuid-7a0f25f3-64f6-5289-a066-993a39505186\"> Male, DoB Unknown</a></p><p><b>authoredOn</b>: 2026-12-01 09:00:01+0100</p><blockquote><p><b>action</b></p><p><b>title</b>: PSA screening</p><p><b>description</b>: PSA in the last 2 years: PSA-MON-001 applies</p><p><b>code</b>: <span title=\"Codes:{https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes A_DEFER_MON}\">PSA in the last 2 years: PSA-MON-001 applies</span></p><h3>Actions</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>TextEquivalent</b></td><td><b>Resource</b></td></tr><tr><td style=\"display: none\">*</td><td>PSA in the last 2 years: PSA-MON-001 applies</td><td><a href=\"Bundle-psa-5-response.html#urn-uuid-289319d4-d119-55b9-ad17-af6940e53de5\">CommunicationRequest: status = active</a></td></tr></table></blockquote></div>"
      },
      "identifier" : [{
        "value" : "psa-5-pss-id"
      }],
      "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations",
      "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetScreeningRecommendations",
      "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSARecommendations"],
      "groupIdentifier" : {
        "value" : "psa-5-pss-id"
      },
      "status" : "active",
      "intent" : "proposal",
      "subject" : {
        "reference" : "urn:uuid:7a0f25f3-64f6-5289-a066-993a39505186"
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
            "reference" : "urn:uuid:289319d4-d119-55b9-ad17-af6940e53de5"
          }
        }]
      }]
    }
  },
  {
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
    "fullUrl" : "urn:uuid:289319d4-d119-55b9-ad17-af6940e53de5",
    "resource" : {
      "resourceType" : "CommunicationRequest",
      "id" : "psa-5-advice",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseCommunicationRequest"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"CommunicationRequest_psa-5-advice\"> </a><p class=\"res-header-id\"><b>Generated Narrative: CommunicationRequest psa-5-advice</b></p><a name=\"psa-5-advice\"> </a><a name=\"hcpsa-5-advice\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSResponseCommunicationRequest.html\">PSS Response Communication Request</a></p></div><p><b>status</b>: Active</p><p><b>subject</b>: <a href=\"Bundle-psa-5-request.html#urn-uuid-7a0f25f3-64f6-5289-a066-993a39505186\"> Male, DoB Unknown</a></p><h3>Payloads</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Content[x]</b></td></tr><tr><td style=\"display: none\">*</td><td>PSA in the last 2 years: PSA-MON-001 applies</td></tr></table></div>"
      },
      "status" : "active",
      "subject" : {
        "reference" : "urn:uuid:7a0f25f3-64f6-5289-a066-993a39505186"
      },
      "payload" : [{
        "contentString" : "PSA in the last 2 years: PSA-MON-001 applies"
      }]
    }
  }]
}

```
