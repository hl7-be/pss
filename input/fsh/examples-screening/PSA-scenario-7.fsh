// Scenario 7: Man aged 70, average risk, no PSA on file.
// Expected outcome: NOT_TRIGGERED (Decision table rule 48; compact table rule 1).

Instance: psa-7-patient
InstanceOf: PSSPatient
Title: "PSA screening - S7 - Patient"
Description: "PSA screening - scenario 7: Man aged 70, average risk, no PSA on file - Patient"
Usage: #example
* insert PSAPatient(70, male)

Instance: psa-7-risk-factors
InstanceOf: Observation
Title: "PSA screening - S7 - Observation: risk factors - No prostate cancer risk factors"
Description: "PSA screening - scenario 7: Man aged 70, average risk, no PSA on file - Observation: risk factors - No prostate cancer risk factors"
Usage: #example

* insert PSARiskFactors(60574dff-1a4a-5f9f-839e-c74b87fb5af6, no_pca_risk_factors)

Instance: psa-7-request
InstanceOf: PSSRequestBundle
Title: "PSA screening - S7 - Request Bundle"
Description: "PSA screening - scenario 7: Man aged 70, average risk, no PSA on file - Request Bundle"
Usage: #example

* insert PSARequest
* insert PSAEntry(psa-7-patient, 60574dff-1a4a-5f9f-839e-c74b87fb5af6)
* insert PSAEntry(psa-7-risk-factors, 5a2b28f1-0144-5394-a158-54d679fdd348)

Instance: psa-7-apply
InstanceOf: Parameters
Title: "PSA screening - S7 - $apply input parameters"
Description: "PSA screening - scenario 7: Man aged 70, average risk, no PSA on file - $apply input parameters"
Usage: #example

* insert PSAApply(7, 60574dff-1a4a-5f9f-839e-c74b87fb5af6)

Instance: psa-7-response
InstanceOf: PSSResponseBundle
Title: "PSA screening - S7 - Expected response Bundle (NOT_TRIGGERED)"
Description: "PSA screening - scenario 7: Man aged 70, average risk, no PSA on file - Expected response Bundle (NOT_TRIGGERED)"
Usage: #example

* insert PSAResponse(7, bb48b147-8526-5d1f-83a5-9f3889ba4ad6)
* insert PSAEntry(psa-7-patient, 60574dff-1a4a-5f9f-839e-c74b87fb5af6)

Instance: psa-7-response-group
InstanceOf: PSSResponseRequestGroup
Title: "PSA screening - S7 - Expected RequestGroup (NOT_TRIGGERED)"
Description: "PSA screening - scenario 7: Man aged 70, average risk, no PSA on file - Expected RequestGroup (NOT_TRIGGERED)"
Usage: #example

* insert PSAResponseGroup(7, 60574dff-1a4a-5f9f-839e-c74b87fb5af6)
