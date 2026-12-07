CodeSystem: SubstanceCategoryCS
Id: substance-category-cs
Title: "Substance category translations"
Description: "Substance category supplement with translations in Uzbek and Russian"
* insert SupplementCodeSystemDraft(substance-category-cs, $substance-category, 1.0.1)

* #allergen
  * ^designation[0].language = #uz
  * ^designation[=].value = "Allergen"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Аллерген"
* #biological
  * ^designation[0].language = #uz
  * ^designation[=].value = "Biologik modda"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Биологическое вещество"
* #body
  * ^designation[0].language = #uz
  * ^designation[=].value = "Organizm moddasi"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Вещество организма"
* #chemical
  * ^designation[0].language = #uz
  * ^designation[=].value = "Kimyoviy modda"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Химическое вещество"
* #food
  * ^designation[0].language = #uz
  * ^designation[=].value = "Oziq-ovqat moddasi"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Пищевое вещество"
* #drug
  * ^designation[0].language = #uz
  * ^designation[=].value = "Dori vositasi"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Лекарственное средство"
* #material
  * ^designation[0].language = #uz
  * ^designation[=].value = "Material"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Материал"
