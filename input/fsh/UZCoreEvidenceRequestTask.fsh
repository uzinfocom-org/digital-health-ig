Profile: UZCoreEvidenceRequestTask
Parent: Task
Id: uz-core-evidence-request-task
Title: "UZ Core Task Evidence Request"
Description: "Uzbekistan Core Task Evidence Request profile, used to record a request to collect evidence that a Ministry of Health employee creates in the PHR administration panel, such as a request based on selected patient cases or specimen test results"
* ^experimental = true
* ^status = #active

* status MS
* status from TaskStatusVS (required)
* status ^short = "Status of the request, such as requested, completed, cancelled or entered-in-error"

* statusReason MS
* statusReason ^short = "Reason the request was cancelled"

* intent MS
* intent from TaskIntentVS (required)
* intent = #order
* intent ^short = "Always order"

* code 1..1 MS
* code from TaskCodesVS (required)
* code = task-codes-cs#evidence-request
* code ^short = "Always evidence collection request"

* description 1..1 MS
* description ^short = "Subject and description of the request: what information to collect"

* authoredOn MS
* authoredOn ^short = "Date the request was created"

* input 1..* MS
* input ^short = "Basis of the request: selected patient cases or specimen test results"
* input.type MS
* input.type = task-codes-cs#evidence-basis
* input.type ^short = "Always basis of the evidence collection request"
* input.value[x] MS
* input.value[x] only Reference(UZCoreCondition or UZCoreObservation)
* input.value[x] ^short = "Patient case or specimen test result"

* note MS
* note ^short = "Comment added when the request is marked as completed"

Instance: example-evidence-request
InstanceOf: UZCoreEvidenceRequestTask
Usage: #example
Title: "Example UZ Core Task - Evidence Request"
Description: "A request to collect evidence that a Ministry of Health employee created in the PHR administration panel based on a patient case and a test result, later marked as completed with a comment."
* language = #uz
* status = #completed
* intent = #order
* code = task-codes-cs#evidence-request "Dalil yig'ish so'rovi"
* description = "Ko'rsatilgan holatlar va tahlil natijalari bo'yicha qo'shimcha ma'lumot yig'ish kerak"
* authoredOn = "2026-12-09"
* input[0].type = task-codes-cs#evidence-basis "Dalil yig'ish so'rovining asosi"
* input[=].valueReference = Reference(Condition/example-headache)
* input[+].type = task-codes-cs#evidence-basis "Dalil yig'ish so'rovining asosi"
* input[=].valueReference = Reference(Observation/cbc-panel-example)
* note[0].text = "Dalillar yig'ildi"
