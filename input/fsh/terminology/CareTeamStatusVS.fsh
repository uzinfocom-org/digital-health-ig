ValueSet: CareTeamStatusVS
Id: care-team-status-vs
Title: "CareTeam status"
Description: "CareTeam statuses"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/care-team-status-vs"
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(CareTeamStatusCS)

* include codes from system $care-team-status
