// This file contains only example instances to help enforce referential integrity within the profiles
// As soon as a profile for an instance is created, the instance should be removed from this file

Instance: example-imaging-study
InstanceOf: ImagingStudy
Usage: #example
Title: "Example ImagingStudy - Bilateral Breast Mammography"
Description: "Bilateral mammography registered in the DHP by the RIS after image acquisition."
* language = #en
* identifier.system = "urn:dicom:uid"
* identifier.value = "urn:oid:2.25.123456789012345678901"
* status = #available
* modality = $dicom-dcm#MG
* subject = Reference(example-nodira)
* encounter = Reference(example-mammography-encounter)
* started = "2026-11-27T09:00:00+05:00"
* basedOn = Reference(example-mammography-order)
* partOf = Reference(example-mammography-procedure)
* endpoint = Reference(example-pacs-endpoint)
* numberOfSeries = 4
* numberOfInstances = 4
* description = "Bilateral breast mammography"
* series[0].uid = "2.25.123456789012345678902"
* series[0].number = 1
* series[0].modality = $dicom-dcm#MG
* series[0].description = "Right breast craniocaudal view (R-CC)"
* series[0].numberOfInstances = 1
* series[0].bodySite.concept = $sct#76752008 "Breast structure"
* series[0].laterality = $sct#24028007 "Right"
* series[1].uid = "2.25.123456789012345678903"
* series[1].number = 2
* series[1].modality = $dicom-dcm#MG
* series[1].description = "Left breast craniocaudal view (L-CC)"
* series[1].numberOfInstances = 1
* series[1].bodySite.concept = $sct#76752008 "Breast structure"
* series[1].laterality = $sct#7771000 "Left"
* series[2].uid = "2.25.123456789012345678904"
* series[2].number = 3
* series[2].modality = $dicom-dcm#MG
* series[2].description = "Right breast mediolateral oblique view (R-MLO)"
* series[2].numberOfInstances = 1
* series[2].bodySite.concept = $sct#76752008 "Breast structure"
* series[2].laterality = $sct#24028007 "Right"
* series[3].uid = "2.25.123456789012345678905"
* series[3].number = 4
* series[3].modality = $dicom-dcm#MG
* series[3].description = "Left breast mediolateral oblique view (L-MLO)"
* series[3].numberOfInstances = 1
* series[3].bodySite.concept = $sct#76752008 "Breast structure"
* series[3].laterality = $sct#7771000 "Left"

Instance: example-pacs-endpoint
InstanceOf: Endpoint
Usage: #example
Title: "Example Endpoint - PACS DICOMweb"
Description: "A PACS endpoint providing access to acquired medical images."
* language = #en
* status = #active
* connectionType = http://terminology.hl7.org/CodeSystem/endpoint-connection-type#dicom-wado-rs
* name = "PACS DICOMweb Service"
* managingOrganization = Reference(example-organization)
* address = "https://pacs.example.org/dicomweb"

Instance: example-patient
InstanceOf: Patient
Usage: #example
Title: "example-patient"
Description: "Example of a patient"
* name
  * family = "Ибрагимов"
  * given = "Алишер"

Instance: example-cbc-order
InstanceOf: ServiceRequest
Usage: #example
Description: "Example ServiceRequest for CBC (Umumiy qon tahlili) order"
* status = #active
* intent = #order
* code = observation-lab-research-codes-cs#lab-A "CBC panel"
* subject = Reference(Patient/example-salim)
* requester = Reference(Practitioner/example-practitioner)
* authoredOn = "2025-11-04T08:00:00Z"
* specimen[0] = Reference(Specimen/example-specimen-blood-cbc)

Instance: example-hospitalization-referral
InstanceOf: ServiceRequest
Usage: #example
Description: "Example state-insurance referral for planned hospitalization; its approval chain is tracked by the UZCoreTask examples"
* status = #active
* intent = #order
* code = $sct#306206005 "Referral to service"
* subject = Reference(Patient/example-nodira)
* requester = Reference(PractitionerRole/example-practitionerrole)
* authoredOn = "2026-03-05T08:00:00Z"

Instance: example-transaction-bundle
InstanceOf: Bundle
Usage: #example
Title: "Example Transaction Bundle"
Description: "Example transaction bundle that submits an episode of care, two encounters, and three observations in a single transaction"
* type = #transaction

* entry[0].fullUrl = "urn:uuid:a1b2c3d4-5678-90ab-cdef-111111111111"
* entry[=].resource = UZCoreEpisodeOfCare-Example
* entry[=].request.method = #POST
* entry[=].request.url = "EpisodeOfCare"

* entry[+].fullUrl = "urn:uuid:a1b2c3d4-5678-90ab-cdef-222222222222"
* entry[=].resource = example-encounter
* entry[=].request.method = #POST
* entry[=].request.url = "Encounter"

* entry[+].fullUrl = "urn:uuid:a1b2c3d4-5678-90ab-cdef-333333333333"
* entry[=].resource = blood-pressure-example
* entry[=].request.method = #POST
* entry[=].request.url = "Observation"

* entry[+].fullUrl = "urn:uuid:a1b2c3d4-5678-90ab-cdef-444444444444"
* entry[=].resource = body-weight-example
* entry[=].request.method = #POST
* entry[=].request.url = "Observation"

* entry[+].fullUrl = "urn:uuid:a1b2c3d4-5678-90ab-cdef-555555555555"
* entry[=].resource = body-temperature-example
* entry[=].request.method = #POST
* entry[=].request.url = "Observation"

Instance: example-transaction-response
InstanceOf: Bundle
Usage: #example
Title: "Example Transaction Response"
Description: "Example of a successful transaction response where all resources were created"
* type = #transaction-response

* entry[0].response.status = "201 Created"
* entry[=].response.location = "EpisodeOfCare/UZCoreEpisodeOfCare-Example/_history/1"
* entry[=].response.lastModified = "2026-02-24T10:00:00Z"

* entry[+].response.status = "201 Created"
* entry[=].response.location = "Encounter/example-encounter/_history/1"
* entry[=].response.lastModified = "2026-02-24T10:00:00Z"

* entry[+].response.status = "201 Created"
* entry[=].response.location = "Observation/blood-pressure-example/_history/1"
* entry[=].response.lastModified = "2026-02-24T10:00:00Z"

* entry[+].response.status = "201 Created"
* entry[=].response.location = "Observation/body-weight-example/_history/1"
* entry[=].response.lastModified = "2026-02-24T10:00:00Z"

* entry[+].response.status = "201 Created"
* entry[=].response.location = "Observation/body-temperature-example/_history/1"
* entry[=].response.lastModified = "2026-02-24T10:00:00Z"

Instance: example-transaction-response-error
InstanceOf: OperationOutcome
Usage: #example
Title: "Example Transaction Error"
Description: "Example OperationOutcome returned when a transaction fails due to a validation error"
* issue[0].severity = #error
* issue[=].code = #required
* issue[=].diagnostics = "Observation.status: minimum required = 1, but only found 0 (from https://dhp.uz/fhir/core/StructureDefinition/uz-core-observation)"
* issue[=].expression = "Bundle.entry[2].resource.ofType(Observation)"

// ============== Questionnaire Instance ==============

Instance: PatientSatisfactionQuestionnaire
InstanceOf: UZCoreQuestionnaire
Usage: #definition
Title: "Patient Satisfaction Survey"
Description: "Example patient satisfaction survey questionnaire (for Patient Portal)"
* url = "https://dhp.uz/fhir/core/Questionnaire/PatientSatisfactionQuestionnaire"
* name = "PatientSatisfactionQuestionnaire"
* language = #uz
* status = #active
* subjectType = #Patient
* title = "Bemor so'rovnomasi"
  * extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Опросник удовлетворённости пациента"
  * extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Patient Satisfaction Survey"
* description = "Bemor so'rovnomasi uchun savollar (Patient Portal uchun)"
  * extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Вопросы для опросника пациента (для Patient Portal)"
  * extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Patient satisfaction survey questions (for Patient Portal)"

// Question 1: How did you make an appointment?
* item[+]
  * linkId = "appointment-method"
  * text = "Qabulga qanday yozildingiz?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Как вы записались на приём?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "How did you make an appointment?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $patient-satisfaction-cs#remote "Masofadan yozildim («Портал Пациента» orqali)"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Дистанционно (через Портал Пациента)"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Remotely (via Patient Portal)"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#in-person "Tibbiyot muassasasiga kelib yozildim"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "По приходу в мед.учреждение"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "In person at the medical facility"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#phone "Telefon orqali yozildim"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "По телефону"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "By phone"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#by-staff "Meni shifokor / hamshira yozdi"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Записал врач/мед.сестра"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Scheduled by doctor/nurse"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#other "Boshqa"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Другое"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Other"
  * item[+]
    * linkId = "appointment-method-other"
    * text = "Boshqa (ko'rsating)"
      * extension[$translation-extension][+]
        * extension[lang].valueCode = #ru
        * extension[content].valueString = "Другое (укажите)"
      * extension[$translation-extension][+]
        * extension[lang].valueCode = #en
        * extension[content].valueString = "Other (please specify)"
    * type = #string

// Question 2: How long did you wait for your appointment?
* item[+]
  * linkId = "wait-time"
  * text = "Qabulni qancha vaqt kutdingiz?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Сколько времени вы ожидали приём?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "How long did you wait for your appointment?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $patient-satisfaction-cs#10-15min "10-15 daqiqa"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "10-15 минут"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "10-15 minutes"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#20-30min "20-30 daqiqa"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "20-30 минут"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "20-30 minutes"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#60min-plus "60 daqiqa yoki undan ortiq"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "60 минут и больше"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "60 minutes or more"

// Question 3: How satisfied are you with the doctor's competence?
* item[+]
  * linkId = "doctor-competence-satisfaction"
  * text = "Shifokorning malakasidan qanchalik mamnunsiz?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Насколько Вы удовлетворены компетентностью врача?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "How satisfied are you with the doctor's competence?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $patient-satisfaction-cs#fully-satisfied "To'liq mamnunman"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Полностью удовлетворен"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Fully satisfied"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#rather-satisfied "Ko'proq mamnunman"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Скорее удовлетворен"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Rather satisfied"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#rather-unsatisfied "Ko'proq mamnun emasman"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Скорее не удовлетворен"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Rather unsatisfied"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#not-satisfied "Umuman mamnun emasman"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Совсем не удовлетворен"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Not satisfied at all"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#other "Boshqa"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Другое"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Other"
  * item[+]
    * linkId = "doctor-competence-other"
    * text = "Boshqa (ko'rsating)"
      * extension[$translation-extension][+]
        * extension[lang].valueCode = #ru
        * extension[content].valueString = "Другое (укажите)"
      * extension[$translation-extension][+]
        * extension[lang].valueCode = #en
        * extension[content].valueString = "Other (please specify)"
    * type = #string

// Question 4: Was information about your health condition provided in full and in an understandable form?
* item[+]
  * linkId = "health-info-completeness"
  * text = "Sog'lig'ingiz holati haqida ma'lumot to'liq va tushunarli shaklda berildimi?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Была ли предоставлена информация о Вашем состоянии здоровья в полном объёме и понятной форме?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Was information about your health condition provided in full and in an understandable form?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $patient-satisfaction-cs#yes-complete "Ha, to'liq"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Да, полностью"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Yes, completely"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#not-quite-complete "Unchalik to'liq emas"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Не совсем полностью"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Not quite completely"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#only-partial "Faqat qisman"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Только частично"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Only partially"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#no "Yo'q"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Нет"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "No"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#other "Boshqa"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Другое"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Other"
  * item[+]
    * linkId = "health-info-other"
    * text = "Boshqa (ko'rsating)"
      * extension[$translation-extension][+]
        * extension[lang].valueCode = #ru
        * extension[content].valueString = "Другое (укажите)"
      * extension[$translation-extension][+]
        * extension[lang].valueCode = #en
        * extension[content].valueString = "Other (please specify)"
    * type = #string

// Question 5: Did you get answers to all your questions?
* item[+]
  * linkId = "questions-answered"
  * text = "Sizni qiziqtirgan barcha savollarga javob oldingizmi?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Получили ли вы ответы на все интересующие вас вопросы?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Did you get answers to all your questions?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $patient-satisfaction-cs#yes-complete "Ha, to'liq"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Да, полностью"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Yes, completely"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#only-partial "Faqat qisman"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Только частично"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Only partially"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#no-answers "Yo'q, javob olmadim"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Нет, не получил(а) ответы"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "No, I didn't get answers"
  * answerOption[+].valueCoding = $patient-satisfaction-cs#other "Boshqa"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Другое"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Other"
  * item[+]
    * linkId = "questions-answered-other"
    * text = "Boshqa (ko'rsating)"
      * extension[$translation-extension][+]
        * extension[lang].valueCode = #ru
        * extension[content].valueString = "Другое (укажите)"
      * extension[$translation-extension][+]
        * extension[lang].valueCode = #en
        * extension[content].valueString = "Other (please specify)"
    * type = #string

// Question 6: Do you have any suggestions for improving the quality of service?
* item[+]
  * linkId = "improvement-suggestions"
  * text = "Xizmat ko'rsatish sifatini yaxshilash bo'yicha takliflaringiz bormi?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Есть ли у Вас предложения по улучшению качества обслуживания?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Do you have any suggestions for improving the quality of service?"
  * type = #text
  * required = false


// ============== Example Instance ==============

Instance: example-patient-satisfaction-response
InstanceOf: UZCoreQuestionnaireResponse
Usage: #example
Title: "Пример ответа на опросник удовлетворённости"
Description: "Пример заполненного опросника удовлетворённости пациента"
* questionnaire = Canonical(PatientSatisfactionQuestionnaire)
* status = #completed
* subject = Reference(example-salim)
* authored = "2025-01-15T14:30:00+05:00"
* language = #ru

// Answer 1: Как вы записались на приём?
* item[+]
  * linkId = "appointment-method"
  * answer[+].valueCoding = $patient-satisfaction-cs#remote "Дистанционно (через Портал Пациента)"

// Answer 2: Сколько времени вы ожидали приём?
* item[+]
  * linkId = "wait-time"
  * answer[+].valueCoding = $patient-satisfaction-cs#10-15min "10-15 минут"

// Answer 3: Насколько Вы удовлетворены компетентностью врача?
* item[+]
  * linkId = "doctor-competence-satisfaction"
  * answer[+].valueCoding = $patient-satisfaction-cs#fully-satisfied "Полностью удовлетворен"

// Answer 4: Была ли предоставлена информация о Вашем состоянии здоровья?
* item[+]
  * linkId = "health-info-completeness"
  * answer[+].valueCoding = $patient-satisfaction-cs#yes-complete "Да, полностью"

// Answer 5: Получили ли вы ответы на все интересующие вас вопросы?
* item[+]
  * linkId = "questions-answered"
  * answer[+].valueCoding = $patient-satisfaction-cs#yes-complete "Да, полностью"

// Answer 6: Есть ли у Вас предложения по улучшению качества обслуживания?
* item[+]
  * linkId = "improvement-suggestions"
  * answer[+].valueString = "Было бы удобно иметь возможность получать напоминания о приёме через SMS."
Instance: specimen-example-blood
InstanceOf: Specimen
Usage: #example
Description: "Temporary Specimen instance for lab (based on drafted UZCoreSpecimen Excel structure)"
/* * identifier.system = "https://dhp.uz/fhir/identifier/specimen-id"
* identifier.value = "SPC-2025-000001"
* accessionIdentifier.system = "https://dhp.uz/fhir/identifier/lab-accession-id"
* accessionIdentifier.value = "ACC-2025-000045" */
* status = #available
* type = $v2-0487#BLD "Whole blood"
* subject = Reference(Patient/example-salim)
* receivedTime = "2025-11-04T08:30:00Z"
* request[0] = Reference(ServiceRequest/example-cbc-order)
* role[0] = $specimen-role#p "Patient"
* collection.collector = Reference(Practitioner/example-practitioner)
* collection.collectedDateTime = "2025-11-04T08:10:00Z"
* collection.duration = 5 'min'
* collection.quantity = 3 'mL' "mL"
* collection.fastingStatusCodeableConcept = $v2-0916#NF "The patient indicated they did not fast prior to the procedure."
* note[0].text = "Venous blood collected into EDTA tube. No visible hemolysis."


Instance: andijan-station
InstanceOf: UZCoreOrganization
Usage: #example
Title: "Andijan blood station"
Description: "Illustrative blood station supplying blood products."
* language = #en
* active = true
* type.coding[subordinationGroup] = organizational-subordination-group-cs#I_2 "In territorial administration"
* type.coding[nomenclatureGroup] = nomenclature-group-cs#II_700 "Blood transfusion center"
* type.coding[organizationalServiceGroup] = organizational-service-group-cs#III_600 "Others"
* name = "Andijan Blood Transfusion Station"


Instance: tashkent-hospital
InstanceOf: UZCoreOrganization
Usage: #example
Title: "Tashkent receiving hospital"
Description: "Illustrative hospital receiving blood products from the Andijan blood station."
* language = #en
* active = true
* type.coding[subordinationGroup] = organizational-subordination-group-cs#I_2 "In territorial administration"
* type.coding[nomenclatureGroup] = nomenclature-group-cs#II_100 "Hospital premises"
* type.coding[organizationalStructure] = organizational-structure-cs#146 "Hospital"
* type.coding[organizationalServiceGroup] = organizational-service-group-cs#III_200 "There is an inpatient department."
* type.coding[specialization] = organizational-specialization-cs#114.0 "Adult Hematology"
* name = "Tashkent Hospital"


Instance: transfusion-order-01
InstanceOf: UZCoreServiceRequest
Usage: #example
Title: "Red blood cell transfusion order"
Description: "Illustrative transfusion order for the patient in the blood product supply request example."
* status = #active
* intent = #order
* priority = #routine
* code = $sct#71493000 "Transfusion of packed red blood cells"
* subject = Reference(example-salim)
* authoredOn = "2025-08-31T14:00:00+05:00"
* occurrenceDateTime = "2025-09-01T09:00:00+05:00"
* requester = Reference(example-practitioner)
* performer = Reference(tashkent-hospital)
* reason.concept = $sct#87522002 "Iron deficiency anemia"


Instance: transfusion-order-red-cells
InstanceOf: UZCoreServiceRequest
Usage: #example
Title: "Urgent red blood cell transfusion order"
Description: "Illustrative red blood cell transfusion order for an operation, fulfilled by the grouped red cell supply request example."
* status = #active
* intent = #order
* priority = #urgent
* code = $sct#71493000 "Transfusion of packed red blood cells"
* subject = Reference(example-salim)
* authoredOn = "2025-09-03T07:30:00+05:00"
* occurrenceDateTime = "2025-09-04T09:00:00+05:00"
* requester = Reference(example-practitioner)
* performer = Reference(tashkent-hospital)
* reason.concept = $sct#74474003 "Gastrointestinal hemorrhage"


Instance: transfusion-order-plasma
InstanceOf: UZCoreServiceRequest
Usage: #example
Title: "Urgent fresh frozen plasma transfusion order"
Description: "Illustrative fresh frozen plasma transfusion order for the same operation, fulfilled by the grouped plasma supply request example."
* status = #active
* intent = #order
* priority = #urgent
* code = $sct#116861002 "Transfusion of fresh frozen plasma"
* subject = Reference(example-salim)
* authoredOn = "2025-09-03T07:30:00+05:00"
* occurrenceDateTime = "2025-09-04T09:00:00+05:00"
* requester = Reference(example-practitioner)
* performer = Reference(tashkent-hospital)
* reason.concept = $sct#74474003 "Gastrointestinal hemorrhage"


Instance: example-cold-storage-shelf
InstanceOf: UZCoreLocation
Usage: #example
Title: "Blood product cold storage shelf"
Description: "Illustrative cold storage shelf at the Andijan blood station, referenced by the blood product inventory example."
* language = #en
* status = #active
* mode = #instance
* name = "Cold storage, shelf 3"
* description = "Shelf 3 in the blood station's refrigerated blood product storage area."
* managingOrganization = Reference(andijan-station)

Instance: example-blood-donor-temporary-deferral
InstanceOf: UZCoreFlag
Title: "Example Blood Donor Eligibility Flag - Temporary Deferral"
Description: "Synthetic temporary deferral after a tattoo: the period ends 180 days after it starts. The duration is example data, not a clinical recommendation."
Usage: #example
// The derived profile is defined in the Integrations IG, which depends on UZ Core.
* meta.profile[+] = "https://dhp.uz/fhir/integrations/StructureDefinition/blood-donor-eligibility-flag"
* language = #uz
* status = #active
* category = $flag-category#clinical
* extension[0].url = "http://hl7.org/fhir/StructureDefinition/workflow-reason"
* extension[0].valueCodeableReference.concept = https://terminology.dhp.uz/fhir/integrations/CodeSystem/donor-deferral-reason-cs#donrsn-0001-00001 "Tatuirovka, piercing yoki akupunktura"
* code = BloodDonorEligibilityCS#blood-donation-deferred-temporary "Tibbiy sabablarga ko'ra qon donorligidan vaqtincha chetlatilgan"
* subject = Reference(Patient/example-salim)
* encounter = Reference(Encounter/example-blood-donation-encounter)
* author = Reference(PractitionerRole/example-internist-role)
* period.start = "2026-11-10T10:00:00+05:00"
* period.end = "2027-05-09T10:00:00+05:00"
