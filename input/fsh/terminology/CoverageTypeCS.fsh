CodeSystem: CoverageTypeCS
Id: coverage-type-cs
Title: "Coverage type"
Description: "Local coverage type codes for financing source of treatment"
* insert OriginalCodeSystemDraft(coverage-type-cs)


* #covtp-0001-00001 "DTSJ Davolangan holat (PQ-311-son)"
  * ^designation[0].language = #en
  * ^designation[=].value = "State Health Insurance treated case (Resolution No. PQ-311)"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Пролеченный случай в рамках ГМС (Постановление № ПҚ-311)"

* #covtp-0001-00002 "DTSJ Imtiyozli toifaga kiruvchi bemorlarni davolash (PQ-5199-son)"
  * ^designation[0].language = #en
  * ^designation[=].value = "State Health Insurance treatment of patients belonging to privileged categories (Resolution No. PQ-5199)"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Лечение пациентов льготных категорий в рамках ГМС (Постановление № ПҚ-5199)"

* #covtp-0001-00003 "Saxovat va ko'mak jamg'armasi DTSJ orqali (PF-17-son, VMQ 462-son)"
  * ^designation[0].language = #en
  * ^designation[=].value = "Sakhovat and Support Fund through State Health Insurance (Decree No. PF-17, Resolution No. 462)"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Фонд «Саховат ва кумак» через ГМС (Указ № ПФ-17, Постановление № 462)"

* #covtp-0001-00004 "Ayollar daftari jamg'armasi DTSJ orqali (PF-17-son, VMQ 462-son)"
  * ^designation[0].language = #en
  * ^designation[=].value = "Women's Notebook Fund through State Health Insurance (Decree No. PF-17, Resolution No. 462)"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Фонд «Женская тетрадь» через ГМС (Указ № ПФ-17, Постановление № 462)"

* #covtp-0001-00005 "Yoshlar daftari jamg'armasi DTSJ orqali (PF-17-son, VMQ 462-son)"
  * ^designation[0].language = #en
  * ^designation[=].value = "Youth Notebook Fund through State Health Insurance (Decree No. PF-17, Resolution No. 462)"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Фонд «Молодежная тетрадь» через ГМС (Указ № ПФ-17, Постановление № 462)"

* #covtp-0001-00006 "Ijtimoiy himoya davlat jamg'armasi DTSJ orqali (VMQ 294-son)"
  * ^designation[0].language = #en
  * ^designation[=].value = "State Social Protection Fund through State Health Insurance (Resolution No. 294)"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Государственный фонд социальной защиты через ГМС (Постановление № 294)"

* #covtp-0001-00007 "DTSJ Global byudjet"
  * ^designation[0].language = #en
  * ^designation[=].value = "State Health Insurance global budget"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Глобальный бюджет ГМС"

* #covtp-0001-00008 "SSV byudjet"
  * ^designation[0].language = #en
  * ^designation[=].value = "Ministry of Health budget"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Бюджет Министерства здравоохранения"

* #covtp-0001-00009 "Bemor o'z hisobidan"
  * ^designation[0].language = #en
  * ^designation[=].value = "Paid by the patient"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Оплачено пациентом"

* #covtp-0001-00010 "Mahalliy byudjet"
  * ^designation[0].language = #en
  * ^designation[=].value = "Local budget"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Местный бюджет"

* #covtp-0001-00011 "Homiylik"
  * ^designation[0].language = #en
  * ^designation[=].value = "Sponsorship"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Спонсорская помощь"

* #covtp-0001-00012 "Davlat va nodavlat grantlari"
  * ^designation[0].language = #en
  * ^designation[=].value = "State and non-state grants"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Государственные и негосударственные гранты"

* #covtp-0001-00013 "Boshqalar"
  * ^designation[0].language = #en
  * ^designation[=].value = "Other"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Другое"

* #covtp-0001-00014 "Vaqf jamg'armasi"
  * ^designation[0].language = #en
  * ^designation[=].value = "Vaqf Fund"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Благотворительный общественный фонд «Вакф»"
// Source: DMED Form 066 payment_type insurance_17_decree,
// "Фонд страхования по УП-17 от 30.01.2025"; a general code was agreed on 2026-12-03.
// Russian wording follows that source; Uzbek and English are editorial translations.
* #covtp-0001-00015 "PF-17-son Farmon bo'yicha davlat tibbiy sug'urtasi"
  * ^definition = "State health insurance financing under Decree No. PF-17, without identifying a specific contributing fund."
  * ^designation[0].language = #uz
  * ^designation[=].value = "PF-17-son Farmon bo'yicha davlat tibbiy sug'urtasi"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Государственное медицинское страхование по Указу № УП-17"
  * ^designation[+].language = #en
  * ^designation[=].value = "State Health Insurance under Decree No. PF-17"
