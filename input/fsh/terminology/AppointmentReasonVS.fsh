ValueSet: AppointmentReasonVS
Id: appointment-reason-vs
Title: "Appointment reason"
Description: "Appointment reasons"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/appointment-reason-vs"
* ^status = #draft
* ^experimental = true
* include encounter-reason-use-cs#mserv-0002-00001
* include encounter-reason-use-cs#mserv-0002-00002
* include encounter-reason-use-cs#mserv-0002-00003
* include encounter-purpose-cs#enc-pur-001
* include encounter-purpose-cs#enc-pur-002
* include encounter-purpose-cs#enc-pur-003
* include encounter-purpose-cs#enc-pur-004
* include codes from valueset $encounter-reason-vs
