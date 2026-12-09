# Get PSA Screening Recommendation - Prescription Search Support v1.1.0

## PlanDefinition: Get PSA Screening Recommendation (Experimental) 

* Metadata: Title
  * ?: Get PSA Screening Recommendation
* Metadata: Version
  * ?: 1.1.0
* Metadata: Identifier
  * ?: urn:oid:2.16.840.1.113883.2.51.22.2.34.4
* Metadata: Status
  * ?: Draft
* Metadata: Experimental
  * ?: true
* Metadata: Subject Type
  * ?: [http://hl7.org/fhir/resource-types](http://hl7.org/fhir/R4/codesystem-resource-types.html)#Patient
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
  * ?: PSA screening
* Metadata: Description
  * ?: Given the patient's sex and age, any prostate tumour diagnosis, the most recent PSA result and the GP's assessment of elevated prostate cancer risk, advise whether to offer a PSA test.
* Metadata: Code
  * ?: [http://hl7.org/fhir/uv/cpg/CodeSystem/cpg-common-process-cs](http://hl7.org/fhir/uv/cpg/STU2/CodeSystem-cpg-common-process-cs.html)#guideline-based-care
* Metadata: Input Data Requirement
  * ?: **Type**: Patient**Profile(s)**:[PSS anonymised Patient](StructureDefinition-PSSPatient.md)**Must Support Elements**: gender, extension('https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge')
* Metadata: Input Data Requirement
  * ?: **Type**: Condition**Must Support Elements**: code, clinicalStatus**Code Filter(s)**:**Path**: code**ValueSet**:[PSS Prostate Tumour Diagnoses](ValueSet-PSSProstateTumourVS.md)
* Metadata: Input Data Requirement
  * ?: **Type**: Observation**Must Support Elements**: code, effective, value**Code Filter(s)**:**Path**: code**ValueSet**:[PSS PSA Tests](ValueSet-PSSPSATestVS.md)
* Metadata: Input Data Requirement
  * ?: **Type**: Observation**Must Support Elements**: code, value**Code Filter(s)**:**Path**: code**Code(s)**: [PSS Screening Codes: psa-risk-factors](CodeSystem-PSSScreeningCodes.md#PSSScreeningCodes-psa-risk-factors) (Prostate cancer risk factors (GP assessment)) 
* Metadata: Output Data Requirement
  * ?: **Type**: ServiceRequest**Profile(s)**:[PSS Response Service Request](StructureDefinition-PSSResponseServiceRequest.md)**Code Filter(s)**:**Path**: code**ValueSet**:[PSS PSA Tests](ValueSet-PSSPSATestVS.md)
* Metadata: Output Data Requirement
  * ?: **Type**: CommunicationRequest**Profile(s)**:[PSS Response Communication Request](StructureDefinition-PSSResponseCommunicationRequest.md)
* Metadata:  Citations and References
* Metadata: **Description**: Draft PSA routing decision table, tree version 3b30e706-32a0-4e08-9e71-8e6e1f349dce (INT draft v1)
* Metadata: Generated using version 0.5.6 of the sample-content-ig Liquid templates



## Resource Content

```json
{
  "resourceType" : "PlanDefinition",
  "id" : "GetPSAScreeningRecommendation",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSAScreeningRecommendation",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.34.4"
  }],
  "version" : "1.1.0",
  "name" : "GetPSAScreeningRecommendation",
  "title" : "Get PSA Screening Recommendation",
  "type" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/plan-definition-type",
      "code" : "eca-rule"
    }]
  },
  "status" : "draft",
  "experimental" : true,
  "subjectCodeableConcept" : {
    "coding" : [{
      "system" : "http://hl7.org/fhir/resource-types",
      "code" : "Patient"
    }]
  },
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
  "relatedArtifact" : [{
    "type" : "derived-from",
    "display" : "Draft PSA routing decision table, tree version 3b30e706-32a0-4e08-9e71-8e6e1f349dce (INT draft v1)"
  }],
  "action" : [{
    "title" : "PSA screening",
    "description" : "Given the patient's sex and age, any prostate tumour diagnosis, the most recent PSA result and the GP's assessment of elevated prostate cancer risk, advise whether to offer a PSA test.",
    "code" : [{
      "coding" : [{
        "system" : "http://hl7.org/fhir/uv/cpg/CodeSystem/cpg-common-process-cs",
        "code" : "guideline-based-care"
      }]
    }],
    "input" : [{
      "type" : "Patient",
      "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient"],
      "mustSupport" : ["gender",
      "extension('https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge')"]
    },
    {
      "type" : "Condition",
      "mustSupport" : ["code", "clinicalStatus"],
      "codeFilter" : [{
        "path" : "code",
        "valueSet" : "https://www.ehealth.fgov.be/standards/fhir/pss/ValueSet/PSSProstateTumourVS"
      }]
    },
    {
      "type" : "Observation",
      "mustSupport" : ["code", "effective", "value"],
      "codeFilter" : [{
        "path" : "code",
        "valueSet" : "https://www.ehealth.fgov.be/standards/fhir/pss/ValueSet/PSSPSATestVS"
      }]
    },
    {
      "type" : "Observation",
      "mustSupport" : ["code", "value"],
      "codeFilter" : [{
        "path" : "code",
        "code" : [{
          "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
          "code" : "psa-risk-factors"
        }]
      }]
    }],
    "output" : [{
      "type" : "ServiceRequest",
      "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseServiceRequest"],
      "codeFilter" : [{
        "path" : "code",
        "valueSet" : "https://www.ehealth.fgov.be/standards/fhir/pss/ValueSet/PSSPSATestVS"
      }]
    },
    {
      "type" : "CommunicationRequest",
      "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseCommunicationRequest"]
    }]
  }]
}

```
