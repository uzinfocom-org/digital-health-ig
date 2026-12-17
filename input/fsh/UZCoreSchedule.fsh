Profile: UZCoreSchedule
Parent: Schedule
Id: uz-core-schedule
Title: "UZ Core Schedule"
Description: "Uzbekistan Core Schedule profile, used to represent the availability of practitioners, rooms, devices or services over a planning horizon, whose bookable periods are UZ Core Slots, such as the schedule of a general practitioner's office offered for online booking"
* ^experimental = true
* ^status = #active
* ^date = "2026-11-26"
* ^publisher = "Uzinfocom"

* identifier MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Identifiers of the schedule in source systems"
* identifier ^slicing.ordered = false
* identifier contains schedule 0..1 MS
* identifier[schedule]
  * ^short = "Schedule identifier: source system, practitioner ID in it and the day covered, such as dmed-doctor-38059-20261102"
  * system 1..1 MS
  * system = $schedule-identifier
  * value 1..1 MS

* active MS
* active ^short = "Whether the schedule is in use; false when it is no longer used"

* serviceCategory MS
* serviceCategory from TXMKServiceCategoriesVS (preferred)
* serviceCategory ^short = "Broad category of the services the schedule offers, such as a consultation or diagnostics"

* serviceType only CodeableReference(UZCoreHealthcareService)

* specialty MS
* specialty from ProfessionSpecializationVS (preferred)
* specialty ^short = "Medical specialty needed for the services, such as general medical practice"

* insert MultilingualName(Schedule)

* actor MS
* actor only Reference(UZCorePatient or UZCorePractitioner or UZCorePractitionerRole or CareTeam or UZCoreRelatedPerson or UZCoreDevice or UZCoreHealthcareService or UZCoreLocation)
* actor ^short = "Whose availability the schedule holds: a practitioner role, a room (Location), a device or a healthcare service"

* planningHorizon MS
* planningHorizon ^short = "Period the schedule gives availability for; the bookable periods within it are UZ Core Slots"

* comment MS
* comment ^short = "Free-text comment about the schedule, such as booking by prior appointment only (in Uzbek language)"
* comment.extension contains $translation-extension named translation 0..* MS
* comment.extension[translation] ^short = "Comment (in Russian and Karakalpak languages)"

Instance: example-gp-schedule
InstanceOf: UZCoreSchedule
Usage: #example
Title: "Example UZ Core Schedule - General Practitioner's Office"
Description: "Schedule of a general practitioner's office for one working day, offered for appointment booking."
* language = #uz
* identifier[schedule].system = $schedule-identifier
* identifier[schedule].value = "dmed-doctor-38059-20261102"
* active = true
* serviceCategory = TXMKCS#A01 "Shifokor qabullari va konsultatsiyalari"
* specialty = profession-specialization-cs#394814009 "Umumiy amaliyot"
* name = "Umumiy amaliyot kabineti jadvali"
* name.extension[+].url = $translation-extension
* name.extension[=].extension[0].url = "lang"
* name.extension[=].extension[=].valueCode = #ru
* name.extension[=].extension[+].url = "content"
* name.extension[=].extension[=].valueString = "Расписание кабинета общей практики"
* actor[0] = Reference(PractitionerRole/example-general-practitioner-role)
* actor[+] = Reference(Location/example-gp-office-room)
* planningHorizon.start = "2026-11-02T08:00:00+05:00"
* planningHorizon.end = "2026-11-02T18:00:00+05:00"
* comment = "Oldindan yozilish bo'yicha qabul"
* comment.extension[+].url = $translation-extension
* comment.extension[=].extension[0].url = "lang"
* comment.extension[=].extension[=].valueCode = #ru
* comment.extension[=].extension[+].url = "content"
* comment.extension[=].extension[=].valueString = "Приём по предварительной записи"
