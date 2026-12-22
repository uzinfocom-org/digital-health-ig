Profile: UZCorePractitionerRole
Parent: PractitionerRole
Id: uz-core-practitioner-role
Title: "UZ Core PractitionerRole"
Description: "Uzbekistan Core PractitionerRole profile, used to define roles of practitioners"
* ^experimental = true
* ^status = #active
* ^date = "2025-03-12"
* ^publisher = "Uzinfocom"

* identifier MS
* identifier.use from IdentifierUseVS (required)
* identifier.type from IdentifierTypeVS (required)

* code 1..1 MS

* active and practitioner and organization and code and specialty and location and healthcareService MS

* specialty.coding ^slicing.discriminator.type = #value
* specialty.coding ^slicing.discriminator.path = "system"
* specialty.coding ^slicing.rules = #open
* specialty.coding ^slicing.description = "Specialization of the practitioner"
* specialty.coding ^slicing.ordered = false

* specialty.coding contains dhpSpecialty 0..1 MS
* specialty.coding[dhpSpecialty]
  * system 1..1 MS
  * system = "https://terminology.dhp.uz/fhir/core/CodeSystem/profession-specialization-cs"
  * code 1..1 MS
  * code from profession-specialization-vs (required)

* code.coding ^slicing.discriminator.type = #value
* code.coding ^slicing.discriminator.path = "system"
* code.coding ^slicing.rules = #open
* code.coding ^slicing.description = "Role of the practitioner"
* code.coding ^slicing.ordered = false

* code.coding contains role 0..1 MS
* code.coding[role]
  * system 1..1 MS
  * system = "https://terminology.dhp.uz/fhir/core/CodeSystem/position-and-profession-cs"
  * code 1..1 MS
  * code from position-and-profession-vs (required)

Instance: example-practitionerrole
InstanceOf: UZCorePractitionerRole
Description: "Example of a practitioner's role"
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-practitioner)
* organization = Reference(Organization/example-organization)
* code = position-and-profession-cs#2212.14 "Vrach ginekolog"
* specialty = profession-specialization-cs#394585009 "Akusherlik va ginekologiya"
* healthcareService = Reference(HealthcareService/example-healthcareservice)

Instance: example-practitionerrole-freetext
InstanceOf: UZCorePractitionerRole
Description: "Example of a practitioner's role with a freetext description"
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-practitioner)
* organization = Reference(Organization/example-organization)
* code.text = "Surgeon at Republican Specialized Scientific Center of Surgery, inpatient care"
* healthcareService = Reference(HealthcareService/example-healthcareservice)

Instance: example-patronage-nurse-role
InstanceOf: UZCorePractitionerRole
Title: "Example UZ Core PractitionerRole - Patronage Nurse"
Description: "The patronage nurse role of a family polyclinic nurse"
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-patronage-nurse)
* code = position-and-profession-cs#3221.15 "Patronaj hamshirasi"

Instance: example-physiotherapist-role
InstanceOf: UZCorePractitionerRole
Title: "Example UZ Core PractitionerRole - Physiotherapist"
Description: "The physiotherapy doctor role of a practitioner who prescribes and carries out therapeutic massage"
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-physiotherapist)
* code = position-and-profession-cs#2264.1 "Vrach fizioterapevt"

Instance: example-internist-role
InstanceOf: UZCorePractitionerRole
Title: "Example UZ Core PractitionerRole - Internist"
Description: "The internist role of a doctor who examines blood donors and lifts their medical deferrals"
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-internist)
* code = position-and-profession-cs#2212.113 "Vrach terapevt"
* specialty = profession-specialization-cs#419192003 "Ichki kasalliklar"

Instance: example-general-practitioner-role
InstanceOf: UZCorePractitionerRole
Title: "Example UZ Core PractitionerRole - General Practitioner"
Description: "The general practitioner role of a family polyclinic doctor who offers slots for appointment booking"
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-general-practitioner)
* organization = Reference(Organization/xonobod-medical-association)
* code = position-and-profession-cs#2211.1 "Umumiy amaliyot vrachi"
* specialty = profession-specialization-cs#394814009 "Umumiy amaliyot"

Instance: example-hospital-internist-role
InstanceOf: UZCorePractitionerRole
Title: "Example UZ Core PractitionerRole - Hospital Internist"
Description: "The internist role of a doctor in the inpatient department of the Xonobod city medical association"
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-hospital-internist)
* organization = Reference(Organization/xonobod-medical-association)
* code = position-and-profession-cs#2212.113 "Vrach terapevt"
* specialty = profession-specialization-cs#419192003 "Ichki kasalliklar"

Instance: example-ambulance-doctor-role
InstanceOf: UZCorePractitionerRole
Title: "Example UZ Core PractitionerRole - Ambulance Doctor"
Description: "The emergency physician role of a doctor in an ambulance crew"
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-ambulance-doctor)
* code = position-and-profession-cs#2212.105 "Tez tibbiy yordam vrachi"
