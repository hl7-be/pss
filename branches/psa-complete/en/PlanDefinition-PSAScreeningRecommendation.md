# PSA Screening Recommendation (computable) - Prescription Search Support v1.1.0

## PlanDefinition: PSA Screening Recommendation (computable) (Experimental) 

* Metadata: Title
  * ?: PSA Screening Recommendation (computable)
* Metadata: Version
  * ?: 1.1.0
* Metadata: Identifier
  * ?: urn:oid:2.16.840.1.113883.2.51.22.2.34.6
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
* Metadata: Description
  * ?: PSA screening as a computable recommendation (SMART Guidelines L3). Each outcome of the draft decision table is an action, applicable when the CQL expression of the same name in PSAScreeningLogic is true. When the GP's risk factor assessment is missing, the recommendation proposes the questionnaire PSAScreeningRiskFactors. Draft: not clinical guidance.
* Metadata: Type
  * ?: [http://terminology.hl7.org/CodeSystem/plan-definition-type](http://terminology.hl7.org/7.5.0/CodeSystem-plan-definition-type.html)#eca-rule
* Metadata: PlanDefinition Action
* Metadata: Title
  * ?: Record the risk factor assessment
* Metadata: Description
  * ?: The GP's assessment of prostate cancer risk factors is not on file: PSA screening cannot be decided without it.
* Metadata: Code
  * ?: [https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes](CodeSystem-PSSScreeningCodes.md)#psa-risk-factors
* Metadata: Condition
  * ?: **Kind**: Applicability**Logic Definition**:[RISK_ASSESSMENT_NEEDED](#psascreeninglogic-risk_assessment_needed)
* Metadata: Definition
  * ?: [Prostate cancer risk factors (GP assessment)](Questionnaire-PSAScreeningRiskFactors.md)
* Metadata: PlanDefinition Action
* Metadata: Title
  * ?: PSA screening
* Metadata: Description
  * ?: PSA in the last 2 years: PSA-MON-001 applies
* Metadata: Code
  * ?: [https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes](CodeSystem-PSSPSAScreeningOutcomes.md)#A_DEFER_MON
* Metadata: Condition
  * ?: **Kind**: Applicability**Logic Definition**:[A_DEFER_MON](#psascreeninglogic-a_defer_mon)
* Metadata: Definition
  * ?: [PSA in the last 2 years](ActivityDefinition-PSAMessageDeferMonitoring.md)
* Metadata: PlanDefinition Action
* Metadata: Title
  * ?: PSA screening
* Metadata: Description
  * ?: Increased risk: offer PSA (repeat every 2 years)
* Metadata: Code
  * ?: [https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes](CodeSystem-PSSPSAScreeningOutcomes.md)#A_OFFER_HR
* Metadata: Condition
  * ?: **Kind**: Applicability**Logic Definition**:[A_OFFER_HR](#psascreeninglogic-a_offer_hr)
* Metadata: Definition
  * ?: [PSA test, every 2 years](ActivityDefinition-PSATestEvery2Years.md)
* Metadata: PlanDefinition Action
* Metadata: Title
  * ?: PSA screening
* Metadata: Description
  * ?: Average risk, 45-54: not indicated
* Metadata: Code
  * ?: [https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes](CodeSystem-PSSPSAScreeningOutcomes.md)#A_NOT_INDICATED
* Metadata: Condition
  * ?: **Kind**: Applicability**Logic Definition**:[A_NOT_INDICATED](#psascreeninglogic-a_not_indicated)
* Metadata: Definition
  * ?: [PSA testing not indicated](ActivityDefinition-PSAMessageNotIndicated.md)
* Metadata: PlanDefinition Action
* Metadata: Title
  * ?: PSA screening
* Metadata: Description
  * ?: Consider PSA after shared decision-making
* Metadata: Code
  * ?: [https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes](CodeSystem-PSSPSAScreeningOutcomes.md)#A_OFFER_GEN
* Metadata: Condition
  * ?: **Kind**: Applicability**Logic Definition**:[A_OFFER_GEN](#psascreeninglogic-a_offer_gen)
* Metadata: Selection Behavior
  * ?: All
* Metadata: PlanDefinition Sub-Action (Parent Action Title: PSA screening)
* Metadata: Title
  * ?: Shared decision-making
* Metadata: Definition
  * ?: [PSA testing: shared decision-making](ActivityDefinition-PSASharedDecisionMaking.md)
* Metadata: PlanDefinition Sub-Action (Parent Action Title: PSA screening)
* Metadata: Title
  * ?: PSA test
* Metadata: Definition
  * ?: [PSA test](ActivityDefinition-PSATest.md)
* Metadata: PlanDefinition Logic
* Metadata: Primary Library
  * ?: [PSA Screening Logic](Library-PSAScreeningLogic.md)
* Metadata: Dependency
  * ?: **Description**: Library FHIRHelpers**Resource**:`http://hl7.org/fhir/Library/FHIRHelpers|4.0.1`**Canonical URL**:http://hl7.org/fhir/Library/FHIRHelpers|4.0.1
* Metadata: Dependency
  * ?: **Description**: Code system SNOMEDCT**Resource**:[SNOMED CT (all versions)](http://hl7.org/fhir/R4/codesystem-snomedct.html)**Canonical URL**:http://snomed.info/sct
* Metadata: Dependency
  * ?: **Description**: Code system ICPC2**Resource**:[International Classification of Primary Care, second edition (1998)](http://terminology.hl7.org/6.1.0/CodeSystem-v3-icpc2E.html)**Canonical URL**:http://hl7.org/fhir/sid/icpc-2
* Metadata: Dependency
  * ?: **Description**: Code system LOINC**Resource**:[Logical Observation Identifiers, Names and Codes (LOINC)](http://terminology.hl7.org/6.1.0/CodeSystem-v3-loinc.html)**Canonical URL**:http://loinc.org
* Metadata: Dependency
  * ?: **Description**: Code system PSSScreeningCodes**Resource**:[PSS Screening Codes](CodeSystem-PSSScreeningCodes.md)**Canonical URL**:https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes
* Metadata: Direct Reference Code
  * ?: **Display**: Malignant tumor of prostate**Code**: 399068003**System**:http://snomed.info/sct
* Metadata: Direct Reference Code
  * ?: **Display**: Malignant neoplasm prostate**Code**: Y77**System**:http://hl7.org/fhir/sid/icpc-2
* Metadata: Direct Reference Code
  * ?: **Display**: Prostate specific Ag [Mass/volume] in Serum or Plasma**Code**: 2857-1**System**:http://loinc.org
* Metadata: Direct Reference Code
  * ?: **Display**: Prostate cancer risk factors (GP assessment)**Code**: psa-risk-factors**System**:https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes
* Metadata: Direct Reference Code
  * ?: **Display**: BRCA2 carrier**Code**: brca2_carrier**System**:https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes
* Metadata: Direct Reference Code
  * ?: **Display**: First-degree relative with prostate cancer diagnosed before 60**Code**: fdr_pca_dx_lt60**System**:https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes
* Metadata: Direct Reference Code
  * ?: **Display**: Other prostate cancer risk factors**Code**: other_pca_risk_factors**System**:https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes
* Metadata: Parameter
  * ?: 
| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| **Name** | **Use** | **Card.** | **Type** | **Documentation** |
| Reference Date | In | 0..1 | date |  |
| A_DEFER_MON | Out | 0..1 | boolean |  |
| A_NOT_INDICATED | Out | 0..1 | boolean |  |
| A_OFFER_HR | Out | 0..1 | boolean |  |
| A_OFFER_GEN | Out | 0..1 | boolean |  |
| RISK_ASSESSMENT_NEEDED | Out | 0..1 | boolean |  |

* Metadata:  PlanDefinition Logic Data Requirements
* Metadata: Data Requirement
  * ?: **Type**: Patient**Profile(s)**:[Patient](http://hl7.org/fhir/R4/patient.html)
* Metadata: Data Requirement
  * ?: **Type**: Patient**Profile(s)**:[Patient](http://hl7.org/fhir/R4/patient.html)**Must Support Elements**: url, value
* Metadata: Data Requirement
  * ?: **Type**: Condition**Profile(s)**:[Condition](http://hl7.org/fhir/R4/condition.html)**Must Support Elements**: code**Code Filter(s)**:**Path**: code**Code(s)**: [SNOMED CT: 399068003](http://snomed.info/id/399068003) (Malignant tumor of prostate) 
* Metadata: Data Requirement
  * ?: **Type**: Condition**Profile(s)**:[Condition](http://hl7.org/fhir/R4/condition.html)**Must Support Elements**: code**Code Filter(s)**:**Path**: code**Code(s)**: [International Classification of Primary Care, second edition (1998): Y77](http://terminology.hl7.org/6.1.0/CodeSystem-v3-icpc2E.html#v3-icpc2E-Y77) (Malignant neoplasm prostate) 
* Metadata: Data Requirement
  * ?: **Type**: Observation**Profile(s)**:[Observation](http://hl7.org/fhir/R4/observation.html)**Must Support Elements**: code, status, status.value**Code Filter(s)**:**Path**: code**Code(s)**: [LOINC: 2857-1](https://loinc.org/2857-1) (Prostate specific Ag [Mass/volume] in Serum or Plasma) 
* Metadata: Data Requirement
  * ?: **Type**: Observation**Profile(s)**:[Observation](http://hl7.org/fhir/R4/observation.html)**Must Support Elements**: code, status, status.value, effective**Code Filter(s)**:**Path**: code**Code(s)**: [LOINC: 2857-1](https://loinc.org/2857-1) (Prostate specific Ag [Mass/volume] in Serum or Plasma) 
* Metadata: Data Requirement
  * ?: **Type**: Observation**Profile(s)**:[Observation](http://hl7.org/fhir/R4/observation.html)**Must Support Elements**: code, status, status.value**Code Filter(s)**:**Path**: code**Code(s)**: [PSS Screening Codes: psa-risk-factors](CodeSystem-PSSScreeningCodes.md#PSSScreeningCodes-psa-risk-factors) (Prostate cancer risk factors (GP assessment)) 
* Metadata: Data Requirement
  * ?: **Type**: Observation**Profile(s)**:[Observation](http://hl7.org/fhir/R4/observation.html)**Must Support Elements**: code, status, status.value, value**Code Filter(s)**:**Path**: code**Code(s)**: [PSS Screening Codes: psa-risk-factors](CodeSystem-PSSScreeningCodes.md#PSSScreeningCodes-psa-risk-factors) (Prostate cancer risk factors (GP assessment)) 
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````define "Is Male": Patient.gender.value = 'male'````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````/* ---------- Inputs ---------- */ // The anonymised patient has no birth date: PSS receives the relevant age (PSSRelevantAge). define "Relevant Age": singleton from ( Patient.extension E where E.url = 'https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge' return FHIRHelpers.ToQuantity(E.value as FHIR.Age) )````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````define "Age In Years": Coalesce(Truncate("Relevant Age".value), AgeInYearsAt("Reference Date"))````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````// Seed value set VS_prostate_tumour. SNOMED CT descendants need a terminology server. define "Prostate Tumour Diagnoses": [Condition: "Malignant tumor of prostate"] union [Condition: "Malignant neoplasm prostate"]````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````define "Has Prostate Tumour": exists "Prostate Tumour Diagnoses"````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````/* ---------- Decision nodes ---------- */ // N1 - start trigger define "In Trigger Population": Coalesce("Is Male", false) and Coalesce("Age In Years" in Interval[45, 69], false) and not "Has Prostate Tumour"````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````define "PSA Results": [Observation: "PSA in Serum or Plasma"] O where O.status.value in { 'final', 'amended', 'corrected' }````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````define "Most Recent PSA Date": Max("PSA Results" O return date from FHIRHelpers.ToDateTime(O.effective as FHIR.dateTime))````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````// N2 - a PSA result from the last 2 years. "Not on file" follows the same route as "not recent". define "Has Recent PSA": Coalesce("Most Recent PSA Date" > "Reference Date" - 2 years, false)````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````/* ---------- Outcomes (codes of PSSPSAScreeningOutcomes) ---------- */ define "A_DEFER_MON": "In Trigger Population" and "Has Recent PSA"````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````define "Risk Assessments": [Observation: "PSA risk factors"] O where O.status.value in { 'final', 'amended', 'corrected' }````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````define "Risk Assessed": exists "Risk Assessments"````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````define "Recorded Risk Factors": "Risk Assessments" O return FHIRHelpers.ToConcept(O.value as FHIR.CodeableConcept)````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````// N3 - elevated risk, from the GP's assessment define "Has Elevated Risk": exists ("Recorded Risk Factors" C where C ~ "BRCA2 carrier" or C ~ "First-degree relative diagnosed before 60" or C ~ "Other risk factors")````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````define "A_NOT_INDICATED": "In Trigger Population" and not "Has Recent PSA" and "Risk Assessed" and not "Has Elevated Risk" and "Age In Years" in Interval[45, 54]````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````define "A_OFFER_HR": "In Trigger Population" and not "Has Recent PSA" and "Has Elevated Risk"````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````define "A_OFFER_GEN": "In Trigger Population" and not "Has Recent PSA" and "Risk Assessed" and not "Has Elevated Risk" and "Age In Years" in Interval[55, 69]````
* Metadata: Logic Definition
  * ?: **Library Name:**PSAScreeningLogic
* Metadata:  ````define "RISK_ASSESSMENT_NEEDED": "In Trigger Population" and not "Has Recent PSA" and not "Risk Assessed"````
* Metadata: Logic Definition
  * ?: **Library Name:**FHIRHelpers
* Metadata:  ````define function ToString(value uri): value.value````
* Metadata: Logic Definition
  * ?: **Library Name:**FHIRHelpers
* Metadata:  ````define function ToQuantity(quantity FHIR.Quantity): case when quantity is null then null when quantity.value is null then null when quantity.comparator is not null then Message(null, true, 'FHIRHelpers.ToQuantity.ComparatorQuantityNotSupported', 'Error', 'FHIR Quantity value has a comparator and cannot be converted to a System.Quantity value.') when quantity.system is null or quantity.system.value = 'http://unitsofmeasure.org' or quantity.system.value = 'http://hl7.org/fhirpath/CodeSystem/calendar-units' then System.Quantity { value: quantity.value.value, unit: ToCalendarUnit(Coalesce(quantity.code.value, quantity.unit.value, '1')) } else Message(null, true, 'FHIRHelpers.ToQuantity.InvalidFHIRQuantity', 'Error', 'Invalid FHIR Quantity code: ' & quantity.unit.value & ' (' & quantity.system.value & '|' & quantity.code.value & ')') end````
* Metadata: Logic Definition
  * ?: **Library Name:**FHIRHelpers
* Metadata:  ````define function ToCalendarUnit(unit System.String): case unit when 'ms' then 'millisecond' when 's' then 'second' when 'min' then 'minute' when 'h' then 'hour' when 'd' then 'day' when 'wk' then 'week' when 'mo' then 'month' when 'a' then 'year' else unit end````
* Metadata: Logic Definition
  * ?: **Library Name:**FHIRHelpers
* Metadata:  ````define function ToDateTime(value dateTime): value.value````
* Metadata: Logic Definition
  * ?: **Library Name:**FHIRHelpers
* Metadata:  ````define function ToConcept(concept FHIR.CodeableConcept): if concept is null then null else System.Concept { codes: concept.coding C return ToCode(C), display: concept.text.value }````
* Metadata: Logic Definition
  * ?: **Library Name:**FHIRHelpers
* Metadata:  ````define function ToCode(coding FHIR.Coding): if coding is null then null else System.Code { code: coding.code.value, system: coding.system.value, version: coding.version.value, display: coding.display.value }````
* Metadata:  Citations and References
* Metadata: **Description**: Draft PSA routing decision table, tree version 3b30e706-32a0-4e08-9e71-8e6e1f349dce (INT draft v1)
* Metadata: Generated using version 0.5.6 of the sample-content-ig Liquid templates



## Resource Content

```json
{
  "resourceType" : "PlanDefinition",
  "id" : "PSAScreeningRecommendation",
  "contained" : [{
    "resourceType" : "Library",
    "id" : "effective-data-requirements",
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-directReferenceCode",
      "valueCoding" : {
        "system" : "http://snomed.info/sct",
        "code" : "399068003",
        "display" : "Malignant tumor of prostate"
      }
    },
    {
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-directReferenceCode",
      "valueCoding" : {
        "system" : "http://hl7.org/fhir/sid/icpc-2",
        "code" : "Y77",
        "display" : "Malignant neoplasm prostate"
      }
    },
    {
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-directReferenceCode",
      "valueCoding" : {
        "system" : "http://loinc.org",
        "code" : "2857-1",
        "display" : "Prostate specific Ag [Mass/volume] in Serum or Plasma"
      }
    },
    {
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-directReferenceCode",
      "valueCoding" : {
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
        "code" : "psa-risk-factors",
        "display" : "Prostate cancer risk factors (GP assessment)"
      }
    },
    {
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-directReferenceCode",
      "valueCoding" : {
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
        "code" : "brca2_carrier",
        "display" : "BRCA2 carrier"
      }
    },
    {
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-directReferenceCode",
      "valueCoding" : {
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
        "code" : "fdr_pca_dx_lt60",
        "display" : "First-degree relative with prostate cancer diagnosed before 60"
      }
    },
    {
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-directReferenceCode",
      "valueCoding" : {
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
        "code" : "other_pca_risk_factors",
        "display" : "Other prostate cancer risk factors"
      }
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "Is Male"
      },
      {
        "url" : "statement",
        "valueString" : "define \"Is Male\":\n  Patient.gender.value = 'male'"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 0
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "Relevant Age"
      },
      {
        "url" : "statement",
        "valueString" : "/* ---------- Inputs ---------- */\n\n// The anonymised patient has no birth date: PSS receives the relevant age (PSSRelevantAge).\ndefine \"Relevant Age\":\n  singleton from (\n    Patient.extension E\n      where E.url = 'https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge'\n      return FHIRHelpers.ToQuantity(E.value as FHIR.Age)\n  )"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 1
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "Age In Years"
      },
      {
        "url" : "statement",
        "valueString" : "define \"Age In Years\":\n  Coalesce(Truncate(\"Relevant Age\".value), AgeInYearsAt(\"Reference Date\"))"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 2
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "Prostate Tumour Diagnoses"
      },
      {
        "url" : "statement",
        "valueString" : "// Seed value set VS_prostate_tumour. SNOMED CT descendants need a terminology server.\ndefine \"Prostate Tumour Diagnoses\":\n  [Condition: \"Malignant tumor of prostate\"]\n    union [Condition: \"Malignant neoplasm prostate\"]"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 3
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "Has Prostate Tumour"
      },
      {
        "url" : "statement",
        "valueString" : "define \"Has Prostate Tumour\":\n  exists \"Prostate Tumour Diagnoses\""
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 4
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "In Trigger Population"
      },
      {
        "url" : "statement",
        "valueString" : "/* ---------- Decision nodes ---------- */\n\n// N1 - start trigger\ndefine \"In Trigger Population\":\n  Coalesce(\"Is Male\", false)\n    and Coalesce(\"Age In Years\" in Interval[45, 69], false)\n    and not \"Has Prostate Tumour\""
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 5
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "PSA Results"
      },
      {
        "url" : "statement",
        "valueString" : "define \"PSA Results\":\n  [Observation: \"PSA in Serum or Plasma\"] O\n    where O.status.value in { 'final', 'amended', 'corrected' }"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 6
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "Most Recent PSA Date"
      },
      {
        "url" : "statement",
        "valueString" : "define \"Most Recent PSA Date\":\n  Max(\"PSA Results\" O return date from FHIRHelpers.ToDateTime(O.effective as FHIR.dateTime))"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 7
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "Has Recent PSA"
      },
      {
        "url" : "statement",
        "valueString" : "// N2 - a PSA result from the last 2 years. \"Not on file\" follows the same route as \"not recent\".\ndefine \"Has Recent PSA\":\n  Coalesce(\"Most Recent PSA Date\" > \"Reference Date\" - 2 years, false)"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 8
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "A_DEFER_MON"
      },
      {
        "url" : "statement",
        "valueString" : "/* ---------- Outcomes (codes of PSSPSAScreeningOutcomes) ---------- */\n\ndefine \"A_DEFER_MON\":\n  \"In Trigger Population\" and \"Has Recent PSA\""
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 9
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "Risk Assessments"
      },
      {
        "url" : "statement",
        "valueString" : "define \"Risk Assessments\":\n  [Observation: \"PSA risk factors\"] O\n    where O.status.value in { 'final', 'amended', 'corrected' }"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 10
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "Risk Assessed"
      },
      {
        "url" : "statement",
        "valueString" : "define \"Risk Assessed\":\n  exists \"Risk Assessments\""
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 11
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "Recorded Risk Factors"
      },
      {
        "url" : "statement",
        "valueString" : "define \"Recorded Risk Factors\":\n  \"Risk Assessments\" O\n    return FHIRHelpers.ToConcept(O.value as FHIR.CodeableConcept)"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 12
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "Has Elevated Risk"
      },
      {
        "url" : "statement",
        "valueString" : "// N3 - elevated risk, from the GP's assessment\ndefine \"Has Elevated Risk\":\n  exists (\"Recorded Risk Factors\" C\n    where C ~ \"BRCA2 carrier\"\n      or C ~ \"First-degree relative diagnosed before 60\"\n      or C ~ \"Other risk factors\")"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 13
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "A_NOT_INDICATED"
      },
      {
        "url" : "statement",
        "valueString" : "define \"A_NOT_INDICATED\":\n  \"In Trigger Population\" and not \"Has Recent PSA\" and \"Risk Assessed\" and not \"Has Elevated Risk\"\n    and \"Age In Years\" in Interval[45, 54]"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 14
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "A_OFFER_HR"
      },
      {
        "url" : "statement",
        "valueString" : "define \"A_OFFER_HR\":\n  \"In Trigger Population\" and not \"Has Recent PSA\" and \"Has Elevated Risk\""
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 15
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "A_OFFER_GEN"
      },
      {
        "url" : "statement",
        "valueString" : "define \"A_OFFER_GEN\":\n  \"In Trigger Population\" and not \"Has Recent PSA\" and \"Risk Assessed\" and not \"Has Elevated Risk\"\n    and \"Age In Years\" in Interval[55, 69]"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 16
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "PSAScreeningLogic"
      },
      {
        "url" : "name",
        "valueString" : "RISK_ASSESSMENT_NEEDED"
      },
      {
        "url" : "statement",
        "valueString" : "define \"RISK_ASSESSMENT_NEEDED\":\n  \"In Trigger Population\" and not \"Has Recent PSA\" and not \"Risk Assessed\""
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 17
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "FHIRHelpers"
      },
      {
        "url" : "name",
        "valueString" : "ToString"
      },
      {
        "url" : "statement",
        "valueString" : "define function ToString(value uri): value.value"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 18
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "FHIRHelpers"
      },
      {
        "url" : "name",
        "valueString" : "ToQuantity"
      },
      {
        "url" : "statement",
        "valueString" : "define function ToQuantity(quantity FHIR.Quantity):\n    case\n        when quantity is null then null\n        when quantity.value is null then null\n        when quantity.comparator is not null then\n            Message(null, true, 'FHIRHelpers.ToQuantity.ComparatorQuantityNotSupported', 'Error', 'FHIR Quantity value has a comparator and cannot be converted to a System.Quantity value.')\n        when quantity.system is null or quantity.system.value = 'http://unitsofmeasure.org'\n              or quantity.system.value = 'http://hl7.org/fhirpath/CodeSystem/calendar-units' then\n            System.Quantity { value: quantity.value.value, unit: ToCalendarUnit(Coalesce(quantity.code.value, quantity.unit.value, '1')) }\n        else\n            Message(null, true, 'FHIRHelpers.ToQuantity.InvalidFHIRQuantity', 'Error', 'Invalid FHIR Quantity code: ' & quantity.unit.value & ' (' & quantity.system.value & '|' & quantity.code.value & ')')\n    end"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 19
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "FHIRHelpers"
      },
      {
        "url" : "name",
        "valueString" : "ToCalendarUnit"
      },
      {
        "url" : "statement",
        "valueString" : "define function ToCalendarUnit(unit System.String):\n    case unit\n        when 'ms' then 'millisecond'\n        when 's' then 'second'\n        when 'min' then 'minute'\n        when 'h' then 'hour'\n        when 'd' then 'day'\n        when 'wk' then 'week'\n        when 'mo' then 'month'\n        when 'a' then 'year'\n        else unit\n    end"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 20
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "FHIRHelpers"
      },
      {
        "url" : "name",
        "valueString" : "ToDateTime"
      },
      {
        "url" : "statement",
        "valueString" : "define function ToDateTime(value dateTime): value.value"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 21
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "FHIRHelpers"
      },
      {
        "url" : "name",
        "valueString" : "ToConcept"
      },
      {
        "url" : "statement",
        "valueString" : "define function ToConcept(concept FHIR.CodeableConcept):\n    if concept is null then\n        null\n    else\n        System.Concept {\n            codes: concept.coding C return ToCode(C),\n            display: concept.text.value\n        }"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 22
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "FHIRHelpers"
      },
      {
        "url" : "name",
        "valueString" : "ToCode"
      },
      {
        "url" : "statement",
        "valueString" : "define function ToCode(coding FHIR.Coding):\n    if coding is null then\n        null\n    else\n        System.Code {\n          code: coding.code.value,\n          system: coding.system.value,\n          version: coding.version.value,\n          display: coding.display.value\n        }"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 23
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    }],
    "name" : "EffectiveDataRequirements",
    "status" : "active",
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/library-type",
        "code" : "module-definition"
      }]
    },
    "relatedArtifact" : [{
      "type" : "depends-on",
      "display" : "Library FHIRHelpers",
      "resource" : "http://hl7.org/fhir/Library/FHIRHelpers|4.0.1"
    },
    {
      "type" : "depends-on",
      "display" : "Code system SNOMEDCT",
      "resource" : "http://snomed.info/sct"
    },
    {
      "type" : "depends-on",
      "display" : "Code system ICPC2",
      "resource" : "http://hl7.org/fhir/sid/icpc-2"
    },
    {
      "type" : "depends-on",
      "display" : "Code system LOINC",
      "resource" : "http://loinc.org"
    },
    {
      "type" : "depends-on",
      "display" : "Code system PSSScreeningCodes",
      "resource" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes"
    }],
    "parameter" : [{
      "name" : "Reference Date",
      "use" : "in",
      "min" : 0,
      "max" : "1",
      "type" : "date"
    },
    {
      "name" : "A_DEFER_MON",
      "use" : "out",
      "min" : 0,
      "max" : "1",
      "type" : "boolean"
    },
    {
      "name" : "A_NOT_INDICATED",
      "use" : "out",
      "min" : 0,
      "max" : "1",
      "type" : "boolean"
    },
    {
      "name" : "A_OFFER_HR",
      "use" : "out",
      "min" : 0,
      "max" : "1",
      "type" : "boolean"
    },
    {
      "name" : "A_OFFER_GEN",
      "use" : "out",
      "min" : 0,
      "max" : "1",
      "type" : "boolean"
    },
    {
      "name" : "RISK_ASSESSMENT_NEEDED",
      "use" : "out",
      "min" : 0,
      "max" : "1",
      "type" : "boolean"
    }],
    "dataRequirement" : [{
      "type" : "Patient",
      "profile" : ["http://hl7.org/fhir/StructureDefinition/Patient"]
    },
    {
      "type" : "Patient",
      "profile" : ["http://hl7.org/fhir/StructureDefinition/Patient"],
      "mustSupport" : ["url", "value"]
    },
    {
      "type" : "Condition",
      "profile" : ["http://hl7.org/fhir/StructureDefinition/Condition"],
      "mustSupport" : ["code"],
      "codeFilter" : [{
        "path" : "code",
        "code" : [{
          "system" : "http://snomed.info/sct",
          "code" : "399068003",
          "display" : "Malignant tumor of prostate"
        }]
      }]
    },
    {
      "type" : "Condition",
      "profile" : ["http://hl7.org/fhir/StructureDefinition/Condition"],
      "mustSupport" : ["code"],
      "codeFilter" : [{
        "path" : "code",
        "code" : [{
          "system" : "http://hl7.org/fhir/sid/icpc-2",
          "code" : "Y77",
          "display" : "Malignant neoplasm prostate"
        }]
      }]
    },
    {
      "type" : "Observation",
      "profile" : ["http://hl7.org/fhir/StructureDefinition/Observation"],
      "mustSupport" : ["code", "status", "status.value"],
      "codeFilter" : [{
        "path" : "code",
        "code" : [{
          "system" : "http://loinc.org",
          "code" : "2857-1",
          "display" : "Prostate specific Ag [Mass/volume] in Serum or Plasma"
        }]
      }]
    },
    {
      "type" : "Observation",
      "profile" : ["http://hl7.org/fhir/StructureDefinition/Observation"],
      "mustSupport" : ["code", "status", "status.value", "effective"],
      "codeFilter" : [{
        "path" : "code",
        "code" : [{
          "system" : "http://loinc.org",
          "code" : "2857-1",
          "display" : "Prostate specific Ag [Mass/volume] in Serum or Plasma"
        }]
      }]
    },
    {
      "type" : "Observation",
      "profile" : ["http://hl7.org/fhir/StructureDefinition/Observation"],
      "mustSupport" : ["code", "status", "status.value"],
      "codeFilter" : [{
        "path" : "code",
        "code" : [{
          "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
          "code" : "psa-risk-factors",
          "display" : "Prostate cancer risk factors (GP assessment)"
        }]
      }]
    },
    {
      "type" : "Observation",
      "profile" : ["http://hl7.org/fhir/StructureDefinition/Observation"],
      "mustSupport" : ["code", "status", "status.value", "value"],
      "codeFilter" : [{
        "path" : "code",
        "code" : [{
          "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
          "code" : "psa-risk-factors",
          "display" : "Prostate cancer risk factors (GP assessment)"
        }]
      }]
    },
    {
      "type" : "Observation",
      "profile" : ["http://hl7.org/fhir/StructureDefinition/Observation"],
      "mustSupport" : ["code", "status", "status.value", "value"],
      "codeFilter" : [{
        "path" : "code",
        "code" : [{
          "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
          "code" : "psa-risk-factors",
          "display" : "Prostate cancer risk factors (GP assessment)"
        }]
      }]
    }]
  }],
  "extension" : [{
    "url" : "http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-knowledgeCapability",
    "valueCode" : "computable"
  },
  {
    "url" : "http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-effectiveDataRequirements",
    "valueCanonical" : "#effective-data-requirements"
  }],
  "url" : "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/PSAScreeningRecommendation",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.51.22.2.34.6"
  }],
  "version" : "1.1.0",
  "name" : "PSAScreeningRecommendation",
  "title" : "PSA Screening Recommendation (computable)",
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
  "description" : "PSA screening as a computable recommendation (SMART Guidelines L3). Each outcome of the draft decision table is an action, applicable when the CQL expression of the same name in PSAScreeningLogic is true. When the GP's risk factor assessment is missing, the recommendation proposes the questionnaire PSAScreeningRiskFactors. Draft: not clinical guidance.",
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
  "library" : ["https://www.ehealth.fgov.be/standards/fhir/pss/Library/PSAScreeningLogic"],
  "action" : [{
    "title" : "Record the risk factor assessment",
    "description" : "The GP's assessment of prostate cancer risk factors is not on file: PSA screening cannot be decided without it.",
    "code" : [{
      "coding" : [{
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSScreeningCodes",
        "code" : "psa-risk-factors"
      }]
    }],
    "condition" : [{
      "kind" : "applicability",
      "expression" : {
        "language" : "text/cql-identifier",
        "expression" : "RISK_ASSESSMENT_NEEDED"
      }
    }],
    "definitionCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/Questionnaire/PSAScreeningRiskFactors"
  },
  {
    "title" : "PSA screening",
    "description" : "PSA in the last 2 years: PSA-MON-001 applies",
    "code" : [{
      "coding" : [{
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes",
        "code" : "A_DEFER_MON"
      }]
    }],
    "condition" : [{
      "kind" : "applicability",
      "expression" : {
        "language" : "text/cql-identifier",
        "expression" : "A_DEFER_MON"
      }
    }],
    "definitionCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/ActivityDefinition/PSAMessageDeferMonitoring"
  },
  {
    "title" : "PSA screening",
    "description" : "Increased risk: offer PSA (repeat every 2 years)",
    "code" : [{
      "coding" : [{
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes",
        "code" : "A_OFFER_HR"
      }]
    }],
    "condition" : [{
      "kind" : "applicability",
      "expression" : {
        "language" : "text/cql-identifier",
        "expression" : "A_OFFER_HR"
      }
    }],
    "definitionCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/ActivityDefinition/PSATestEvery2Years"
  },
  {
    "title" : "PSA screening",
    "description" : "Average risk, 45-54: not indicated",
    "code" : [{
      "coding" : [{
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes",
        "code" : "A_NOT_INDICATED"
      }]
    }],
    "condition" : [{
      "kind" : "applicability",
      "expression" : {
        "language" : "text/cql-identifier",
        "expression" : "A_NOT_INDICATED"
      }
    }],
    "definitionCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/ActivityDefinition/PSAMessageNotIndicated"
  },
  {
    "title" : "PSA screening",
    "description" : "Consider PSA after shared decision-making",
    "code" : [{
      "coding" : [{
        "system" : "https://www.ehealth.fgov.be/standards/fhir/pss/CodeSystem/PSSPSAScreeningOutcomes",
        "code" : "A_OFFER_GEN"
      }]
    }],
    "condition" : [{
      "kind" : "applicability",
      "expression" : {
        "language" : "text/cql-identifier",
        "expression" : "A_OFFER_GEN"
      }
    }],
    "selectionBehavior" : "all",
    "action" : [{
      "title" : "Shared decision-making",
      "definitionCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/ActivityDefinition/PSASharedDecisionMaking"
    },
    {
      "title" : "PSA test",
      "definitionCanonical" : "https://www.ehealth.fgov.be/standards/fhir/pss/ActivityDefinition/PSATest"
    }]
  }]
}

```
