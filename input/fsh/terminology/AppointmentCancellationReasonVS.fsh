ValueSet: AppointmentCancellationReasonVS
Id: appointment-cancellation-reason-vs
Title: "Appointment cancellation reason"
Description: "Appointment cancellation reasons"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/appointment-cancellation-reason-vs"
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(AppointmentCancellationReasonCS)

* include codes from system $appointment-cancellation-reason
