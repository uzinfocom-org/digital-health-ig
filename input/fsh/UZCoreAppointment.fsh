Profile: UZCoreAppointment
Parent: Appointment
Id: uz-core-appointment
Title: "UZ Core Appointment"
Description: "Uzbekistan Core Appointment profile, used to represent a planned interaction between a patient and healthcare participants, such as an outpatient consultation or follow-up visit"
* ^experimental = true
* ^status = #active
* ^publisher = "Uzinfocom"

* identifier MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Identifiers of the appointment in source systems"
* identifier ^slicing.ordered = false
* identifier contains appointment 0..1 MS
* identifier[appointment]
  * ^short = "Appointment identifier: source system and appointment ID in it, such as dmed-6004649"
  * system 1..1 MS
  * system = $appointment-identifier
  * value 1..1 MS

* status MS
* status from AppointmentStatusVS (required)

* cancellationReason MS
* cancellationReason from AppointmentCancellationReasonVS (extensible)

* class MS
* class from EncounterClassVS (preferred)

* serviceCategory MS
* serviceCategory from TXMKServiceCategoriesVS (preferred)

* specialty MS
* specialty from ProfessionSpecializationVS (preferred)

* serviceType only CodeableReference(UZCoreHealthcareService)

* appointmentType MS
* appointmentType from AppointmentTypeVS (preferred)

* reason MS
* reason from AppointmentReasonVS (preferred)
* reason only CodeableReference(UZCoreCondition or UZCoreProcedure or UZCoreObservation or UZCoreImmunizationRecommendation)

* priority MS
* priority from EncounterPriorityVS (preferred)

* description MS
* replaces MS
* replaces only Reference(UZCoreAppointment)
* start MS
* end MS
* minutesDuration MS
* previousAppointment only Reference(UZCoreAppointment)
* originatingAppointment only Reference(UZCoreAppointment)
* slot MS
* slot only Reference(UZCoreSlot)
* created MS
* cancellationDate MS
* patientInstruction only CodeableReference(UZCoreDocumentReference or Binary or UZCoreCommunication)
* basedOn only Reference(UZCoreCarePlan or UZCoreDeviceRequest or UZCoreMedicationRequest or UZCoreServiceRequest)
* subject MS
* subject only Reference(UZCorePatient or UZCoreGroup)
* participant MS
* participant.type MS
* participant.type from EncounterParticipantTypeVS (extensible)
* participant.period MS
* participant.actor MS
* participant.actor only Reference(UZCorePatient or UZCoreGroup or UZCorePractitioner or UZCorePractitionerRole or UZCoreCareTeam or UZCoreRelatedPerson or UZCoreDevice or UZCoreHealthcareService or UZCoreLocation)

Instance: example-appointment
InstanceOf: UZCoreAppointment
Title: "Example UZ Core Appointment - Booked Follow-up Consultation"
Description: "A follow-up consultation with a general practitioner in Xonobod, booked in DMED into a slot of the practitioner's schedule to replace an appointment the patient cancelled the day before"
Usage: #example
* language = #uz
* identifier[appointment].system = $appointment-identifier
* identifier[appointment].value = "dmed-6004649"
* status = #booked
* class[0] = $v3-ActCode#AMB
* serviceCategory = TXMKCS#A01 "Shifokor qabullari va konsultatsiyalari"
* specialty = profession-specialization-cs#394814009 "Umumiy amaliyot"
* appointmentType = $v2-0276#FOLLOWUP
* reason[0].concept = encounter-reason-use-cs#mserv-0002-00001 "Kasallik"
* reason[0].reference = Reference(example-headache)
* priority = $v3ActPriority#R
* description = "Bosh og'rig'i bo'yicha umumiy amaliyot shifokorining takroriy konsultatsiyasi"
* replaces = Reference(example-appointment-cancelled)
* start = "2026-11-02T09:30:00+05:00"
* end = "2026-11-02T10:00:00+05:00"
* minutesDuration = 30
* slot = Reference(example-slot-busy)
* created = "2026-11-01T09:20:00+05:00"
* subject = Reference(example-patient)
* participant[0].actor = Reference(example-patient)
* participant[0].status = #accepted
* participant[1].type = $v3-ParticipationType#ATND
* participant[1].period.start = "2026-11-02T09:30:00+05:00"
* participant[1].period.end = "2026-11-02T10:00:00+05:00"
* participant[1].actor = Reference(example-general-practitioner-role)
* participant[1].status = #accepted

Instance: example-appointment-cancelled
InstanceOf: UZCoreAppointment
Title: "Example UZ Core Appointment - Cancelled"
Description: "A routine general practitioner consultation that the patient cancelled through the reminder system the day before"
Usage: #example
* language = #uz
* identifier[appointment].system = $appointment-identifier
* identifier[appointment].value = "dmed-6004612"
* status = #cancelled
* cancellationReason = $appointment-cancellation-reason#pat-crs
* class[0] = $v3-ActCode#AMB
* serviceCategory = TXMKCS#A01 "Shifokor qabullari va konsultatsiyalari"
* specialty = profession-specialization-cs#394814009 "Umumiy amaliyot"
* appointmentType = $v2-0276#ROUTINE
* reason[0].concept = encounter-reason-use-cs#mserv-0002-00001 "Kasallik"
* reason[0].reference = Reference(example-headache)
* priority = $v3ActPriority#R
* start = "2026-11-02T09:00:00+05:00"
* end = "2026-11-02T09:30:00+05:00"
* minutesDuration = 30
* created = "2026-10-26T14:20:00+05:00"
* cancellationDate = "2026-11-01T09:00:00+05:00"
* subject = Reference(example-patient)
* participant[0].actor = Reference(example-patient)
* participant[0].status = #accepted
* participant[1].type = $v3-ParticipationType#ATND
* participant[1].actor = Reference(example-general-practitioner-role)
* participant[1].status = #accepted
