// Scenario 8: Woman aged 60.
// Expected outcome: NOT_TRIGGERED (Decision table rule 84; compact table rule 2).

Instance: psa-8-patient
InstanceOf: PSSPatient
Title: "PSA screening - S8 - Patient"
Description: "PSA screening - scenario 8: Woman aged 60 - Patient"
Usage: #example
* insert PSAPatient(60, female)

Instance: psa-8-risk-factors
InstanceOf: Observation
Title: "PSA screening - S8 - Observation: risk factors - No prostate cancer risk factors"
Description: "PSA screening - scenario 8: Woman aged 60 - Observation: risk factors - No prostate cancer risk factors"
Usage: #example

* insert PSARiskFactors(eced7497-82bb-5fce-a5ec-78934dfdb917, no_pca_risk_factors)

Instance: psa-8-request
InstanceOf: PSSRequestBundle
Title: "PSA screening - S8 - Request Bundle"
Description: "PSA screening - scenario 8: Woman aged 60 - Request Bundle"
Usage: #example

* insert PSARequest
* insert PSAEntry(psa-8-patient, eced7497-82bb-5fce-a5ec-78934dfdb917)
* insert PSAEntry(psa-8-risk-factors, 165fbbd0-344d-5ac1-b40b-589e0edd4efe)

Instance: psa-8-apply
InstanceOf: Parameters
Title: "PSA screening - S8 - $apply input parameters"
Description: "PSA screening - scenario 8: Woman aged 60 - $apply input parameters"
Usage: #example

* insert PSAApply(8, eced7497-82bb-5fce-a5ec-78934dfdb917)

Instance: psa-8-response
InstanceOf: PSSResponseBundle
Title: "PSA screening - S8 - Expected response Bundle (NOT_TRIGGERED)"
Description: "PSA screening - scenario 8: Woman aged 60 - Expected response Bundle (NOT_TRIGGERED)"
Usage: #example

* insert PSAResponse(8, c2e601e3-eaac-5e73-a7fa-13a5b7907270)
* insert PSAEntry(psa-8-patient, eced7497-82bb-5fce-a5ec-78934dfdb917)

Instance: psa-8-response-group
InstanceOf: PSSResponseRequestGroup
Title: "PSA screening - S8 - Expected RequestGroup (NOT_TRIGGERED)"
Description: "PSA screening - scenario 8: Woman aged 60 - Expected RequestGroup (NOT_TRIGGERED)"
Usage: #example

* insert PSAResponseGroup(8, eced7497-82bb-5fce-a5ec-78934dfdb917)
