CodeSystem: RecordLifecycleEventCS
Id: record-lifecycle-event-cs
Title: "Record lifecycle event translations"
Description: "Record lifecycle event supplement with translations in Uzbek and Russian"
* insert SupplementCodeSystemDraft(record-lifecycle-event-cs, $iso-21089-lifecycle, 1.0.0)

* #amend
  * ^designation[0].language = #uz
  * ^designation[=].value = "O'zgartirish"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Изменение"
