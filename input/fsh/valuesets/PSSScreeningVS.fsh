ValueSet: PSSProstateTumourVS
Title: "PSS Prostate Tumour Diagnoses"
Description: "Diagnoses of a prostate tumour. A patient with such a diagnosis is outside the PSA screening recommendation. Draft seed (VS_prostate_tumour), not verified."
* ^status = #draft
* ^experimental = true
* include codes from system $sct where concept is-a #399068003 "Malignant tumor of prostate"
* $icpc2#Y77 "Malignant neoplasm prostate"

ValueSet: PSSPSATestVS
Title: "PSS PSA Tests"
Description: "Laboratory tests that measure prostate-specific antigen (PSA). Draft seed, not verified."
* ^status = #draft
* ^experimental = true
* $loinc#2857-1 "Prostate specific Ag [Mass/volume] in Serum or Plasma"

ValueSet: PSSPSARiskFactorsVS
Title: "PSS PSA Risk Factors"
Description: "Values of the GP's assessment of prostate cancer risk factors (Observation code psa-risk-factors)."
* ^status = #draft
* ^experimental = true
* PSSScreeningCodes#brca2_carrier
* PSSScreeningCodes#fdr_pca_dx_lt60
* PSSScreeningCodes#other_pca_risk_factors
* PSSScreeningCodes#no_pca_risk_factors
