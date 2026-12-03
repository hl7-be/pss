// Scenario 4: Man aged 69, average risk, PSA in June 2025.
// Expected outcome: A_DEFER_MON (Decision table rule 34; compact table rule 4).

Instance: psa-4-patient
InstanceOf: PSSPatient
Title: "PSA screening - S4 - Patient"
Description: "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - Patient"
Usage: #example
* insert PSAPatient(69, male)

Instance: psa-4-psa-result
InstanceOf: Observation
Title: "PSA screening - S4 - Observation: PSA result of 2025-06-10"
Description: "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - Observation: PSA result of 2025-06-10"
Usage: #example

* insert PSAResult(572baaa5-8840-5117-8c69-74a4c61db348, 2025-06-10, 1.1)

Instance: psa-4-risk-factors
InstanceOf: Observation
Title: "PSA screening - S4 - Observation: risk factors - No prostate cancer risk factors"
Description: "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - Observation: risk factors - No prostate cancer risk factors"
Usage: #example

* insert PSARiskFactors(572baaa5-8840-5117-8c69-74a4c61db348, no_pca_risk_factors)

Instance: psa-4-request
InstanceOf: PSSRequestBundle
Title: "PSA screening - S4 - Request Bundle"
Description: "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - Request Bundle"
Usage: #example

* insert PSARequest
* insert PSAEntry(psa-4-patient, 572baaa5-8840-5117-8c69-74a4c61db348)
* insert PSAEntry(psa-4-psa-result, 4fc90965-fc1c-50c8-918c-9f077f242503)
* insert PSAEntry(psa-4-risk-factors, eed62513-1c36-52ae-beb1-479f5114e1c6)

Instance: psa-4-apply
InstanceOf: Parameters
Title: "PSA screening - S4 - $apply input parameters"
Description: "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - $apply input parameters"
Usage: #example

* insert PSAApply(4, 572baaa5-8840-5117-8c69-74a4c61db348)

Instance: psa-4-response
InstanceOf: PSSResponseBundle
Title: "PSA screening - S4 - Expected response Bundle (A_DEFER_MON)"
Description: "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - Expected response Bundle (A_DEFER_MON)"
Usage: #example

* insert PSAResponse(4, e31b7dde-f6cc-5d46-bc6c-7ca51cdb3c78)
* insert PSAEntry(psa-4-patient, 572baaa5-8840-5117-8c69-74a4c61db348)
* insert PSAEntry(psa-4-advice, 5a42584a-c152-5584-ae37-6a18387cfa38)

Instance: psa-4-response-group
InstanceOf: PSSResponseRequestGroup
Title: "PSA screening - S4 - Expected RequestGroup (A_DEFER_MON)"
Description: "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - Expected RequestGroup (A_DEFER_MON)"
Usage: #example

* insert PSAResponseGroup(4, 572baaa5-8840-5117-8c69-74a4c61db348)
* action[0]
  * title = "PSA screening"
  * description = "PSA in the last 2 years: PSA-MON-001 applies"
  * code = PSSPSAScreeningOutcomes#A_DEFER_MON "PSA in the last 2 years: PSA-MON-001 applies"
  * action[0]
    * textEquivalent = "PSA in the last 2 years: PSA-MON-001 applies"
    * resource = Reference(urn:uuid:5a42584a-c152-5584-ae37-6a18387cfa38)

Instance: psa-4-advice
InstanceOf: PSSResponseCommunicationRequest
Title: "PSA screening - S4 - Expected CommunicationRequest: PSA in the last 2 years: PSA-MON-001 applies"
Description: "PSA screening - scenario 4: Man aged 69, average risk, PSA in June 2025 - Expected CommunicationRequest: PSA in the last 2 years: PSA-MON-001 applies"
Usage: #example

* insert PSAMessage(572baaa5-8840-5117-8c69-74a4c61db348)
* payload[0].contentString = "PSA in the last 2 years: PSA-MON-001 applies"
