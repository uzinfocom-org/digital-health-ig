CodeSystem: ActReasonCS
Id: actreason-cs
Title: "Act reason translations"
Description: "Act reason supplement with translations in Uzbek and Russian"
* insert SupplementCodeSystemDraft(actreason-cs, $v3-ActReason, 2.1.0)
* #RECORDMGT
  * ^designation[0].language = #ru
  * ^designation[=].value = "управление медицинскими записями"
  * ^designation[+].language = #uz
  * ^designation[=].value = "tibbiy yozuvlarni boshqarish"
* #HOPERAT
  * ^designation[0].language = #ru
  * ^designation[=].value = "операции с информацией в сфере здравоохранения"
  * ^designation[+].language = #uz
  * ^designation[=].value = "sog'liqni saqlash sohasida axborot bilan ishlash"
* #GOV
  * ^designation[0].language = #ru
  * ^designation[=].value = "правительство"
  * ^designation[+].language = #uz
  * ^designation[=].value = "hukumat"
* #HDIRECT
  * ^designation[0].language = #ru
  * ^designation[=].value = "каталог (управление каталогом пациентов)"
  * ^designation[+].language = #uz
  * ^designation[=].value = "catalogue (patient catalogue management)"
* #HPRGRP
  * ^designation[0].language = #ru
  * ^designation[=].value = "отчетность по программе здравоохранения"
  * ^designation[+].language = #uz
  * ^designation[=].value = "sog'liqni saqlash dasturi bo'yicha hisobot"
* #HSYSADMIN
  * ^designation[0].language = #ru
  * ^designation[=].value = "администрация системы здравоохранения"
  * ^designation[+].language = #uz
  * ^designation[=].value = "health system administration"
* #RECORDMGT
  * ^designation[0].language = #ru
  * ^designation[=].value = "управление медицинскими записями"
  * ^designation[+].language = #uz
  * ^designation[=].value = "medical records management"
* #PATRQT
  * ^designation[0].language = #ru
  * ^designation[=].value = "пациент запросил"
  * ^designation[+].language = #uz
  * ^designation[=].value = "bemor so'roviga ko'ra"
* #FAMRQT
  * ^designation[0].language = #ru
  * ^designation[=].value = "семья запросила"
  * ^designation[+].language = #uz
  * ^designation[=].value = "family requested"
* #PWATRNY
  * ^designation[0].language = #ru
  * ^designation[=].value = "законный представитель пациента запросил"
  * ^designation[+].language = #uz
  * ^designation[=].value = "patient's legal representative requested"
* #DISASTER
  * ^designation[0].language = #ru
  * ^designation[=].value = "катастрофа"
  * ^designation[+].language = #uz
  * ^designation[=].value = "disaster"
* #TREAT
  * ^designation[0].language = #ru
  * ^designation[=].value = "операции с информацией для оказания медицинской помощи"
  * ^designation[+].language = #uz
  * ^designation[=].value = "tibbiy yordam ko'rsatish uchun axborot bilan ishlash"
* #ETREAT
  * ^designation[0].language = #ru
  * ^designation[=].value = "операции с информацией для оказания экстренной медицинской помощи"
  * ^designation[+].language = #uz
  * ^designation[=].value = "emergency health care information operations"
* #PATADMIN
  * ^designation[0].language = #ru
  * ^designation[=].value = "администрирование пациента"
  * ^designation[+].language = #uz
  * ^designation[=].value = "bemor ma'muriyati"
* #COC
  * ^designation[0].language = #ru
  * ^designation[=].value = "координация медицинской помощи"
  * ^designation[+].language = #uz
  * ^designation[=].value = "tibbiy yordamni muvofiqlashtirish"
* #ERTREAT
  * ^designation[0].language = #ru
  * ^designation[=].value = "лечение в отделении неотложной помощи"
  * ^designation[+].language = #uz
  * ^designation[=].value = "shoshilinch yordam bo'limida davolash"
* #HPAYMT
  * ^designation[0].language = #ru
  * ^designation[=].value = "оплата медицинской помощи"
  * ^designation[+].language = #uz
  * ^designation[=].value = "tibbiy yordam uchun to'lov"
* #CAREMGT
  * ^designation[0].language = #ru
  * ^designation[=].value = "управление качеством и эффективностью медицинской помощи"
  * ^designation[+].language = #uz
  * ^designation[=].value = "tibbiy yordam sifati va samaradorligini boshqarish"



//Immunization Status Reason Codes
* #IMMUNE "immunity"
  * ^designation[0].language = #uz
  * ^designation[=].value = "immunitet"
  * ^designation[+].language = #ru
  * ^designation[=].value = "иммунитет"

* #MEDPREC "medical precaution"
  * ^designation[0].language = #uz
  * ^designation[=].value = "tibbiy ehtiyot chorasi"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Временный отказ от вакцинации по медицинским показаниям"

* #OSTOCK "product out of stock"
  * ^designation[0].language = #uz
  * ^designation[=].value = "sotuvda yo'q"
  * ^designation[+].language = #ru
  * ^designation[=].value = "отсутствие товара на складе"

* #PATOBJ "patient objection"
  * ^designation[0].language = #uz
  * ^designation[=].value = "bemorning e'tirozi"
  * ^designation[+].language = #ru
  * ^designation[=].value = "возражение пациента"

* #PHILISOP "philosophical objection"
  * ^designation[0].language = #uz
  * ^designation[=].value = "dunyoqarash sababli e'tiroz"
  * ^designation[+].language = #ru
  * ^designation[=].value = "отказ по мировоззренческим убеждениям"

* #RELIG "religious objection"
  * ^designation[0].language = #uz
  * ^designation[=].value = "diniy e'tiqod sababli e'tiroz"
  * ^designation[+].language = #ru
  * ^designation[=].value = "отказ по религиозным убеждениям"

* #VACEFF "vaccine efficacy concerns"
  * ^designation[0].language = #uz
  * ^designation[=].value = "vaksina samaradorligi shubhali"
  * ^designation[+].language = #ru
  * ^designation[=].value = "сомнения в эффективности вакцины"

* #VACSAF "vaccine safety concerns"
  * ^designation[0].language = #uz
  * ^designation[=].value = "vaksina xavfsizligidan xavotir"
  * ^designation[+].language = #ru
  * ^designation[=].value = "опасения по поводу безопасности вакцины"
