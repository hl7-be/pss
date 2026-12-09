# Antimicrobial - Another option that is not in the recommendations - Prescription Search Support v1.1.0

## Example MedicationRequest: Antimicrobial - Another option that is not in the recommendations

Profile: [PSS MedicationRequest Task](StructureDefinition-PSSMedicationRequest.md)

**status**: Active

**intent**: Proposal

**medication**: Dequalinium

**subject**: [ Female, DoB Unknown](Patient-30551ce1-5a28-4356-b684-2e639094ad48.md)



## Resource Content

```json
{
  "resourceType" : "MedicationRequest",
  "id" : "alternative-request",
  "meta" : {
    "profile" : ["https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSMedicationRequest"]
  },
  "status" : "active",
  "intent" : "proposal",
  "medicationCodeableConcept" : {
    "coding" : [{
      "system" : "http://www.whocc.no/atc",
      "code" : "G01AC05",
      "display" : "Dequalinium"
    }]
  },
  "subject" : {
    "reference" : "Patient/30551ce1-5a28-4356-b684-2e639094ad48"
  }
}

```
