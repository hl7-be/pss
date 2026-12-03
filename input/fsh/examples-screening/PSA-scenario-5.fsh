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

* insert PSAResult(7a0f25f3-64f6-5289-a066-993a39505186, 2025-06-10, 1.1)

Instance: psa-5-risk-factors
InstanceOf: Observation
Title: "PSA screening - S5 - Observation: risk factors - BRCA2 carrier"
Description: "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Observation: risk factors - BRCA2 carrier"
Usage: #example

* insert PSARiskFactors(7a0f25f3-64f6-5289-a066-993a39505186, brca2_carrier)

Instance: psa-5-request
InstanceOf: PSSRequestBundle
Title: "PSA screening - S5 - Request Bundle"
Description: "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Request Bundle"
Usage: #example

* insert PSARequest
* insert PSAEntry(psa-5-patient, 7a0f25f3-64f6-5289-a066-993a39505186)
* insert PSAEntry(psa-5-psa-result, 2bbdb8fd-4bf9-5456-b7af-bd65e02797f2)
* insert PSAEntry(psa-5-risk-factors, dafe5588-88e1-528f-b6b9-dff3af597c50)

Instance: psa-5-apply
InstanceOf: Parameters
Title: "PSA screening - S5 - $apply input parameters"
Description: "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - $apply input parameters"
Usage: #example

* insert PSAApply(5, 7a0f25f3-64f6-5289-a066-993a39505186)

Instance: psa-5-response
InstanceOf: PSSResponseBundle
Title: "PSA screening - S5 - Expected response Bundle (A_DEFER_MON)"
Description: "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Expected response Bundle (A_DEFER_MON)"
Usage: #example

* insert PSAResponse(5, 128f2ab1-818d-5628-bf36-acdc4ad217fa)
* insert PSAEntry(psa-5-patient, 7a0f25f3-64f6-5289-a066-993a39505186)
* insert PSAEntry(psa-5-advice, 289319d4-d119-55b9-ad17-af6940e53de5)

Instance: psa-5-response-group
InstanceOf: PSSResponseRequestGroup
Title: "PSA screening - S5 - Expected RequestGroup (A_DEFER_MON)"
Description: "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Expected RequestGroup (A_DEFER_MON)"
Usage: #example

* insert PSAResponseGroup(5, 7a0f25f3-64f6-5289-a066-993a39505186)
* action[0]
  * title = "PSA screening"
  * description = "PSA in the last 2 years: PSA-MON-001 applies"
  * code = PSSPSAScreeningOutcomes#A_DEFER_MON "PSA in the last 2 years: PSA-MON-001 applies"
  * action[0]
    * textEquivalent = "PSA in the last 2 years: PSA-MON-001 applies"
    * resource = Reference(urn:uuid:289319d4-d119-55b9-ad17-af6940e53de5)

Instance: psa-5-advice
InstanceOf: PSSResponseCommunicationRequest
Title: "PSA screening - S5 - Expected CommunicationRequest: PSA in the last 2 years: PSA-MON-001 applies"
Description: "PSA screening - scenario 5: Man aged 58, BRCA2 carrier, PSA in June 2025 - Expected CommunicationRequest: PSA in the last 2 years: PSA-MON-001 applies"
Usage: #example

* insert PSAMessage(7a0f25f3-64f6-5289-a066-993a39505186)
* payload[0].contentString = "PSA in the last 2 years: PSA-MON-001 applies"
