ValueSet: LegalStatusOfSupplyVS
Id: legal-status-of-supply-vs
Title: "Legal status of supply"
Description: "Legal statuses of supply of medicinal products"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/legal-status-of-supply-vs"
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(LegalStatusOfSupplyCS)
* $legal-status-of-supply#100000072084 "Medicinal product subject to medical prescription"
* $legal-status-of-supply#100000072076 "Medicinal product not subject to medical prescription"
