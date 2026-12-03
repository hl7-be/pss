// Rule sets shared by the PSA screening scenarios.
// All scenarios are evaluated on the reference date 2026-12-01 (request Bundle.timestamp).

RuleSet: PSAPatient(age, gender)
* active = true
* gender = #{gender}
* deceasedBoolean = false
* extension[PSSRelevantAge].valueAge = {age} 'a' "years"

RuleSet: PSARiskFactors(n, value)
* status = #final
* category = $observation-category#survey
* code = PSSScreeningCodes#psa-risk-factors
* subject = Reference(psa-{n}-patient)
* effectiveDateTime = "2026-12-01"
* valueCodeableConcept = PSSScreeningCodes#{value}

RuleSet: PSAResult(n, date, value)
* status = #final
* category = $observation-category#laboratory
* code = $loinc#2857-1 "Prostate specific Ag [Mass/volume] in Serum or Plasma"
* subject = Reference(psa-{n}-patient)
* effectiveDateTime = "{date}"
* valueQuantity = {value} 'ng/mL' "ng/mL"

RuleSet: PSAEntry(type, id)
* entry[+].fullUrl = "http://pss.example.org/fhir/{type}/{id}"
* entry[=].resource = {id}

RuleSet: PSARequest
* type = #collection
* timestamp = "2026-12-01T09:00:00+01:00"

RuleSet: PSAApply(n)
* parameter[0].name = "subject"
* parameter[=].valueString = "Patient/psa-{n}-patient"
* parameter[+].name = "data"
* parameter[=].resource = psa-{n}-request

RuleSet: PSAResponse(n)
* identifier.value = "psa-{n}-response"
* timestamp = "2026-12-01T09:00:01+01:00"
* type = #collection
* insert PSAEntry(RequestGroup, psa-{n}-response-group)

RuleSet: PSAResponseGroup(n)
* instantiatesCanonical[0] = Canonical(GetRecommendations)
* instantiatesCanonical[+] = Canonical(GetScreeningRecommendations)
* instantiatesCanonical[+] = Canonical(GetPSARecommendations)
* groupIdentifier.value = "psa-{n}-pss-id" // PSS ID
* status = #active
* intent = #proposal
* subject = Reference(psa-{n}-patient)
* authoredOn = "2026-12-01T09:00:01+01:00"

RuleSet: PSATestProposal(n)
* status = #active
* intent = #proposal
* code = $loinc#2857-1 "Prostate specific Ag [Mass/volume] in Serum or Plasma"
* subject = Reference(psa-{n}-patient)
* instantiatesCanonical = Canonical(GetPSARecommendations)

RuleSet: PSAMessage(n)
* status = #active
* subject = Reference(psa-{n}-patient)
