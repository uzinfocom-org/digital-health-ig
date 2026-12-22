Profile: UZCoreProvenance
Parent: Provenance
Id: uz-core-provenance
Title: "UZ Core Provenance"
Description: "Uzbekistan Core Provenance profile, used to record the origin and history of resources, such as document signatures, imaging study metadata, the lifting of a blood donor deferral and an ambulance doctor's correction of a call card record"
* ^experimental = true
* ^status = #active
* ^date = "2025-03-13"
* ^publisher = "Uzinfocom"

* target and occurredDateTime and activity and patient and agent and entity and signature MS

* target only Reference(UZCoreAdverseEvent or UZCoreAllergyIntolerance or UZCoreCarePlan or UZCoreCareTeam or UZCoreComposition or UZCoreCondition or UZCoreDeviceRequest or UZCoreDeviceUsage or UZCoreDiagnosticReport or UZCoreDocumentReference or UZCoreEncounter or UZCoreEpisodeOfCare or UZCoreFlag or UZCoreGoal or UZCoreImmunization or UZCoreMedication or UZCoreMedicationAdministration or UZCoreMedicationDispense or UZCoreMedicationRequest or UZCoreObservation or UZCoreProcedure or UZCoreQuestionnaireResponse or UZCoreServiceRequest or UZCoreSocioeconomicObservation or UZCoreSpecimen or Bundle or ImagingStudy)
* encounter only Reference(UZCoreEncounter)
* activity from ProvenanceActivityTypesVS (required)
* agent
  * type and who MS
  * type from ProvenanceParticipationRoleTypeVS (required)
  * who only Reference(UZCorePractitionerRole or UZCoreOrganization or UZCoreDevice)
  * onBehalfOf only Reference(UZCorePractitioner or UZCorePractitionerRole or UZCoreOrganization or UZCoreCareTeam or UZCorePatient)
* entity
  * role and what MS
  * role from ProvenanceEntityRoleVS (required)
* signature
  * type and when and who and sigFormat and data MS
  * type ^slicing.discriminator.type = #value
  * type ^slicing.discriminator.path = "system"
  * type ^slicing.rules = #open
  * type ^slicing.description = "A national signature-type code is required; additional type codings from other systems are allowed"
  * type contains nationalType 1..1 MS
  * type[nationalType] from SignatureTypeVS (required)
  * type[nationalType].system = Canonical(SignatureTypeCS)
  * who only Reference(UZCorePractitionerRole)

Instance: example-pdf-document
InstanceOf: UZCoreDocumentReference
Description: "Example of a PDF document signed via oneID"
Usage: #example
* status = #current
* content.attachment
  * contentType = #application/pdf
  * url = "https://example.com/documents/sample-report.pdf"
  * title = "Sample Medical Report"

Instance: example-provenance
InstanceOf: UZCoreProvenance
Description: "Example of a provenance event"
Usage: #example
* language = #uz
* target = Reference(DocumentReference/example-pdf-document)
* occurredDateTime = "2025-02-05T12:58:00+05:00"
* activity = $v3-DocumentCompletion#LA
* patient = Reference(Patient/example-patient)
* agent
  * type = $provenance-participant-type#author
  * who = Reference(PractitionerRole/example-practitionerrole)
* signature
  * type[nationalType] = signature-type-cs#biometricAuth
  * when = "2025-02-05T12:58:00+05:00"
  * who = Reference(PractitionerRole/example-practitionerrole)
  * sigFormat = #application/signature+xml
  * data = "dGhpcyBibG9iIGlzIHNuaXBwZWQ="

Instance: example-imaging-study-provenance
InstanceOf: UZCoreProvenance
Usage: #example
Title: "Example UZ Core Provenance - Imaging Study Metadata"
Description: "An example of recording the source of imaging study metadata registered in the DHP by the RIS."
* language = #en

* target = Reference(ImagingStudy/example-imaging-study)
* patient = Reference(Patient/example-nodira)

* occurredDateTime = "2026-11-27T09:30:00+05:00"
* recorded = "2026-11-27T09:30:05+05:00"

* activity = $v3-DataOperation#CREATE

* agent[0].type = $provenance-participant-type#author
* agent[0].who = Reference(Device/example-pacs)
* agent[0].who.display = "Picture Archiving and Communication System"

* agent[1].type = $provenance-participant-type#enterer
* agent[1].who = Reference(Device/example-ris)
* agent[1].who.display = "Radiology Information System"
* agent[1].onBehalfOf = Reference(Organization/example-organization)

Instance: example-medication-request-provenance
InstanceOf: UZCoreProvenance
Usage: #example
Title: "Example UZ Core Provenance - Signed Prescription"
Description: "An example of the prescriber's signature on an outpatient prescription, obtained via oneID."
* language = #en

* target = Reference(MedicationRequest/example-medication-request)
* patient = Reference(Patient/example-salim)

* occurredDateTime = "2026-03-02T06:44:12+05:00"
* recorded = "2026-03-02T06:44:20+05:00"

* activity = $v3-DocumentCompletion#LA

* agent[0].type = $provenance-participant-type#author
* agent[0].who = Reference(PractitionerRole/example-practitionerrole)

* signature[0].type[nationalType] = signature-type-cs#biometricAuth
* signature[0].when = "2026-03-02T06:44:20+05:00"
* signature[0].who = Reference(PractitionerRole/example-practitionerrole)
* signature[0].sigFormat = #application/signature+xml
* signature[0].data = "dGhpcyBibG9iIGlzIHNuaXBwZWQ="

Instance: example-flag-amendment-provenance
InstanceOf: UZCoreProvenance
Title: "Example UZ Core Provenance - Flag Amendment"
Description: "Records which internist lifted a temporary blood donor deferral and when; the justification is on the Flag in its statusReason extension."
Usage: #example
* language = #uz
* target = Reference(Flag/example-donation-deferral-lifted-flag)
* patient = Reference(Patient/example-nodira)
* occurredDateTime = "2026-12-10T11:30:00+05:00"
* recorded = "2026-12-10T11:30:02+05:00"
* activity = $iso-21089-lifecycle#amend
* agent
  * type = $provenance-participant-type#author
  * who = Reference(PractitionerRole/example-internist-role)

Instance: example-ambulance-heart-rate
InstanceOf: Observation
Title: "Example UZ Core Observation - Corrected Heart Rate in an Ambulance Call"
Description: "A heart rate the ambulance crew doctor measured during an ambulance call and corrected after the ambulance dispatch system had sent it to the DHP"
Usage: #example
* meta.profile[0] = "https://dhp.uz/fhir/core/StructureDefinition/uz-core-observation"
* meta.profile[+] = "http://hl7.org/fhir/StructureDefinition/vitalsigns"
* meta.profile[+] = "http://hl7.org/fhir/StructureDefinition/heartrate"
* language = #uz
* status = #corrected
* category = $observation-category#vital-signs "Vital Signs"
* code = $loinc#8867-4 "Heart rate"
* subject = Reference(Patient/example-patient)
* encounter = Reference(Encounter/example-ambulance-encounter)
* effectiveDateTime = "2026-03-14T21:15:00+05:00"
* performer = Reference(PractitionerRole/example-ambulance-doctor-role)
* valueQuantity = 112 '/min' "beats/minute"

Instance: example-ambulance-observation-correction-provenance
InstanceOf: UZCoreProvenance
Title: "Example UZ Core Provenance - Corrected Ambulance Call Observation"
Description: "Records which ambulance crew doctor corrected a heart rate after the ambulance dispatch system had sent it to the DHP, and when."
Usage: #example
* language = #uz
* target = Reference(Observation/example-ambulance-heart-rate)
* encounter = Reference(Encounter/example-ambulance-encounter)
* patient = Reference(Patient/example-patient)
* occurredDateTime = "2026-03-14T22:10:00+05:00"
* recorded = "2026-03-14T22:10:03+05:00"
* activity = $iso-21089-lifecycle#amend
* agent
  * type = $provenance-participant-type#author
  * who = Reference(PractitionerRole/example-ambulance-doctor-role)
