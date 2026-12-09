# Radiology - S3 Get Recommendations - Request- 1.2 Scored procedure from initially considered: CT head wo IV contrast - Prescription Search Support v1.1.0

## Example ServiceRequest: Radiology - S3 Get Recommendations - Request- 1.2 Scored procedure from initially considered: CT head wo IV contrast

version: v2

**identifier**: urn:uuid:30551ce1-5a28-4356-b684-3e639123ad02

**status**: Active

**intent**: Proposal

**code**: CT, head, wo iv contrast

**subject**: [ Male, DoB Unknown](Bundle-getrecommendations-data3.md#urn-uuid-30551ce1-5a28-4356-b684-3e639094ad48)



## Resource Content

```json
{
  "resourceType" : "ServiceRequest",
  "id" : "pss-ct-head-wo-iv-contrast",
  "meta" : {
    "versionId" : "v2"
  },
  "identifier" : [{
    "value" : "urn:uuid:30551ce1-5a28-4356-b684-3e639123ad02"
  }],
  "status" : "active",
  "intent" : "proposal",
  "code" : {
    "coding" : [{
      "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSQSIProcedures",
      "code" : "114055",
      "display" : "CT, head, wo iv contrast"
    }]
  },
  "subject" : {
    "reference" : "urn:uuid:30551ce1-5a28-4356-b684-3e639094ad48"
  }
}

```
