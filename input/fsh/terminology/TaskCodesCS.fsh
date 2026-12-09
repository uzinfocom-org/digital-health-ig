CodeSystem: TaskCodesCS
Id: task-codes-cs
Title: "Task code"
Description: "Uzbekistan national codes for different types of tasks in the healthcare workflow"

* insert OriginalCodeSystemDraft(task-codes-cs)

* #approve-family-doctor "Oilaviy shifokorning roziligi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Утверждение семейного врача"
  * ^designation[+].language = #en
  * ^designation[=].value = "Approval by family doctor"

* #approve-specialist "Mutaxassisning roziligi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Утверждение узкого специалиста"
  * ^designation[+].language = #en
  * ^designation[=].value = "Approval by specialist"

* #approve-regional-commission "Mintaqaviy komissiyaning roziligi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Утверждение региональной комиссии"
  * ^designation[+].language = #en
  * ^designation[=].value = "Approval by regional commission"

* #approve-national-commission "Respublika komissiyasining roziligi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Утверждение республиканской комиссии"
  * ^designation[+].language = #en
  * ^designation[=].value = "Approval by national commission"

* #approve-hospitalization "Kasalxonaga yotqizishni tasdiqlash"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Утверждение госпитализации"
  * ^designation[+].language = #en
  * ^designation[=].value = "Hospitalization approval"

* #approve-insurance-fund "Sug'urta fondi tomonidan tasdiqlash"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Утверждение фондом страхования"
  * ^designation[+].language = #en
  * ^designation[=].value = "Approval by insurance fund"

* #evidence-request "Dalil yig'ish so'rovi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Запрос на сбор доказательств"
  * ^designation[+].language = #en
  * ^designation[=].value = "Evidence collection request"

* #evidence-basis "Dalil yig'ish so'rovining asosi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Основание запроса на сбор доказательств"
  * ^designation[+].language = #en
  * ^designation[=].value = "Basis of the evidence collection request"