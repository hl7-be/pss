# PSA screening - S7 - Expected response Bundle (NOT_TRIGGERED) - Prescription Search Support v1.1.0

## Example Bundle: PSA screening - S7 - Expected response Bundle (NOT_TRIGGERED)



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "psa-7-response",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle"]
  },
  "identifier" : {
    "value" : "psa-7-response"
  },
  "type" : "collection",
  "timestamp" : "2026-12-01T09:00:01+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:bb48b147-8526-5d1f-83a5-9f3889ba4ad6",
    "resource" : {
      "resourceType" : "RequestGroup",
      "id" : "psa-7-response-group",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"RequestGroup_psa-7-response-group\"> </a><p class=\"res-header-id\"><b>Generated Narrative: RequestGroup psa-7-response-group</b></p><a name=\"psa-7-response-group\"> </a><a name=\"hcpsa-7-response-group\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSResponseRequestGroup.html\">PSS Response Request Group</a></p></div><p><b>identifier</b>: psa-7-pss-id</p><p><b>instantiatesCanonical</b>: <a href=\"PlanDefinition-GetRecommendations.html\">PlanDefinition[https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations|1.1.0]</a>, <a href=\"PlanDefinition-GetScreeningRecommendations.html\">Get Screening Recommendations</a>, <a href=\"PlanDefinition-GetPSARecommendations.html\">Get PSA Screening Recommendations</a></p><p><b>groupIdentifier</b>: psa-7-pss-id</p><p><b>status</b>: Active</p><p><b>intent</b>: Proposal</p><p><b>subject</b>: <a href=\"Bundle-psa-7-request.html#urn-uuid-60574dff-1a4a-5f9f-839e-c74b87fb5af6\"> Male, DoB Unknown</a></p><p><b>authoredOn</b>: 2026-12-01 09:00:01+0100</p></div>"
      },
      "identifier" : [{
        "value" : "psa-7-pss-id"
      }],
      "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations",
      "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetScreeningRecommendations",
      "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSARecommendations"],
      "groupIdentifier" : {
        "value" : "psa-7-pss-id"
      },
      "status" : "active",
      "intent" : "proposal",
      "subject" : {
        "reference" : "urn:uuid:60574dff-1a4a-5f9f-839e-c74b87fb5af6"
      },
      "authoredOn" : "2026-12-01T09:00:01+01:00"
    }
  },
  {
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
  }]
}

```
