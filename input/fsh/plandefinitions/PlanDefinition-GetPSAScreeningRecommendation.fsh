Instance: GetPSAScreeningRecommendation
InstanceOf: PlanDefinition
Title: "Get PSA Screening Recommendation"
Description: "Recommendation on prostate-specific antigen (PSA) screening. The decision logic is held by PSS and is not published here: this PlanDefinition declares the data PSS needs and the kinds of advice it can return. The possible outcomes are the codes of PSSPSAScreeningOutcomes."
Usage: #example
* url = "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetPSAScreeningRecommendation"
* name = "GetPSAScreeningRecommendation"
* title = "Get PSA Screening Recommendation"
* type = $plan-definition-type#eca-rule
* status = #draft
* experimental = true
* subjectCodeableConcept = http://hl7.org/fhir/resource-types#Patient
* relatedArtifact[0]
  * type = #derived-from
  * display = "Draft PSA routing decision table, tree version 3b30e706-32a0-4e08-9e71-8e6e1f349dce (INT draft v1)"
* action
  * title = "PSA screening"
  * description = "Given the patient's sex and age, any prostate tumour diagnosis, the most recent PSA result and the GP's assessment of elevated prostate cancer risk, advise whether to offer a PSA test."
  * code.coding[0]
    * system = "http://hl7.org/fhir/uv/cpg/CodeSystem/cpg-common-process-cs"
    * code = #guideline-based-care
  * input[0]
    * type = #Patient
    * profile = Canonical(PSSPatient)
    * mustSupport[0] = "gender"
    * mustSupport[+] = "extension('https://www.ehealth.fgov.be/standards/fhir/pss/StructureDefinition/PSSRelevantAge')"
  * input[+]
    * type = #Condition
    * mustSupport[0] = "code"
    * mustSupport[+] = "clinicalStatus"
    * codeFilter
      * path = "code"
      * valueSet = Canonical(PSSProstateTumourVS)
  * input[+]
    * type = #Observation
    * mustSupport[0] = "code"
    * mustSupport[+] = "effective"
    * mustSupport[+] = "value"
    * codeFilter
      * path = "code"
      * valueSet = Canonical(PSSPSATestVS)
  * input[+]
    * type = #Observation
    * mustSupport[0] = "code"
    * mustSupport[+] = "value"
    * codeFilter
      * path = "code"
      * code = PSSScreeningCodes#psa-risk-factors
  * output[0]
    * type = #ServiceRequest
    * profile = Canonical(PSSResponseServiceRequest)
    * codeFilter
      * path = "code"
      * valueSet = Canonical(PSSPSATestVS)
  * output[+]
    * type = #CommunicationRequest
    * profile = Canonical(PSSResponseCommunicationRequest)
