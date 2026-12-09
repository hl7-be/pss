# PSA screening - S5 - Patient - Prescription Search Support v1.1.0

## Example Patient: PSA screening - S5 - Patient

Profile: [PSS anonymised Patient](StructureDefinition-PSSPatient.md)

 Male, DoB Unknown

-------

| | | | |
| :--- | :--- | :--- | :--- |
| Active: | true | Deceased: | false |
| [PSS Relevant Patient Age](StructureDefinition-PSSRelevantAge.md) | 58 years (Details: UCUM codea = 'a') | | |



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "psa-5-patient",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSPatient"]
  },
  "extension" : [{
    "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge",
    "valueAge" : {
      "value" : 58,
      "unit" : "years",
      "system" : "http://unitsofmeasure.org",
      "code" : "a"
    }
  }],
  "active" : true,
  "name" : [{
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/data-absent-reason",
      "valueCode" : "masked"
    }]
  }],
  "gender" : "male",
  "deceasedBoolean" : false
}

```
