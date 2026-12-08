CodeSystem: PSSPSAScreeningOutcomes
Title: "PSS PSA Screening Outcomes"
Description: "Outcomes of the PSA screening recommendation (GetPSAScreeningRecommendation), as defined in the draft PSA routing decision table. The property outcomeType tells whether an outcome is advice to act (ACTION), advice not to act now (SUPPRESS) or a case where the recommendation does not apply (NOT_TRIGGERED). Draft labels, shown as authored; not clinical guidance."
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* ^content = #complete
* ^property[0].code = #outcomeType
* ^property[=].description = "ACTION | SUPPRESS | NOT_TRIGGERED"
* ^property[=].type = #code
* ^property[+].code = #decisionPath
* ^property[=].description = "Nodes of the decision tree passed to reach the outcome"
* ^property[=].type = #string
* #NOT_TRIGGERED "Start trigger not satisfied" "The recommendation does not apply: the patient is not a man aged 45 to 69 without a prostate tumour. PSS returns no PSA advice."
  * ^property[0].code = #outcomeType
  * ^property[=].valueCode = #NOT_TRIGGERED
  * ^property[+].code = #decisionPath
  * ^property[=].valueString = "N1"
* #A_DEFER_MON "PSA in the last 2 years: PSA-MON-001 applies" "A PSA result from the last 2 years is on file: no new screening test; the monitoring rule PSA-MON-001 applies."
  * ^property[0].code = #outcomeType
  * ^property[=].valueCode = #SUPPRESS
  * ^property[+].code = #decisionPath
  * ^property[=].valueString = "N1 > N2"
* #A_OFFER_HR "Increased risk: offer PSA (repeat every 2 years)" "The patient has an elevated risk of prostate cancer: offer a PSA test, to be repeated every 2 years."
  * ^property[0].code = #outcomeType
  * ^property[=].valueCode = #ACTION
  * ^property[+].code = #decisionPath
  * ^property[=].valueString = "N1 > N2 > N3"
* #A_NOT_INDICATED "Average risk, 45-54: not indicated" "Average risk, aged 45 to 54: a PSA test is not indicated."
  * ^property[0].code = #outcomeType
  * ^property[=].valueCode = #SUPPRESS
  * ^property[+].code = #decisionPath
  * ^property[=].valueString = "N1 > N2 > N3 > N4"
* #A_OFFER_GEN "Consider PSA after shared decision-making" "Average risk, aged 55 to 69: consider a PSA test after shared decision-making with the patient."
  * ^property[0].code = #outcomeType
  * ^property[=].valueCode = #ACTION
  * ^property[+].code = #decisionPath
  * ^property[=].valueString = "N1 > N2 > N3 > N4"

ValueSet: PSSPSAScreeningOutcomesVS
Title: "PSS PSA Screening Outcomes"
Description: "Outcomes of the PSA screening recommendation."
* ^status = #draft
* ^experimental = true
* include codes from system PSSPSAScreeningOutcomes


CodeSystem: PSSScreeningCodes
Title: "PSS Screening Codes"
Description: "Codes for screening data that the EHR sends to PSS and that have no code in a standard terminology yet: the GP's assessment of risk factors. Draft seed codes, not verified."
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* ^content = #complete
* #psa-risk-factors "Prostate cancer risk factors (GP assessment)" "Observation code: the risk factors for prostate cancer the GP has recorded for the patient. The value is one of the risk factor codes, or no_pca_risk_factors."
* #brca2_carrier "BRCA2 carrier" "The patient carries a BRCA2 mutation."
* #fdr_pca_dx_lt60 "First-degree relative with prostate cancer diagnosed before 60" "A first-degree relative was diagnosed with prostate cancer before the age of 60."
* #other_pca_risk_factors "Other prostate cancer risk factors" "Other risk factors for prostate cancer, as judged by the GP."
* #no_pca_risk_factors "No prostate cancer risk factors" "The GP has assessed the risk factors and recorded none of the above."
