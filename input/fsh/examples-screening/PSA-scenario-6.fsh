// Scenario 6: Man aged 62 with prostate cancer.
// Expected outcome: NOT_TRIGGERED (Decision table rule 30; compact table rule 3).

Instance: psa-6-patient
InstanceOf: PSSPatient
Title: "PSA screening - S6 - Patient"
Description: "PSA screening - scenario 6: Man aged 62 with prostate cancer - Patient"
Usage: #example
* insert PSAPatient(62, male)

Instance: psa-6-prostate-cancer
InstanceOf: Condition
Title: "PSA screening - S6 - Condition: prostate cancer"
Description: "PSA screening - scenario 6: Man aged 62 with prostate cancer - Condition: prostate cancer"
Usage: #example

* clinicalStatus = $condition-clinical#active
* verificationStatus = $condition-ver-status#confirmed
* category = $condition-category#problem-list-item
* code = $sct#399068003 "Malignant tumor of prostate"
* subject = Reference(psa-6-patient)
* onsetDateTime = "2024-02-01"

Instance: psa-6-risk-factors
InstanceOf: Observation
Title: "PSA screening - S6 - Observation: risk factors - No prostate cancer risk factors"
Description: "PSA screening - scenario 6: Man aged 62 with prostate cancer - Observation: risk factors - No prostate cancer risk factors"
Usage: #example

* insert PSARiskFactors(6, no_pca_risk_factors)

Instance: psa-6-request
InstanceOf: PSSRequestBundle
Title: "PSA screening - S6 - Request Bundle"
Description: "PSA screening - scenario 6: Man aged 62 with prostate cancer - Request Bundle"
Usage: #example

* insert PSARequest
* insert PSAEntry(Patient, psa-6-patient)
* insert PSAEntry(Condition, psa-6-prostate-cancer)
* insert PSAEntry(Observation, psa-6-risk-factors)

Instance: psa-6-apply
InstanceOf: Parameters
Title: "PSA screening - S6 - $apply input parameters"
Description: "PSA screening - scenario 6: Man aged 62 with prostate cancer - $apply input parameters"
Usage: #example

* insert PSAApply(6)

Instance: psa-6-response
InstanceOf: PSSResponseBundle
Title: "PSA screening - S6 - Expected response Bundle (NOT_TRIGGERED)"
Description: "PSA screening - scenario 6: Man aged 62 with prostate cancer - Expected response Bundle (NOT_TRIGGERED)"
Usage: #example

* insert PSAResponse(6)

Instance: psa-6-response-group
InstanceOf: PSSResponseRequestGroup
Title: "PSA screening - S6 - Expected RequestGroup (NOT_TRIGGERED)"
Description: "PSA screening - scenario 6: Man aged 62 with prostate cancer - Expected RequestGroup (NOT_TRIGGERED)"
Usage: #example

* insert PSAResponseGroup(6)
