CodeSystem: ResearchSubjectStateCS
Id: research-subject-state-cs
Title: "Research subject state translations"
Description: "Research subject state supplement with translations in Uzbek and Russian"
* insert SupplementCodeSystemDraft(research-subject-state-cs, $research-subject-state, 2.0.0)

* #candidate
  * ^designation[0].language = #ru
  * ^designation[=].value = "Кандидат"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Nomzod"

* #in-prescreening
  * ^designation[0].language = #ru
  * ^designation[=].value = "На предварительном отборе"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Dastlabki tekshiruvda"

* #in-screening
  * ^designation[0].language = #ru
  * ^designation[=].value = "На отборе"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Tekshiruvda"

* #eligible
  * ^designation[0].language = #ru
  * ^designation[=].value = "Подходит"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Mos keladi"

* #ineligible
  * ^designation[0].language = #ru
  * ^designation[=].value = "Не подходит"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Mos kelmaydi"

* #on-study
  * ^designation[0].language = #ru
  * ^designation[=].value = "Участвует в исследовании"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Tadqiqotda ishtirok etmoqda"

* #on-study-intervention
  * ^designation[0].language = #ru
  * ^designation[=].value = "Участвует: этап вмешательства"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Tadqiqotda: aralashuv bosqichi"

* #in-follow-up
  * ^designation[0].language = #ru
  * ^designation[=].value = "На последующем наблюдении"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Keyingi kuzatuvda"

* #off-study
  * ^designation[0].language = #ru
  * ^designation[=].value = "Вне исследования"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Tadqiqotdan chiqarilgan"

* #follow-up
  * ^designation[0].language = #ru
  * ^designation[=].value = "Наблюдение"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Kuzatuv"

* #not-registered
  * ^designation[0].language = #ru
  * ^designation[=].value = "Не зарегистрирован"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Ro'yxatdan o'tmagan"

* #on-study-observation
  * ^designation[0].language = #ru
  * ^designation[=].value = "Участвует: этап наблюдения"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Tadqiqotda: kuzatuv bosqichi"

* #pending-on-study
  * ^designation[0].language = #ru
  * ^designation[=].value = "Ожидает включения в исследование"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Tadqiqotga kiritilishi kutilmoqda"

* #potential-candidate
  * ^designation[0].language = #ru
  * ^designation[=].value = "Потенциальный кандидат"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Ehtimoliy nomzod"

* #screening
  * ^designation[0].language = #ru
  * ^designation[=].value = "Отбор"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Saralash"

* #withdrawn
  * ^designation[0].language = #ru
  * ^designation[=].value = "Вышел из исследования"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Tadqiqotdan chiqqan"
