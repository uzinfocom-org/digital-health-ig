ValueSet: ResearchSubjectStateVS
Id: research-subject-state-vs
Title: "Research subject state"
Description: "Research subject states, the active codes of the HL7 research subject state code system"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/research-subject-state-vs"
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(ResearchSubjectStateCS)

* $research-subject-state#candidate
* $research-subject-state#in-prescreening
* $research-subject-state#in-screening
* $research-subject-state#eligible
* $research-subject-state#ineligible
* $research-subject-state#on-study
* $research-subject-state#on-study-intervention
* $research-subject-state#in-follow-up
* $research-subject-state#off-study
