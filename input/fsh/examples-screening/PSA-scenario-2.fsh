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

* insert PSAResult(d263c8fb-8c81-5848-ba32-a2ec253863ba, 2022-03-15, 1.1)

Instance: psa-2-risk-factors
InstanceOf: Observation
Title: "PSA screening - S2 - Observation: risk factors - First-degree relative with prostate cancer diagnosed before 60"
Description: "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Observation: risk factors - First-degree relative with prostate cancer diagnosed before 60"
Usage: #example

* insert PSARiskFactors(d263c8fb-8c81-5848-ba32-a2ec253863ba, fdr_pca_dx_lt60)

Instance: psa-2-request
InstanceOf: PSSRequestBundle
Title: "PSA screening - S2 - Request Bundle"
Description: "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Request Bundle"
Usage: #example

* insert PSARequest
* insert PSAEntry(psa-2-patient, d263c8fb-8c81-5848-ba32-a2ec253863ba)
* insert PSAEntry(psa-2-psa-result, 0cdbdf6e-8bae-5806-b98b-cc37725f30ec)
* insert PSAEntry(psa-2-risk-factors, c7a71b68-71cd-53c3-b643-7a2a8a65302f)

Instance: psa-2-apply
InstanceOf: Parameters
Title: "PSA screening - S2 - $apply input parameters"
Description: "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - $apply input parameters"
Usage: #example

* insert PSAApply(2, d263c8fb-8c81-5848-ba32-a2ec253863ba)

Instance: psa-2-response
InstanceOf: PSSResponseBundle
Title: "PSA screening - S2 - Expected response Bundle (A_OFFER_HR)"
Description: "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Expected response Bundle (A_OFFER_HR)"
Usage: #example

* insert PSAResponse(2, 2312c565-6b9f-5455-8735-6949a9be4439)
* insert PSAEntry(psa-2-patient, d263c8fb-8c81-5848-ba32-a2ec253863ba)
* insert PSAEntry(psa-2-psa-test, 710aa180-17af-56b6-974f-d4dc7fa74b79)

Instance: psa-2-response-group
InstanceOf: PSSResponseRequestGroup
Title: "PSA screening - S2 - Expected RequestGroup (A_OFFER_HR)"
Description: "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Expected RequestGroup (A_OFFER_HR)"
Usage: #example

* insert PSAResponseGroup(2, d263c8fb-8c81-5848-ba32-a2ec253863ba)
* action[0]
  * title = "PSA screening"
  * description = "Increased risk: offer PSA (repeat every 2 years)"
  * code = PSSPSAScreeningOutcomes#A_OFFER_HR "Increased risk: offer PSA (repeat every 2 years)"
  * action[0]
    * textEquivalent = "Offer a PSA test, to be repeated every 2 years"
    * resource = Reference(urn:uuid:710aa180-17af-56b6-974f-d4dc7fa74b79)

Instance: psa-2-psa-test
InstanceOf: PSSResponseServiceRequest
Title: "PSA screening - S2 - Expected ServiceRequest: PSA test"
Description: "PSA screening - scenario 2: Man aged 54, father diagnosed before 60, last PSA in 2022 - Expected ServiceRequest: PSA test"
Usage: #example

* insert PSATestProposal(d263c8fb-8c81-5848-ba32-a2ec253863ba)
* occurrenceTiming.repeat.frequency = 1
* occurrenceTiming.repeat.period = 2
* occurrenceTiming.repeat.periodUnit = #a
