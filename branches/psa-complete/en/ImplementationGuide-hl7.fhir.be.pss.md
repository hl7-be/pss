# Resource Prescription Search Support



## Resource Content

```json
{
  "resourceType" : "ImplementationGuide",
  "id" : "hl7.fhir.be.pss",
  "language" : "en",
  "extension" : [{
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.identifier",
    "valueIdentifier" : {
      "system" : "urn:ietf:rfc:3986",
      "value" : "urn:oid:2.16.840.1.113883.2.51.22.2"
    }
  }],
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/ImplementationGuide/hl7.fhir.be.pss",
  "version" : "1.1.0",
  "name" : "PrescriptionSearchSupport",
  "title" : "Prescription Search Support",
  "status" : "active",
  "date" : "2026-02-27",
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
  "description" : "Example IG exercises many of the fields in a SUSHI configuration.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "packageId" : "hl7.fhir.be.pss",
  "license" : "CC0-1.0",
  "fhirVersion" : ["4.0.1"],
  "dependsOn" : [{
    "id" : "hl7tx",
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
      "valueMarkdown" : "Automatically added as a dependency - all IGs depend on HL7 Terminology"
    }],
    "uri" : "http://terminology.hl7.org/ImplementationGuide/hl7.terminology",
    "packageId" : "hl7.terminology.r4",
    "version" : "7.5.0"
  },
  {
    "id" : "hl7ext",
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
      "valueMarkdown" : "Automatically added as a dependency - all IGs depend on the HL7 Extension Pack"
    }],
    "uri" : "http://hl7.org/fhir/extensions/ImplementationGuide/hl7.fhir.uv.extensions",
    "packageId" : "hl7.fhir.uv.extensions.r4",
    "version" : "5.4.1"
  },
  {
    "id" : "cpg",
    "uri" : "http://hl7.org/fhir/uv/cpg/ImplementationGuide/hl7.fhir.uv.cpg",
    "packageId" : "hl7.fhir.uv.cpg",
    "version" : "2.0.0"
  }],
  "definition" : {
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/expansion-parameters",
      "valueReference" : {
        "reference" : "Parameters/expansion-parameters"
      }
    },
    {
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-internal-dependency",
      "valueCode" : "hl7.fhir.uv.tools.r4#1.3.1"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "copyrightyear"
      },
      {
        "url" : "value",
        "valueString" : "2021+"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "releaselabel"
      },
      {
        "url" : "value",
        "valueString" : "STU1"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "pin-canonicals"
      },
      {
        "url" : "value",
        "valueString" : "pin-multiples"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "auto-oid-root"
      },
      {
        "url" : "value",
        "valueString" : "2.16.840.1.113883.2.51.22.2"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "shownav"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-contact"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-jurisdiction"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-publisher"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-version"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-expansion-params"
      },
      {
        "url" : "value",
        "valueString" : "../../Parameters-terminology-expansion.json"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-history"
      },
      {
        "url" : "value",
        "valueString" : "https://www.ehealth.fgov.be/standards/fhir/pss/history.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-binary"
      },
      {
        "url" : "value",
        "valueString" : "input/cql"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "autoload-resources"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid-template"
      },
      {
        "url" : "value",
        "valueString" : "template/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid-template"
      },
      {
        "url" : "value",
        "valueString" : "input/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-image-source"
      },
      {
        "url" : "value",
        "valueString" : "input/images-source"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-image-source"
      },
      {
        "url" : "value",
        "valueString" : "template/images-source"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-qa"
      },
      {
        "url" : "value",
        "valueString" : "temp/qa"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-temp"
      },
      {
        "url" : "value",
        "valueString" : "temp/pages"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-output"
      },
      {
        "url" : "value",
        "valueString" : "output"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-suppressed-warnings"
      },
      {
        "url" : "value",
        "valueString" : "input/ignoreWarnings.txt"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-html"
      },
      {
        "url" : "value",
        "valueString" : "template-page.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-md"
      },
      {
        "url" : "value",
        "valueString" : "template-page-md.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-context"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-copyright"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-license"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-wg"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "active-tables"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "fmm-definition"
      },
      {
        "url" : "value",
        "valueString" : "http://hl7.org/fhir/versions.html#maturity"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "propagate-status"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludelogbinaryformat"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "tabbed-snapshots"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "i18n-default-lang"
      },
      {
        "url" : "value",
        "valueString" : "en"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    }],
    "grouping" : [{
      "id" : "LogicalModels",
      "name" : "Logical Models",
      "description" : "Data Models representing the data structures and requirements for interoperability."
    },
    {
      "id" : "PlanDefinitions",
      "name" : "PlanDefinitions (services)",
      "description" : "PlanDefinitions defining the service endpoints for using the PSS. These have the inputs and outputs represented by the profiles"
    },
    {
      "id" : "Profiles",
      "name" : "Resource Profiles",
      "description" : "These define constraints on FHIR resources for systems conforming to this implementation guide"
    },
    {
      "id" : "Extensions",
      "name" : "Extensions",
      "description" : "These define additional elements that can be exchanged with the respective FHIR resources"
    },
    {
      "id" : "Feedback",
      "name" : "Feedback",
      "description" : "Feedback resources for the PSS services"
    },
    {
      "id" : "Common-resources",
      "name" : "Common examples",
      "description" : "Common examples - valid to multiple PSS services"
    },
    {
      "id" : "Antimicrobiology",
      "name" : "Examples - Antimicrobiology",
      "description" : "Antimicrobiology PSS resource examples"
    },
    {
      "id" : "Radiology",
      "name" : "Examples - Radiology",
      "description" : "Radiology PSS resource examples"
    },
    {
      "id" : "ScreeningL3",
      "name" : "PSA screening - computable guideline (L3)",
      "description" : "PSA screening as a computable guideline (SMART Guidelines L3) - the CQL library, the computable PlanDefinition, the activities it proposes and the risk factor questionnaire"
    },
    {
      "id" : "Screening",
      "name" : "Examples - PSA screening",
      "description" : "PSA screening test scenarios - for each one, the request ($apply input) and the expected response"
    }],
    "resource" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-30551ce1-5a28-4356-b684-2e639094ad48.html"
      }],
      "reference" : {
        "reference" : "Patient/30551ce1-5a28-4356-b684-2e639094ad48"
      },
      "name" : "30551ce1-5a28-4356-b684-2e639094ad48",
      "description" : "Example anonymised patient A",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient",
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-30551ce1-5a28-4356-b684-3e639094ad48.html"
      }],
      "reference" : {
        "reference" : "Patient/30551ce1-5a28-4356-b684-3e639094ad48"
      },
      "name" : "Anonymised Patient R",
      "description" : "Example anonymised patient R",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient",
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-AnswerOptionAdditionalCode.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/AnswerOptionAdditionalCode"
      },
      "name" : "AnswerOption Additional Code",
      "description" : "An additional code for an option in a choice question",
      "exampleBoolean" : false,
      "groupingId" : "Extensions"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MedicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MedicationRequest-alternative-request.html"
      }],
      "reference" : {
        "reference" : "MedicationRequest/alternative-request"
      },
      "name" : "Antimicrobial - Another option that is not in the recommendations",
      "description" : "The alternative treatment that is not in the PSS recommendations",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSMedicationRequest",
      "groupingId" : "Feedback"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-task-accepted-green-a.html"
      }],
      "reference" : {
        "reference" : "Task/task-accepted-green-a"
      },
      "name" : "Antimicrobial - Select green recommendation",
      "description" : "Prescriber selects a green antimicrobial recommendation",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/FeedbackTask",
      "groupingId" : "Feedback"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-task-accepted-orange-a.html"
      }],
      "reference" : {
        "reference" : "Task/task-accepted-orange-a"
      },
      "name" : "Antimicrobial - Select orange recommendation",
      "description" : "Prescriber selects an orange antimicrobial recommendation with a reason",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/FeedbackTask",
      "groupingId" : "Feedback"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-alternative-request-task.html"
      }],
      "reference" : {
        "reference" : "Task/alternative-request-task"
      },
      "name" : "Antimicrobial - Use another option that is not in the recommendations",
      "description" : "task indicating the use of another treatment that is not in the PSS recommendations",
      "exampleBoolean" : true,
      "groupingId" : "Feedback"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-26491cef-c5c7-4c5f-b10b-839e938f6b3d.html"
      }],
      "reference" : {
        "reference" : "Task/26491cef-c5c7-4c5f-b10b-839e938f6b3d"
      },
      "name" : "Antimicrobiology - No permission to use system - 11.1. Task",
      "description" : "Antimicrobiology - No permission to use system - 11.1. Task",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSQuestionnaireTask",
      "groupingId" : "Common-resources"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CommunicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CommunicationRequest-1e6c8c0a-9f7f-4f65-bc16-3a7a5e7b29c2.html"
      }],
      "reference" : {
        "reference" : "CommunicationRequest/1e6c8c0a-9f7f-4f65-bc16-3a7a5e7b29c2"
      },
      "name" : "Antimicrobiology - PSS not activated- Response",
      "description" : "Antimicrobiology - PSS not activated- Response",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseCommunicationRequest",
      "groupingId" : "Common-resources"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-getdatatocollect-a-data.html"
      }],
      "reference" : {
        "reference" : "Bundle/getdatatocollect-a-data"
      },
      "name" : "Antimicrobiology - S2 Get data to collect - Request - 1. - Bundle",
      "description" : "Antimicrobiology - S2 Get data to collect - Request - 1. Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle",
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Condition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Condition-30551ce1-5a28-4356-b684-2e639094ad01.html"
      }],
      "reference" : {
        "reference" : "Condition/30551ce1-5a28-4356-b684-2e639094ad01"
      },
      "name" : "Antimicrobiology - S2 Get data to collect - Request - 1.1. Diagnostic hypothesis - vulvovaginitis",
      "description" : "Antimicrobiology - S2 Get data to collect - Request - 1.1. Diagnostic hypothesis - vulvovaginitis",
      "exampleBoolean" : true,
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "AllergyIntolerance"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "AllergyIntolerance-30551ce1-5a28-4356-b684-2e639094ad02.html"
      }],
      "reference" : {
        "reference" : "AllergyIntolerance/30551ce1-5a28-4356-b684-2e639094ad02"
      },
      "name" : "Antimicrobiology - S2 Get data to collect - Request - 1.2. Known allergy - sulfonamide",
      "description" : "Antimicrobiology - S2 Get data to collect - Request - 1.2. Known allergy - sulfonamide",
      "exampleBoolean" : true,
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MedicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MedicationRequest-30551ce1-5a28-4356-b684-2e639094ad12.html"
      }],
      "reference" : {
        "reference" : "MedicationRequest/30551ce1-5a28-4356-b684-2e639094ad12"
      },
      "name" : "Antimicrobiology - S2 Get data to collect - Request - 1.3. Considered treatment - clindamycin",
      "description" : "Antimicrobiology - S2 Get data to collect - Request - 1.3. Considered treatment - clindamycin",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSMedicationRequest",
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-getdatatocollect-a-response.html"
      }],
      "reference" : {
        "reference" : "Bundle/getdatatocollect-a-response"
      },
      "name" : "Antimicrobiology - S2 Get data to collect - Response - 1. Bundle",
      "description" : "Antimicrobiology - S2 Get data to collect - Response - 1. Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RequestGroup"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RequestGroup-getdatatocollect-a-response-group.html"
      }],
      "reference" : {
        "reference" : "RequestGroup/getdatatocollect-a-response-group"
      },
      "name" : "Antimicrobiology - S2 Get data to collect - Response - 1.1. RequestGroup",
      "description" : "Antimicrobiology - S2 Get data to collect - Response - 1.1. RequestGroup",
      "exampleBoolean" : true,
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-30551ce1-5a28-4356-b684-11ef43a67755.html"
      }],
      "reference" : {
        "reference" : "Task/30551ce1-5a28-4356-b684-11ef43a67755"
      },
      "name" : "Antimicrobiology - S2 Get data to collect - Response - 1.2. Task for collecting information",
      "description" : "Antimicrobiology - S2 Get data to collect - Response - 1.2. Task for collecting information",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSQuestionnaireTask",
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-30551ce1-5a28-4356-b684-2e639094ad4c.html"
      }],
      "reference" : {
        "reference" : "Questionnaire/30551ce1-5a28-4356-b684-2e639094ad4c"
      },
      "name" : "Antimicrobiology - S2 Get data to collect - Response - 1.3. Questionnaire",
      "description" : "Antimicrobiology - S2 Get data to collect - Response - 1.3. Questionnaire",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSDataAcquisitionForm",
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-getrecommendations-a-data.html"
      }],
      "reference" : {
        "reference" : "Bundle/getrecommendations-a-data"
      },
      "name" : "Antimicrobiology - S3 Get Recommendations - Request- 1. Bundle",
      "description" : "Antimicrobiology - S3 Get Recommendations - Request- 1. Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle",
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-30551ce1-5a28-4356-b684-2e639094ac02.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/30551ce1-5a28-4356-b684-2e639094ac02"
      },
      "name" : "Antimicrobiology - S3 Get Recommendations - Request- 1.1. QuestionnaireResponse",
      "description" : "Antimicrobiology - S3 Get Recommendations - Request- 1.1. QuestionnaireResponse",
      "exampleBoolean" : true,
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-getrecommendations-a-response.html"
      }],
      "reference" : {
        "reference" : "Bundle/getrecommendations-a-response"
      },
      "name" : "Antimicrobiology - S3 Get Recommendations - Response - 1. Bundle",
      "description" : "Antimicrobiology - S3 Get Recommendations - Response - 1. Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RequestGroup"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RequestGroup-getrecommendations-a-response-group.html"
      }],
      "reference" : {
        "reference" : "RequestGroup/getrecommendations-a-response-group"
      },
      "name" : "Antimicrobiology - S3 Get Recommendations - Response - 1.1. RequestGroup",
      "description" : "Antimicrobiology - S3 Get Recommendations - Response - 1.1. RequestGroup",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup",
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CommunicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CommunicationRequest-30551ce1-5a28-4356-b684-1e639094dd22.html"
      }],
      "reference" : {
        "reference" : "CommunicationRequest/30551ce1-5a28-4356-b684-1e639094dd22"
      },
      "name" : "Antimicrobiology - S3 Get Recommendations - Response - 1.1.1. option 1 - Generic Antibiotic Advice",
      "description" : "Antimicrobiology - S3 Get Recommendations - Response - 1.1.1. option 1 - Generic Antibiotic Advice",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseCommunicationRequest",
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MedicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MedicationRequest-30551ce1-5a28-4356-b684-1e639094ac23.html"
      }],
      "reference" : {
        "reference" : "MedicationRequest/30551ce1-5a28-4356-b684-1e639094ac23"
      },
      "name" : "Antimicrobiology - S3 Get Recommendations - Response - 1.1.2. option 2 - metronidazol",
      "description" : "Antimicrobiology - S3 Get Recommendations - Response - 1.1.2. option 2 - metronidazol",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseMedicationRequest",
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MedicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MedicationRequest-30551ce1-5a28-4356-b684-1e639094ad24.html"
      }],
      "reference" : {
        "reference" : "MedicationRequest/30551ce1-5a28-4356-b684-1e639094ad24"
      },
      "name" : "Antimicrobiology - S3 Get Recommendations - Response - 1.1.3. option 3.1 - Clindamycine ovule",
      "description" : "Antimicrobiology - S3 Get Recommendations - Response - 1.1.3. option 3.1 - Clindamycine ovule",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseMedicationRequest",
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MedicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MedicationRequest-30551ce1-5a28-4356-b684-1e639094ad25.html"
      }],
      "reference" : {
        "reference" : "MedicationRequest/30551ce1-5a28-4356-b684-1e639094ad25"
      },
      "name" : "Antimicrobiology - S3 Get Recommendations - Response - 1.1.3. option 3.2 - Clindamycine vaginale crème",
      "description" : "Antimicrobiology - S3 Get Recommendations - Response - 1.1.3. option 3.2 - Clindamycine vaginale crème",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseMedicationRequest",
      "groupingId" : "Feedback"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MedicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MedicationRequest-30551ce1-5a28-4356-b684-1e639094ad26.html"
      }],
      "reference" : {
        "reference" : "MedicationRequest/30551ce1-5a28-4356-b684-1e639094ad26"
      },
      "name" : "Antimicrobiology - S3 Get Recommendations - Response - 1.1.4. option 4 - fluconazol",
      "description" : "Antimicrobiology - S3 Get Recommendations - Response - 1.1.4. option 4 - fluconazol",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseMedicationRequest",
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MedicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MedicationRequest-30551ce1-5a28-4356-b684-1e639094ad29.html"
      }],
      "reference" : {
        "reference" : "MedicationRequest/30551ce1-5a28-4356-b684-1e639094ad29"
      },
      "name" : "Antimicrobiology - S3 Get Recommendations - Response - 1.1.5. option 5 - miconazol",
      "description" : "Antimicrobiology - S3 Get Recommendations - Response - 1.1.5. option 5 - miconazol",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseMedicationRequest",
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-BacterialCodes.html"
      }],
      "reference" : {
        "reference" : "ValueSet/BacterialCodes"
      },
      "name" : "Bacterial Codes",
      "description" : "Bacterial Codes",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-CandidaCodes.html"
      }],
      "reference" : {
        "reference" : "ValueSet/CandidaCodes"
      },
      "name" : "Candida Codes",
      "description" : "Candida Codes",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ChlamydiaCodes.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ChlamydiaCodes"
      },
      "name" : "Chlamydia Codes",
      "description" : "Chlamydia Codes",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-CodeValueSet.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/CodeValueSet"
      },
      "name" : "Code ValueSet",
      "description" : "A ValueSet used when a question / item can correspond not just to a single code but to a set of concepts",
      "exampleBoolean" : false,
      "groupingId" : "Extensions"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-PSSRatingTypes.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/PSSRatingTypes"
      },
      "name" : "CodeSystem: Types of rating provided by the PSS system",
      "description" : "CodeSystem: Types of rating provided by the PSS system",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-CompromisedImmuneSystemCodes.html"
      }],
      "reference" : {
        "reference" : "ValueSet/CompromisedImmuneSystemCodes"
      },
      "name" : "CompromisedImmuneSystem Codes",
      "description" : "CompromisedImmuneSystem Codes",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-qr-consent-example.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/qr-consent-example"
      },
      "name" : "Example of consent/statistics preference",
      "description" : "Example of how to provide consent and statistics preference in PSS.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-alternative-request-bundle.html"
      }],
      "reference" : {
        "reference" : "Bundle/alternative-request-bundle"
      },
      "name" : "Feedback - alternative",
      "description" : "Example of feedback - alternative option.",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSFeedbackBundle",
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-no-response-response.html"
      }],
      "reference" : {
        "reference" : "Bundle/no-response-response"
      },
      "name" : "Generic response - Guidance unavailable",
      "description" : "Generic response - PSS not activated- 1. Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
      "groupingId" : "Common-resources"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RequestGroup"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RequestGroup-26491cef-c5c7-4c5f-b10b-839e938f6b3c.html"
      }],
      "reference" : {
        "reference" : "RequestGroup/26491cef-c5c7-4c5f-b10b-839e938f6b3c"
      },
      "name" : "Generic response - No permission to use system",
      "description" : "Antimicrobiology - No permission to use system - 11.1. RequestGroup",
      "exampleBoolean" : true,
      "groupingId" : "Common-resources"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-any-service-no-consent-response-response.html"
      }],
      "reference" : {
        "reference" : "Bundle/any-service-no-consent-response-response"
      },
      "name" : "Generic response - No permission to use system - 11. Bundle",
      "description" : "Antimicrobiology - No permission to use system - 11. Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
      "groupingId" : "Common-resources"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RequestGroup"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RequestGroup-no-response-group.html"
      }],
      "reference" : {
        "reference" : "RequestGroup/no-response-group"
      },
      "name" : "Generic response - PSS not activated- 10.1. RequestGroup",
      "description" : "Generic response - PSS not activated- 10.1. RequestGroup",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup",
      "groupingId" : "Common-resources"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "PlanDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "PlanDefinition-GetPSARecommendations.html"
      }],
      "reference" : {
        "reference" : "PlanDefinition/GetPSARecommendations"
      },
      "name" : "Get PSA Screening Recommendations",
      "description" : "Recommendation on prostate-specific antigen (PSA) screening. The decision logic is held by PSS and is not published here: this PlanDefinition declares the data PSS needs and the kinds of advice it can return. The possible outcomes are the codes of PSSPSAScreeningOutcomes.",
      "exampleBoolean" : true,
      "groupingId" : "PlanDefinitions"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "PlanDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "PlanDefinition-GetScreeningRecommendations.html"
      }],
      "reference" : {
        "reference" : "PlanDefinition/GetScreeningRecommendations"
      },
      "name" : "Get Screening Recommendations",
      "description" : "Strategy that groups the screening recommendations evaluated by PSS. Applying it evaluates each screening recommendation and returns the advice of those that apply to the patient. A new screening guideline is added as a new action of this PlanDefinition; the GetRecommendations entry point does not change.",
      "exampleBoolean" : true,
      "groupingId" : "PlanDefinitions"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "PlanDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "PlanDefinition-GetDataToCollect.html"
      }],
      "reference" : {
        "reference" : "PlanDefinition/GetDataToCollect"
      },
      "name" : "GetDataToCollect",
      "description" : "Get Data to Collect",
      "exampleBoolean" : true,
      "groupingId" : "PlanDefinitions"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "PlanDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "PlanDefinition-GetDiagnoses.html"
      }],
      "reference" : {
        "reference" : "PlanDefinition/GetDiagnoses"
      },
      "name" : "GetDiagnoses",
      "description" : "Get Diagnoses Data",
      "exampleBoolean" : true,
      "groupingId" : "PlanDefinitions"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "PlanDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "PlanDefinition-GetRecommendations.html"
      }],
      "reference" : {
        "reference" : "PlanDefinition/GetRecommendations"
      },
      "name" : "GetRecommendations",
      "description" : "Get recommendations for potential treatments based on patient information",
      "exampleBoolean" : true,
      "groupingId" : "PlanDefinitions"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-GonokokCodes.html"
      }],
      "reference" : {
        "reference" : "ValueSet/GonokokCodes"
      },
      "name" : "Gonokok Codes",
      "description" : "Gonokok Codes",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-MycoplasmaCodes.html"
      }],
      "reference" : {
        "reference" : "ValueSet/MycoplasmaCodes"
      },
      "name" : "Mycoplasma Codes",
      "description" : "Mycoplasma Codes",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-OncologyPatientCodes.html"
      }],
      "reference" : {
        "reference" : "ValueSet/OncologyPatientCodes"
      },
      "name" : "OncologyPatient Codes",
      "description" : "OncologyPatient Codes",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-OtherCodes.html"
      }],
      "reference" : {
        "reference" : "ValueSet/OtherCodes"
      },
      "name" : "Other Codes",
      "description" : "Other Codes",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-PregnancyCodes.html"
      }],
      "reference" : {
        "reference" : "ValueSet/PregnancyCodes"
      },
      "name" : "Pregnancy Codes",
      "description" : "Pregnancy Codes - used for EHRs to consider pregnancy status",
      "exampleBoolean" : false,
      "groupingId" : "Antimicrobiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-PSAScreeningRiskFactors.html"
      }],
      "reference" : {
        "reference" : "Questionnaire/PSAScreeningRiskFactors"
      },
      "name" : "Prostate cancer risk factors (GP assessment)",
      "description" : "The GP's assessment of prostate cancer risk factors, needed to decide on PSA screening. Each answer is extracted as an Observation with code psa-risk-factors (SDC observation-based extraction).",
      "exampleBoolean" : false,
      "groupingId" : "ScreeningL3"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ActivityDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ActivityDefinition-PSAMessageDeferMonitoring.html"
      }],
      "reference" : {
        "reference" : "ActivityDefinition/PSAMessageDeferMonitoring"
      },
      "name" : "PSA in the last 2 years",
      "description" : "Message to the GP: a PSA result from the last 2 years is on file, so no new screening test; the monitoring rule PSA-MON-001 applies.",
      "exampleBoolean" : false,
      "groupingId" : "ScreeningL3"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Parameters"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Parameters-psa-1-apply.html"
      }],
      "reference" : {
        "reference" : "Parameters/psa-1-apply"
      },
      "name" : "PSA screening - S1 - $apply input parameters",
      "description" : "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - $apply input parameters",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CommunicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CommunicationRequest-psa-1-sdm.html"
      }],
      "reference" : {
        "reference" : "CommunicationRequest/psa-1-sdm"
      },
      "name" : "PSA screening - S1 - Expected CommunicationRequest: shared decision-making",
      "description" : "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - Expected CommunicationRequest: shared decision-making",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseCommunicationRequest",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RequestGroup"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RequestGroup-psa-1-response-group.html"
      }],
      "reference" : {
        "reference" : "RequestGroup/psa-1-response-group"
      },
      "name" : "PSA screening - S1 - Expected RequestGroup (A_OFFER_GEN)",
      "description" : "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - Expected RequestGroup (A_OFFER_GEN)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-1-response.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-1-response"
      },
      "name" : "PSA screening - S1 - Expected response Bundle (A_OFFER_GEN)",
      "description" : "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - Expected response Bundle (A_OFFER_GEN)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ServiceRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ServiceRequest-psa-1-psa-test.html"
      }],
      "reference" : {
        "reference" : "ServiceRequest/psa-1-psa-test"
      },
      "name" : "PSA screening - S1 - Expected ServiceRequest: PSA test",
      "description" : "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - Expected ServiceRequest: PSA test",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseServiceRequest",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-psa-1-risk-factors.html"
      }],
      "reference" : {
        "reference" : "Observation/psa-1-risk-factors"
      },
      "name" : "PSA screening - S1 - Observation: risk factors - No prostate cancer risk factors",
      "description" : "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - Observation: risk factors - No prostate cancer risk factors",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-psa-1-patient.html"
      }],
      "reference" : {
        "reference" : "Patient/psa-1-patient"
      },
      "name" : "PSA screening - S1 - Patient",
      "description" : "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - Patient",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-1-request.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-1-request"
      },
      "name" : "PSA screening - S1 - Request Bundle",
      "description" : "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - Request Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Parameters"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Parameters-psa-2-apply.html"
      }],
      "reference" : {
        "reference" : "Parameters/psa-2-apply"
      },
      "name" : "PSA screening - S2 - $apply input parameters",
      "description" : "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - $apply input parameters",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RequestGroup"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RequestGroup-psa-2-response-group.html"
      }],
      "reference" : {
        "reference" : "RequestGroup/psa-2-response-group"
      },
      "name" : "PSA screening - S2 - Expected RequestGroup (A_OFFER_HR)",
      "description" : "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Expected RequestGroup (A_OFFER_HR)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-2-response.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-2-response"
      },
      "name" : "PSA screening - S2 - Expected response Bundle (A_OFFER_HR)",
      "description" : "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Expected response Bundle (A_OFFER_HR)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ServiceRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ServiceRequest-psa-2-psa-test.html"
      }],
      "reference" : {
        "reference" : "ServiceRequest/psa-2-psa-test"
      },
      "name" : "PSA screening - S2 - Expected ServiceRequest: PSA test",
      "description" : "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Expected ServiceRequest: PSA test",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseServiceRequest",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-psa-2-psa-result.html"
      }],
      "reference" : {
        "reference" : "Observation/psa-2-psa-result"
      },
      "name" : "PSA screening - S2 - Observation: PSA result of 2022-03-15",
      "description" : "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Observation: PSA result of 2022-03-15",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-psa-2-risk-factors.html"
      }],
      "reference" : {
        "reference" : "Observation/psa-2-risk-factors"
      },
      "name" : "PSA screening - S2 - Observation: risk factors - First-degree relative with prostate cancer diagnosed before 60",
      "description" : "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Observation: risk factors - First-degree relative with prostate cancer diagnosed before 60",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-psa-2-patient.html"
      }],
      "reference" : {
        "reference" : "Patient/psa-2-patient"
      },
      "name" : "PSA screening - S2 - Patient",
      "description" : "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Patient",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-2-request.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-2-request"
      },
      "name" : "PSA screening - S2 - Request Bundle",
      "description" : "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Request Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Parameters"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Parameters-psa-3-apply.html"
      }],
      "reference" : {
        "reference" : "Parameters/psa-3-apply"
      },
      "name" : "PSA screening - S3 - $apply input parameters",
      "description" : "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - $apply input parameters",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CommunicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CommunicationRequest-psa-3-advice.html"
      }],
      "reference" : {
        "reference" : "CommunicationRequest/psa-3-advice"
      },
      "name" : "PSA screening - S3 - Expected CommunicationRequest: Average risk, 45-54: not indicated",
      "description" : "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Expected CommunicationRequest: Average risk, 45-54: not indicated",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseCommunicationRequest",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RequestGroup"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RequestGroup-psa-3-response-group.html"
      }],
      "reference" : {
        "reference" : "RequestGroup/psa-3-response-group"
      },
      "name" : "PSA screening - S3 - Expected RequestGroup (A_NOT_INDICATED)",
      "description" : "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Expected RequestGroup (A_NOT_INDICATED)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-3-response.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-3-response"
      },
      "name" : "PSA screening - S3 - Expected response Bundle (A_NOT_INDICATED)",
      "description" : "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Expected response Bundle (A_NOT_INDICATED)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-psa-3-risk-factors.html"
      }],
      "reference" : {
        "reference" : "Observation/psa-3-risk-factors"
      },
      "name" : "PSA screening - S3 - Observation: risk factors - No prostate cancer risk factors",
      "description" : "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Observation: risk factors - No prostate cancer risk factors",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-psa-3-patient.html"
      }],
      "reference" : {
        "reference" : "Patient/psa-3-patient"
      },
      "name" : "PSA screening - S3 - Patient",
      "description" : "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Patient",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-3-request.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-3-request"
      },
      "name" : "PSA screening - S3 - Request Bundle",
      "description" : "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Request Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Parameters"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Parameters-psa-4-apply.html"
      }],
      "reference" : {
        "reference" : "Parameters/psa-4-apply"
      },
      "name" : "PSA screening - S4 - $apply input parameters",
      "description" : "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - $apply input parameters",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CommunicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CommunicationRequest-psa-4-advice.html"
      }],
      "reference" : {
        "reference" : "CommunicationRequest/psa-4-advice"
      },
      "name" : "PSA screening - S4 - Expected CommunicationRequest: PSA in the last 2 years: PSA-MON-001 applies",
      "description" : "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - Expected CommunicationRequest: PSA in the last 2 years: PSA-MON-001 applies",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseCommunicationRequest",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RequestGroup"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RequestGroup-psa-4-response-group.html"
      }],
      "reference" : {
        "reference" : "RequestGroup/psa-4-response-group"
      },
      "name" : "PSA screening - S4 - Expected RequestGroup (A_DEFER_MON)",
      "description" : "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - Expected RequestGroup (A_DEFER_MON)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-4-response.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-4-response"
      },
      "name" : "PSA screening - S4 - Expected response Bundle (A_DEFER_MON)",
      "description" : "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - Expected response Bundle (A_DEFER_MON)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-psa-4-psa-result.html"
      }],
      "reference" : {
        "reference" : "Observation/psa-4-psa-result"
      },
      "name" : "PSA screening - S4 - Observation: PSA result of 2025-06-10",
      "description" : "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - Observation: PSA result of 2025-06-10",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-psa-4-risk-factors.html"
      }],
      "reference" : {
        "reference" : "Observation/psa-4-risk-factors"
      },
      "name" : "PSA screening - S4 - Observation: risk factors - No prostate cancer risk factors",
      "description" : "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - Observation: risk factors - No prostate cancer risk factors",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-psa-4-patient.html"
      }],
      "reference" : {
        "reference" : "Patient/psa-4-patient"
      },
      "name" : "PSA screening - S4 - Patient",
      "description" : "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - Patient",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-4-request.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-4-request"
      },
      "name" : "PSA screening - S4 - Request Bundle",
      "description" : "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - Request Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Parameters"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Parameters-psa-5-apply.html"
      }],
      "reference" : {
        "reference" : "Parameters/psa-5-apply"
      },
      "name" : "PSA screening - S5 - $apply input parameters",
      "description" : "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - $apply input parameters",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CommunicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CommunicationRequest-psa-5-advice.html"
      }],
      "reference" : {
        "reference" : "CommunicationRequest/psa-5-advice"
      },
      "name" : "PSA screening - S5 - Expected CommunicationRequest: PSA in the last 2 years: PSA-MON-001 applies",
      "description" : "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Expected CommunicationRequest: PSA in the last 2 years: PSA-MON-001 applies",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseCommunicationRequest",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RequestGroup"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RequestGroup-psa-5-response-group.html"
      }],
      "reference" : {
        "reference" : "RequestGroup/psa-5-response-group"
      },
      "name" : "PSA screening - S5 - Expected RequestGroup (A_DEFER_MON)",
      "description" : "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Expected RequestGroup (A_DEFER_MON)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-5-response.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-5-response"
      },
      "name" : "PSA screening - S5 - Expected response Bundle (A_DEFER_MON)",
      "description" : "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Expected response Bundle (A_DEFER_MON)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-psa-5-psa-result.html"
      }],
      "reference" : {
        "reference" : "Observation/psa-5-psa-result"
      },
      "name" : "PSA screening - S5 - Observation: PSA result of 2025-06-10",
      "description" : "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Observation: PSA result of 2025-06-10",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-psa-5-risk-factors.html"
      }],
      "reference" : {
        "reference" : "Observation/psa-5-risk-factors"
      },
      "name" : "PSA screening - S5 - Observation: risk factors - BRCA2 carrier",
      "description" : "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Observation: risk factors - BRCA2 carrier",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-psa-5-patient.html"
      }],
      "reference" : {
        "reference" : "Patient/psa-5-patient"
      },
      "name" : "PSA screening - S5 - Patient",
      "description" : "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Patient",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-5-request.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-5-request"
      },
      "name" : "PSA screening - S5 - Request Bundle",
      "description" : "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Request Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Parameters"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Parameters-psa-6-apply.html"
      }],
      "reference" : {
        "reference" : "Parameters/psa-6-apply"
      },
      "name" : "PSA screening - S6 - $apply input parameters",
      "description" : "PSA screening - scenario 6: Man aged 62 with prostate cancer - $apply input parameters",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Condition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Condition-psa-6-prostate-cancer.html"
      }],
      "reference" : {
        "reference" : "Condition/psa-6-prostate-cancer"
      },
      "name" : "PSA screening - S6 - Condition: prostate cancer",
      "description" : "PSA screening - scenario 6: Man aged 62 with prostate cancer - Condition: prostate cancer",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RequestGroup"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RequestGroup-psa-6-response-group.html"
      }],
      "reference" : {
        "reference" : "RequestGroup/psa-6-response-group"
      },
      "name" : "PSA screening - S6 - Expected RequestGroup (NOT_TRIGGERED)",
      "description" : "PSA screening - scenario 6: Man aged 62 with prostate cancer - Expected RequestGroup (NOT_TRIGGERED)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-6-response.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-6-response"
      },
      "name" : "PSA screening - S6 - Expected response Bundle (NOT_TRIGGERED)",
      "description" : "PSA screening - scenario 6: Man aged 62 with prostate cancer - Expected response Bundle (NOT_TRIGGERED)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-psa-6-risk-factors.html"
      }],
      "reference" : {
        "reference" : "Observation/psa-6-risk-factors"
      },
      "name" : "PSA screening - S6 - Observation: risk factors - No prostate cancer risk factors",
      "description" : "PSA screening - scenario 6: Man aged 62 with prostate cancer - Observation: risk factors - No prostate cancer risk factors",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-psa-6-patient.html"
      }],
      "reference" : {
        "reference" : "Patient/psa-6-patient"
      },
      "name" : "PSA screening - S6 - Patient",
      "description" : "PSA screening - scenario 6: Man aged 62 with prostate cancer - Patient",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-6-request.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-6-request"
      },
      "name" : "PSA screening - S6 - Request Bundle",
      "description" : "PSA screening - scenario 6: Man aged 62 with prostate cancer - Request Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Parameters"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Parameters-psa-7-apply.html"
      }],
      "reference" : {
        "reference" : "Parameters/psa-7-apply"
      },
      "name" : "PSA screening - S7 - $apply input parameters",
      "description" : "PSA screening - scenario 7: Man aged 70, average risk, no PSA on file - $apply input parameters",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RequestGroup"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RequestGroup-psa-7-response-group.html"
      }],
      "reference" : {
        "reference" : "RequestGroup/psa-7-response-group"
      },
      "name" : "PSA screening - S7 - Expected RequestGroup (NOT_TRIGGERED)",
      "description" : "PSA screening - scenario 7: Man aged 70, average risk, no PSA on file - Expected RequestGroup (NOT_TRIGGERED)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-7-response.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-7-response"
      },
      "name" : "PSA screening - S7 - Expected response Bundle (NOT_TRIGGERED)",
      "description" : "PSA screening - scenario 7: Man aged 70, average risk, no PSA on file - Expected response Bundle (NOT_TRIGGERED)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-psa-7-risk-factors.html"
      }],
      "reference" : {
        "reference" : "Observation/psa-7-risk-factors"
      },
      "name" : "PSA screening - S7 - Observation: risk factors - No prostate cancer risk factors",
      "description" : "PSA screening - scenario 7: Man aged 70, average risk, no PSA on file - Observation: risk factors - No prostate cancer risk factors",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-psa-7-patient.html"
      }],
      "reference" : {
        "reference" : "Patient/psa-7-patient"
      },
      "name" : "PSA screening - S7 - Patient",
      "description" : "PSA screening - scenario 7: Man aged 70, average risk, no PSA on file - Patient",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-7-request.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-7-request"
      },
      "name" : "PSA screening - S7 - Request Bundle",
      "description" : "PSA screening - scenario 7: Man aged 70, average risk, no PSA on file - Request Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Parameters"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Parameters-psa-8-apply.html"
      }],
      "reference" : {
        "reference" : "Parameters/psa-8-apply"
      },
      "name" : "PSA screening - S8 - $apply input parameters",
      "description" : "PSA screening - scenario 8: Woman aged 60 - $apply input parameters",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RequestGroup"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RequestGroup-psa-8-response-group.html"
      }],
      "reference" : {
        "reference" : "RequestGroup/psa-8-response-group"
      },
      "name" : "PSA screening - S8 - Expected RequestGroup (NOT_TRIGGERED)",
      "description" : "PSA screening - scenario 8: Woman aged 60 - Expected RequestGroup (NOT_TRIGGERED)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-8-response.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-8-response"
      },
      "name" : "PSA screening - S8 - Expected response Bundle (NOT_TRIGGERED)",
      "description" : "PSA screening - scenario 8: Woman aged 60 - Expected response Bundle (NOT_TRIGGERED)",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-psa-8-risk-factors.html"
      }],
      "reference" : {
        "reference" : "Observation/psa-8-risk-factors"
      },
      "name" : "PSA screening - S8 - Observation: risk factors - No prostate cancer risk factors",
      "description" : "PSA screening - scenario 8: Woman aged 60 - Observation: risk factors - No prostate cancer risk factors",
      "exampleBoolean" : true,
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-psa-8-patient.html"
      }],
      "reference" : {
        "reference" : "Patient/psa-8-patient"
      },
      "name" : "PSA screening - S8 - Patient",
      "description" : "PSA screening - scenario 8: Woman aged 60 - Patient",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-psa-8-request.html"
      }],
      "reference" : {
        "reference" : "Bundle/psa-8-request"
      },
      "name" : "PSA screening - S8 - Request Bundle",
      "description" : "PSA screening - scenario 8: Woman aged 60 - Request Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle",
      "groupingId" : "Screening"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Library"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Library-PSAScreeningLogic.html"
      }],
      "reference" : {
        "reference" : "Library/PSAScreeningLogic"
      },
      "name" : "PSA Screening Logic",
      "description" : "Decision logic of PSA screening in CQL, from the draft PSA routing decision table (tree version 3b30e706-32a0-4e08-9e71-8e6e1f349dce, INT draft v1). One expression for each node of the decision tree (N1 to N4) and for each outcome code of PSSPSAScreeningOutcomes. Draft: not clinical guidance.",
      "exampleBoolean" : false,
      "groupingId" : "ScreeningL3"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "PlanDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "PlanDefinition-PSAScreeningRecommendation.html"
      },
      {
        "extension" : [{
          "url" : "type",
          "valueCode" : "Library"
        },
        {
          "url" : "id",
          "valueId" : "effective-data-requirements"
        },
        {
          "url" : "title",
          "valueString" : "Library"
        },
        {
          "url" : "description"
        }],
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/contained-resource-information"
      }],
      "reference" : {
        "reference" : "PlanDefinition/PSAScreeningRecommendation"
      },
      "name" : "PSA Screening Recommendation (computable)",
      "description" : "PSA screening as a computable recommendation (SMART Guidelines L3). Each outcome of the draft decision table is an action, applicable when the CQL expression of the same name in PSAScreeningLogic is true. When the GP's risk factor assessment is missing, the recommendation proposes the questionnaire PSAScreeningRiskFactors. Draft: not clinical guidance.",
      "exampleBoolean" : false,
      "groupingId" : "ScreeningL3"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ActivityDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ActivityDefinition-PSATest.html"
      }],
      "reference" : {
        "reference" : "ActivityDefinition/PSATest"
      },
      "name" : "PSA test",
      "description" : "Proposal of a PSA test.",
      "exampleBoolean" : false,
      "groupingId" : "ScreeningL3"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ActivityDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ActivityDefinition-PSATestEvery2Years.html"
      }],
      "reference" : {
        "reference" : "ActivityDefinition/PSATestEvery2Years"
      },
      "name" : "PSA test, every 2 years",
      "description" : "Proposal of a PSA test, to be repeated every 2 years.",
      "exampleBoolean" : false,
      "groupingId" : "ScreeningL3"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ActivityDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ActivityDefinition-PSAMessageNotIndicated.html"
      }],
      "reference" : {
        "reference" : "ActivityDefinition/PSAMessageNotIndicated"
      },
      "name" : "PSA testing not indicated",
      "description" : "Message to the GP: average risk, aged 45 to 54, a PSA test is not indicated.",
      "exampleBoolean" : false,
      "groupingId" : "ScreeningL3"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ActivityDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ActivityDefinition-PSASharedDecisionMaking.html"
      }],
      "reference" : {
        "reference" : "ActivityDefinition/PSASharedDecisionMaking"
      },
      "name" : "PSA testing: shared decision-making",
      "description" : "Message to the GP: discuss the benefits and harms of PSA testing with the patient before offering a test.",
      "exampleBoolean" : false,
      "groupingId" : "ScreeningL3"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSPatient.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSPatient"
      },
      "name" : "PSS anonymised Patient",
      "description" : "PSS anonymised Patient",
      "exampleBoolean" : false,
      "groupingId" : "Profiles"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-PSSBundleTags.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/PSSBundleTags"
      },
      "name" : "PSS Bundle Tags",
      "description" : "PSS Bundle Tags - Feedback, Recommendation",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSConsentModel.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSConsentModel"
      },
      "name" : "PSS Consent",
      "description" : "Consent statement about using PSS and agreeing with (or opting out of) the Terms and Conditions.",
      "exampleBoolean" : false,
      "groupingId" : "LogicalModels"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSDataAcquisitionForm.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSDataAcquisitionForm"
      },
      "name" : "PSS Data Acquisition Form",
      "description" : "The PSS Data Acquisition Form is used to inform what data needs to be acquired and provided to the PSS system.",
      "exampleBoolean" : false,
      "groupingId" : "Profiles"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-pss-exception-codes.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/pss-exception-codes"
      },
      "name" : "PSS Exception Codes",
      "description" : "Exception codes for Patient Summary (PSS) processing.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-pss-exception-valueset.html"
      }],
      "reference" : {
        "reference" : "ValueSet/pss-exception-valueset"
      },
      "name" : "PSS Exception ValueSet",
      "description" : "ValueSet including exception codes for Patient Summary (PSS).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSFeedbackModel.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSFeedbackModel"
      },
      "name" : "PSS Feedback",
      "description" : "Feedback containing the acceptance of the PSS results.",
      "exampleBoolean" : false,
      "groupingId" : "LogicalModels"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSFeedbackBundle.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSFeedbackBundle"
      },
      "name" : "PSS Feedback Bundle",
      "description" : "The PSS Response Bundle is used to return data from the PSS system.",
      "exampleBoolean" : false,
      "groupingId" : "Feedback"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-PSSFeedbackReasonsVS.html"
      }],
      "reference" : {
        "reference" : "ValueSet/PSSFeedbackReasonsVS"
      },
      "name" : "PSS Feedback Code Reasons",
      "description" : "Feedback code reasons for PSS",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-PSSFeedbackCodesVS.html"
      }],
      "reference" : {
        "reference" : "ValueSet/PSSFeedbackCodesVS"
      },
      "name" : "PSS Feedback Codes",
      "description" : "Feedback codes for PSS",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-PSSFeedbackCodes.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/PSSFeedbackCodes"
      },
      "name" : "PSS Feedback Codes",
      "description" : "Feedback codes for PSS",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "OperationDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "OperationDefinition-feedback.html"
      }],
      "reference" : {
        "reference" : "OperationDefinition/feedback"
      },
      "name" : "PSS Feedback Operation Definition",
      "description" : "Operation to provide feedback on PSS suggestions",
      "exampleBoolean" : false,
      "groupingId" : "Feedback"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-FeedbackTask.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/FeedbackTask"
      },
      "name" : "PSS Feedback Task",
      "description" : "Task to collect feedback on PSS suggestions",
      "exampleBoolean" : false,
      "groupingId" : "Feedback"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSMedicationRequest.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSMedicationRequest"
      },
      "name" : "PSS MedicationRequest Task",
      "description" : "PSS MedicationRequest - using anonymised patient",
      "exampleBoolean" : false,
      "groupingId" : "Profiles"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-PSSProstateTumourVS.html"
      }],
      "reference" : {
        "reference" : "ValueSet/PSSProstateTumourVS"
      },
      "name" : "PSS Prostate Tumour Diagnoses",
      "description" : "Diagnoses of a prostate tumour. A patient with such a diagnosis is outside the PSA screening recommendation. Draft seed (VS_prostate_tumour), not verified.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-PSSProviderCapabilityStatement.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/PSSProviderCapabilityStatement"
      },
      "name" : "PSS Provider System Capability Statement",
      "description" : "CapabilityStatement for PSS provider systems.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-PSSPSARiskFactorsVS.html"
      }],
      "reference" : {
        "reference" : "ValueSet/PSSPSARiskFactorsVS"
      },
      "name" : "PSS PSA Risk Factors",
      "description" : "Values of the GP's assessment of prostate cancer risk factors (Observation code psa-risk-factors).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-PSSPSAScreeningOutcomesVS.html"
      }],
      "reference" : {
        "reference" : "ValueSet/PSSPSAScreeningOutcomesVS"
      },
      "name" : "PSS PSA Screening Outcomes",
      "description" : "Outcomes of the PSA screening recommendation.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-PSSPSAScreeningOutcomes.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/PSSPSAScreeningOutcomes"
      },
      "name" : "PSS PSA Screening Outcomes",
      "description" : "Outcomes of the PSA screening recommendation (GetPSARecommendations), as defined in the draft PSA routing decision table. The property outcomeType tells whether an outcome is advice to act (ACTION), advice not to act now (SUPPRESS) or a case where the recommendation does not apply (NOT_TRIGGERED). Draft labels, shown as authored; not clinical guidance.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-PSSPSATestVS.html"
      }],
      "reference" : {
        "reference" : "ValueSet/PSSPSATestVS"
      },
      "name" : "PSS PSA Tests",
      "description" : "Laboratory tests that measure prostate-specific antigen (PSA). Draft seed, not verified.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSQuestionnaireTask.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSQuestionnaireTask"
      },
      "name" : "PSS Questionnaire Task",
      "description" : "PSS Task for Questionnaire - using anonymised patient",
      "exampleBoolean" : false,
      "groupingId" : "Profiles"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSStructuredRating.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSStructuredRating"
      },
      "name" : "PSS Rating Extension",
      "description" : "A clinician-friendly rating, or score, for the recommendation; patient-friendly if the recommendation is patient-facing.",
      "exampleBoolean" : false,
      "groupingId" : "Extensions"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSRelevantAge.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSRelevantAge"
      },
      "name" : "PSS Relevant Patient Age",
      "description" : "The approximate, relevant age of the patient at the time of the search.",
      "exampleBoolean" : false,
      "groupingId" : "Extensions"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSRequest.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSRequest"
      },
      "name" : "PSS Request",
      "description" : "Request for PSS (Prescriber Support System) results.",
      "exampleBoolean" : false,
      "groupingId" : "LogicalModels"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSRequestBundle.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSRequestBundle"
      },
      "name" : "PSS Request Bundle",
      "description" : "The PSS Request Data Bundle is used to request data from the PSS system.",
      "exampleBoolean" : false,
      "groupingId" : "Profiles"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSResponse.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSResponse"
      },
      "name" : "PSS Response",
      "description" : "Response containing the results from the PSS.",
      "exampleBoolean" : false,
      "groupingId" : "LogicalModels"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSResponseBundle.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSResponseBundle"
      },
      "name" : "PSS Response Bundle",
      "description" : "The PSS Response Bundle is used to return data from the PSS system.",
      "exampleBoolean" : false,
      "groupingId" : "Profiles"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSResponseCommunicationRequest.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSResponseCommunicationRequest"
      },
      "name" : "PSS Response Communication Request",
      "description" : "All PSS responses contain a PSS Communication Request conformant to this profile.",
      "exampleBoolean" : false,
      "groupingId" : "Profiles"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSResponseMedicationRequest.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSResponseMedicationRequest"
      },
      "name" : "PSS Response Medication Request",
      "description" : "The PSS Response Medication Request is used when the PSS system returns a MedicationRequest",
      "exampleBoolean" : false,
      "groupingId" : "Profiles"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSResponseRequestGroup.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSResponseRequestGroup"
      },
      "name" : "PSS Response Request Group",
      "description" : "All PSS responses contain a PSS RequestGroup conformant to this profile.",
      "exampleBoolean" : false,
      "groupingId" : "Profiles"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-PSSResponseServiceRequest.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/PSSResponseServiceRequest"
      },
      "name" : "PSS Response Service Request",
      "description" : "The PSS Response Service Request is used when the PSS system returns a ServiceRequest",
      "exampleBoolean" : false,
      "groupingId" : "Profiles"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-PSSScreeningCodes.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/PSSScreeningCodes"
      },
      "name" : "PSS Screening Codes",
      "description" : "Codes for screening data that the EHR sends to PSS and that have no code in a standard terminology yet: the GP's assessment of risk factors. Draft seed codes, not verified.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-PSSQSIConditions.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/PSSQSIConditions"
      },
      "name" : "PSS-QSI condition codes",
      "description" : "Condition codes from the QSI system",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-PSSQSIProcedures.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/PSSQSIProcedures"
      },
      "name" : "PSS-QSI procedure codes",
      "description" : "Procedure codes from the QSI system",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-PSSaFeedbackReasons.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/PSSaFeedbackReasons"
      },
      "name" : "PSSa Feedback Code Reasons",
      "description" : "Feedback code reasons for PSS antimicrobial",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-PSSrFeedbackReasons.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/PSSrFeedbackReasons"
      },
      "name" : "PSSr Feedback Code Reasons",
      "description" : "Feedback code reasons for PSS radiology",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-radiology-getdiagnoses.html"
      }],
      "reference" : {
        "reference" : "Bundle/radiology-getdiagnoses"
      },
      "name" : "Radiology - S1 Get Diagnoses - Request - 1. Bundle",
      "description" : "Radiology - S1 Get Diagnoses - Request - 1. Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle",
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-ataxia.html"
      }],
      "reference" : {
        "reference" : "Observation/ataxia"
      },
      "name" : "Radiology - S1 Get Diagnoses - Request - 1.1. Observed data",
      "description" : "Radiology - S1 Get Diagnoses - Request - 1.1. Observed data",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ServiceRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ServiceRequest-ct-head-wo-iv-contrast.html"
      }],
      "reference" : {
        "reference" : "ServiceRequest/ct-head-wo-iv-contrast"
      },
      "name" : "Radiology - S1 Get Diagnoses - Request - 1.3 Original suggestion - CT head wo IV contrast",
      "description" : "Radiology - S1 Get Recommendations - Request - 1.3 Original suggestion - CT head wo IV contrast",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-radiology-getdiagnoses-response.html"
      }],
      "reference" : {
        "reference" : "Bundle/radiology-getdiagnoses-response"
      },
      "name" : "Radiology - S1 Get Diagnoses - Response - 1. Bundle",
      "description" : "Radiology - S1 Get Diagnoses - Response - 1. Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RequestGroup"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RequestGroup-30551ce1-5a28-4356-b684-3e639094ad08.html"
      }],
      "reference" : {
        "reference" : "RequestGroup/30551ce1-5a28-4356-b684-3e639094ad08"
      },
      "name" : "Radiology - S1 Get Diagnoses - Response - 1.1. RequestGroup with options",
      "description" : "Radiology - S1 Get Diagnoses - Response - 1.1. RequestGroup with options",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-54aad964-ad8a-4985-8ff1-3b09d707ee1e.html"
      }],
      "reference" : {
        "reference" : "Task/54aad964-ad8a-4985-8ff1-3b09d707ee1e"
      },
      "name" : "Radiology - S1 Get Diagnoses - Response - 1.10. Task to propose diagnosis - Post-trauma ataxia",
      "description" : "Radiology - S1 Get Diagnoses - Response - 1.10. Task to propose diagnosis - Post-trauma ataxia",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Condition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Condition-b90ca57a-1ae5-4ff6-8dce-48488660ea65.html"
      }],
      "reference" : {
        "reference" : "Condition/b90ca57a-1ae5-4ff6-8dce-48488660ea65"
      },
      "name" : "Radiology - S1 Get Diagnoses - Response - 1.11. Diagnosis - Post-trauma ataxia",
      "description" : "Radiology - S1 Get Diagnoses - Response - 1.11. Diagnosis - Post-trauma ataxia",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-1cdd5aab-1d4d-4965-bbe1-c851698d07f0.html"
      }],
      "reference" : {
        "reference" : "Task/1cdd5aab-1d4d-4965-bbe1-c851698d07f0"
      },
      "name" : "Radiology - S1 Get Diagnoses - Response - 1.2. Task to propose diagnosis - Stroke",
      "description" : "Radiology - S1 Get Diagnoses - Response - 1.2. Task to propose diagnosis - Stroke",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Condition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Condition-287e8fe2-3e83-44bd-92e7-962bc90b6d67.html"
      }],
      "reference" : {
        "reference" : "Condition/287e8fe2-3e83-44bd-92e7-962bc90b6d67"
      },
      "name" : "Radiology - S1 Get Diagnoses - Response - 1.3. Diagnosis - Stroke",
      "description" : "Radiology - S1 Get Diagnoses - Response - 1.3. Diagnosis - Stroke",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-db2698ba-cd0b-4c08-b57c-868ab5b95af6.html"
      }],
      "reference" : {
        "reference" : "Task/db2698ba-cd0b-4c08-b57c-868ab5b95af6"
      },
      "name" : "Radiology - S1 Get Diagnoses - Response - 1.4. Task to propose diagnosis - Infection",
      "description" : "Radiology - S1 Get Diagnoses - Response - 1.4. Task to propose diagnosis - Infection",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Condition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Condition-5f3aafb8-643c-4ed5-ad54-199939e7b2d1.html"
      }],
      "reference" : {
        "reference" : "Condition/5f3aafb8-643c-4ed5-ad54-199939e7b2d1"
      },
      "name" : "Radiology - S1 Get Diagnoses - Response - 1.5. Diagnosis - Infection",
      "description" : "Radiology - S1 Get Diagnoses - Response - 1.5. Diagnosis - Infection",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-30551ce1-5a28-4356-b684-3e639094ad11.html"
      }],
      "reference" : {
        "reference" : "Task/30551ce1-5a28-4356-b684-3e639094ad11"
      },
      "name" : "Radiology - S1 Get Diagnoses - Response - 1.6. Task to propose diagnosis - Head trauma",
      "description" : "Radiology - S1 Get Diagnoses - Response - 1.6. Task to propose diagnosis - Head trauma",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Condition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Condition-30551ce1-5a28-4356-b684-4e639094ad11.html"
      }],
      "reference" : {
        "reference" : "Condition/30551ce1-5a28-4356-b684-4e639094ad11"
      },
      "name" : "Radiology - S1 Get Diagnoses - Response - 1.7. Diagnosis - Head trauma",
      "description" : "Radiology - S1 Get Diagnoses - Response - 1.7. Diagnosis - Head trauma",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-cfdfee5b-1db1-43fe-af72-4ea54b4e1a16.html"
      }],
      "reference" : {
        "reference" : "Task/cfdfee5b-1db1-43fe-af72-4ea54b4e1a16"
      },
      "name" : "Radiology - S1 Get Diagnoses - Response - 1.8. Task to propose diagnosis - Chronic or slow progression-ataxia",
      "description" : "Radiology - S1 Get Diagnoses - Response - 1.8 Task to propose diagnosis - Chronic or slow progression-ataxia",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Condition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Condition-72d3ced6-5133-4042-931e-04284c9f4283.html"
      }],
      "reference" : {
        "reference" : "Condition/72d3ced6-5133-4042-931e-04284c9f4283"
      },
      "name" : "Radiology - S1 Get Diagnoses - Response - 1.9. Diagnosis - Chronic or slow progression-ataxia",
      "description" : "Radiology - S1 Get Diagnoses - Response - 1.9. Diagnosis - Chronic or slow progression-ataxia",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-getrecommendations-data3.html"
      }],
      "reference" : {
        "reference" : "Bundle/getrecommendations-data3"
      },
      "name" : "Radiology - S3 Get Recommendations - Request- 1. request Bundle",
      "description" : "Radiology - S3 Get Recommendations - Request - 1. request Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRequestBundle",
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Condition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Condition-pss-30551ce1-5a28-4356-b684-4e639094ad11.html"
      }],
      "reference" : {
        "reference" : "Condition/pss-30551ce1-5a28-4356-b684-4e639094ad11"
      },
      "name" : "Radiology - S3 Get Recommendations - Request- 1.1. Initial diagnosis of head trauma",
      "description" : "Radiology - S3 Get Recommendations - Request- 1.1. Initial diagnosis of head trauma",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ServiceRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ServiceRequest-pss-ct-head-wo-iv-contrast.html"
      }],
      "reference" : {
        "reference" : "ServiceRequest/pss-ct-head-wo-iv-contrast"
      },
      "name" : "Radiology - S3 Get Recommendations - Request- 1.2 Scored procedure from initially considered: CT head wo IV contrast",
      "description" : "Radiology - S3 Get Recommendations - Request- 1.2. Initially considered procedure: CT head wo IV contrast",
      "exampleBoolean" : true,
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-getrecommendations-r-response.html"
      }],
      "reference" : {
        "reference" : "Bundle/getrecommendations-r-response"
      },
      "name" : "Radiology - S3 Get Recommendations - Response - 1. Bundle",
      "description" : "Radiology - S3 Get Recommendations - Response - 1. Bundle",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseBundle",
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RequestGroup"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RequestGroup-getrecommendations-r-response-1.html"
      }],
      "reference" : {
        "reference" : "RequestGroup/getrecommendations-r-response-1"
      },
      "name" : "Radiology - S3 Get Recommendations - Response - 1.1. RequestGroup",
      "description" : "Radiology - S3 Get Recommendations - Response - 1.1. RequestGroup",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseRequestGroup",
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ServiceRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ServiceRequest-30551ce1-5a28-4356-b684-1e639094ad23.html"
      }],
      "reference" : {
        "reference" : "ServiceRequest/30551ce1-5a28-4356-b684-1e639094ad23"
      },
      "name" : "Radiology - S3 Get Recommendations - Response - 1.2 Scored procedure option 1 (original suggestion) - CT head wo IV contrast",
      "description" : "Radiology - S3 Get Recommendations - Response - 1.2 Scored procedure option 1 (original suggestion) - CT head wo IV contrast",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseServiceRequest",
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ServiceRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ServiceRequest-30551ce1-5a28-4356-b684-1e639094ad22.html"
      }],
      "reference" : {
        "reference" : "ServiceRequest/30551ce1-5a28-4356-b684-1e639094ad22"
      },
      "name" : "Radiology - S3 Get Recommendations - Response - 1.3 Scored procedure option 3 - CT head wo/w iv contrast",
      "description" : "Radiology - S3 Get Recommendations - Response - 1.3 Scored procedure option 3 - CT head wo/w iv contrast",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseServiceRequest",
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ServiceRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ServiceRequest-30551ce1-5a28-4356-b684-1e639044ad77.html"
      }],
      "reference" : {
        "reference" : "ServiceRequest/30551ce1-5a28-4356-b684-1e639044ad77"
      },
      "name" : "Radiology - S3 Get Recommendations - Response - 1.4 Scored procedure option 2 - MR head wo iv contrast",
      "description" : "Radiology - S3 Get Recommendations - Response - 1.4 Scored procedure option 2 - MR head wo iv contrast",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSResponseServiceRequest",
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-task-accepted-green-r.html"
      }],
      "reference" : {
        "reference" : "Task/task-accepted-green-r"
      },
      "name" : "Radiology - Select green recommendation",
      "description" : "Prescriber selects a green recommendation",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/FeedbackTask",
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-task-accepted-orange-r.html"
      }],
      "reference" : {
        "reference" : "Task/task-accepted-orange-r"
      },
      "name" : "Radiology - Select orange recommendation",
      "description" : "Prescriber selects an orange recommendation",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/FeedbackTask",
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-task-accepted-other-r.html"
      }],
      "reference" : {
        "reference" : "Task/task-accepted-other-r"
      },
      "name" : "Radiology - Select other recommendation",
      "description" : "Prescriber selects an other recommendation",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/FeedbackTask",
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-radiology-feedback.html"
      }],
      "reference" : {
        "reference" : "Bundle/radiology-feedback"
      },
      "name" : "Radiology feedback",
      "description" : "Feedback Bundle example - Radiology. Posted directly as the body of $feedback; each Task carries the PSS ID in Task.groupIdentifier.",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSFeedbackBundle",
      "groupingId" : "Radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "SearchParameter"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "SearchParameter-requestgroup-action.html"
      }],
      "reference" : {
        "reference" : "SearchParameter/requestgroup-action"
      },
      "name" : "requestgroup-action",
      "description" : "Resources referenced anywhere in RequestGroup.action[*.].resource (supports one level of nested actions).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-task-accepted-green.html"
      }],
      "reference" : {
        "reference" : "Task/task-accepted-green"
      },
      "name" : "task-accepted-green",
      "description" : "Example feedback task - accepted recommendation for a green task.",
      "exampleCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/FeedbackTask"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-26491cef-c5c7-4c5f-b10b-839e938f6b3e.html"
      }],
      "reference" : {
        "reference" : "Questionnaire/26491cef-c5c7-4c5f-b10b-839e938f6b3e"
      },
      "name" : "Terms and Conditions Consent Form",
      "description" : "Terms and Conditions Consent Form",
      "exampleBoolean" : true,
      "groupingId" : "Common-resources"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-TrichomonasCodes.html"
      }],
      "reference" : {
        "reference" : "ValueSet/TrichomonasCodes"
      },
      "name" : "Trichomonas Codes",
      "description" : "Trichomonas Codes",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-PSSRatingTypesVS.html"
      }],
      "reference" : {
        "reference" : "ValueSet/PSSRatingTypesVS"
      },
      "name" : "Types of rating provided by the PSS system",
      "description" : "ValueSet - Types of rating provided by the PSS system",
      "exampleBoolean" : false
    }],
    "page" : {
      "nameUrl" : "toc.html",
      "title" : "Table of Contents",
      "generation" : "html",
      "page" : [{
        "nameUrl" : "index.html",
        "title" : "Home",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "functional-overview.html",
        "title" : "Functional Overview",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "overview.html",
        "title" : "Overview",
        "generation" : "markdown",
        "page" : [{
          "nameUrl" : "screening.html",
          "title" : "Screening",
          "generation" : "markdown",
          "page" : [{
            "nameUrl" : "screening-l3.html",
            "title" : "PSA screening as a computable guideline",
            "generation" : "markdown"
          }]
        }]
      },
      {
        "nameUrl" : "services.html",
        "title" : "Overview of PSS services",
        "generation" : "markdown",
        "page" : [{
          "nameUrl" : "radiology.html",
          "title" : "Radiology",
          "generation" : "markdown"
        },
        {
          "nameUrl" : "antimicrobiology.html",
          "title" : "Antimicrobiology",
          "generation" : "markdown"
        }]
      },
      {
        "nameUrl" : "changes.html",
        "title" : "Changes",
        "generation" : "html"
      },
      {
        "nameUrl" : "downloads.html",
        "title" : "Downloads",
        "generation" : "html"
      }]
    },
    "parameter" : [{
      "code" : "path-resource",
      "value" : "input/capabilities"
    },
    {
      "code" : "path-resource",
      "value" : "input/examples"
    },
    {
      "code" : "path-resource",
      "value" : "input/extensions"
    },
    {
      "code" : "path-resource",
      "value" : "input/models"
    },
    {
      "code" : "path-resource",
      "value" : "input/operations"
    },
    {
      "code" : "path-resource",
      "value" : "input/profiles"
    },
    {
      "code" : "path-resource",
      "value" : "input/resources"
    },
    {
      "code" : "path-resource",
      "value" : "input/vocabulary"
    },
    {
      "code" : "path-resource",
      "value" : "input/maps"
    },
    {
      "code" : "path-resource",
      "value" : "input/testing"
    },
    {
      "code" : "path-resource",
      "value" : "input/history"
    },
    {
      "code" : "path-resource",
      "value" : "fsh-generated/resources"
    },
    {
      "code" : "path-pages",
      "value" : "template/config"
    },
    {
      "code" : "path-pages",
      "value" : "input/assets"
    },
    {
      "code" : "path-pages",
      "value" : "input/images"
    },
    {
      "code" : "path-tx-cache",
      "value" : "input-cache/txcache"
    }]
  }
}

```
