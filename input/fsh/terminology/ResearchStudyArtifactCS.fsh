CodeSystem: ResearchStudyArtifactCS
Id: research-study-artifact-cs
Title: "Research study artifact"
Description: "What an artifact in `ResearchStudy.relatedArtifact` is for, so that a client can tell the study questionnaire from the consent text without reading each artifact."
* insert OriginalCodeSystemDraft(research-study-artifact-cs)

* #questionnaire "Tadqiqot so'rovnomasi"
  * ^definition = "The questionnaire a patient answers to join the study."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Опросник исследования"
  * ^designation[+].language = #en
  * ^designation[=].value = "Study questionnaire"

* #consent-text "Ishtirok etishga rozilik matni"
  * ^definition = "The text of the consent to participate that a patient agrees to when joining the study."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Текст согласия на участие"
  * ^designation[+].language = #en
  * ^designation[=].value = "Consent text"
