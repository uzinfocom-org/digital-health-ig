CodeSystem: CareTeamStatusCS
Id: care-team-status-cs
Title: "CareTeam status translations"
Description: "CareTeam status supplement with translations in Uzbek and Russian"
* insert SupplementCodeSystemDraft(care-team-status-cs, $care-team-status, 5.0.0)

* #proposed
  * ^designation[0].language = #ru
  * ^designation[=].value = "Предложена"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Taklif etilgan"
* #active
  * ^designation[0].language = #ru
  * ^designation[=].value = "Активна"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Faol"
* #suspended
  * ^designation[0].language = #ru
  * ^designation[=].value = "Приостановлена"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Vaqtincha to'xtatilgan"
* #inactive
  * ^designation[0].language = #ru
  * ^designation[=].value = "Неактивна"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Nofaol"
* #entered-in-error
  * ^designation[0].language = #ru
  * ^designation[=].value = "Введена с ошибкой"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Xato bilan kiritilgan"
