CodeSystem: PaymentTypeCS
Id: payment-type-cs
Title: "Payment type"
Description: "List of payment types used in Uzbekistan healthcare system"
* insert OriginalCodeSystemDraft(payment-type-cs)

* #paytype-0001-0001 "Bepul"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Бесплатно"
  * ^designation[+].language = #en
  * ^designation[=].value = "Free"

* #paytype-0001-0002 "Pullik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Платно"
  * ^designation[+].language = #en
  * ^designation[=].value = "Paid"

* #paytype-0001-0003 "Sug'urta"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Страхование"
  * ^designation[+].language = #en
  * ^designation[=].value = "Insurance"

* #paytype-0001-0004 "Davlat tarifi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Государственный тариф"
  * ^designation[+].language = #en
  * ^designation[=].value = "State tariff"

* #paytype-0001-0005 "Boshqalar"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Другие"
  * ^designation[+].language = #en
  * ^designation[=].value = "Other"

* #paytype-0001-0008 "Davlat tibbiy sug'urtasi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Государственное страхование"
  * ^designation[+].language = #en
  * ^designation[=].value = "State health insurance"
