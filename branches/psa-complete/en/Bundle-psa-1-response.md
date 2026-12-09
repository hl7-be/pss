# PSA screening - S1 - Expected response Bundle (A_OFFER_GEN) - Prescription Search Support v1.1.0

## Example Bundle: PSA screening - S1 - Expected response Bundle (A_OFFER_GEN)



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "psa-1-response",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle"]
  },
  "identifier" : {
    "value" : "psa-1-response"
  },
  "type" : "collection",
  "timestamp" : "2026-12-01T09:00:01+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:d5550e6e-b5c3-5d5b-904d-9ed14add8f9d",
    "resource" : {
      "resourceType" : "RequestGroup",
      "id" : "psa-1-response-group",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"RequestGroup_psa-1-response-group\"> </a><p class=\"res-header-id\"><b>Generated Narrative: RequestGroup psa-1-response-group</b></p><a name=\"psa-1-response-group\"> </a><a name=\"hcpsa-1-response-group\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSResponseRequestGroup.html\">PSS Response Request Group</a></p></div><p><b>identifier</b>: psa-1-pss-id</p><p><b>instantiatesCanonical</b>: <a href=\"PlanDefinition-GetRecommendations.html\">PlanDefinition[https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations|1.1.0]</a>, <a href=\"PlanDefinition-GetScreeningRecommendations.html\">Get Screening Recommendations</a>, <a href=\"PlanDefinition-GetPSARecommendations.html\">Get PSA Screening Recommendations</a></p><p><b>groupIdentifier</b>: psa-1-pss-id</p><p><b>status</b>: Active</p><p><b>intent</b>: Proposal</p><p><b>subject</b>: <a href=\"Bundle-psa-1-request.html#urn-uuid-75dea8ef-d167-53f0-860b-fa5e17f7f2e2\"> Male, DoB Unknown</a></p><p><b>authoredOn</b>: 2026-12-01 09:00:01+0100</p><blockquote><p><b>action</b></p><p><b>title</b>: PSA screening</p><p><b>description</b>: Consider PSA after shared decision-making</p><p><b>code</b>: <span title=\"Codes:{https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes A_OFFER_GEN}\">Consider PSA after shared decision-making</span></p><blockquote><p><b>action</b></p><blockquote><p><b>id</b></p>psa-1-sdm-action</blockquote><p><b>textEquivalent</b>: Discuss the benefits and harms of PSA screening with the patient</p><p><b>resource</b>: <a href=\"Bundle-psa-1-response.html#urn-uuid-5ea3e2e1-fef8-5c08-8257-78673db28594\">CommunicationRequest: status = active</a></p></blockquote><blockquote><p><b>action</b></p><p><b>textEquivalent</b>: PSA test, if the patient chooses to be screened</p><h3>RelatedActions</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>ActionId</b></td><td><b>Relationship</b></td></tr><tr><td style=\"display: none\">*</td><td>psa-1-sdm-action</td><td>After End</td></tr></table><p><b>resource</b>: <a href=\"Bundle-psa-1-response.html#urn-uuid-0939cd05-4f3e-5595-907f-17c6a596f0f7\">ServiceRequest Prostate specific Ag [Mass/volume] in Serum or Plasma</a></p></blockquote></blockquote></div>"
      },
      "identifier" : [{
        "value" : "psa-1-pss-id"
      }],
      "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations",
      "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetScreeningRecommendations",
      "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSARecommendations"],
      "groupIdentifier" : {
        "value" : "psa-1-pss-id"
      },
      "status" : "active",
      "intent" : "proposal",
      "subject" : {
        "reference" : "urn:uuid:75dea8ef-d167-53f0-860b-fa5e17f7f2e2"
      },
      "authoredOn" : "2026-12-01T09:00:01+01:00",
      "action" : [{
        "title" : "PSA screening",
        "description" : "Consider PSA after shared decision-making",
        "code" : [{
          "coding" : [{
            "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes",
            "code" : "A_OFFER_GEN",
            "display" : "Consider PSA after shared decision-making"
          }]
        }],
        "action" : [{
          "id" : "psa-1-sdm-action",
          "textEquivalent" : "Discuss the benefits and harms of PSA screening with the patient",
          "resource" : {
            "reference" : "urn:uuid:5ea3e2e1-fef8-5c08-8257-78673db28594"
          }
        },
        {
          "textEquivalent" : "PSA test, if the patient chooses to be screened",
          "relatedAction" : [{
            "actionId" : "psa-1-sdm-action",
            "relationship" : "after-end"
          }],
          "resource" : {
            "reference" : "urn:uuid:0939cd05-4f3e-5595-907f-17c6a596f0f7"
          }
        }]
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:75dea8ef-d167-53f0-860b-fa5e17f7f2e2",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "psa-1-patient",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_psa-1-patient\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient psa-1-patient</b></p><a name=\"psa-1-patient\"> </a><a name=\"hcpsa-1-patient\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSPatient.html\">PSS anonymised Patient</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\"> Male, DoB Unknown</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td>true</td><td style=\"background-color: #f3f5da\" title=\"Known status of Patient\">Deceased:</td><td colspan=\"3\">false</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"The approximate, relevant age of the patient at the time of the search.\"><a href=\"StructureDefinition-PSSRelevantAge.html\">PSS Relevant Patient Age</a></td><td colspan=\"3\">55 years<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codea = 'a')</span></td></tr></table></div>"
      },
      "extension" : [{
        "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge",
        "valueAge" : {
          "value" : 55,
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
    "fullUrl" : "urn:uuid:5ea3e2e1-fef8-5c08-8257-78673db28594",
    "resource" : {
      "resourceType" : "CommunicationRequest",
      "id" : "psa-1-sdm",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseCommunicationRequest"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"CommunicationRequest_psa-1-sdm\"> </a><p class=\"res-header-id\"><b>Generated Narrative: CommunicationRequest psa-1-sdm</b></p><a name=\"psa-1-sdm\"> </a><a name=\"hcpsa-1-sdm\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSResponseCommunicationRequest.html\">PSS Response Communication Request</a></p></div><p><b>status</b>: Active</p><p><b>subject</b>: <a href=\"Bundle-psa-1-request.html#urn-uuid-75dea8ef-d167-53f0-860b-fa5e17f7f2e2\"> Male, DoB Unknown</a></p><h3>Payloads</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Content[x]</b></td></tr><tr><td style=\"display: none\">*</td><td>Average risk, aged 55 to 69: discuss the benefits and harms of PSA screening with the patient. Consider a PSA test if the patient chooses to be screened.</td></tr></table></div>"
      },
      "status" : "active",
      "subject" : {
        "reference" : "urn:uuid:75dea8ef-d167-53f0-860b-fa5e17f7f2e2"
      },
      "payload" : [{
        "contentString" : "Average risk, aged 55 to 69: discuss the benefits and harms of PSA screening with the patient. Consider a PSA test if the patient chooses to be screened."
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:0939cd05-4f3e-5595-907f-17c6a596f0f7",
    "resource" : {
      "resourceType" : "ServiceRequest",
      "id" : "psa-1-psa-test",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseServiceRequest"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"ServiceRequest_psa-1-psa-test\"> </a><p class=\"res-header-id\"><b>Generated Narrative: ServiceRequest psa-1-psa-test</b></p><a name=\"psa-1-psa-test\"> </a><a name=\"hcpsa-1-psa-test\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSResponseServiceRequest.html\">PSS Response Service Request</a></p></div><p><b>instantiatesCanonical</b>: <a href=\"PlanDefinition-GetPSARecommendations.html\">Get PSA Screening Recommendations</a></p><p><b>status</b>: Active</p><p><b>intent</b>: Option</p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 2857-1}\">Prostate specific Ag [Mass/volume] in Serum or Plasma</span></p><p><b>subject</b>: <a href=\"Bundle-psa-1-request.html#urn-uuid-75dea8ef-d167-53f0-860b-fa5e17f7f2e2\"> Male, DoB Unknown</a></p></div>"
      },
      "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSARecommendations"],
      "status" : "active",
      "intent" : "option",
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "2857-1",
          "display" : "Prostate specific Ag [Mass/volume] in Serum or Plasma"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:75dea8ef-d167-53f0-860b-fa5e17f7f2e2"
      }
    }
  }]
}

```
