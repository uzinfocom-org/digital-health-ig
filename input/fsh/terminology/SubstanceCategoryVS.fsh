ValueSet: SubstanceCategoryVS
Id: substance-category-vs
Title: "Substance category"
Description: "Substance categories"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/substance-category-vs"
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(SubstanceCategoryCS)

* include codes from system $substance-category
