# PSS Relevant Patient Age - Prescription Search Support v1.1.0

## Extension: PSS Relevant Patient Age 

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [PSS anonymised Patient](StructureDefinition-PSSPatient.md)
* Examples for this Extension: [Bundle/any-service-no-consent-response-response](Bundle-any-service-no-consent-response-response.md), [Bundle/getdatatocollect-a-data](Bundle-getdatatocollect-a-data.md), [Bundle/getdatatocollect-a-response](Bundle-getdatatocollect-a-response.md), [Bundle/getrecommendations-a-data](Bundle-getrecommendations-a-data.md)... Show 39 more, [Bundle/getrecommendations-a-response](Bundle-getrecommendations-a-response.md), [Bundle/getrecommendations-data3](Bundle-getrecommendations-data3.md), [Bundle/getrecommendations-r-response](Bundle-getrecommendations-r-response.md), [Bundle/psa-1-request](Bundle-psa-1-request.md), [Bundle/psa-1-response](Bundle-psa-1-response.md), [Bundle/psa-2-request](Bundle-psa-2-request.md), [Bundle/psa-2-response](Bundle-psa-2-response.md), [Bundle/psa-3-request](Bundle-psa-3-request.md), [Bundle/psa-3-response](Bundle-psa-3-response.md), [Bundle/psa-4-request](Bundle-psa-4-request.md), [Bundle/psa-4-response](Bundle-psa-4-response.md), [Bundle/psa-5-request](Bundle-psa-5-request.md), [Bundle/psa-5-response](Bundle-psa-5-response.md), [Bundle/psa-6-request](Bundle-psa-6-request.md), [Bundle/psa-6-response](Bundle-psa-6-response.md), [Bundle/psa-7-request](Bundle-psa-7-request.md), [Bundle/psa-7-response](Bundle-psa-7-response.md), [Bundle/psa-8-request](Bundle-psa-8-request.md), [Bundle/psa-8-response](Bundle-psa-8-response.md), [Bundle/radiology-getdiagnoses-response](Bundle-radiology-getdiagnoses-response.md), [Bundle/radiology-getdiagnoses](Bundle-radiology-getdiagnoses.md), [Parameters/psa-1-apply](Parameters-psa-1-apply.md), [Parameters/psa-2-apply](Parameters-psa-2-apply.md), [Parameters/psa-3-apply](Parameters-psa-3-apply.md), [Parameters/psa-4-apply](Parameters-psa-4-apply.md), [Parameters/psa-5-apply](Parameters-psa-5-apply.md), [Parameters/psa-6-apply](Parameters-psa-6-apply.md), [Parameters/psa-7-apply](Parameters-psa-7-apply.md), [Parameters/psa-8-apply](Parameters-psa-8-apply.md), [Patient/30551ce1-5a28-4356-b684-2e639094ad48](Patient-30551ce1-5a28-4356-b684-2e639094ad48.md), [Patient/30551ce1-5a28-4356-b684-3e639094ad48](Patient-30551ce1-5a28-4356-b684-3e639094ad48.md), [Patient/psa-1-patient](Patient-psa-1-patient.md), [Patient/psa-2-patient](Patient-psa-2-patient.md), [Patient/psa-3-patient](Patient-psa-3-patient.md), [Patient/psa-4-patient](Patient-psa-4-patient.md), [Patient/psa-5-patient](Patient-psa-5-patient.md), [Patient/psa-6-patient](Patient-psa-6-patient.md), [Patient/psa-7-patient](Patient-psa-7-patient.md) and [Patient/psa-8-patient](Patient-psa-8-patient.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/hl7.fhir.be.pss|current/StructureDefinition/StructureDefinition-PSSRelevantAge.json)

### Formal Views of Extension Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-PSSRelevantAge.csv), [Excel](../StructureDefinition-PSSRelevantAge.xlsx), [Schematron](../StructureDefinition-PSSRelevantAge.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "PSSRelevantAge",
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.42.7"
  }],
  "version" : "1.1.0",
  "name" : "PSSRelevantAge",
  "title" : "PSS Relevant Patient Age",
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
  "description" : "The approximate, relevant age of the patient at the time of the search.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "BE",
      "display" : "Belgium"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  }],
  "kind" : "complex-type",
  "abstract" : false,
  "context" : [{
    "type" : "element",
    "expression" : "Patient"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "PSS Relevant Patient Age",
      "definition" : "The approximate, relevant age of the patient at the time of the search."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "type" : [{
        "code" : "Age"
      }]
    }]
  }
}

```
