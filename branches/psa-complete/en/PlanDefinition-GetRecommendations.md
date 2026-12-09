# GetRecommendations - Prescription Search Support v1.1.0

## PlanDefinition: GetRecommendations 

* Metadata: Version
  * ?: 1.1.0
* Metadata: Identifier
  * ?: urn:oid:2.16.840.1.113883.2.51.22.2.34.3
* Metadata: Jurisdiction
  * ?: Belgium
* Metadata: Steward (Publisher)
  * ?: eHealth Platform
* Metadata: Steward Contact
  * ?: eHealth Platform
* Metadata: Steward Contact
  * ?: Message Structure eHealth
* Metadata: Type
  * ?: [http://terminology.hl7.org/CodeSystem/plan-definition-type](http://terminology.hl7.org/7.5.0/CodeSystem-plan-definition-type.html)#eca-rule
* Metadata: PlanDefinition Action
* Metadata: Title
  * ?: Determine potential treatments given relevant patient information
* Metadata: Description
  * ?: Given input data, including age, gender, symptoms, diagnoses, and possible orders, determine potential treatments
* Metadata: Code
  * ?: [http://hl7.org/fhir/uv/cpg/CodeSystem/cpg-common-process-cs](http://hl7.org/fhir/uv/cpg/STU2/CodeSystem-cpg-common-process-cs.html)#guideline-based-care
* Metadata: Input Data Requirement
  * ?: **Type**: Patient**Must Support Elements**: birthDate, gender
* Metadata: Input Data Requirement
  * ?: **Type**: Observation**Must Support Elements**: category, code, value**Code Filter(s)**:**Path**: category**Code(s)**: [Observation Category Codes: vital-signs](http://terminology.hl7.org/7.5.0/CodeSystem-observation-category.html#observation-category-vital-signs) (Vital Signs) 
* Metadata: Input Data Requirement
  * ?: **Type**: Condition**Must Support Elements**: category, code, clinicalStatus, verificationStatus, onset**Code Filter(s)**:**Path**: category**Code(s)**: [Condition Category Codes: encounter-diagnosis](http://terminology.hl7.org/7.5.0/CodeSystem-condition-category.html#condition-category-encounter-diagnosis) (Encounter Diagnosis), [Condition Category Codes: problem-list-item](http://terminology.hl7.org/7.5.0/CodeSystem-condition-category.html#condition-category-problem-list-item) (Problem List Item) 
* Metadata: Input Data Requirement
  * ?: **Type**: ServiceRequest**Must Support Elements**: category, code
* Metadata: Output Data Requirement
  * ?: **Type**: ServiceRequest**Profile(s)**:[PSS Response Service Request](StructureDefinition-PSSResponseServiceRequest.md)
* Metadata: Output Data Requirement
  * ?: **Type**: MedicationRequest**Profile(s)**:[PSS Response Medication Request](StructureDefinition-PSSResponseMedicationRequest.md)
* Metadata: PlanDefinition Action
* Metadata: Title
  * ?: Screening recommendations
* Metadata: Description
  * ?: Evaluate every screening recommendation that PSS supports, and return the advice of each one that applies to the patient. The screening recommendations are grouped in GetScreeningRecommendations.
* Metadata: Code
  * ?: [http://hl7.org/fhir/uv/cpg/CodeSystem/cpg-common-process-cs](http://hl7.org/fhir/uv/cpg/STU2/CodeSystem-cpg-common-process-cs.html)#guideline-based-care
* Metadata: Definition
  * ?: [Get Screening Recommendations](PlanDefinition-GetScreeningRecommendations.md)
* Metadata: Generated using version 0.5.6 of the sample-content-ig Liquid templates



## Resource Content

```json
{
  "resourceType" : "PlanDefinition",
  "id" : "GetRecommendations",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetRecommendations",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.34.3"
  }],
  "version" : "1.1.0",
  "type" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/plan-definition-type",
      "code" : "eca-rule"
    }]
  },
  "status" : "active",
  "date" : "2026-12-09T06:59:50+00:00",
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
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "action" : [{
    "title" : "Determine potential treatments given relevant patient information",
    "description" : "Given input data, including age, gender, symptoms, diagnoses, and possible orders, determine potential treatments",
    "code" : [{
      "coding" : [{
        "system" : "http://hl7.org/fhir/uv/cpg/CodeSystem/cpg-common-process-cs",
        "code" : "guideline-based-care"
      }]
    }],
    "input" : [{
      "type" : "Patient",
      "mustSupport" : ["birthDate", "gender"]
    },
    {
      "type" : "Observation",
      "mustSupport" : ["category", "code", "value"],
      "codeFilter" : [{
        "path" : "category",
        "code" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs"
        }]
      }]
    },
    {
      "type" : "Condition",
      "mustSupport" : ["category", "code", "clinicalStatus", "verificationStatus", "onset"],
      "codeFilter" : [{
        "path" : "category",
        "code" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-category",
          "code" : "encounter-diagnosis"
        },
        {
          "system" : "http://terminology.hl7.org/CodeSystem/condition-category",
          "code" : "problem-list-item"
        }]
      }]
    },
    {
      "type" : "ServiceRequest",
      "mustSupport" : ["category", "code"]
    }],
    "output" : [{
      "type" : "ServiceRequest",
      "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseServiceRequest"]
    },
    {
      "type" : "MedicationRequest",
      "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseMedicationRequest"]
    }]
  },
  {
    "title" : "Screening recommendations",
    "description" : "Evaluate every screening recommendation that PSS supports, and return the advice of each one that applies to the patient. The screening recommendations are grouped in GetScreeningRecommendations.",
    "code" : [{
      "coding" : [{
        "system" : "http://hl7.org/fhir/uv/cpg/CodeSystem/cpg-common-process-cs",
        "code" : "guideline-based-care"
      }]
    }],
    "definitionCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetScreeningRecommendations"
  }]
}

```
