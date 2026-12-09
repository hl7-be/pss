# GetDataToCollect - Prescription Search Support v1.1.0

## PlanDefinition: GetDataToCollect 

* Metadata: Version
  * ?: 1.1.0
* Metadata: Identifier
  * ?: urn:oid:2.16.840.1.113883.2.51.22.2.34.1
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
  * ?: Determine additional information required
* Metadata: Description
  * ?: Given input data, including age, gender, symptoms, and suspected diagnoses, determine what additional information should be collected
* Metadata: Code
  * ?: [http://hl7.org/fhir/uv/cpg/CodeSystem/cpg-common-process-cs](http://hl7.org/fhir/uv/cpg/STU2/CodeSystem-cpg-common-process-cs.html)#determine-diagnosis
* Metadata: Input Data Requirement
  * ?: **Type**: Patient**Must Support Elements**: birthDate, gender
* Metadata: Input Data Requirement
  * ?: **Type**: Observation**Must Support Elements**: category, code, value**Code Filter(s)**:**Path**: category**Code(s)**: [Observation Category Codes: vital-signs](http://terminology.hl7.org/7.5.0/CodeSystem-observation-category.html#observation-category-vital-signs) (Vital Signs) 
* Metadata: Input Data Requirement
  * ?: **Type**: Condition**Must Support Elements**: category, code, clinicalStatus, verificationStatus, onset**Code Filter(s)**:**Path**: category**Code(s)**: [Condition Category Codes: encounter-diagnosis](http://terminology.hl7.org/7.5.0/CodeSystem-condition-category.html#condition-category-encounter-diagnosis) (Encounter Diagnosis), [Condition Category Codes: problem-list-item](http://terminology.hl7.org/7.5.0/CodeSystem-condition-category.html#condition-category-problem-list-item) (Problem List Item) 
* Metadata: Input Data Requirement
  * ?: **Type**: Condition**Code Filter(s)**:**Path**: verificationStatus**Code(s)**: [ConditionVerificationStatus: unconfirmed](http://terminology.hl7.org/7.5.0/CodeSystem-condition-ver-status.html#condition-ver-status-unconfirmed) (Unconfirmed) 
* Metadata: Output Data Requirement
  * ?: **Type**: Task**Profile(s)**:[PSS Questionnaire Task](StructureDefinition-PSSQuestionnaireTask.md)
* Metadata: Output Data Requirement
  * ?: **Type**: Questionnaire
* Metadata: Generated using version 0.5.6 of the sample-content-ig Liquid templates



## Resource Content

```json
{
  "resourceType" : "PlanDefinition",
  "id" : "GetDataToCollect",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetDataToCollect",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.34.1"
  }],
  "version" : "1.1.0",
  "type" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/plan-definition-type",
      "code" : "eca-rule"
    }]
  },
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
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "action" : [{
    "title" : "Determine additional information required",
    "description" : "Given input data, including age, gender, symptoms, and suspected diagnoses, determine what additional information should be collected",
    "code" : [{
      "coding" : [{
        "system" : "http://hl7.org/fhir/uv/cpg/CodeSystem/cpg-common-process-cs",
        "code" : "determine-diagnosis"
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
      "type" : "Condition",
      "codeFilter" : [{
        "path" : "verificationStatus",
        "code" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-ver-status",
          "code" : "unconfirmed"
        }]
      }]
    }],
    "output" : [{
      "type" : "Task",
      "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSQuestionnaireTask"]
    },
    {
      "type" : "Questionnaire"
    }]
  }]
}

```
