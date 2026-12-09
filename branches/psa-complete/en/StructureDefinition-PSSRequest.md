# PSS Request - Prescription Search Support v1.1.0

## Logical Model: PSS Request 

**Usages:**

* This Logical Model is not used by any profiles in this Specification

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.fhir.be.pss|current/StructureDefinition/StructureDefinition-PSSRequest.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-PSSRequest.csv), [Excel](../StructureDefinition-PSSRequest.xlsx) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "PSSRequest",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequest",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.42.8"
  }],
  "version" : "1.1.0",
  "name" : "PSSRequest",
  "title" : "PSS Request",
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
  "description" : "Request for PSS (Prescriber Support System) results.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "kind" : "logical",
  "abstract" : false,
  "type" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequest",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Base",
  "derivation" : "specialization",
  "differential" : {
    "element" : [{
      "id" : "PSSRequest",
      "path" : "PSSRequest",
      "short" : "PSS Request",
      "definition" : "Request for PSS (Prescriber Support System) results."
    },
    {
      "id" : "PSSRequest.recordedDate",
      "path" : "PSSRequest.recordedDate",
      "short" : "Date on which the information was recorded",
      "definition" : "Date on which the information was recorded",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "date"
      }]
    },
    {
      "id" : "PSSRequest.pssID",
      "path" : "PSSRequest.pssID",
      "short" : "Identifier of the exchange session",
      "definition" : "Identifier of the exchange session",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "PSSRequest.examination",
      "path" : "PSSRequest.examination",
      "short" : "The ID of the examination the prescriber wants to prescribe",
      "definition" : "The ID of the examination the prescriber wants to prescribe",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference"
      }]
    },
    {
      "id" : "PSSRequest.indication",
      "path" : "PSSRequest.indication",
      "short" : "Indication that triggers the PSS request, from structured list or free text",
      "definition" : "Indication that triggers the PSS request, from structured list or free text. Absent when PSS is asked for the recommendations that depend on the patient only, such as screening.",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "PSSRequest.supportingInfo",
      "path" : "PSSRequest.supportingInfo",
      "short" : "Information useful for PSS proposals",
      "definition" : "Information useful for PSS proposals",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "PSSRequest.supportingInfo.patientAge",
      "path" : "PSSRequest.supportingInfo.patientAge",
      "short" : "Age of the patient",
      "definition" : "Age of the patient",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Age"
      }]
    },
    {
      "id" : "PSSRequest.supportingInfo.patientGender",
      "path" : "PSSRequest.supportingInfo.patientGender",
      "short" : "Gender of the patient",
      "definition" : "Gender of the patient",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "PSSRequest.activeMedications",
      "path" : "PSSRequest.activeMedications",
      "short" : "Active medications relevant to the PSS decision rules",
      "definition" : "The patient's medications that are relevant to the PSS decision rules, taken from the EHR when a decision tree needs them (VS_PSS_Cli_ActiveMedications).",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "PSSRequest.priorResults",
      "path" : "PSSRequest.priorResults",
      "short" : "Results of earlier laboratory tests",
      "definition" : "Results of earlier laboratory tests, taken from the EHR when a decision tree needs them.",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "PSSRequest.priorResults.labTestType",
      "path" : "PSSRequest.priorResults.labTestType",
      "short" : "Type of laboratory test",
      "definition" : "Type of laboratory test performed earlier and relevant to the PSS request (VS_PSS_Cli_LabTest: RETAM codes, or LOINC codes when no RETAM code exists).",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "PSSRequest.priorResults.lastLabTestDate",
      "path" : "PSSRequest.priorResults.lastLabTestDate",
      "short" : "Date of the last relevant test",
      "definition" : "Date on which the last relevant laboratory test was performed.",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "PSSRequest.priorResults.labTestResult[x]",
      "path" : "PSSRequest.priorResults.labTestResult[x]",
      "short" : "Result of the laboratory test",
      "definition" : "Result of the laboratory test",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      },
      {
        "code" : "CodeableConcept"
      },
      {
        "code" : "string"
      }]
    },
    {
      "id" : "PSSRequest.problemList",
      "path" : "PSSRequest.problemList",
      "short" : "Problems relevant to the PSS request",
      "definition" : "Health problems, diagnoses, suspected diagnoses, symptoms or clinical contexts relevant to the PSS request, taken from the EHR (VS_PSS_Cli_ProblemList). Anonymised before they are sent to PSS.",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    }]
  }
}

```
