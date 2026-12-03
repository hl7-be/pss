// Scenario 1: Man aged 55, average risk, no PSA on file.
// Expected outcome: A_OFFER_GEN (Decision table rule 36; compact table rule 7).

Instance: psa-1-patient
InstanceOf: PSSPatient
Title: "PSA screening - S1 - Patient"
Description: "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - Patient"
Usage: #example
* insert PSAPatient(55, male)

Instance: psa-1-risk-factors
InstanceOf: Observation
Title: "PSA screening - S1 - Observation: risk factors - No prostate cancer risk factors"
Description: "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - Observation: risk factors - No prostate cancer risk factors"
Usage: #example

* insert PSARiskFactors(75dea8ef-d167-53f0-860b-fa5e17f7f2e2, no_pca_risk_factors)

Instance: psa-1-request
InstanceOf: PSSRequestBundle
Title: "PSA screening - S1 - Request Bundle"
Description: "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - Request Bundle"
Usage: #example

* insert PSARequest
* insert PSAEntry(psa-1-patient, 75dea8ef-d167-53f0-860b-fa5e17f7f2e2)
* insert PSAEntry(psa-1-risk-factors, eb577ced-9fcb-58c2-9c47-9fb6a665391b)

Instance: psa-1-apply
InstanceOf: Parameters
Title: "PSA screening - S1 - $apply input parameters"
Description: "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - $apply input parameters"
Usage: #example

* insert PSAApply(1, 75dea8ef-d167-53f0-860b-fa5e17f7f2e2)

Instance: psa-1-response
InstanceOf: PSSResponseBundle
Title: "PSA screening - S1 - Expected response Bundle (A_OFFER_GEN)"
Description: "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - Expected response Bundle (A_OFFER_GEN)"
Usage: #example

* insert PSAResponse(1, d5550e6e-b5c3-5d5b-904d-9ed14add8f9d)
* insert PSAEntry(psa-1-patient, 75dea8ef-d167-53f0-860b-fa5e17f7f2e2)
* insert PSAEntry(psa-1-sdm, 5ea3e2e1-fef8-5c08-8257-78673db28594)
* insert PSAEntry(psa-1-psa-test, 0939cd05-4f3e-5595-907f-17c6a596f0f7)

Instance: psa-1-response-group
InstanceOf: PSSResponseRequestGroup
Title: "PSA screening - S1 - Expected RequestGroup (A_OFFER_GEN)"
Description: "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - Expected RequestGroup (A_OFFER_GEN)"
Usage: #example

* insert PSAResponseGroup(1, 75dea8ef-d167-53f0-860b-fa5e17f7f2e2)
* action[0]
  * title = "PSA screening"
  * description = "Consider PSA after shared decision-making"
  * code = PSSPSAScreeningOutcomes#A_OFFER_GEN "Consider PSA after shared decision-making"
  * action[0]
    * id = "psa-1-sdm-action"
    * textEquivalent = "Discuss the benefits and harms of PSA screening with the patient"
    * resource = Reference(urn:uuid:5ea3e2e1-fef8-5c08-8257-78673db28594)
  * action[+]
    * textEquivalent = "PSA test, if the patient chooses to be screened"
    * relatedAction
      * actionId = "psa-1-sdm-action"
      * relationship = #after-end
    * resource = Reference(urn:uuid:0939cd05-4f3e-5595-907f-17c6a596f0f7)

Instance: psa-1-sdm
InstanceOf: PSSResponseCommunicationRequest
Title: "PSA screening - S1 - Expected CommunicationRequest: shared decision-making"
Description: "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - Expected CommunicationRequest: shared decision-making"
Usage: #example

* insert PSAMessage(75dea8ef-d167-53f0-860b-fa5e17f7f2e2)
* payload[0].contentString = "Average risk, aged 55 to 69: discuss the benefits and harms of PSA screening with the patient. Consider a PSA test if the patient chooses to be screened."

Instance: psa-1-psa-test
InstanceOf: PSSResponseServiceRequest
Title: "PSA screening - S1 - Expected ServiceRequest: PSA test"
Description: "PSA screening - scenario 1: Man aged 55, average risk, no PSA on file - Expected ServiceRequest: PSA test"
Usage: #example

* insert PSATestProposal(75dea8ef-d167-53f0-860b-fa5e17f7f2e2)
