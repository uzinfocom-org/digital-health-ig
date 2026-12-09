CodeSystem: DocumentReferenceStatusCS
Id: document-reference-status-cs
Title: "Document reference status translations"
Description: "Document reference status supplement with translations in Uzbek and Russian"
* insert SupplementCodeSystemDraft(document-reference-status-cs, $document-reference-status, 5.0.0)

* #current
  * ^designation[0].language = #ru
  * ^designation[=].value = "Действующий"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Amaldagi"

* #superseded
  * ^designation[0].language = #ru
  * ^designation[=].value = "Заменён"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Almashtirilgan"

* #entered-in-error
  * ^designation[0].language = #ru
  * ^designation[=].value = "Введён по ошибке"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Xato bilan kiritilgan"
