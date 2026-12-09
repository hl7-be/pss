# PSA screening - S8 - Expected response Bundle (NOT_TRIGGERED) - Prescription Search Support v1.1.0

## Example Bundle: PSA screening - S8 - Expected response Bundle (NOT_TRIGGERED)



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "psa-8-response",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle"]
  },
  "identifier" : {
    "value" : "psa-8-response"
  },
  "type" : "collection",
  "timestamp" : "2026-12-01T09:00:01+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:c2e601e3-eaac-5e73-a7fa-13a5b7907270",
    "resource" : {
      "resourceType" : "RequestGroup",
      "id" : "psa-8-response-group",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"RequestGroup_psa-8-response-group\"> </a><p class=\"res-header-id\"><b>Generated Narrative: RequestGroup psa-8-response-group</b></p><a name=\"psa-8-response-group\"> </a><a name=\"hcpsa-8-response-group\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSResponseRequestGroup.html\">PSS Response Request Group</a></p></div><p><b>identifier</b>: psa-8-pss-id</p><p><b>instantiatesCanonical</b>: <a href=\"PlanDefinition-GetRecommendations.html\">PlanDefinition[https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations|1.1.0]</a>, <a href=\"PlanDefinition-GetScreeningRecommendations.html\">Get Screening Recommendations</a>, <a href=\"PlanDefinition-GetPSARecommendations.html\">Get PSA Screening Recommendations</a></p><p><b>groupIdentifier</b>: psa-8-pss-id</p><p><b>status</b>: Active</p><p><b>intent</b>: Proposal</p><p><b>subject</b>: <a href=\"Bundle-psa-8-request.html#urn-uuid-eced7497-82bb-5fce-a5ec-78934dfdb917\"> Female, DoB Unknown</a></p><p><b>authoredOn</b>: 2026-12-01 09:00:01+0100</p></div>"
      },
      "identifier" : [{
        "value" : "psa-8-pss-id"
      }],
      "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations",
      "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetScreeningRecommendations",
      "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSARecommendations"],
      "groupIdentifier" : {
        "value" : "psa-8-pss-id"
      },
      "status" : "active",
      "intent" : "proposal",
      "subject" : {
        "reference" : "urn:uuid:eced7497-82bb-5fce-a5ec-78934dfdb917"
      },
      "authoredOn" : "2026-12-01T09:00:01+01:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:eced7497-82bb-5fce-a5ec-78934dfdb917",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "psa-8-patient",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_psa-8-patient\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient psa-8-patient</b></p><a name=\"psa-8-patient\"> </a><a name=\"hcpsa-8-patient\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSPatient.html\">PSS anonymised Patient</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\"> Female, DoB Unknown</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td>true</td><td style=\"background-color: #f3f5da\" title=\"Known status of Patient\">Deceased:</td><td colspan=\"3\">false</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"The approximate, relevant age of the patient at the time of the search.\"><a href=\"StructureDefinition-PSSRelevantAge.html\">PSS Relevant Patient Age</a></td><td colspan=\"3\">60 years<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codea = 'a')</span></td></tr></table></div>"
      },
      "extension" : [{
        "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge",
        "valueAge" : {
          "value" : 60,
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
      "gender" : "female",
      "deceasedBoolean" : false
    }
  }]
}

```
