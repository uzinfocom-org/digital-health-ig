Profile: UZCoreResearchStudy
Parent: ResearchStudy
Id: uz-core-researchstudy
Title: "UZ Core ResearchStudy"
Description: "Uzbekistan Core ResearchStudy profile, used to describe a research study that patients can take part in, such as a voluntary research group that a manager creates in the PHR administration panel and patients join in the Patient Portal"
* ^experimental = true
* ^status = #active

* title MS
* title ^short = "Name of the study that patients see, such as a study of cardiovascular diseases"

* status MS
* status from PublicationStatusVS (required)
* status ^short = "Status of the study; active studies are shown to patients in the Patient Portal"

* progressStatus MS
* progressStatus ^short = "Recruitment status of the study"
* progressStatus.state MS
* progressStatus.state ^short = "Recruitment state, such as recruiting while patients can join the study and closed-to-accrual when the study no longer accepts patients"

* description MS
* description ^short = "Short description of the study: who it is for and what participation gives"

* relatedArtifact MS
* relatedArtifact ^short = "Artifacts the study uses, such as the study questionnaire and the text of the consent to participate"
* relatedArtifact.type MS
* relatedArtifact.type ^short = "Kind of relationship, such as depends-on for a questionnaire and a consent text that participation requires"
* relatedArtifact.resource MS
* relatedArtifact.resource ^short = "Artifact referred to by its canonical URL and version (url|version), such as the study questionnaire"
* relatedArtifact.resourceReference MS
* relatedArtifact.resourceReference ^short = "Artifact referred to by a reference, such as the versioned text of the consent to participate (DocumentReference)"
* relatedArtifact.classifier from ResearchStudyArtifactVS (extensible)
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
* status = #active
* progressStatus[0].state = $research-study-status#recruiting
* description = "Tadqiqot 40 yoshdan oshgan bemorlar uchun. Ishtirokchilar bepul tekshiruvdan o'tadi."
* relatedArtifact[questionnaire].type = #depends-on
* relatedArtifact[questionnaire].classifier = $research-study-artifact#questionnaire
* relatedArtifact[questionnaire].display = "Tadqiqot so'rovnomasi"
* relatedArtifact[questionnaire].resource = "https://dhp.uz/fhir/core/Questionnaire/example-research-questionnaire|1.0.0"
* relatedArtifact[consentText].type = #depends-on
* relatedArtifact[consentText].classifier = $research-study-artifact#consent-text
* relatedArtifact[consentText].display = "Ishtirok etishga rozilik matni"
* relatedArtifact[consentText].resourceReference = Reference(DocumentReference/example-research-consent-text)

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
Title: "Example DocumentReference - Research Consent Text"
Description: "Versioned text of the consent to participate in a voluntary research group, which a patient reads in the Patient Portal before joining."
* language = #uz
* status = #current
* version = "1.0.0"
* content[0].attachment.contentType = #text/plain
* content[0].attachment.language = #uz
* content[0].attachment.title = "Ishtirok etishga rozilik matni"
* content[0].attachment.data = "TWVuIHRhZHFpcW90ZGEgaXNodGlyb2sgZXRpc2hnYSByb3ppbWFuLg=="
