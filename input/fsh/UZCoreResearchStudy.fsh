Profile: UZCoreResearchStudy
Parent: ResearchStudy
Id: uz-core-researchstudy
Title: "UZ Core ResearchStudy"
Description: "Uzbekistan Core ResearchStudy profile, used to describe a research study that patients can take part in, such as a voluntary research group that a manager creates in the PHR administration panel and patients join in the Patient Portal"
* ^experimental = true
* ^status = #active

* insert MultilingualTitle(Study)

* status MS
* status from PublicationStatusVS (required)
* status ^short = "Status of the study; active studies are shown to patients in the Patient Portal"

* progressStatus MS
* progressStatus ^short = "Timeline of the recruitment state; the current state is the entry with actual = true and no period.end"
* progressStatus.state MS
* progressStatus.state ^short = "Recruitment state: recruiting while patients can join the study, closed-to-accrual when the study no longer accepts patients"
* progressStatus.actual MS
* progressStatus.actual ^short = "true for a state that has happened, as all states set by the PHR administration panel are"
* progressStatus.period MS
* progressStatus.period ^short = "When the study was in this state; period.end is set when the state is replaced by the next one"

* descriptionSummary MS
* descriptionSummary ^short = "Short description that patients see in the Patient Portal: who the study is for and what participation gives (in Uzbek language)"
* descriptionSummary.extension contains $translation-extension named translation 0..* MS
* descriptionSummary.extension[translation] ^short = "Short description in Russian and Karakalpak languages"
* description ^short = "Full description of the study, such as a study abstract (optional)"

* relatedArtifact MS
* relatedArtifact ^short = "Artifacts the study uses, such as the study questionnaire and the text of the consent to participate"
* relatedArtifact.type MS
* relatedArtifact.type ^short = "Kind of relationship, such as depends-on for a questionnaire and a consent text that participation requires"
* relatedArtifact.resource MS
* relatedArtifact.resource ^short = "Artifact referred to by its canonical URL and version (url|version), such as the study questionnaire"
* relatedArtifact.resourceReference MS
* relatedArtifact.resourceReference ^short = "Artifact referred to by a reference, such as the versioned text of the consent to participate (DocumentReference)"
* relatedArtifact.classifier from ResearchStudyArtifactVS (preferred)
* relatedArtifact ^slicing.discriminator.type = #value
* relatedArtifact ^slicing.discriminator.path = "classifier"
* relatedArtifact ^slicing.rules = #open
* relatedArtifact ^slicing.description = "Artifacts sliced by what they are for, so a client can tell the questionnaire from the consent text"
* relatedArtifact contains questionnaire 0..1 MS and consentText 0..1 MS
* relatedArtifact[questionnaire] ^short = "Questionnaire a patient answers to join the study"
* relatedArtifact[questionnaire].type = #depends-on
* relatedArtifact[questionnaire].classifier 1..1
* relatedArtifact[questionnaire].classifier = $research-study-artifact#questionnaire
* relatedArtifact[questionnaire].resource 1..1 MS
* relatedArtifact[consentText] ^short = "Text of the consent to participate that a patient agrees to when joining the study"
* relatedArtifact[consentText].type = #depends-on
* relatedArtifact[consentText].classifier 1..1
* relatedArtifact[consentText].classifier = $research-study-artifact#consent-text
* relatedArtifact[consentText].resourceReference 1..1 MS
* relatedArtifact[consentText].resourceReference only Reference(DocumentReference)

Instance: example-voluntary-research-study
InstanceOf: UZCoreResearchStudy
Usage: #example
Title: "Example UZ Core ResearchStudy - Voluntary Research Group"
Description: "A voluntary research group created by a manager in the PHR administration panel; patients see it in the Patient Portal, give consent and answer its questionnaire to join."
* language = #uz
* title = "Yurak-qon tomir kasalliklari tadqiqoti"
  * extension[translation][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Исследование сердечно-сосудистых заболеваний"
* status = #active
* progressStatus[0].state = $research-study-status#recruiting
* progressStatus[0].actual = true
* progressStatus[0].period.start = "2026-12-01"
* descriptionSummary = "Tadqiqot 40 yoshdan oshgan bemorlar uchun. Ishtirokchilar bepul tekshiruvdan o'tadi."
  * extension[translation][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Исследование для пациентов старше 40 лет. Участники проходят бесплатное обследование."
* relatedArtifact[questionnaire].type = #depends-on
* relatedArtifact[questionnaire].classifier = $research-study-artifact#questionnaire
* relatedArtifact[questionnaire].display = "Tadqiqot so'rovnomasi"
* relatedArtifact[questionnaire].resource = "https://dhp.uz/fhir/core/Questionnaire/example-research-questionnaire|1.0.0"
* relatedArtifact[consentText].type = #depends-on
* relatedArtifact[consentText].classifier = $research-study-artifact#consent-text
* relatedArtifact[consentText].display = "Ishtirok etishga rozilik matni"
* relatedArtifact[consentText].resourceReference = Reference(DocumentReference/example-research-consent-text-v2)

Instance: example-closed-research-study
InstanceOf: UZCoreResearchStudy
Usage: #example
Title: "Example UZ Core ResearchStudy - Recruitment Closed"
Description: "A voluntary research group whose manager closed recruitment in the PHR administration panel. The earlier recruiting entry stays in progressStatus with a period.end; the current state is closed-to-accrual, so the Patient Portal no longer offers the study to new patients."
* language = #uz
* title = "Qandli diabet xavfi tadqiqoti"
  * extension[translation][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Исследование риска сахарного диабета"
* status = #active
* progressStatus[0].state = $research-study-status#recruiting
* progressStatus[0].actual = true
* progressStatus[0].period.start = "2026-09-01"
* progressStatus[0].period.end = "2026-11-30"
* progressStatus[1].state = $research-study-status#closed-to-accrual
* progressStatus[1].actual = true
* progressStatus[1].period.start = "2026-11-30"
* descriptionSummary = "Tadqiqot qandli diabet xavfi yuqori bo'lgan bemorlar uchun."
  * extension[translation][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Исследование для пациентов с высоким риском сахарного диабета."
* relatedArtifact[questionnaire].type = #depends-on
* relatedArtifact[questionnaire].classifier = $research-study-artifact#questionnaire
* relatedArtifact[questionnaire].display = "Tadqiqot so'rovnomasi"
* relatedArtifact[questionnaire].resource = "https://dhp.uz/fhir/core/Questionnaire/example-diabetes-research-questionnaire|1.0.0"
* relatedArtifact[consentText].type = #depends-on
* relatedArtifact[consentText].classifier = $research-study-artifact#consent-text
* relatedArtifact[consentText].display = "Ishtirok etishga rozilik matni"
* relatedArtifact[consentText].resourceReference = Reference(DocumentReference/example-diabetes-research-consent-text)

Instance: example-research-questionnaire
InstanceOf: UZCoreQuestionnaire
Usage: #example
Title: "Example UZ Core Questionnaire - Voluntary Research Group"
Description: "Questionnaire of a voluntary research group; an answer that excludes participation makes the patient ineligible."
* url = "https://dhp.uz/fhir/core/Questionnaire/example-research-questionnaire"
* version = "1.0.0"
* name = "ExampleResearchQuestionnaire"
* language = #uz
* status = #active
* subjectType = #Patient
* title = "Yurak-qon tomir kasalliklari tadqiqoti so'rovnomasi"
  * extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Опросник исследования сердечно-сосудистых заболеваний"
  * extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Cardiovascular disease study questionnaire"
* item[+]
  * linkId = "age-over-40"
  * text = "Yoshingiz 40 dan oshganmi?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Вам больше 40 лет?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Are you over 40 years old?"
  * type = #boolean
  * required = true

Instance: example-research-consent-text
InstanceOf: DocumentReference
Usage: #example
Title: "Example DocumentReference - Research Consent Text, First Wording"
Description: "First wording of the consent to participate in a voluntary research group. It is never edited: when the manager changed the wording, a new DocumentReference replaced it and this one became superseded. Patients who agreed to this wording keep a reference to it."
* language = #uz
* identifier.system = $research-consent-text-number
* identifier.value = "cardiovascular-study-consent"
* status = #superseded
* version = "1.0.0"
* type = $loinc#59284-0 "Consent Document"
* date = "2026-12-01T09:00:00+05:00"
* content[0].attachment.contentType = #text/plain
* content[0].attachment.language = #uz
* content[0].attachment.title = "Ishtirok etishga rozilik matni"
* content[0].attachment.data = "TWVuIHRhZHFpcW90ZGEgaXNodGlyb2sgZXRpc2hnYSByb3ppbWFuLg=="

Instance: example-research-consent-text-v2
InstanceOf: DocumentReference
Usage: #example
Title: "Example DocumentReference - Research Consent Text, Current Wording"
Description: "Current wording of the consent to participate in a voluntary research group, which a patient reads in the Patient Portal before joining. It replaces the first wording and shares its identifier."
* language = #uz
* identifier.system = $research-consent-text-number
* identifier.value = "cardiovascular-study-consent"
* status = #current
* version = "2.0.0"
* type = $loinc#59284-0 "Consent Document"
* date = "2026-12-10T11:30:00+05:00"
* relatesTo[0].code = $document-relationship-type#replaces
* relatesTo[0].target = Reference(DocumentReference/example-research-consent-text)
* content[0].attachment.contentType = #text/plain
* content[0].attachment.language = #uz
* content[0].attachment.title = "Ishtirok etishga rozilik matni"
* content[0].attachment.data = "TWVuIHRhZHFpcW90ZGEgaXNodGlyb2sgZXRpc2hnYSByb3ppbWFuLiBNYSdsdW1vdGxhcmltIGZhcWF0IHRhZHFpcW90IHVjaHVuIGlzaGxhdGlsYWRpLg=="

Instance: example-diabetes-research-questionnaire
InstanceOf: UZCoreQuestionnaire
Usage: #example
Title: "Example UZ Core Questionnaire - Diabetes Risk Research Group"
Description: "Questionnaire of the diabetes risk research group whose recruitment is closed; an answer that excludes participation makes the patient ineligible."
* url = "https://dhp.uz/fhir/core/Questionnaire/example-diabetes-research-questionnaire"
* version = "1.0.0"
* name = "ExampleDiabetesResearchQuestionnaire"
* language = #uz
* status = #active
* subjectType = #Patient
* title = "Qandli diabet xavfi tadqiqoti so'rovnomasi"
  * extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Опросник исследования риска сахарного диабета"
  * extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Diabetes risk study questionnaire"
* item[+]
  * linkId = "relative-with-diabetes"
  * text = "Yaqin qarindoshlaringiz orasida qandli diabet bilan og'riganlar bormi?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Есть ли среди ваших близких родственников больные сахарным диабетом?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Does a close relative of yours have diabetes?"
  * type = #boolean
  * required = true

Instance: example-diabetes-research-consent-text
InstanceOf: DocumentReference
Usage: #example
Title: "Example DocumentReference - Diabetes Research Consent Text"
Description: "Consent text of the diabetes risk research group, which patients agreed to before recruitment closed."
* language = #uz
* identifier.system = $research-consent-text-number
* identifier.value = "diabetes-risk-study-consent"
* status = #current
* version = "1.0.0"
* type = $loinc#59284-0 "Consent Document"
* date = "2026-09-01T09:00:00+05:00"
* content[0].attachment.contentType = #text/plain
* content[0].attachment.language = #uz
* content[0].attachment.title = "Ishtirok etishga rozilik matni"
* content[0].attachment.data = "TWVuIHFhbmRsaSBkaWFiZXQgeGF2ZmkgdGFkcWlxb3RpZGEgaXNodGlyb2sgZXRpc2hnYSByb3ppbWFuLg=="
