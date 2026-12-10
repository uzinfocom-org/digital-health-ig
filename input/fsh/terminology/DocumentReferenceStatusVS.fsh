ValueSet: DocumentReferenceStatusVS
Id: document-reference-status-vs
Title: "Document reference status"
Description: "Document reference statuses"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/document-reference-status-vs"
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(DocumentReferenceStatusCS)

* include codes from system $document-reference-status
