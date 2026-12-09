# Antimicrobial - Use another option that is not in the recommendations - Prescription Search Support v1.1.0

## Example Task: Antimicrobial - Use another option that is not in the recommendations

**groupIdentifier**: 0051510d-79e7-4bc6-a4f5-6b0654b23c03

**status**: Accepted

**statusReason**: Alternative treatment proposed due to patient age and need for faster treatment

**intent**: option

**lastModified**: 2025-05-28 10:15:00+0200



## Resource Content

```json
{
  "resourceType" : "Task",
  "id" : "alternative-request-task",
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

```
