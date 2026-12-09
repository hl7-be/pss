# PSA screening - S6 - Condition: prostate cancer - Prescription Search Support v1.1.0

## Example Condition: PSA screening - S6 - Condition: prostate cancer

**clinicalStatus**: Active

**verificationStatus**: Confirmed

**category**: Problem List Item

**code**: Malignant tumor of prostate

**subject**: [ Male, DoB Unknown](Bundle-psa-6-request.md#urn-uuid-09debbca-6c49-5a57-933b-55f088b713c8)

**onset**: 2024-02-01



## Resource Content

```json
{
  "resourceType" : "Condition",
  "id" : "psa-6-prostate-cancer",
  "clinicalStatus" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/condition-clinical",
      "code" : "active"
    }]
  },
  "verificationStatus" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/condition-ver-status",
      "code" : "confirmed"
    }]
  },
  "category" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/condition-category",
      "code" : "problem-list-item"
    }]
  }],
  "code" : {
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "399068003",
      "display" : "Malignant tumor of prostate"
    }]
  },
  "subject" : {
    "reference" : "urn:uuid:09debbca-6c49-5a57-933b-55f088b713c8"
  },
  "onsetDateTime" : "2024-02-01"
}

```
