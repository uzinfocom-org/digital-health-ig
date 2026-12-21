CodeSystem: GroupMemberExclusionReasonSnomedCS
Id: group-member-exclusion-reason-snomed-cs
Title: "Group member exclusion reason translations"
Description: "Group member exclusion reason supplement with translations in Uzbek and Russian"
* insert SupplementCodeSystemDraft(group-member-exclusion-reason-snomed-cs, $sct, 2026.1.0)

* #723510000 "Entered in error"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Добавлен ошибочно"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Xato bilan qo'shilgan"

* #74964007 "Other"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Другое"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Boshqa"
