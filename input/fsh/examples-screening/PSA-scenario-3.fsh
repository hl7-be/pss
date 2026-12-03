// Scenario 3: Man aged 45, average risk, no PSA on file.
// Expected outcome: A_NOT_INDICATED (Decision table rule 24; compact table rule 6).

Instance: psa-3-patient
InstanceOf: PSSPatient
Title: "PSA screening - S3 - Patient"
Description: "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Patient"
Usage: #example
* insert PSAPatient(45, male)

Instance: psa-3-risk-factors
InstanceOf: Observation
Title: "PSA screening - S3 - Observation: risk factors - No prostate cancer risk factors"
Description: "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Observation: risk factors - No prostate cancer risk factors"
Usage: #example

* insert PSARiskFactors(3, no_pca_risk_factors)

Instance: psa-3-request
InstanceOf: PSSRequestBundle
Title: "PSA screening - S3 - Request Bundle"
Description: "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Request Bundle"
Usage: #example

* insert PSARequest
* insert PSAEntry(Patient, psa-3-patient)
* insert PSAEntry(Observation, psa-3-risk-factors)

Instance: psa-3-apply
InstanceOf: Parameters
Title: "PSA screening - S3 - $apply input parameters"
Description: "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - $apply input parameters"
Usage: #example

* insert PSAApply(3)

Instance: psa-3-response
InstanceOf: PSSResponseBundle
Title: "PSA screening - S3 - Expected response Bundle (A_NOT_INDICATED)"
Description: "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Expected response Bundle (A_NOT_INDICATED)"
Usage: #example

* insert PSAResponse(3)
* insert PSAEntry(CommunicationRequest, psa-3-advice)

Instance: psa-3-response-group
InstanceOf: PSSResponseRequestGroup
Title: "PSA screening - S3 - Expected RequestGroup (A_NOT_INDICATED)"
Description: "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Expected RequestGroup (A_NOT_INDICATED)"
Usage: #example

* insert PSAResponseGroup(3)
* action[0]
  * title = "PSA screening"
  * description = "Average risk, 45-54: not indicated"
  * code = PSSPSAScreeningOutcomes#A_NOT_INDICATED "Average risk, 45-54: not indicated"
  * action[0]
    * textEquivalent = "Average risk, 45-54: not indicated"
    * resource = Reference(psa-3-advice)

Instance: psa-3-advice
InstanceOf: PSSResponseCommunicationRequest
Title: "PSA screening - S3 - Expected CommunicationRequest: Average risk, 45-54: not indicated"
Description: "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Expected CommunicationRequest: Average risk, 45-54: not indicated"
Usage: #example

* insert PSAMessage(3)
* payload[0].contentString = "Average risk, 45-54: not indicated"
