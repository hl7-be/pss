# Feedback - alternative - Prescription Search Support v1.1.0

## Example Bundle: Feedback - alternative



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "alternative-request-bundle",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSFeedbackBundle"]
  },
  "identifier" : {
    "value" : "response1"
  },
  "type" : "collection",
  "timestamp" : "2025-05-20T00:00:00Z",
  "entry" : [{
    "fullUrl" : "urn:uuid:8f3c5b2a-4c3e-4f7d-9a2d-1b6e8c0f2a11",
    "resource" : {
      "resourceType" : "MedicationRequest",
      "id" : "alternative-request",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSMedicationRequest"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"MedicationRequest_alternative-request\"> </a><p class=\"res-header-id\"><b>Generated Narrative: MedicationRequest alternative-request</b></p><a name=\"alternative-request\"> </a><a name=\"hcalternative-request\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-PSSMedicationRequest.html\">PSS MedicationRequest Task</a></p></div><p><b>status</b>: Active</p><p><b>intent</b>: Proposal</p><p><b>medication</b>: <span title=\"Codes:{http://www.whocc.no/atc G01AC05}\">Dequalinium</span></p><p><b>subject</b>: <a href=\"Patient-30551ce1-5a28-4356-b684-2e639094ad48.html\"> Female, DoB Unknown</a></p></div>"
      },
      "status" : "active",
      "intent" : "proposal",
      "medicationCodeableConcept" : {
        "coding" : [{
          "system" : "http://www.whocc.no/atc",
          "code" : "G01AC05",
          "display" : "Dequalinium"
        }]
      },
      "subject" : {
        "reference" : "Patient/30551ce1-5a28-4356-b684-2e639094ad48"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:2a9d7e10-6c1b-4e5f-b3a8-9f0d4c6e2b33",
    "resource" : {
      "resourceType" : "Task",
      "id" : "alternative-request-task",
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Task_alternative-request-task\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Task alternative-request-task</b></p><a name=\"alternative-request-task\"> </a><a name=\"hcalternative-request-task\"> </a><p><b>groupIdentifier</b>: 0051510d-79e7-4bc6-a4f5-6b0654b23c03</p><p><b>status</b>: Accepted</p><p><b>statusReason</b>: <span title=\"Codes:{https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSaFeedbackReasons FastResults}\">Alternative treatment proposed due to patient age and need for faster treatment</span></p><p><b>intent</b>: option</p><p><b>lastModified</b>: 2025-05-28 10:15:00+0200</p></div>"
      },
      "groupIdentifier" : {
        "value" : "0051510d-79e7-4bc6-a4f5-6b0654b23c03"
      },
      "status" : "accepted",
      "statusReason" : {
        "coding" : [{
          "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSaFeedbackReasons",
          "code" : "FastResults"
        }],
        "text" : "Alternative treatment proposed due to patient age and need for faster treatment"
      },
      "intent" : "option",
      "lastModified" : "2025-05-28T10:15:00+02:00"
    }
  }]
}

```
