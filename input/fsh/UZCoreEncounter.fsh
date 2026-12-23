Profile: UZCoreEncounter
Parent: Encounter
Id: uz-core-encounter
Title: "UZ Core Encounter"
Description: "Uzbekistan Core Encounter profile, used to represent clinical encounters"
* ^experimental = true
* ^status = #active
* ^date = "2025-08-01"
* ^publisher = "Uzinfocom"

* identifier MS
* identifier ^short = "Идентификатор, по которым известна эта встреча"

* status MS
* status from EncounterStatusVS (required)
* status ^short = "Текущее состояние встречи"

* class 1..* MS
* class from EncounterClassVS (preferred)
* class ^slicing.discriminator.type = #value
* class ^slicing.discriminator.path = "$this"
* class ^slicing.rules = #open
* class ^slicing.description = "Exactly one class from the national value set is required; classes from other systems may be included alongside it"
* class ^slicing.ordered = false
* class contains dhpClass 1..1 MS
* class[dhpClass] from EncounterClassVS (required)
* class[dhpClass] ^short = "Encounter class from the national value set"
* class ^short = "Классификация встречи с пациентом"

* priority MS
* priority from EncounterPriorityVS (required)
* priority ^short = "Указывает срочность встречи"

* type MS
  * ^short = "Конкретный тип встречи"
  * ^slicing.discriminator.type = #value
  * ^slicing.discriminator.path = "$this"
  * ^slicing.rules = #open
  * ^slicing.description = "A national encounter-type classification is required; additional type codings from other systems are allowed"
  * ^slicing.ordered = false
* type contains nationalType 1..1 MS
* type[nationalType] from EncounterTypeVS (required)
  * ^short = "National encounter-type classification"

* serviceType MS
* serviceType only CodeableReference(UZCoreHealthcareService)
* serviceType ^short = "Широкая категоризация услуг, которые должны быть предоставлены"

* subject MS
* subject only Reference(UZCorePatient)
* subject ^short = "Пациент, связанный с этой встречей"

* subjectStatus MS
* subjectStatus from EncounterSubjectStatusVS (required)
* subjectStatus ^short = "Отслеживание статуса пациента в ходе встречи"

* episodeOfCare MS
* episodeOfCare ^short = "Эпизод(ы) ухода, в отношении которого следует записать эту встречу"

* basedOn MS
* basedOn ^short = "Запрос, который инициировал эту встречу"

* careTeam MS
* careTeam only Reference(UZCoreCareTeam)
* careTeam ^short = "Care team(s) allocated to participate in this encounter"

* partOf MS
* partOf ^short = "Другая встреча, частью которой является данная встреча"

* serviceProvider MS
* serviceProvider ^short = "Организация (учреждение), ответственная за данную встречу"

* participant MS
* participant ^short = "Список участников, участвовавших во встрече"
* participant.actor MS
* participant.actor ^short = "Person, device or service participating in the encounter"
* participant.actor ^comment = "To identify a participating practitioner for the Encounter-based treatment relationship, reference a Practitioner or PractitionerRole. For PractitionerRole, the access check also matches the organization. Other actor types can record participation in the encounter."
* participant.period MS
* participant.period ^short = "Период времени во время встречи, в котором участвовал участник"
* participant
  * type MS
  * type from EncounterParticipantTypeVS (extensible)
  * ^short = "Роль участника встречи"

* appointment MS
* appointment only Reference(UZCoreAppointment)
* appointment ^short = "Appointment, на котором была запланирована эта встреча"

* reason MS
* reason ^short = "Перечень медицинских показаний, которые, как ожидается, будут рассмотрены в ходе оказания помощи"
* reason.use MS
* reason.use from EncounterReasonUseVS (preferred)
* reason.use ^short = "Для чего/как следует использовать значение причины"

* reason.value MS
* reason.value only CodeableReference (UZCoreCondition or DiagnosticReport or Procedure or UZCoreObservation or UZCoreImmunizationRecommendation)
* reason.value ^short = "Медицинская причина, требующая рассмотрения"

* virtualService MS
* virtualService ^short = "Телемедицина"

* actualPeriod MS
* actualPeriod ^short = "Фактическое время начала и окончания встречи"
* actualPeriod.end MS
* obeys uzcore-enc-1

* plannedStartDate MS
* plannedStartDate ^short = "Планируемая дата/время начала (или дата приема) встречи"

* plannedEndDate MS
* plannedEndDate ^short = "Планируемая дата/время окончания (или дата выписки) встречи"

* length MS
* length ^short = "Фактическое количество времени, в течение которого длилась встреча (за вычетом времени отсутствия)"

* diagnosis MS
* diagnosis ^short = "Список диагнозов, имеющих отношение к данному случаю"
* diagnosis.condition MS
* diagnosis.condition only CodeableReference(UZCoreCondition)
* diagnosis.condition ^short = "Диагноз, относящийся к встрече"
* diagnosis.use MS

* account MS
* account ^short = "Набор счетов, которые могут быть использованы для выставления счетов за эту встречу"

* admission MS
* admission ^short = "Подробности о пребывании, во время которого предоставляется медицинская услуга"
* admission.origin MS
* admission.origin only Reference(UZCoreLocation or UZCoreOrganization)
* admission.origin ^short = "Место/организация, из которой пациент прибыл до поступления"
* admission.admitSource MS
* admission.admitSource from EncounterAdmitSourceVS (required)
* admission.admitSource ^short = "Откуда пациент был принят"
* admission.reAdmission MS
* admission.reAdmission from EncounterReAdmissionVS (required)
* admission.reAdmission ^short = "Указывает, что пациент повторно госпитализирован"
* admission.destination MS
* admission.destination ^short = "Место/организация, в которую выписывается пациент"
* admission.dischargeDisposition MS
* admission.dischargeDisposition from EncounterDischargeDispositionVS (required)
* admission.dischargeDisposition ^short = "Категория или вид местоположения после выписки"

* location MS
* location.location 1..1 MS
* location.location ^short = "Место, где происходит встреча"

Invariant: uzcore-enc-1
Description: "Encounter.actualPeriod.end must have a value or a data-absent-reason when the status is discharged, completed or discontinued."
Severity: #error
Expression: "(status in ('discharged' | 'completed' | 'discontinued')) implies actualPeriod.end.where(hasValue() or extension('http://hl7.org/fhir/StructureDefinition/data-absent-reason').exists()).exists()"

// Instance for UzCoreEncounter

Instance: example-encounter
InstanceOf: UZCoreEncounter
Title: "Example Encounter"
Description: "Example of an psychiatric encounter"
Usage: #example
* status = #completed "Completed"
* class[dhpClass] = $v3-ActCode#IMP
* priority = $v3ActPriority#EM
* type[0] = encounter-type-cs#mserv-0001-00004  "Treatment services"
* serviceType[0] = Reference(example-healthcareservice)
* subject = Reference(example-patient)
* subjectStatus = encounter-subject-status-cs#gencl-0003-00001 "Awake"

* participant.type = $v3-ParticipationType#ATND "attender"
* participant.period
  * start = "2024-01-01T10:00:00Z"
  * end = "2024-01-01T11:00:00Z"

* reason[0]
  * use = encounter-reason-use-cs#mserv-0002-00001 "Disease"
  * value = Reference(Condition/example-headache)

* actualPeriod
  * start = "2024-01-01T10:00:00Z"
  * end = "2024-01-01T11:00:00Z"

* plannedStartDate = "2024-01-01T10:00:00Z"
* plannedEndDate = "2024-01-01T11:00:00Z" 

* diagnosis[0].condition = Reference(Condition/example-headache)

* admission
  * admitSource = $encounter-admit-source#psych "From psychiatric hospital"
  * reAdmission = $v2-admission#R "Re-admission"
  * dischargeDisposition = $encounter-discharge-disposition#home "Home"

* location[0].location = Reference(example-location)
* location[0].status = #completed

Instance: example-ambulance-encounter
InstanceOf: UZCoreEncounter
Title: "Example Encounter - Ambulance Call"
Description: "Example of an emergency ambulance call to a patient"
Usage: #example
* language = #uz
* status = #completed
* class[dhpClass] = $v3-ActCode#EMER
* priority = $v3ActPriority#EM
* type[nationalType] = encounter-type-ambulance-cs#emer5-0006-6 "Shoshilinch holatlar"
* subject = Reference(example-patient)
* participant.actor = Reference(example-ambulance-doctor-role)
* actualPeriod.start = "2026-03-14T21:05:00+05:00"
* actualPeriod.end = "2026-03-14T21:50:00+05:00"

Instance: example-mammography-encounter
InstanceOf: UZCoreEncounter
Usage: #example
Title: "Example UZ Core Encounter - Mammography Visit"
Description: "An outpatient visit for bilateral mammography."
* language = #uz
* status = #completed
* class[dhpClass] = $v3-ActCode#AMB
* type[nationalType] = encounter-type-cs#mserv-0001-00002
* subject = Reference(example-nodira)
* actualPeriod.start = "2026-11-27T08:30:00+05:00"
* actualPeriod.end = "2026-11-27T10:00:00+05:00"

Instance: example-salim-inpatient-encounter
InstanceOf: UZCoreEncounter
Title: "Example UZ Core Encounter - Inpatient Stay"
Description: "Salim's week-long stay in the inpatient department of the Xonobod city medical association for treatment of his hypertension, after which he was discharged home with a discharge summary."
Usage: #example
* language = #uz
* status = #completed
* class[dhpClass] = $v3-ActCode#IMP
* type[nationalType] = encounter-type-cs#mserv-0001-00004 "Davolash"
* subject = Reference(Patient/example-salim)
* serviceProvider = Reference(Organization/xonobod-medical-association)
* participant.type = $v3-ParticipationType#ATND
* participant.actor = Reference(PractitionerRole/example-hospital-internist-role)
* actualPeriod.start = "2026-12-05T10:00:00+05:00"
* actualPeriod.end = "2026-12-12T12:00:00+05:00"
* reason[0].use = encounter-reason-use-cs#mserv-0002-00001 "Kasallik"
* reason[0].value = Reference(Condition/example-dispensary-observation-condition)
* diagnosis[0].condition = Reference(Condition/example-dispensary-observation-condition)
* admission.dischargeDisposition = $encounter-discharge-disposition#home "Home"
