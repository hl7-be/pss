// PSA screening as a computable guideline (SMART Guidelines L3):
// the CQL library, the computable PlanDefinition, the activities it proposes,
// and the questionnaire for the GP's risk factor assessment.
// Source (L2): draft PSA routing decision table, tree version 3b30e706-32a0-4e08-9e71-8e6e1f349dce.

Alias: $cpg-knowledgeCapability = http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-knowledgeCapability
Alias: $sdc-observationExtract = http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-observationExtract
Alias: $library-type = http://terminology.hl7.org/CodeSystem/library-type

Instance: PSAScreeningLogic
InstanceOf: Library
Title: "PSA Screening Logic"
Description: "Decision logic of PSA screening in CQL, from the draft PSA routing decision table (tree version 3b30e706-32a0-4e08-9e71-8e6e1f349dce, INT draft v1). One expression for each node of the decision tree (N1 to N4) and for each outcome code of PSSPSAScreeningOutcomes. Draft: not clinical guidance."
Usage: #definition
* extension[+].url = $cpg-knowledgeCapability
* extension[=].valueCode = #computable
* url = "https://www.ehealth.fgov.be/standards/fhir/pss/Library/PSAScreeningLogic"
* version = "0.1.0"
* name = "PSAScreeningLogic"
* title = "PSA Screening Logic"
* status = #draft
* experimental = true
* type = $library-type#logic-library
* relatedArtifact[+].type = #derived-from
* relatedArtifact[=].display = "Draft PSA routing decision table, tree version 3b30e706-32a0-4e08-9e71-8e6e1f349dce (INT draft v1)"
* parameter[+].name = #"Reference Date"
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].type = #date
* content[+].id = "ig-loader-PSAScreeningLogic.cql"


Instance: PSAScreeningRecommendation
InstanceOf: PlanDefinition
Title: "PSA Screening Recommendation (computable)"
Description: "PSA screening as a computable recommendation (SMART Guidelines L3). Each outcome of the draft decision table is an action, applicable when the CQL expression of the same name in PSAScreeningLogic is true. When the GP's risk factor assessment is missing, the recommendation proposes the questionnaire PSAScreeningRiskFactors. Draft: not clinical guidance."
Usage: #definition
* extension[+].url = $cpg-knowledgeCapability
* extension[=].valueCode = #computable
* url = "https://www.ehealth.fgov.be/standards/fhir/pss/PlanDefinition/PSAScreeningRecommendation"
* version = "0.1.0"
* name = "PSAScreeningRecommendation"
* title = "PSA Screening Recommendation (computable)"
* type = $plan-definition-type#eca-rule
* status = #draft
* experimental = true
* subjectCodeableConcept = http://hl7.org/fhir/resource-types#Patient
* relatedArtifact[+].type = #derived-from
* relatedArtifact[=].display = "Draft PSA routing decision table, tree version 3b30e706-32a0-4e08-9e71-8e6e1f349dce (INT draft v1)"
* library = Canonical(PSAScreeningLogic)
* action[+]
  * title = "Record the risk factor assessment"
  * description = "The GP's assessment of prostate cancer risk factors is not on file: PSA screening cannot be decided without it."
  * code = PSSScreeningCodes#psa-risk-factors
  * condition.kind = #applicability
  * condition.expression.language = #text/cql-identifier
  * condition.expression.expression = "RISK_ASSESSMENT_NEEDED"
  * definitionCanonical = Canonical(PSAScreeningRiskFactors)
* action[+]
  * title = "PSA screening"
  * description = "PSA in the last 2 years: PSA-MON-001 applies"
  * code = PSSPSAScreeningOutcomes#A_DEFER_MON
  * condition.kind = #applicability
  * condition.expression.language = #text/cql-identifier
  * condition.expression.expression = "A_DEFER_MON"
  * definitionCanonical = Canonical(PSAMessageDeferMonitoring)
* action[+]
  * title = "PSA screening"
  * description = "Increased risk: offer PSA (repeat every 2 years)"
  * code = PSSPSAScreeningOutcomes#A_OFFER_HR
  * condition.kind = #applicability
  * condition.expression.language = #text/cql-identifier
  * condition.expression.expression = "A_OFFER_HR"
  * definitionCanonical = Canonical(PSATestEvery2Years)
* action[+]
  * title = "PSA screening"
  * description = "Average risk, 45-54: not indicated"
  * code = PSSPSAScreeningOutcomes#A_NOT_INDICATED
  * condition.kind = #applicability
  * condition.expression.language = #text/cql-identifier
  * condition.expression.expression = "A_NOT_INDICATED"
  * definitionCanonical = Canonical(PSAMessageNotIndicated)
* action[+]
  * title = "PSA screening"
  * description = "Consider PSA after shared decision-making"
  * code = PSSPSAScreeningOutcomes#A_OFFER_GEN
  * condition.kind = #applicability
  * condition.expression.language = #text/cql-identifier
  * condition.expression.expression = "A_OFFER_GEN"
  * selectionBehavior = #all
  * action[+]
    * title = "Shared decision-making"
    * definitionCanonical = Canonical(PSASharedDecisionMaking)
  * action[+]
    * title = "PSA test"
    * definitionCanonical = Canonical(PSATest)


Instance: PSATest
InstanceOf: ActivityDefinition
Title: "PSA test"
Description: "Proposal of a PSA test."
Usage: #definition
* url = "https://www.ehealth.fgov.be/standards/fhir/pss/ActivityDefinition/PSATest"
* name = "PSATest"
* title = "PSA test"
* status = #draft
* experimental = true
* kind = #ServiceRequest
* intent = #proposal
* code = $loinc#2857-1 "Prostate specific Ag [Mass/volume] in Serum or Plasma"

Instance: PSATestEvery2Years
InstanceOf: ActivityDefinition
Title: "PSA test, every 2 years"
Description: "Proposal of a PSA test, to be repeated every 2 years."
Usage: #definition
* url = "https://www.ehealth.fgov.be/standards/fhir/pss/ActivityDefinition/PSATestEvery2Years"
* name = "PSATestEvery2Years"
* title = "PSA test, every 2 years"
* status = #draft
* experimental = true
* kind = #ServiceRequest
* intent = #proposal
* code = $loinc#2857-1 "Prostate specific Ag [Mass/volume] in Serum or Plasma"
* timingTiming.repeat.frequency = 1
* timingTiming.repeat.period = 2
* timingTiming.repeat.periodUnit = #a

Instance: PSASharedDecisionMaking
InstanceOf: ActivityDefinition
Title: "PSA testing: shared decision-making"
Description: "Message to the GP: discuss the benefits and harms of PSA testing with the patient before offering a test."
Usage: #definition
* url = "https://www.ehealth.fgov.be/standards/fhir/pss/ActivityDefinition/PSASharedDecisionMaking"
* name = "PSASharedDecisionMaking"
* title = "PSA testing: shared decision-making"
* status = #draft
* experimental = true
* kind = #CommunicationRequest
* intent = #proposal
* code.text = "Discuss the benefits and harms of PSA testing with the patient (shared decision-making) before offering a test."

Instance: PSAMessageNotIndicated
InstanceOf: ActivityDefinition
Title: "PSA testing not indicated"
Description: "Message to the GP: average risk, aged 45 to 54, a PSA test is not indicated."
Usage: #definition
* url = "https://www.ehealth.fgov.be/standards/fhir/pss/ActivityDefinition/PSAMessageNotIndicated"
* name = "PSAMessageNotIndicated"
* title = "PSA testing not indicated"
* status = #draft
* experimental = true
* kind = #CommunicationRequest
* intent = #proposal
* code.text = "Average risk, aged 45 to 54: a PSA test is not indicated."

Instance: PSAMessageDeferMonitoring
InstanceOf: ActivityDefinition
Title: "PSA in the last 2 years"
Description: "Message to the GP: a PSA result from the last 2 years is on file, so no new screening test; the monitoring rule PSA-MON-001 applies."
Usage: #definition
* url = "https://www.ehealth.fgov.be/standards/fhir/pss/ActivityDefinition/PSAMessageDeferMonitoring"
* name = "PSAMessageDeferMonitoring"
* title = "PSA in the last 2 years"
* status = #draft
* experimental = true
* kind = #CommunicationRequest
* intent = #proposal
* code.text = "A PSA result from the last 2 years is on file: no new screening test. The monitoring rule PSA-MON-001 applies."


Instance: PSAScreeningRiskFactors
InstanceOf: Questionnaire
Title: "Prostate cancer risk factors (GP assessment)"
Description: "The GP's assessment of prostate cancer risk factors, needed to decide on PSA screening. Each answer is extracted as an Observation with code psa-risk-factors (SDC observation-based extraction)."
Usage: #definition
* url = "https://www.ehealth.fgov.be/standards/fhir/pss/Questionnaire/PSAScreeningRiskFactors"
* version = "0.1.0"
* name = "PSAScreeningRiskFactors"
* title = "Prostate cancer risk factors (GP assessment)"
* status = #draft
* experimental = true
* subjectType = #Patient
* item[+]
  * linkId = "psa-risk-factors"
  * text = "Which prostate cancer risk factors does the patient have?"
  * code = PSSScreeningCodes#psa-risk-factors
  * type = #choice
  * repeats = true
  * required = true
  * extension[+].url = $sdc-observationExtract
  * extension[=].valueBoolean = true
  * answerOption[+].valueCoding = PSSScreeningCodes#brca2_carrier "BRCA2 carrier"
  * answerOption[+].valueCoding = PSSScreeningCodes#fdr_pca_dx_lt60 "First-degree relative with prostate cancer diagnosed before 60"
  * answerOption[+].valueCoding = PSSScreeningCodes#other_pca_risk_factors "Other prostate cancer risk factors"
  * answerOption[+].valueCoding = PSSScreeningCodes#no_pca_risk_factors "No prostate cancer risk factors"
