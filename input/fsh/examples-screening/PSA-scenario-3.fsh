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

* insert PSARiskFactors(22a271da-1b4a-5d92-8d8b-168cfda96881, no_pca_risk_factors)

Instance: psa-3-request
InstanceOf: PSSRequestBundle
Title: "PSA screening - S3 - Request Bundle"
Description: "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Request Bundle"
Usage: #example

* insert PSARequest
* insert PSAEntry(psa-3-patient, 22a271da-1b4a-5d92-8d8b-168cfda96881)
* insert PSAEntry(psa-3-risk-factors, 52e25ccc-1a44-5c0a-8577-223250787ab9)

Instance: psa-3-apply
InstanceOf: Parameters
Title: "PSA screening - S3 - $apply input parameters"
Description: "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - $apply input parameters"
Usage: #example

* insert PSAApply(3, 22a271da-1b4a-5d92-8d8b-168cfda96881)

Instance: psa-3-response
InstanceOf: PSSResponseBundle
Title: "PSA screening - S3 - Expected response Bundle (A_NOT_INDICATED)"
Description: "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Expected response Bundle (A_NOT_INDICATED)"
Usage: #example

* insert PSAResponse(3, 021d8711-9478-5b4a-857d-563267b3a1c3)
* insert PSAEntry(psa-3-patient, 22a271da-1b4a-5d92-8d8b-168cfda96881)
* insert PSAEntry(psa-3-advice, c3bfef6a-bc66-5c48-a1d6-da9597c34b52)

Instance: psa-3-response-group
InstanceOf: PSSResponseRequestGroup
Title: "PSA screening - S3 - Expected RequestGroup (A_NOT_INDICATED)"
Description: "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Expected RequestGroup (A_NOT_INDICATED)"
Usage: #example

* insert PSAResponseGroup(3, 22a271da-1b4a-5d92-8d8b-168cfda96881)
* action[0]
  * title = "PSA screening"
  * description = "Average risk, 45-54: not indicated"
  * code = PSSPSAScreeningOutcomes#A_NOT_INDICATED "Average risk, 45-54: not indicated"
  * action[0]
    * textEquivalent = "Average risk, 45-54: not indicated"
    * resource = Reference(urn:uuid:c3bfef6a-bc66-5c48-a1d6-da9597c34b52)

Instance: psa-3-advice
InstanceOf: PSSResponseCommunicationRequest
Title: "PSA screening - S3 - Expected CommunicationRequest: Average risk, 45-54: not indicated"
Description: "PSA screening - scenario 3: Man aged 45, average risk, no PSA on file - Expected CommunicationRequest: Average risk, 45-54: not indicated"
Usage: #example

* insert PSAMessage(22a271da-1b4a-5d92-8d8b-168cfda96881)
* payload[0].contentString = "Average risk, 45-54: not indicated"
