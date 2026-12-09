# Radiology feedback - Prescription Search Support v1.1.0

## Example Bundle: Radiology feedback



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "radiology-feedback",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSFeedbackBundle"]
  },
  "identifier" : {
    "value" : "radiology-feedback"
  },
  "type" : "collection",
  "timestamp" : "2025-05-28T10:10:00+02:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:ba099ade-b738-57bc-b2fc-463d0ccfda4e",
    "resource" : {
      "resourceType" : "Task",
      "id" : "task-accepted-green-r",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/FeedbackTask"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Task_task-accepted-green-r\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Task task-accepted-green-r</b></p><a name=\"task-accepted-green-r\"> </a><a name=\"hctask-accepted-green-r\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-FeedbackTask.html\">PSS Feedback Task</a></p></div><p><b>groupIdentifier</b>: test-500089-2025-50060793</p><p><b>status</b>: Accepted</p><p><b>intent</b>: option</p><p><b>focus</b>: <a href=\"ServiceRequest-30551ce1-5a28-4356-b684-1e639094ad23.html\">ServiceRequest CT, head, wo iv contrast</a></p><p><b>lastModified</b>: 2025-05-28 10:10:00+0200</p></div>"
      },
      "groupIdentifier" : {
        "value" : "test-500089-2025-50060793"
      },
      "status" : "accepted",
      "intent" : "option",
      "focus" : {
        "reference" : "ServiceRequest/30551ce1-5a28-4356-b684-1e639094ad23",
        "identifier" : {
          "value" : "114055"
        }
      },
      "lastModified" : "2025-05-28T10:10:00+02:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:e53eb9a7-7efa-5513-a02d-cea9543e037a",
    "resource" : {
      "resourceType" : "Task",
      "id" : "task-accepted-orange-r",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/FeedbackTask"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Task_task-accepted-orange-r\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Task task-accepted-orange-r</b></p><a name=\"task-accepted-orange-r\"> </a><a name=\"hctask-accepted-orange-r\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-FeedbackTask.html\">PSS Feedback Task</a></p></div><p><b>groupIdentifier</b>: test-500089-2025-50060793</p><p><b>status</b>: Accepted</p><p><b>statusReason</b>: <span title=\"Codes:{https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSrFeedbackReasons OtherReason}\">Some Other Reason</span></p><p><b>intent</b>: option</p><p><b>focus</b>: <a href=\"ServiceRequest-30551ce1-5a28-4356-b684-1e639094ad23.html\">ServiceRequest CT, head, wo iv contrast</a></p><p><b>lastModified</b>: 2025-05-28 10:10:00+0200</p></div>"
      },
      "groupIdentifier" : {
        "value" : "test-500089-2025-50060793"
      },
      "status" : "accepted",
      "statusReason" : {
        "coding" : [{
          "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSrFeedbackReasons",
          "code" : "OtherReason"
        }],
        "text" : "Some Other Reason"
      },
      "intent" : "option",
      "focus" : {
        "reference" : "ServiceRequest/30551ce1-5a28-4356-b684-1e639094ad23",
        "identifier" : {
          "value" : "114054"
        }
      },
      "lastModified" : "2025-05-28T10:10:00+02:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:6e633052-36a4-5203-ae74-823cdc15699f",
    "resource" : {
      "resourceType" : "Task",
      "id" : "task-accepted-other-r",
      "meta" : {
        "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/FeedbackTask"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Task_task-accepted-other-r\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Task task-accepted-other-r</b></p><a name=\"task-accepted-other-r\"> </a><a name=\"hctask-accepted-other-r\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-FeedbackTask.html\">PSS Feedback Task</a></p></div><p><b>groupIdentifier</b>: test-500089-2025-50060793</p><p><b>status</b>: Accepted</p><p><b>statusReason</b>: <span title=\"Codes:{https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSrFeedbackReasons OtherReason}\">Better alternative that was not provided by PSS</span></p><p><b>intent</b>: option</p><p><b>focus</b>: MR, cervical spine, wo/w iv contrast (Identifier: <a href=\"http://terminology.hl7.org/7.5.0/NamingSystem-v3-snomed-CT.html\" title=\"SNOMED CT is a core clinical healthcare terminology that contains concepts with unique meanings and formal logic based definitions organized into hierarchies.\">SNOMED CT International Edition</a>/42807009)</p><p><b>lastModified</b>: 2025-05-28 10:10:00+0200</p></div>"
      },
      "groupIdentifier" : {
        "value" : "test-500089-2025-50060793"
      },
      "status" : "accepted",
      "statusReason" : {
        "coding" : [{
          "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSrFeedbackReasons",
          "code" : "OtherReason"
        }],
        "text" : "Better alternative that was not provided by PSS"
      },
      "intent" : "option",
      "focus" : {
        "identifier" : {
          "system" : "http://snomed.info/sct",
          "value" : "42807009"
        },
        "display" : "MR, cervical spine, wo/w iv contrast"
      },
      "lastModified" : "2025-05-28T10:10:00+02:00"
    }
  }]
}

```
