Instance: GetScreeningRecommendations
InstanceOf: PlanDefinition
Title: "Get Screening Recommendations"
Description: "Strategy that groups the screening recommendations evaluated by PSS. Applying it evaluates each screening recommendation and returns the advice of those that apply to the patient. A new screening guideline is added as a new action of this PlanDefinition; the GetRecommendations entry point does not change."
Usage: #example
* url = "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/GetScreeningRecommendations"
* name = "GetScreeningRecommendations"
* title = "Get Screening Recommendations"
* type = $plan-definition-type#workflow-definition
* status = #draft
* experimental = true
* subjectCodeableConcept = http://hl7.org/fhir/resource-types#Patient
* action[0]
  * title = "PSA screening (prostate cancer)"
  * description = "Advise whether to offer a prostate-specific antigen (PSA) test."
  * code.coding[0]
    * system = "http://hl7.org/fhir/uv/cpg/CodeSystem/cpg-common-process-cs"
    * code = #guideline-based-care
  * definitionCanonical = Canonical(GetPSARecommendations)
