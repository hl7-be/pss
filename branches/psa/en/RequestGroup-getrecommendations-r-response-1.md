# Radiology - S3 Get Recommendations - Response - 1.1. RequestGroup - Prescription Search Support v1.1.0

## Example RequestGroup: Radiology - S3 Get Recommendations - Response - 1.1. RequestGroup

Profile: [PSS Response Request Group](StructureDefinition-PSSResponseRequestGroup.md)

**identifier**: test-500089-2025-50060793

**groupIdentifier**: test-500089-2025-50060793

**status**: Active

**intent**: Proposal

**subject**: [ Male, DoB Unknown](Bundle-getrecommendations-data3.md#urn-uuid-30551ce1-5a28-4356-b684-3e639094ad48)

> **action**

### Documentations

| | | | |
| :--- | :--- | :--- | :--- |
| - | **Type** | **Label** | **Url** |
| * | Justification | Appropriateness Scoring Guidelines | [https://environment.esriguide.org/suportingContent/12345](https://environment.esriguide.org/suportingContent/12345) |

**selectionBehavior**: At Most One

### Actions

| | | | |
| :--- | :--- | :--- | :--- |
| - | **Extension** | **TextEquivalent** | **Resource** |
| * | , | CT, head, wo iv contrast | [ServiceRequest CT, head, wo iv contrast](Bundle-getrecommendations-r-response.md#urn-uuid-30551ce1-5a28-4356-b684-1e639094ad23) |
| * | , | MR, head, wo iv contrast | [ServiceRequest MR, head, wo iv contrast](Bundle-getrecommendations-r-response.md#urn-uuid-30551ce1-5a28-4356-b684-1e639044ad77) |
| * | , | CT, head, wo/w iv contrast | [ServiceRequest CT, head, wo/w iv contrast](Bundle-getrecommendations-r-response.md#urn-uuid-30551ce1-5a28-4356-b684-1e639094ad22) |




## Resource Content

```json
{
  "resourceType" : "RequestGroup",
  "id" : "getrecommendations-r-response-1",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup"]
  },
  "identifier" : [{
    "value" : "test-500089-2025-50060793"
  }],
  "groupIdentifier" : {
    "value" : "test-500089-2025-50060793"
  },
  "status" : "active",
  "intent" : "proposal",
  "subject" : {
    "reference" : "urn:uuid:30551ce1-5a28-4356-b684-3e639094ad48"
  },
  "action" : [{
    "documentation" : [{
      "type" : "justification",
      "label" : "Appropriateness Scoring Guidelines",
      "_label" : {
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/language",
          "valueCode" : "en"
        }]
      },
      "url" : "https://environment.esriguide.org/suportingContent/12345"
    }],
    "selectionBehavior" : "at-most-one",
    "action" : [{
      "extension" : [{
        "extension" : [{
          "url" : "ratingType",
          "valueCode" : "radiationexposure"
        },
        {
          "url" : "ratingValue",
          "valueRatio" : {
            "numerator" : {
              "value" : 3
            },
            "denominator" : {
              "value" : 5
            }
          }
        }],
        "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSStructuredRating"
      },
      {
        "extension" : [{
          "url" : "ratingType",
          "valueCode" : "overall"
        },
        {
          "url" : "ratingValue",
          "valueRatio" : {
            "numerator" : {
              "value" : 9
            },
            "denominator" : {
              "value" : 10
            }
          }
        }],
        "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSStructuredRating"
      }],
      "textEquivalent" : "CT, head, wo iv contrast",
      "resource" : {
        "reference" : "urn:uuid:30551ce1-5a28-4356-b684-1e639094ad23"
      }
    },
    {
      "extension" : [{
        "extension" : [{
          "url" : "ratingType",
          "valueCode" : "radiationexposure"
        },
        {
          "url" : "ratingValue",
          "valueRatio" : {
            "numerator" : {
              "value" : 0
            },
            "denominator" : {
              "value" : 5
            }
          }
        }],
        "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSStructuredRating"
      },
      {
        "extension" : [{
          "url" : "ratingType",
          "valueCode" : "overall"
        },
        {
          "url" : "ratingValue",
          "valueRatio" : {
            "numerator" : {
              "value" : 8
            },
            "denominator" : {
              "value" : 10
            }
          }
        }],
        "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSStructuredRating"
      }],
      "textEquivalent" : "MR, head, wo iv contrast",
      "resource" : {
        "reference" : "urn:uuid:30551ce1-5a28-4356-b684-1e639044ad77"
      }
    },
    {
      "extension" : [{
        "extension" : [{
          "url" : "ratingType",
          "valueCode" : "radiationexposure"
        },
        {
          "url" : "ratingValue",
          "valueRatio" : {
            "numerator" : {
              "value" : 3
            },
            "denominator" : {
              "value" : 5
            }
          }
        }],
        "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSStructuredRating"
      },
      {
        "extension" : [{
          "url" : "ratingType",
          "valueCode" : "overall"
        },
        {
          "url" : "ratingValue",
          "valueRatio" : {
            "numerator" : {
              "value" : 6
            },
            "denominator" : {
              "value" : 10
            }
          }
        }],
        "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSStructuredRating"
      }],
      "textEquivalent" : "CT, head, wo/w iv contrast",
      "resource" : {
        "reference" : "urn:uuid:30551ce1-5a28-4356-b684-1e639094ad22"
      }
    }]
  }]
}

```
