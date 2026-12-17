ValueSet: GroupMemberExclusionReasonVS
Id: group-member-exclusion-reason-vs
Title: "Group member exclusion reason"
Description: "Reasons why a member was taken out of a group"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/group-member-exclusion-reason-vs"
* ^experimental = true
* ^language = #uz
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(GroupMemberExclusionReasonSnomedCS)
* include codes from system group-member-exclusion-reason-cs
* include $sct#723510000
* include $sct#74964007
