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
* study ^short = "Study the patient participates in, such as a voluntary research group"

* subject MS
* subject only Reference(UZCorePatient)
* subject ^short = "Patient who participates in the study"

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
Description: "A patient whose questionnaire answers exclude participation in a voluntary research group; the patient is not included in the group."
* language = #uz
* status = #active
* progress.type = $research-subject-state-type#Enrollment
* progress.subjectState = $research-subject-state#ineligible
* progress.startDate = "2026-12-09"
* study = Reference(ResearchStudy/example-voluntary-research-study)
* subject = Reference(Patient/example-salim)

Instance: example-research-subject-off-study
InstanceOf: UZCoreResearchSubject
Usage: #example
Title: "Example UZ Core ResearchSubject - Off-study"
Description: "A patient who left a voluntary research group in the Patient Portal; the participation keeps the dates of joining and leaving."
* language = #uz
* status = #active
* progress.type = $research-subject-state-type#Enrollment
* progress.subjectState = $research-subject-state#off-study
* progress.startDate = "2027-03-01"
* period.start = "2026-12-09"
* period.end = "2027-03-01"
* study = Reference(ResearchStudy/example-voluntary-research-study)
* subject = Reference(Patient/example-salim)
* consent = Reference(Consent/example-research-consent)
