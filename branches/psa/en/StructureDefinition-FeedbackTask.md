# PSS Feedback Task - Prescription Search Support v1.1.0

## Resource Profile: PSS Feedback Task 

**Usages:**

* Examples for this Profile: [Task/task-accepted-green-a](Task-task-accepted-green-a.md), [Task/task-accepted-green-r](Task-task-accepted-green-r.md), [Task/task-accepted-green](Task-task-accepted-green.md), [Task/task-accepted-orange-a](Task-task-accepted-orange-a.md)... Show 2 more, [Task/task-accepted-orange-r](Task-task-accepted-orange-r.md) and [Task/task-accepted-other-r](Task-task-accepted-other-r.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.fhir.be.pss|current/StructureDefinition/StructureDefinition-FeedbackTask.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-FeedbackTask.csv), [Excel](../StructureDefinition-FeedbackTask.xlsx), [Schematron](../StructureDefinition-FeedbackTask.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "FeedbackTask",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/FeedbackTask",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.42.20"
  }],
  "version" : "1.1.0",
  "name" : "FeedbackTask",
  "title" : "PSS Feedback Task",
  "status" : "active",
  "date" : "2026-12-08T15:40:54+00:00",
  "publisher" : "eHealth Platform",
  "contact" : [{
    "name" : "eHealth Platform",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.ehealth.fgov.be/standards/fhir/"
    },
    {
      "system" : "email",
      "value" : "support@be-ehealth-standards.atlassian.net"
    }]
  },
  {
    "name" : "Message Structure eHealth",
    "telecom" : [{
      "system" : "email",
      "value" : "support@be-ehealth-standards.atlassian.net",
      "use" : "work"
    }]
  }],
  "description" : "Task to collect feedback on PSS suggestions",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Task",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Task",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Task",
      "path" : "Task"
    },
    {
      "id" : "Task.groupIdentifier",
      "path" : "Task.groupIdentifier",
      "short" : "PSS ID",
      "comment" : "The PSS ID of the response the feedback is about: the RequestGroup.groupIdentifier of that response.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Task.status",
      "path" : "Task.status",
      "mustSupport" : true
    },
    {
      "id" : "Task.statusReason",
      "path" : "Task.statusReason",
      "mustSupport" : true
    },
    {
      "id" : "Task.focus",
      "path" : "Task.focus",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Task.focus.reference",
      "path" : "Task.focus.reference",
      "mustSupport" : true
    },
    {
      "id" : "Task.focus.identifier",
      "path" : "Task.focus.identifier",
      "mustSupport" : true
    },
    {
      "id" : "Task.lastModified",
      "path" : "Task.lastModified",
      "min" : 1,
      "mustSupport" : true
    }]
  }
}

```
