ValueSet: ResearchSubjectStateVS
Id: research-subject-state-vs
Title: "Research subject state"
Description: "Research subject states"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/research-subject-state-vs"
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(ResearchSubjectStateCS)

* include codes from system $research-subject-state
