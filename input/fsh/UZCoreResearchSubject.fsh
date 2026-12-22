Profile: UZCoreResearchSubject
Parent: ResearchSubject
Id: uz-core-researchsubject
Title: "UZ Core ResearchSubject"
Description: "Uzbekistan Core ResearchSubject profile, used to record the participation of a patient in a research study, such as a patient who joins a voluntary research group in the Patient Portal after giving consent and answering the study questionnaire"
* ^experimental = true
* ^status = #active
* ^date = "2026-12-10"
* ^publisher = "Uzinfocom"

* status MS
* status from PublicationStatusVS (required)
* status ^short = "Status of the participation record, active while it is in use; the course of participation is in progress.subjectState"

* progress MS
* progress ^short = "Course of the participation of the patient in the study"
* progress.subjectState MS
* progress.subjectState from ResearchSubjectStateVS (required)
* progress.subjectState ^short = "State of the participation, such as on-study when the patient has joined, ineligible when the questionnaire answers exclude participation, off-study when the patient has left"

* period MS
* period ^short = "Period of participation in the study"
* period.start MS
* period.start ^short = "Date the patient joined the study"
* period.end MS
* period.end ^short = "Date the patient left the study"

* study MS
* study only Reference(UZCoreResearchStudy)
* study ^short = "Study the patient participates in, such as a voluntary research group"

* subject MS
* subject only Reference(UZCorePatient or UZCoreGroup or UZCoreSpecimen or UZCoreDevice or UZCoreMedication or UZCoreSubstance or UZCoreBiologicallyDerivedProduct)
* subject ^short = "Who or what participates in the study, usually the patient"

* consent MS
* consent only Reference(UZCoreConsent)
* consent ^short = "Consent of the patient to participate in the study"

Instance: example-research-subject-on-study
InstanceOf: UZCoreResearchSubject
Usage: #example
Title: "Example UZ Core ResearchSubject - Joined"
Description: "A patient who gave consent and answered the questionnaire of a voluntary research group in the Patient Portal, and whose answers do not exclude participation."
* language = #uz
* status = #active
* progress.type = $research-subject-state-type#Enrollment
* progress.subjectState = $research-subject-state#on-study
* progress.startDate = "2026-12-09"
* period.start = "2026-12-09"
* study = Reference(ResearchStudy/example-voluntary-research-study)
* subject = Reference(Patient/example-salim)
* consent = Reference(Consent/example-research-consent)

Instance: example-research-subject-ineligible
InstanceOf: UZCoreResearchSubject
Usage: #example
Title: "Example UZ Core ResearchSubject - Ineligible"
Description: "A patient who gave consent and answered the questionnaire of a voluntary research group, and whose answers exclude participation; the patient is not included in the group."
* language = #uz
* status = #active
* progress.type = $research-subject-state-type#Enrollment
* progress.subjectState = $research-subject-state#ineligible
* progress.startDate = "2026-12-10"
* study = Reference(ResearchStudy/example-voluntary-research-study)
* subject = Reference(Patient/example-nodira)
* consent = Reference(Consent/example-research-consent-ineligible)

Instance: example-research-subject-off-study
InstanceOf: UZCoreResearchSubject
Usage: #example
Title: "Example UZ Core ResearchSubject - Off-study"
Description: "The participation of the joined patient after leaving the voluntary research group in the Patient Portal: progress keeps the on-study state and adds off-study, period keeps the dates of joining and leaving, and the consent is now inactive."
* language = #uz
* status = #active
* progress[0].type = $research-subject-state-type#Enrollment
* progress[0].subjectState = $research-subject-state#on-study
* progress[0].startDate = "2026-12-09"
* progress[0].endDate = "2026-12-15"
* progress[1].type = $research-subject-state-type#Enrollment
* progress[1].subjectState = $research-subject-state#off-study
* progress[1].startDate = "2026-12-15"
* period.start = "2026-12-09"
* period.end = "2026-12-15"
* study = Reference(ResearchStudy/example-voluntary-research-study)
* subject = Reference(Patient/example-salim)
* consent = Reference(Consent/example-research-consent-inactive)
