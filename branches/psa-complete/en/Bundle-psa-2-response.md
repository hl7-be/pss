# PSA screening - S2 - Expected response Bundle (A_OFFER_HR) - Prescription Search Support v1.1.0

## Example Bundle: PSA screening - S2 - Expected response Bundle (A_OFFER_HR)



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "psa-2-response",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle"]
  },
  "identifier" : {
    "value" : "psa-2-response"
  },
  "type" : "collection",
  "timestamp" : "2026-12-01T09:00:01+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:2312c565-6b9f-5455-8735-6949a9be4439",
    "resource" : {
      "resourceType" : "RequestGroup",
      "id" : "psa-2-response-group",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"RequestGroup_psa-2-response-group\"> </a><p class=\"res-header-id\"><b>Generated Narrative: RequestGroup psa-2-response-group</b></p><a name=\"psa-2-response-group\"> </a><a name=\"hcpsa-2-response-group\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSResponseRequestGroup.html\">PSS Response Request Group</a></p></div><p><b>identifier</b>: psa-2-pss-id</p><p><b>instantiatesCanonical</b>: <a href=\"PlanDefinition-GetRecommendations.html\">PlanDefinition[https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations|1.1.0]</a>, <a href=\"PlanDefinition-GetScreeningRecommendations.html\">Get Screening Recommendations</a>, <a href=\"PlanDefinition-GetPSARecommendations.html\">Get PSA Screening Recommendations</a></p><p><b>groupIdentifier</b>: psa-2-pss-id</p><p><b>status</b>: Active</p><p><b>intent</b>: Proposal</p><p><b>subject</b>: <a href=\"Bundle-psa-2-request.html#urn-uuid-d263c8fb-8c81-5848-ba32-a2ec253863ba\"> Male, DoB Unknown</a></p><p><b>authoredOn</b>: 2026-12-01 09:00:01+0100</p><blockquote><p><b>action</b></p><p><b>title</b>: PSA screening</p><p><b>description</b>: Increased risk: offer PSA (repeat every 2 years)</p><p><b>code</b>: <span title=\"Codes:{https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes A_OFFER_HR}\">Increased risk: offer PSA (repeat every 2 years)</span></p><h3>Actions</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>TextEquivalent</b></td><td><b>Resource</b></td></tr><tr><td style=\"display: none\">*</td><td>Offer a PSA test, to be repeated every 2 years</td><td><a href=\"Bundle-psa-2-response.html#urn-uuid-710aa180-17af-56b6-974f-d4dc7fa74b79\">ServiceRequest Prostate specific Ag [Mass/volume] in Serum or Plasma</a></td></tr></table></blockquote></div>"
      },
      "identifier" : [{
        "value" : "psa-2-pss-id"
      }],
      "instantiatesCanonical" : ["https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations",
      "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetScreeningRecommendations",
      "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSARecommendations"],
      "groupIdentifier" : {
        "value" : "psa-2-pss-id"
      },
      "status" : "active",
      "intent" : "proposal",
      "subject" : {
        "reference" : "urn:uuid:d263c8fb-8c81-5848-ba32-a2ec253863ba"
      },
      "authoredOn" : "2026-12-01T09:00:01+01:00",
      "action" : [{
        "title" : "PSA screening",
        "description" : "Increased risk: offer PSA (repeat every 2 years)",
        "code" : [{
          "coding" : [{
            "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes",
            "code" : "A_OFFER_HR",
            "display" : "Increased risk: offer PSA (repeat every 2 years)"
          }]
        }],
        "action" : [{
          "textEquivalent" : "Offer a PSA test, to be repeated every 2 years",
          "resource" : {
            "reference" : "urn:uuid:710aa180-17af-56b6-974f-d4dc7fa74b79"
          }
        }]
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:d263c8fb-8c81-5848-ba32-a2ec253863ba",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "psa-2-patient",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_psa-2-patient\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient psa-2-patient</b></p><a name=\"psa-2-patient\"> </a><a name=\"hcpsa-2-patient\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSPatient.html\">PSS anonymised Patient</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\"> Male, DoB Unknown</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td>true</td><td style=\"background-color: #f3f5da\" title=\"Known status of Patient\">Deceased:</td><td colspan=\"3\">false</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"The approximate, relevant age of the patient at the time of the search.\"><a href=\"StructureDefinition-PSSRelevantAge.html\">PSS Relevant Patient Age</a></td><td colspan=\"3\">54 years<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codea = 'a')</span></td></tr></table></div>"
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
    "fullUrl" : "urn:uuid:710aa180-17af-56b6-974f-d4dc7fa74b79",
    "resource" : {
      "resourceType" : "ServiceRequest",
      "id" : "psa-2-psa-test",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseServiceRequest"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"ServiceRequest_psa-2-psa-test\"> </a><p class=\"res-header-id\"><b>Generated Narrative: ServiceRequest psa-2-psa-test</b></p><a name=\"psa-2-psa-test\"> </a><a name=\"hcpsa-2-psa-test\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSResponseServiceRequest.html\">PSS Response Service Request</a></p></div><p><b>instantiatesCanonical</b>: <a href=\"PlanDefinition-GetPSARecommendations.html\">Get PSA Screening Recommendations</a></p><p><b>status</b>: Active</p><p><b>intent</b>: Option</p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 2857-1}\">Prostate specific Ag [Mass/volume] in Serum or Plasma</span></p><p><b>subject</b>: <a href=\"Bundle-psa-2-request.html#urn-uuid-d263c8fb-8c81-5848-ba32-a2ec253863ba\"> Male, DoB Unknown</a></p><p><b>occurrence</b>: Once per 2 years</p></div>"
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
        "reference" : "urn:uuid:d263c8fb-8c81-5848-ba32-a2ec253863ba"
      },
      "occurrenceTiming" : {
        "repeat" : {
          "frequency" : 1,
          "period" : 2,
          "periodUnit" : "a"
        }
      }
    }
  }]
}

```
