ValueSet: ProvenanceActivityTypesVS
Id: provenance-activity-types-vs
Title: "Provenance activity type"
Description: "Provenance activity types"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/provenance-activity-types-vs"
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(ProvenanceActivityTypesCS)
* ^extension[+].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(DataOperationCS)
* ^extension[+].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(RecordLifecycleEventCS)

* include $v3-DocumentCompletion#LA
* include $v3-DataOperation#CREATE
* include $iso-21089-lifecycle#amend
