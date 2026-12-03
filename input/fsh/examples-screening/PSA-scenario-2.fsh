// Scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022.
// Expected outcome: A_OFFER_HR (Decision table rule 19; compact table rule 5).

Instance: psa-2-patient
InstanceOf: PSSPatient
Title: "PSA screening - S2 - Patient"
Description: "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Patient"
Usage: #example
* insert PSAPatient(54, male)

Instance: psa-2-psa-result
InstanceOf: Observation
Title: "PSA screening - S2 - Observation: PSA result of 2022-03-15"
Description: "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Observation: PSA result of 2022-03-15"
Usage: #example

* insert PSAResult(2, 2022-03-15, 1.1)

Instance: psa-2-risk-factors
InstanceOf: Observation
Title: "PSA screening - S2 - Observation: risk factors - First-degree relative with prostate cancer diagnosed before 60"
Description: "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Observation: risk factors - First-degree relative with prostate cancer diagnosed before 60"
Usage: #example

* insert PSARiskFactors(2, fdr_pca_dx_lt60)

Instance: psa-2-request
InstanceOf: PSSRequestBundle
Title: "PSA screening - S2 - Request Bundle"
Description: "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Request Bundle"
Usage: #example

* insert PSARequest
* insert PSAEntry(Patient, psa-2-patient)
* insert PSAEntry(Observation, psa-2-psa-result)
* insert PSAEntry(Observation, psa-2-risk-factors)

Instance: psa-2-apply
InstanceOf: Parameters
Title: "PSA screening - S2 - $apply input parameters"
Description: "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - $apply input parameters"
Usage: #example

* insert PSAApply(2)

Instance: psa-2-response
InstanceOf: PSSResponseBundle
Title: "PSA screening - S2 - Expected response Bundle (A_OFFER_HR)"
Description: "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Expected response Bundle (A_OFFER_HR)"
Usage: #example

* insert PSAResponse(2)
* insert PSAEntry(ServiceRequest, psa-2-psa-test)

Instance: psa-2-response-group
InstanceOf: PSSResponseRequestGroup
Title: "PSA screening - S2 - Expected RequestGroup (A_OFFER_HR)"
Description: "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Expected RequestGroup (A_OFFER_HR)"
Usage: #example

* insert PSAResponseGroup(2)
* action[0]
  * title = "PSA screening"
  * description = "Increased risk: offer PSA (repeat every 2 years)"
  * code = PSSPSAScreeningOutcomes#A_OFFER_HR "Increased risk: offer PSA (repeat every 2 years)"
  * action[0]
    * textEquivalent = "Offer a PSA test, to be repeated every 2 years"
    * resource = Reference(psa-2-psa-test)

Instance: psa-2-psa-test
InstanceOf: PSSResponseServiceRequest
Title: "PSA screening - S2 - Expected ServiceRequest: PSA test"
Description: "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Expected ServiceRequest: PSA test"
Usage: #example

* insert PSATestProposal(2)
* occurrenceTiming.repeat.frequency = 1
* occurrenceTiming.repeat.period = 2
* occurrenceTiming.repeat.periodUnit = #a
