# Antimicrobiology - S2 Get data to collect - Response - 1.1. RequestGroup - Prescription Search Support v1.1.0

## Example RequestGroup: Antimicrobiology - S2 Get data to collect - Response - 1.1. RequestGroup

**identifier**: 0051510d-79e7-4bc6-a4f5-6b0654b23c03

**groupIdentifier**: 0051510d-79e7-4bc6-a4f5-6b0654b23c03

**status**: Active

**intent**: Proposal

**subject**: [ Female, DoB Unknown](Bundle-any-service-no-consent-response-response.md#urn-uuid-30551ce1-5a28-4356-b684-2e639094ad48)

> **action****selectionBehavior**: At Most One

### Actions

| | | |
| :--- | :--- | :--- |
| - | **TextEquivalent** | **Resource** |
| * | Collect information | [Task Collect information](Bundle-getdatatocollect-a-response.md#urn-uuid-30551ce1-5a28-4356-b684-11ef43a67755) |




## Resource Content

```json
{
  "resourceType" : "RequestGroup",
  "id" : "getdatatocollect-a-response-group",
  "identifier" : [{
    "value" : "0051510d-79e7-4bc6-a4f5-6b0654b23c03"
  }],
  "groupIdentifier" : {
    "value" : "0051510d-79e7-4bc6-a4f5-6b0654b23c03"
  },
  "status" : "active",
  "intent" : "proposal",
  "subject" : {
    "reference" : "urn:uuid:30551ce1-5a28-4356-b684-2e639094ad48"
  },
  "action" : [{
    "selectionBehavior" : "at-most-one",
    "action" : [{
      "textEquivalent" : "Collect information",
      "resource" : {
        "reference" : "urn:uuid:30551ce1-5a28-4356-b684-11ef43a67755"
      }
    }]
  }]
}

```
