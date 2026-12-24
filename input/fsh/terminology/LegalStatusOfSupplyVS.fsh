ValueSet: LegalStatusOfSupplyVS
Id: legal-status-of-supply-vs
Title: "Legal status of supply"
Description: "Legal statuses of supply of medicinal products"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/legal-status-of-supply-vs"
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(LegalStatusOfSupplyCS)
* include codes from system $legal-status-of-supply
