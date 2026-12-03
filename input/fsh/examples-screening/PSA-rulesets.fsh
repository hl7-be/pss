// Rule sets shared by the PSA screening scenarios.
// Resources in a Bundle have urn:uuid fullUrls, and refer to each other by those urn:uuid.
// All scenarios are evaluated on the reference date 2026-12-01 (request Bundle.timestamp).

RuleSet: PSAPatient(age, gender)
* active = true
* gender = #{gender}
* deceasedBoolean = false
* extension[PSSRelevantAge].valueAge = {age} 'a' "years"

RuleSet: PSARiskFactors(patient, value)
* status = #final
* category = $observation-category#survey
* code = PSSScreeningCodes#psa-risk-factors
* subject = Reference(urn:uuid:{patient})
* effectiveDateTime = "2026-12-01"
* valueCodeableConcept = PSSScreeningCodes#{value}

RuleSet: PSAResult(patient, date, value)
* status = #final
* category = $observation-category#laboratory
* code = $loinc#2857-1 "Prostate specific Ag [Mass/volume] in Serum or Plasma"
* subject = Reference(urn:uuid:{patient})
* effectiveDateTime = "{date}"
* valueQuantity = {value} 'ng/mL' "ng/mL"

RuleSet: PSAEntry(id, uuid)
* entry[+].fullUrl = "urn:uuid:{uuid}"
* entry[=].resource = {id}

RuleSet: PSARequest
* type = #collection
* timestamp = "2026-12-01T09:00:00+01:00"

RuleSet: PSAApply(n, patient)
* parameter[0].name = "subject"
* parameter[=].valueString = "urn:uuid:{patient}"
* parameter[+].name = "data"
* parameter[=].resource = psa-{n}-request

RuleSet: PSAResponse(n, group)
* identifier.value = "psa-{n}-response"
* timestamp = "2026-12-01T09:00:01+01:00"
* type = #collection
* insert PSAEntry(psa-{n}-response-group, {group})

RuleSet: PSAResponseGroup(n, patient)
* instantiatesCanonical[0] = Canonical(GetRecommendations)
* instantiatesCanonical[+] = Canonical(GetScreeningRecommendations)
* instantiatesCanonical[+] = Canonical(GetPSARecommendations)
* groupIdentifier.value = "psa-{n}-pss-id" // PSS ID
* identifier.value = "psa-{n}-pss-id" // PSS ID, also in groupIdentifier
* status = #active
* intent = #proposal
* subject = Reference(urn:uuid:{patient})
* authoredOn = "2026-12-01T09:00:01+01:00"

RuleSet: PSATestProposal(patient)
* status = #active
* intent = #option
* code = $loinc#2857-1 "Prostate specific Ag [Mass/volume] in Serum or Plasma"
* subject = Reference(urn:uuid:{patient})
* instantiatesCanonical = Canonical(GetPSARecommendations)

RuleSet: PSAMessage(patient)
* status = #active
* subject = Reference(urn:uuid:{patient})
