// Scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025.
// Expected outcome: A_DEFER_MON (Decision table rule 33; compact table rule 4).

Instance: psa-5-patient
InstanceOf: PSSPatient
Title: "PSA screening - S5 - Patient"
Description: "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Patient"
Usage: #example
* insert PSAPatient(58, male)

Instance: psa-5-psa-result
InstanceOf: Observation
Title: "PSA screening - S5 - Observation: PSA result of 2025-06-10"
Description: "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Observation: PSA result of 2025-06-10"
Usage: #example

* insert PSAResult(5, 2025-06-10, 1.1)

Instance: psa-5-risk-factors
InstanceOf: Observation
Title: "PSA screening - S5 - Observation: risk factors - BRCA2 carrier"
Description: "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Observation: risk factors - BRCA2 carrier"
Usage: #example

* insert PSARiskFactors(5, brca2_carrier)

Instance: psa-5-request
InstanceOf: PSSRequestBundle
Title: "PSA screening - S5 - Request Bundle"
Description: "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Request Bundle"
Usage: #example

* insert PSARequest
* insert PSAEntry(Patient, psa-5-patient)
* insert PSAEntry(Observation, psa-5-psa-result)
* insert PSAEntry(Observation, psa-5-risk-factors)

Instance: psa-5-apply
InstanceOf: Parameters
Title: "PSA screening - S5 - $apply input parameters"
Description: "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - $apply input parameters"
Usage: #example

* insert PSAApply(5)

Instance: psa-5-response
InstanceOf: PSSResponseBundle
Title: "PSA screening - S5 - Expected response Bundle (A_DEFER_MON)"
Description: "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Expected response Bundle (A_DEFER_MON)"
Usage: #example

* insert PSAResponse(5)
* insert PSAEntry(CommunicationRequest, psa-5-advice)

Instance: psa-5-response-group
InstanceOf: PSSResponseRequestGroup
Title: "PSA screening - S5 - Expected RequestGroup (A_DEFER_MON)"
Description: "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Expected RequestGroup (A_DEFER_MON)"
Usage: #example

* insert PSAResponseGroup(5)
* action[0]
  * title = "PSA screening"
  * description = "PSA in the last 2 years: PSA-MON-001 applies"
  * code = PSSPSAScreeningOutcomes#A_DEFER_MON "PSA in the last 2 years: PSA-MON-001 applies"
  * action[0]
    * textEquivalent = "PSA in the last 2 years: PSA-MON-001 applies"
    * resource = Reference(psa-5-advice)

Instance: psa-5-advice
InstanceOf: PSSResponseCommunicationRequest
Title: "PSA screening - S5 - Expected CommunicationRequest: PSA in the last 2 years: PSA-MON-001 applies"
Description: "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Expected CommunicationRequest: PSA in the last 2 years: PSA-MON-001 applies"
Usage: #example

* insert PSAMessage(5)
* payload[0].contentString = "PSA in the last 2 years: PSA-MON-001 applies"
