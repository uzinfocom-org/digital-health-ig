### Версия 0.16.0

#### Добавлено

[UZ Core Appointment](StructureDefinition-uz-core-appointment.html) представляет запланированный визит пациента, например повторную консультацию врача общей практики, записанную в [UZ Core Slot](StructureDefinition-uz-core-slot.html). Как и у слота, его `serviceCategory` берётся из [категорий услуг TXMK](ValueSet-txmk-service-categories-vs.html), `specialty` - из [специализаций профессий](ValueSet-profession-specialization-vs.html), а `appointmentType` - из HL7 [типа приёма](ValueSet-appointment-type-vs.html). Его `reason` берётся из нового набора значений [причин записи на приём](ValueSet-appointment-reason-vs.html), объединяющего коды причин и целей встречи с набором значений HL7 [encounter reason](https://hl7.org/fhir/R5/valueset-encounter-reason.html) из кодов SNOMED CT. Его [статус](ValueSet-appointment-status-vs.html) и [причина отмены](ValueSet-appointment-cancellation-reason-vs.html) используют коды HL7 с узбекскими и русскими названиями в дополнениях. Его [идентификатор записи](NamingSystem-uzb-appointment-identifier.html) - название системы-источника и ID записи в ней, например `dmed-6004649`.

[UZ Core CareTeam](StructureDefinition-uz-core-careteam.html) описывает команду пациента, её статус, период работы команды и периоды участия её членов с обязательной датой начала. Для [статусов команды](ValueSet-care-team-status-vs.html) используются коды HL7 с названиями на русском и узбекском языках. [Пример команды](CareTeam-example-careteam-membership.html) показывает текущее и завершённое участие.

[UZ Core DocumentReference](StructureDefinition-uz-core-documentreference.html) ссылается на документ любого вида и передаёт его содержимое или ссылку на него, например выписной эпикриз пациента в PDF или текст согласия пациента с версией, где новая версия [заменяет](DocumentReference-example-consent-text-document-v2.html) предыдущую, а [Consent](Consent-example-research-consent.html) пациента указывает на прочитанную им версию; статус берётся из набора [статусов ссылки на документ](ValueSet-document-reference-status-vs.html) с узбекскими и русскими [переводами](CodeSystem-document-reference-status-cs.html).

Для [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) добавлен [пример стационарного лечения](Encounter-example-salim-inpatient-encounter.html), завершившегося выпиской домой.

[UZ Core ResearchStudy](StructureDefinition-uz-core-researchstudy.html) описывает исследование, в котором могут участвовать пациенты, например добровольную группу исследования, которую менеджер создаёт в административной панели PHR; ссылки на [опросник](Questionnaire-example-research-questionnaire.html) исследования и [текст согласия](DocumentReference-example-consent-text-document-v2.html) указываются в `relatedArtifact`, состояние набора - в `progressStatus.state`, по нему ищут новым параметром поиска [progress-state](SearchParameter-uz-core-researchstudy-progress-state.html). Код `classifier` из [артефактов исследования](CodeSystem-research-study-artifact-cs.html) отличает опросник от текста согласия. Каждая редакция текста согласия - DocumentReference, который никогда не редактируется; новая редакция заменяет прежнюю с `relatesTo.code` = `replaces`.

[UZ Core ResearchSubject](StructureDefinition-uz-core-researchsubject.html) фиксирует участие пациента в исследовании, например в добровольной группе исследования, в которую пациент вступает в Портале пациента после согласия на участие и ответов на опросник исследования; состояние участия (on-study, ineligible, off-study) берётся из набора [состояний участника исследования](ValueSet-research-subject-state-vs.html) с узбекскими и русскими [переводами](CodeSystem-research-subject-state-cs.html). В UZ Core Consent добавлены примеры [согласия на участие в исследовании](Consent-example-research-consent.html), [того же согласия после выхода пациента](Consent-example-research-consent-inactive.html) и [согласия пациента, не подходящего для участия](Consent-example-research-consent-ineligible.html), отмеченные как согласия на исследование с `category` `research` и `provision.purpose` `HRESCH`; на странице UZ Core Consent указано, что контролем доступа управляет только Consent на обмен данными.

[UZ Core Schedule](StructureDefinition-uz-core-schedule.html) представляет доступность медицинских работников, помещений, оборудования или услуг на горизонте планирования, например расписание кабинета врача общей практики, открытое для онлайн-записи; интервалы для записи внутри него - это [UZ Core Slot](StructureDefinition-uz-core-slot.html). Его `serviceCategory` берётся из [категорий услуг TXMK](ValueSet-txmk-service-categories-vs.html), а `specialty` - из [специализаций профессий](ValueSet-profession-specialization-vs.html). Его идентифицирует [идентификатор расписания](NamingSystem-uzb-schedule-identifier.html) в системе `https://dhp.uz/fhir/core/sid/doc/uz/schedule`, которую перечисляет [CodeSystem IdentifierDomainCS](CodeSystem-identifier-domain-cs.html). Его [пример](Schedule-example-gp-schedule.html) - расписание врача общей практики и [его кабинета](Location-example-gp-office-room.html).

[UZ Core Slot](StructureDefinition-uz-core-slot.html) представляет интервал времени в расписании, доступный для записи на приём либо занятый или заблокированный, например 30-минутный приём у врача общей практики, открытый для онлайн-записи. Его `serviceCategory` берётся из [категорий услуг TXMK](ValueSet-txmk-service-categories-vs.html), `specialty` - из [специализаций профессий](ValueSet-profession-specialization-vs.html), а `appointmentType` и `status` - из HL7 [типа приёма](ValueSet-appointment-type-vs.html) и [статуса слота](ValueSet-slot-status-vs.html) с узбекскими и русскими названиями в их дополнениях.

[UZ Core Substance](StructureDefinition-uz-core-substance.html) фиксирует вещество или конкретную единицу либо партию продукции, например пробу пищевого продукта, взятую санитарно-эпидемиологической лабораторией, с производителем и датой изготовления в расширении HL7 `manufacturingBatch`. Его идентифицирует [номер санитарной пробы](NamingSystem-uzb-sanitary-sample-number.html) в системе `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample`, которую перечисляет [CodeSystem IdentifierDomainCS](CodeSystem-identifier-domain-cs.html). Его [статус](ValueSet-substance-status-vs.html) и [категория](ValueSet-substance-category-vs.html) используют коды HL7 с узбекскими и русскими названиями в дополнениях.

[UZ Core Task Evidence Request](StructureDefinition-uz-core-evidence-request-task.html) фиксирует запрос на сбор доказательств, который сотрудник Минздрава создаёт в административной панели PHR на основании выбранных случаев пациентов или результатов исследований проб; в [коды задач](CodeSystem-task-codes-cs.html) добавлен `evidence-request`, а новая система кодов [типов входных данных задачи](CodeSystem-task-input-type-cs.html) содержит `evidence-basis`, которым отмечен каждый случай или результат в `input`.

Для [UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) и [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) добавлены примеры [врача общей практики](Practitioner-example-general-practitioner.html) и [его роли](PractitionerRole-example-general-practitioner-role.html), [терапевта стационара](Practitioner-example-hospital-internist.html) и [его роли](PractitionerRole-example-hospital-internist-role.html), а также [врача скорой помощи](Practitioner-example-ambulance-doctor.html) и [его роли](PractitionerRole-example-ambulance-doctor-role.html).

[Набор целей доступа DHP](ValueSet-dhp-purpose-of-use-vs.html) содержит девять кодов HL7, предложенных для первого этапа контроля доступа. Страница [Ограниченный доступ](restricted-access.html) описывает лечебную связь, включая отсутствие доступа по запланированному визиту и доступ на чтение незадолго до приёма по подтверждённой записи, правила записи данных по визиту, поиск пациента, выдачу чувствительных и скрытых записей и цели доступа.

[Причина исключения члена группы](StructureDefinition-group-member-exclusion-reason.html) - новое расширение `Group.member`, которое хранит причину, по которой член группы выведен из неё, например когда менеджер исключает пациента из временной группы риска; член группы остаётся в ней с `inactive` = `true` и `period.end`. Причина кодируется из нового набора значений [причин исключения члена группы](ValueSet-group-member-exclusion-reason-vs.html) (расширяемая привязка): SNOMED CT `723510000` «добавлен ошибочно» и `74964007` «другое» с узбекскими и русскими названиями в их [дополнении](CodeSystem-group-member-exclusion-reason-snomed-cs.html), а также локальный код `group-0002-00001` для члена группы, который больше не соответствует её критериям, из новой кодовой системы [причин исключения члена группы](CodeSystem-group-member-exclusion-reason-cs.html). Подробности - в `text`.

[Статус в реестре](ValueSet-registry-status-vs.html) показывает, состоит ли пациент на учёте в реестре, снят с учёта или никогда не состоял на учёте, и использует коды новой локальной системы кодов [Registry status](CodeSystem-registry-status-cs.html) с названиями на узбекском, русском и английском языках.

#### Изменено

[UZ Core Group](StructureDefinition-uz-core-group.html) добавляет расширение [причины исключения](StructureDefinition-group-member-exclusion-reason.html) у `member` с Must Support: система, получающая Group, должна сохранять причину и показывать её вместе с членом группы, как в [примере группы риска](Group-example-cardiovascular-risk-group.html).

[UZ Core Medication](StructureDefinition-uz-core-medication.html) связывает `code` с [классификацией лекарственных средств](ValueSet-medication-classification-vs.html) как extensible вместо required, поэтому препарат без кода INN и без подходящего кода ATC, например высушенные цветки календулы, передаётся с названием в `code.text` и идентификатором реестра.

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html) может ссылаться в `target` на профили UZ Core клинических записей, например Observation, Condition, Encounter, ServiceRequest, Procedure и AllergyIntolerance, чтобы система могла зафиксировать, какой медицинский работник изменил запись, как в [примере исправленной частоты сердечных сокращений в вызове скорой помощи](Provenance-example-ambulance-observation-correction-provenance.html). Его `encounter` теперь ссылается на [UZ Core Encounter](StructureDefinition-uz-core-encounter.html).

В [дополнении act reason](CodeSystem-actreason-cs.html) появились русские и узбекские названия для `CAREMGT`, `COC`, `HPAYMT` и `HRESCH`, а `DISASTER`, `ETREAT`, `FAMRQT`, `GOV`, `HDIRECT`, `HOPERAT`, `HPRGRP`, `HSYSADMIN`, `PATRQT`, `PWATRNY`, `RECORDMGT` и `TREAT` получили узбекские названия вместо английских.

[CapabilityStatement DHP](CapabilityStatement-DHPCapabilityStatement.html) добавляет CareTeam, ChargeItem, DeviceRequest, DeviceUsage и FamilyMemberHistory с их взаимодействиями и параметрами поиска и объявляет `create` для Device. Device, GuidanceResponse, Library, Measure и RiskAssessment теперь поддерживают условное создание (conditional create). Параметры результата `_sort`, `_total`, `_summary` и `_count` теперь указаны для каждого ресурса.

[Виды лабораторных отчётов](CodeSystem-lab-report-types-cs.html) дополнены протоколом исследования проб воздуха `lab-rep-152` и актами отбора проб воздуха, микроклимата и почвы `lab-rep-153`, `lab-rep-154` и `lab-rep-155` лабораторий санитарно-эпидемиологической службы.

[Виды мест](CodeSystem-location-kinds-cs.html) дополнены кодом `Warehouse`, а [типы мест](ValueSet-location-types-vs.html) - SNOMED CT `257727001` (склад) с узбекским и русским названиями, поэтому [UZ Core Location](StructureDefinition-uz-core-location.html) может передавать идентификатор и тип склада или кладовой.

[Идентификаторы](identifiers.html#mis-scoped-identifiers) описывают номера, которые присваивает медицинская информационная система и которые уникальны только в ней: каждая информационная система передаёт их в собственной системе под корнем. Новые [номер записи диспансерного учёта DMED](NamingSystem-uzb-dispensary-registration-number-dmed.html) (`https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration/dmed`) и [идентификатор стационарной госпитализации DMED](NamingSystem-uzb-medical-record-number-dmed.html) (`https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number/dmed`) - системы DMED, перечисленные в [CodeSystem IdentifierDomainCS](CodeSystem-identifier-domain-cs.html). [Номер записи диспансерного учёта](NamingSystem-uzb-dispensary-registration-number.html) теперь описывает корень и позволяет каждому ресурсу, переданному по записи, а не только EpisodeOfCare, нести её номер с суффиксом, который называет ресурс, например `72414-dispensary-diagnosis` для Condition, как в [примере диспансерного наблюдения](EpisodeOfCare-example-dispensary-observation-episode.html).

[Использование причины Encounter](ValueSet-encounter-reason-use-vs.html) дополнено двумя локальными причинами вызова скорой помощи, `emer6-0001-00004` внезапно возникшее заболевание и `emer6-0001-00006` фельдшерский осмотр, и кодом SNOMED CT `27624003` хроническое заболевание с узбекским и русским названиями в его [дополнении](CodeSystem-encounter-reason-use-ambulance-sct-cs.html).

[Классы Encounter](ValueSet-encounter-class-vs.html) дополнены кодами `OBSENC` (наблюдение) и `SS` (дневной стационар) с узбекским и русским названиями в [дополнении act code](CodeSystem-actcode-cs.html), поэтому UZ Core Encounter и UZ Core Appointment принимают их.

[Коды состояний](ValueSet-condition-code-vs.html) получили узбекские и русские названия для пяти кодов SNOMED CT, которые служба скорой помощи записывает как диагнозы: аспирация в дыхательные пути, шок (включая коллапс) и полиорганная недостаточность в новом [дополнении](CodeSystem-condition-code-snomed-cs.html), нарушение сердечного ритма и кровотечение в [дополнении причин вызова скорой помощи](CodeSystem-encounter-reason-use-ambulance-sct-cs.html).

[Осложнение переливания крови](ValueSet-blood-transfusion-complication-vs.html): код американской редакции `435001000124103` (фебрильная трансфузионная реакция без гемолиза), который DHP отклоняет как неизвестный, заменён кодом международной редакции SNOMED CT `73301000` (фебрильная трансфузионная реакция). Передавайте `73301000` без `version`. Отдельное дополнение для американского кода удалено.

Примеры PlanDefinition для [вакцинации](PlanDefinition-example-uz-core-immunization-plan-definition.html) и [регионального скрининга](PlanDefinition-example-uz-core-regional-screening-plan-definition.html) определяют `actor`, на который ссылается их `action.participant.actorId`.

[Процедуры и исследования ServiceRequest](ValueSet-service-request-code-vs.html) включают SNOMED CT `715537001` для назначения перевозки машиной скорой медицинской помощи с узбекским и русским названиями в [дополнении типов обращений скорой помощи](CodeSystem-encounter-type-ambulance-sct-cs.html).

Системы кодов [тип продукции изделия](CodeSystem-device-product-type-cs.html) и [тип свойства изделия](CodeSystem-device-property-type-cs.html) теперь помечены как фрагменты (`content` = `fragment`) справочников реестра изделий Фармкомитета, в тип свойства добавлено 13 физических свойств, например площадь, плотность и радиус, а в тип продукции - `10800` нестерильные режущие инструменты.

[Тип свойства изделия](CodeSystem-device-property-type-cs.html) дополнен кодом `country-of-origin` - страной, где изделие произведено, которая может отличаться от страны производителя, а в [UZ Core Device](StructureDefinition-uz-core-device.html) добавлен соответствующий срез `countryOfOrigin` свойства с кодами стран ISO 3166.

#### Несовместимые изменения

Записи диспансерного учёта больше не передаются в корневой системе `https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration`, которая теперь недоступна для выбора в [CodeSystem IdentifierDomainCS](CodeSystem-identifier-domain-cs.html); отправители используют собственную систему, например `…/dispensary-registration/dmed`. Меняется и значение: EpisodeOfCare, как и остальные ресурсы записи, несёт номер записи с суффиксом, который называет ресурс, поэтому отправитель, сменивший только систему, не найдёт свои записи.

| | Было | Стало |
|---|---|---|
| `system` | `https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration` | `https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration/dmed` |
| `value` у EpisodeOfCare | `72414` | `72414-dispensary` |

Ресурсы, уже переданные в другой системе, сохраняют её, пока отправитель их не обновит, поэтому отправитель, который меняет систему, должен обновить существующие ресурсы на месте, а не передать их заново, иначе появятся дубли.

[Patient/$relate](OperationDefinition-patient-relate.html) теперь отказывает HTTP-кодом 4xx или 5xx и OperationOutcome, как FHIR R5 требует для неуспешной операции, вместо HTTP 200 и Bundle с одним OperationOutcome уровня `error`. Клиенты, которые читали отказ из ответа 200, должны читать OperationOutcome из ответа с кодом ошибки. Успешный вызов по-прежнему отвечает 200 тем же Bundle.

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) теперь требует ровно один национальный класс визита и время окончания при статусах `discharged`, `completed` и `discontinued`. Перед валидацией существующих визитов по этой версии сопоставьте имеющийся класс с национальным и заполните время окончания по исходной записи. Если оно не было записано, передайте в `actualPeriod.end` расширение `data-absent-reason`; после закрытия такой визит не даёт доступа к данным пациента. Перед переходом зависимого руководства на эту версию проверьте его примеры Encounter по обоим правилам.

| Элемент | Прежнее правило | Новое правило |
|---|---|---|
| `class[dhpClass]` | Необязателен | Ровно один национальный класс |
| `actualPeriod.end` | Необязателен при любом статусе | Значение или `data-absent-reason` обязательны при `discharged`, `completed` и `discontinued` |

Ссылки на CareTeam в CarePlan, ChargeItem, Encounter, EpisodeOfCare, Goal, Group, MedicationDispense, Procedure, Provenance и SupplyRequest теперь требуют соответствия национальному профилю. Обновите ресурсы, на которые указывают эти ссылки.

| Прежняя цель ссылки | Новая цель ссылки |
|---|---|
| `CareTeam` | [`UZCoreCareTeam`](StructureDefinition-uz-core-careteam.html) |

Ссылки на Appointment, Communication, Consent, DocumentReference, Group, InventoryItem, MedicationAdministration, MedicationDispense, MedicationRequest, Practitioner, PractitionerRole, QuestionnaireResponse, ResearchStudy, ResearchSubject, ServiceRequest и Substance, которые ещё допускали любой ресурс этого типа, теперь требуют соответствия его профилю UZ Core. Обновите ресурсы, на которые указывают эти ссылки.

#### Документация

[Главная страница](index.html) начинается с обзора того, кто подключается к платформе и какими данными обменивается, и панели, которая группирует 19 компонентов и ведёт к разделу каждого из них на странице [Компоненты](components.html). Во введении теперь названы руководства по рабочим процессам и терминологии, которые использует руководство, вместо реестров рождения и смерти, ICD-11 и CBPEPW-2020.

Страницы [BiologicallyDerivedProductDispense](StructureDefinition-uz-core-biologicallyderivedproductdispense.html), [ChargeItem](StructureDefinition-uz-core-chargeitem.html), [Device](StructureDefinition-uz-core-device.html), [DeviceRequest](StructureDefinition-uz-core-devicerequest.html), [DeviceUsage](StructureDefinition-uz-core-deviceusage.html), [InventoryReport](StructureDefinition-uz-core-inventoryreport.html) и [Provenance](StructureDefinition-uz-core-provenance.html) и процесс [Поставки и запасы](workflow-supplies.html) ссылаются на их записи в CapabilityStatement вместо утверждения, что серверы их пока не поддерживают, и показывают поиск ChargeItem и InventoryReport.

### Версия 0.15.0

#### Добавлено

Для [UZ Core BiologicallyDerivedProduct](StructureDefinition-uz-core-biologically-derived-product.html) добавлены примеры [эритроцитарной массы](BiologicallyDerivedProduct-example-packed-red-blood-cells.html), [отмытых](BiologicallyDerivedProduct-example-washed-red-cells.html) и [отмытых облучённых](BiologicallyDerivedProduct-example-washed-irradiated-red-cells.html) эритроцитов.

Для [UZ Core Flag](StructureDefinition-uz-core-flag.html) добавлен [пример снятого временного отвода от донорства крови](Flag-example-donation-deferral-lifted-flag.html).

Для [UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) и [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) добавлены примеры [терапевта](Practitioner-example-internist.html) и [его роли](PractitionerRole-example-internist-role.html).

Для [UZ Core Provenance](StructureDefinition-uz-core-provenance.html) добавлен [пример изменения Flag](Provenance-example-flag-amendment-provenance.html) с тем, кто и когда снял отвод.

Добавлена система кодов [значение детали AuditEvent](CodeSystem-audit-event-detail-value-cs.html) с методами и причинами сбоя аутентификации для `AuditEvent.entity.detail` и наборы значений для [всех её значений](ValueSet-audit-event-detail-value-vs.html), [методов аутентификации](ValueSet-audit-event-auth-method-vs.html) и [причин сбоя аутентификации](ValueSet-audit-event-auth-failure-reason-vs.html).

Добавлены системы кодов [класс риска изделия](CodeSystem-device-risk-class-cs.html), [тип продукции изделия](CodeSystem-device-product-type-cs.html) и [тип свойства изделия](CodeSystem-device-property-type-cs.html) с 4 классами риска, 403 типами продукции и 48 типами свойств из реестра изделий Фармкомитета. Новый [параметр поиска](SearchParameter-uz-core-device-manufacturer-country.html) находит изделия по стране производителя.

Добавлены системы кодов физиотерапевтических услуг [DMED](CodeSystem-dmed-physiotherapy-service-cs.html) (560 кодов) и [DHP](CodeSystem-dhp-physiotherapy-service-cs.html) (97 кодов). [ConceptMap](ConceptMap-dmed-physiotherapy-service-to-dhp-cm.html) сопоставляет 553 кода DMED со SNOMED CT или с [кодами физиотерапевтических процедур](CodeSystem-physiotherapy-procedure-cs.html), если там уже есть такая услуга, а в остальных случаях - с кодами DHP. Коды DHP добавлены в [коды процедур](ValueSet-procedure-code-vs.html) и [процедуры и исследования ServiceRequest](ValueSet-service-request-code-vs.html).

[Номер записи диспансерного учёта](NamingSystem-uzb-dispensary-registration-number.html) - новая NamingSystem для записи диспансерного наблюдения пациента, чтобы снятие с учёта и последующие исправления обновляли тот же EpisodeOfCare, как в [примере диспансерного наблюдения](EpisodeOfCare-example-dispensary-observation-episode.html).

[Рабочие процессы](workflows.html) дополнены тремя сценариями. [Регистрация и прикрепление пациента](workflow-patient-registration.html): поиск или создание пациента по PINFL через `Patient/$populate`, выбор врача через `Organization/$practitioners` и `Practitioner/$specializations`, прикрепление, связь родителя и ребёнка и открепление через `Patient/$attach`, `$relate` и `$detach`. [Поставки и запасы](workflow-supplies.html): запрос предметов снабжения через SupplyRequest, фиксация SupplyDelivery, учёт и подсчёт запасов в InventoryItem и InventoryReport. [Популяционный скрининг](workflow-screening.html): проверка права на скрининг через `$screening-evaluate`, план скрининга в виде ServiceRequest с `intent = plan`, связанные с ним опросники и результаты и назначение дальнейшего обследования при положительной находке. Обзор также ссылается на процессы Службы крови, Листка нетрудоспособности, Заказов и скрининга в DHP Integrations IG.

#### Изменено

[CapabilityStatement DHP](CapabilityStatement-DHPCapabilityStatement.html) добавляет BiologicallyDerivedProductDispense, Device, InventoryReport и Provenance с их взаимодействиями и параметрами поиска и объявляет условное создание (conditional create) ещё для 15 ресурсов, среди них ActivityDefinition, AdverseEvent, BiologicallyDerivedProduct, CarePlan, Communication, DiagnosticReport, Immunization, PlanDefinition, Slot и Specimen. Четыре новых ресурса и ещё 23 существующих теперь указывают свой профиль UZ Core в `supportedProfile`, а Bundle теперь поддерживает `delete`.

[ID групповой упаковки UzPharm](NamingSystem-uz-pharm-box-id.html) теперь описан как идентификатор зарегистрированного препарата в реестре Фармацевтического комитета, как уже сказано в [UZ Core Medication](StructureDefinition-uz-core-medication.html), а не как ID короба в системе прослеживаемости.

[UZ Core AdverseEvent](StructureDefinition-uz-core-adverse-event.html) добавляет [коды осложнений переливания крови](ValueSet-blood-transfusion-complication-vs.html) как дополнительную привязку для `code`; добавлены пять примеров реакций на переливание крови.

[UZ Core Device](StructureDefinition-uz-core-device.html) добавляет типы продукции из реестра в набор значений `type`, привязывает `property.type` к новым кодам [типа свойства изделия](ValueSet-device-property-type-vs.html) и добавляет срезы `property` с Must Support для `manufacturerCountry` (страна по ISO 3166) и `riskClass` (класс риска из реестра). Их показывают примеры КТ-сканера и медной ВМС.

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) и [UZ Core Task Referral Approval](StructureDefinition-uz-core-referral-approval-task.html) допускают несколько `identifier`, чтобы профили на их основе могли разделять его на срезы по `system`.

[UZ Core Flag](StructureDefinition-uz-core-flag.html) получил расширение [workflow-statusReason](https://hl7.org/fhir/extensions/StructureDefinition-workflow-statusReason.html) с Must Support. Система, снимающая отвод донора крови, передаёт в нём обоснование врача, а система, получающая Flag, должна сохранять его и показывать вместе с отметкой.

[UZ Core MedicationKnowledge](StructureDefinition-uz-core-medicationknowledge.html) отмечает `regulatory.schedule` как Must Support и добавляет срез для новых кодов [режима контроля лекарственного средства](CodeSystem-medication-regulatory-schedule-cs.html) из реестра лекарственных средств: `medication-regulatory-schedule-0001-00001` («Наркотическое средство») и `medication-regulatory-schedule-0001-00002` («Психотропное вещество»), как в [примере диазепама](MedicationKnowledge-example-medication-knowledge-psychotropic.html).

[UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) привязывает `doseQuantity` к набору значений [единиц лекарственного средства](ValueSet-medication-total-volume-units-vs.html) вместо единиц UCUM, поэтому допустимы и локальные единицы, например `piece` («штука»). Набор значений переименован из «Единицы общего объёма лекарственного средства», а его [дополнение](CodeSystem-medication-total-volume-ucum-units-cs.html) добавляет узбекские и русские названия ещё для 31 единицы UCUM, например `mg/{dose}` («миллиграмм на дозу»). Для `medication` теперь рекомендуются коды ATC и INN из [классификации лекарственных средств](ValueSet-medication-classification-vs.html) с привязкой preferred, как уже требуют UZ Core MedicationDispense и MedicationAdministration, вместо примерных кодов SNOMED CT, унаследованных из FHIR R5. Коды SNOMED CT остаются допустимыми.

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html) теперь допускает в `target` также [MedicationRequest](StructureDefinition-uz-core-medicationrequest.html), [MedicationDispense](StructureDefinition-uz-core-medication-dispense.html), [MedicationAdministration](StructureDefinition-uz-core-medicationadministration.html), [DeviceRequest](StructureDefinition-uz-core-devicerequest.html) и UZ Core Flag, а [пример](Provenance-example-medication-request-provenance.html) фиксирует подпись врача под рецептом. В [набор значений для действий](ValueSet-provenance-activity-types-vs.html) добавлен код `amend` («Изменение») с узбекским и русским названиями в [дополнении к ISO 21089](CodeSystem-record-lifecycle-event-cs.html).

[Вид группы](ValueSet-group-kind-vs.html) дополнен группой риска с четырьмя подгруппами: экологического, профессионального, связанного с продукцией и инфекционного риска.

[Дополнение единиц UCUM](CodeSystem-ucum-units-supp-cs.html) добавляет узбекские и русские названия для 35 единиц.

[Единицы измерения исходных лабораторных систем](CodeSystem-lab-units-cs.html) дополнены кодами `fl` и `1`, а [ConceptMap](ConceptMap-lab-units-to-ucum-cm.html) сопоставляет их с кодами UCUM `fL` (фемтолитр) и `1`.

[Карта единиц измерения](ConceptMap-unit-of-measurement-cm.html) переводит в UCUM ещё 18 единиц реестра, в том числе новую [единицу реестра](CodeSystem-unit-of-measurement-cs.html) `1402` (миллимоль на литр).

[Местным единицам общего объёма лекарственного средства](CodeSystem-medication-total-volume-local-units-cs.html) возвращены английские названия, которые перезаписали русские, как и коду `mserv-0004-00002` («Умер») в [исходе госпитализации](CodeSystem-encounter-discharge-disposition-home-cs.html).

Наборы значений аудита дополнены кодами: [тип AuditEvent](ValueSet-audit-event-type-vs.html) - `110113` («Оповещение безопасности»), [подтип AuditEvent](ValueSet-audit-event-subtype-vs.html) - `110137` («Изменены атрибуты безопасности пользователя»), [тип роли AuditEvent](ValueSet-audit-participation-role-type-vs.html) - `110152` («Идентификатор роли получателя») и `110153` («Идентификатор исходной роли»), [цель использования](ValueSet-audit-purpose-of-use-vs.html) - `PATADMIN` («администрирование пациента»), [роль объекта](ValueSet-object-role-vs.html) - `11` («Пользователь системы безопасности») и `13` («Ресурс безопасности»).

[Пример диспансерного наблюдения](EpisodeOfCare-example-dispensary-observation-episode.html) теперь ссылается на новый пример Condition как на диагноз, с `diagnosis.use` = `final` (Final).

Процессы [Электронный рецепт и отпуск лекарственного средства](workflow-prescription.html), [Жизненный цикл электронного направления](workflow-referral.html) и [От назначения лабораторного исследования до получения результата](workflow-lab.html) приведены в соответствие с текущими профилями. Процесс электронного рецепта показывает, как указывается лекарственное средство (Medication только с кодом МНН для рецептов DMED, идентификаторы реестра Фармкомитета для отпущенного препарата), и добавляет MedicationAdministration, причину отмены рецепта DMED, возмещение через Claim и ClaimResponse и модель цен MedicationKnowledge. Страницы направления и лабораторного исследования используют элементы R5 `concept` и `reason`, перечисляют актуальные коды видов оплаты и все четыре приоритета и отменяют открытые Task при отзыве направления.

[Путь введения](ValueSet-route-code-vs.html) получил узбекские и русские названия для 34 путей SNOMED CT.

[Тип родства](ValueSet-relationship-type-vs.html) дополнен кодом `FAMMEMB` («Член семьи»).

[Типы мест](CodeSystem-location-types-cs.html) дополнены 11 отделениями: заготовки крови, переработки крови и экспедицией хранения компонентов крови в службе крови, а также кардиологическим, ожоговым, нейрохирургическим, онкогематологическим, кардиореанимационным, нейрореанимационным, паллиативным отделениями и отделением патологии новорождённых.

[Типы продуктов крови](ValueSet-blood-product-type-snomed-vs.html) дополнены пятью кодами SNOMED CT для отмытых, замороженных и размороженных эритроцитов с узбекскими и русскими названиями в [дополнении](CodeSystem-blood-product-type-snomed-cs.html).

[Типы финансирования](CodeSystem-coverage-type-cs.html) дополнены кодом `covtp-0001-00015` («Государственное медицинское страхование по Указу № УП-17») - общим кодом для значения DMED `insurance_17_decree`, когда конкретный фонд не указан. Три существующих кода отдельных фондов сохранены, в их русских названиях указ теперь записан как УП-17.

#### Несовместимые изменения

[UZ Core AuditEvent](StructureDefinition-uz-core-auditevent.html) теперь требует `entity.detail.type` из [типа детали AuditEvent](ValueSet-audit-event-detail-type-vs.html), где раньше была лишь примерная привязка, и кодированные значения `entity.detail` из [значения детали AuditEvent](ValueSet-audit-event-detail-value-vs.html), причём для типов детали метода и причины сбоя аутентификации - только из соответствующих кодов. Новый [пример](AuditEvent-example-auditevent-login-failure.html) показывает неудачный вход.

#### Документация

Страница [Опросники](forms.html) больше не выдаёт ошибку HTTP 404 для `../null/...`, если выбрать форму или язык до того, как загрузится первая форма.

### Версия 0.14.0

#### Добавлено

[UZ Core Communication](StructureDefinition-uz-core-communication.html) фиксирует информацию, передаваемую пациентам, медицинским работникам или организациям, например оповещение в области общественного здравоохранения, которое пациенты видят в Портале пациента: оповещение жителей зоны риска с уровнем зоны I-IV по национальному регламенту оповещений или оповещение менеджера группе работников организации. Его `category` - [категория сообщения](ValueSet-communication-category-vs.html) HL7 `alert` с узбекскими и русскими названиями в [дополнении](CodeSystem-communication-category-cs.html), а уровень оповещения берётся из новой локальной системы кодов [Alert level](CodeSystem-alert-level-cs.html) с названиями на узбекском, русском и английском языках.

Идентификаторы [программы здравоохранения](NamingSystem-uzb-health-program.html) в системе `https://dhp.uz/fhir/core/sid/prg/uz/program` указывают, в рамках какой национальной программы здравоохранения - скрининга, вакцинации, диспансерного наблюдения - создан ресурс. Это одна система для всех национальных программ, значение которой - идентификатор программы, присвоенный Министерством здравоохранения, поэтому новой программе не нужна новая система идентификаторов. На странице [идентификаторов](identifiers.html) описано новое пространство имён `prg`, а [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html) включает его.

[Причины снятия с диспансерного учёта](ValueSet-dispensary-deregistration-reason-vs.html) переиспользуют существующие коды исхода для смерти, смены места жительства, лишения свободы и прочих причин. В [локальные коды исхода](CodeSystem-encounter-discharge-disposition-home-cs.html) добавлены только два кода: выздоровление или стойкое улучшение (`chr-0129-0002`) и отказ от диспансерного наблюдения (`chr-0129-0003`), и [исход Encounter](ValueSet-encounter-discharge-disposition-vs.html) их допускает. Система кодов [причин снятия с учёта DMED](CodeSystem-dmed-dispensary-deregistration-reason-cs.html) содержит семь значений, которые передаёт DMED; [ConceptMap](ConceptMap-dmed-dispensary-deregistration-reason-to-dhp-cm.html) сопоставляет их с кодами DHP и оставляет `unspecified` без соответствия, а [другой ConceptMap](ConceptMap-dispensary-deregistration-reason-to-dhp-sct-cm.html) сопоставляет два новых кода с SNOMED CT.

#### Изменено

[CapabilityStatement DHP](CapabilityStatement-DHPCapabilityStatement.html) объявляет условное создание (conditional create) ещё для 29 ресурсов, среди них Patient, Encounter, Observation, Condition, ServiceRequest, Task, Medication, ресурсы Claim, Coverage, Invoice и платежей, InventoryItem, SupplyRequest, SupplyDelivery, а также ресурсы спецификаций и терминологии. Добавлены параметры поиска: `code`, `identifier`, `status` и `subject` у InventoryItem, `combo-date` у MedicationRequest, `subject-reference` у PlanDefinition, `identifier`, `patient`, `receiver`, `status` и `supplier` у SupplyDelivery, а также `category`, `date`, `identifier`, `patient`, `requester`, `status`, `subject` и `supplier` у SupplyRequest. Ресурсы в нём отсортированы по типу, поэтому ссылки со страниц профилей на параметры поиска ресурса остаются стабильными.

[UZ Core AuditEvent](StructureDefinition-uz-core-auditevent.html): `agent.who` может также ссылаться на [UZ Core Device](StructureDefinition-uz-core-device.html) или [UZ Core Organization](StructureDefinition-uz-core-organization.html), для событий без участия человека, например задания по расписанию или входа системы.

[UZ Core Device](StructureDefinition-uz-core-device.html) принимает зарегистрированную модель из реестра Фармкомитета, её [ID записи изделия](NamingSystem-uz-pharm-device-item-id.html) и [ID изделия](NamingSystem-uz-pharm-device-id.html), в срезах `type`, а [номер регистрационного удостоверения](NamingSystem-registration-certificate-id.html) с датами выдачи и окончания срока действия - в срезе `identifier`. `identifier.use` и `identifier.type` привязаны к наборам значений с узбекскими и русскими названиями.

[UZ Core DeviceUsage](StructureDefinition-uz-core-deviceusage.html) ссылается на исполняемый [UZ Core DeviceRequest](StructureDefinition-uz-core-devicerequest.html) расширением [Основание - запрос на изделие](StructureDefinition-deviceusage-based-on.html), как в примере [медной ВМС](DeviceUsage-example-deviceusage-iud.html).

[UZ Core Location](StructureDefinition-uz-core-location.html) теперь охватывает и территории, например махаллю, объявленную зоной риска для общественного здоровья.

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html) теперь допускает ImagingStudy в `target`, а также UZ Core Organization и Device в `agent.who` для записи происхождения метаданных визуализации. Пример связывает [маммографическое исследование](ImagingStudy-example-imaging-study.html) с направлением, процедурой и PACS Endpoint; PACS и RIS представлены примерами UZ Core Device. Наборы типов действия и ролей участника дополнены кодами `CREATE` и `enterer` для этого сценария, а у `CREATE` есть узбекское и русское название в [дополнении](CodeSystem-data-operation-cs.html).

[Вид группы](ValueSet-group-kind-vs.html) дополнен группой работников организации.

Диаграмма [межкомпонентной архитектуры ресурсов](components.html#межкомпонентная-архитектура-ресурсов) дополнена компонентами "Рецепты", "Поставки", "Скорая медицинская помощь" и "Запись на приём и управление расписанием" и показывает новые профили UZ Core там, где они используются. Кнопки раскрывают или сворачивают все компоненты сразу и вписывают диаграмму в область просмотра.

[Единицы инвентаризации](ValueSet-inventory-unit-vs.html) дополнены литром UCUM (`L`) для указания количества запасов по объёму.

[Процедуры и исследования ServiceRequest](ValueSet-service-request-code-vs.html) включают SNOMED CT `310449005` для направления в больницу с узбекским и русским названиями в [дополнении](CodeSystem-screening-sct-cs.html).

[Статус события](ValueSet-procedure-event-status-vs.html), ранее Статус события Procedure, теперь используется в UZ Core Procedure и UZ Core Communication.

Страницы руководства оформлены в стиле [документации DHP для разработчиков](https://docs.dhp.uz/ru/): шрифты Onest и JetBrains Mono, зелёные цвета и логотип DHP, обновлённые шапка, меню, таблицы, примечания и блоки кода с кнопкой копирования. Меню темы в шапке переключает светлую, тёмную тему или тему как в системе.

[Тип Encounter](ValueSet-encounter-type-vs.html) дополнен кодом SNOMED CT `25179006` для донации цельной крови с узбекским и русским названиями в [дополнении](CodeSystem-encounter-type-ambulance-sct-cs.html).

[Тип оплаты](ValueSet-payment-type-vs.html) дополнен государственным медицинским страхованием (`paytype-0001-0008`) с названиями на узбекском, русском и английском языках.

[Типы EpisodeOfCare](CodeSystem-episode-of-care-type-cs.html) дополнены отдельным типом диспансерного наблюдения `chr-0130-0001` с названиями на узбекском, русском и английском языках. Добавлен [пример](EpisodeOfCare-example-dispensary-observation-episode.html). Существующий ValueSet типов автоматически включает этот код.

[Типы документов Composition](CodeSystem-composition-type-cs.html): `emdoc-0010-0106` теперь выписка из медицинской карты пациента - стационарного или амбулаторного, как уже было в узбекском названии; русское и английское названия больше не говорят о стационаре. Форма 027 использует этот код в обоих случаях, а различает их `Encounter.class` (`AMB` или `IMP`).

#### Несовместимые изменения

[CapabilityStatement DHP](CapabilityStatement-DHPCapabilityStatement.html) больше не содержит DocumentReference, параметр поиска `group` у Claim и ClaimResponse и параметр поиска `program` у HealthcareService, поэтому клиенты больше не могут на них полагаться.

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html) `agent.onBehalfOf` должен ссылаться на UZ Core Practitioner, PractitionerRole, Organization или Patient либо на CareTeam. Ссылка на ресурс, не соответствующий своему профилю UZ Core, больше не проходит валидацию.

[Номер регистрационного удостоверения](NamingSystem-registration-certificate-id.html) и [ID групповой упаковки UzPharm](NamingSystem-uz-pharm-box-id.html) меняют URI на `https://uzpharminfo.uz/registrationNumber` и `https://uzpharminfo.uz/boxGroupId` - те, что уже передаёт загрузчик реестра Фармкомитета. Идентификатор [UZ Core Medication](StructureDefinition-uz-core-medication.html) со старым URI `registration_number` или `box_group_id` больше не попадает в свой срез, а поиск по идентификатору должен использовать новые URI.

#### Документация

[Главная страница](index.html) больше не сообщает, что руководство находится в разработке и не готово для использования в производственной среде.

На странице [Компоненты](components.html) теперь описаны компоненты "Скорая медицинская помощь" и "Запись на приём и управление расписанием" по их техническим проектам.

### Версия 0.13.0

#### Добавлено

[Encounter admit source](ValueSet-encounter-admit-source-vs.html), [Использование причины Encounter](ValueSet-encounter-reason-use-vs.html) и [Encounter discharge disposition](ValueSet-encounter-discharge-disposition-vs.html) дополнены кодами вызовов скорой помощи: 18 мест вызова, 27 локальных и 33 SNOMED CT причины вызова и `emer200` - отказ пациента от госпитализации. [Тип Encounter](ValueSet-encounter-type-vs.html) дополнен пятью типами выезда скорой помощи и SNOMED CT `715537001` - транспортировка машиной скорой помощи, которые [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) принимает в `type`. У всех кодов есть узбекские и русские названия.

[UZ Core BiologicallyDerivedProductDispense](StructureDefinition-uz-core-biologicallyderivedproductdispense.html) фиксирует выдачу биологического продукта клинической команде пациента: [номер выдачи](NamingSystem-uzb-bdp-dispense-number.html), назначение, реципиента, продукт, исполнителей и время передачи. Добавлены узбекские и русские переводы статусов, типов совместимости, отношений происхождения и функций исполнителя HL7, а примеры показывают минимальную запись, выдачу и возврат.

[UZ Core CarePlan](StructureDefinition-uz-core-careplan.html) - план помощи пациенту на период времени, например патронажных визитов медсестры, курса лечения или случая листка нетрудоспособности. План объединяет запросы на запланированные мероприятия и связывает события, фиксирующие выполненные, как в примерах [плана патронажа новорождённого](CarePlan-example-newborn-patronage-careplan.html) и [курса лечебного массажа](CarePlan-example-massage-careplan.html).

[UZ Core ChargeItem](StructureDefinition-uz-core-chargeitem.html) фиксирует оплачиваемую услугу, товар или лекарство с количеством и стоимостью и связывает позицию с событием, в котором она предоставлена, например с [MedicationDispense](StructureDefinition-uz-core-medication-dispense.html), процедурой или лабораторным анализом. Она идентифицируется новым [идентификатором ChargeItem](NamingSystem-uzb-charge-item-identifier.html), а её статус и код имеют узбекские и русские переводы.

[UZ Core Device](StructureDefinition-uz-core-device.html) описывает физическое медицинское изделие, например компьютерный томограф или внутриматочную спираль: тип по SNOMED CT, категорию, производителя, модель, серийный номер и номер серии, статус, а также организацию и место, к которым оно относится. Добавлены узбекские и русские переводы кодов изделий HL7 и типов контрацептивных изделий SNOMED CT.

[UZ Core DeviceRequest](StructureDefinition-uz-core-devicerequest.html) назначает пациенту изделие - ссылкой на [UZ Core Device](StructureDefinition-uz-core-device.html) или по виду - с количеством, характеристиками, например размером, назначившим, исполнителем, сроками и причиной, как в назначениях [медной ВМС](DeviceRequest-example-devicerequest-iud.html) и [кресла-коляски](DeviceRequest-example-devicerequest-wheelchair.html). Действия CarePlan могут ссылаться на него.

[UZ Core DeviceUsage](StructureDefinition-uz-core-deviceusage.html) фиксирует, что пациент использует, использовал или будет использовать изделие, например кресло-коляску или имплантируемый порт, как концепт SNOMED CT или ссылку на [UZ Core Device](StructureDefinition-uz-core-device.html), а также кто сообщил об этом, когда, условия использования, насколько регулярно изделие используется и зачем.

[UZ Core Flag](StructureDefinition-uz-core-flag.html) фиксирует предупреждение о пациенте, прежде всего о допуске к донации крови и временном или постоянном медицинском отводе, закодированных в локальной системе кодов: временный отвод заканчивается в `period.end`, у постоянного его нет. Новый параметр поиска [Flag code](SearchParameter-uz-core-flag-code.html) находит действующие отводы пациента.

[UZ Core InventoryReport](StructureDefinition-uz-core-inventoryreport.html) передаёт результат подсчёта запасов в месте хранения: тип подсчёта, количество каждой позиции с единицей измерения, а также приход или расход и его причину, закодированные новыми системами [Тип операции инвентаризации](CodeSystem-inventory-operation-type-cs.html) и [Причина операции инвентаризации](CodeSystem-inventory-operation-reason-cs.html), например плановый подсчёт или перемещение.

[UZ Core MedicationKnowledge](StructureDefinition-uz-core-medicationknowledge.html) содержит утверждённые цены [UZ Core Medication](StructureDefinition-uz-core-medication.html) - предельную, оптовую, розничную и цену [ФГМС](https://ig.shif.uz/build/core/ru/index.html) - каждую с периодом действия и типом из новой системы кодов [типов цен MedicationKnowledge](CodeSystem-medicationknowledge-cost-type-cs.html). Параметр поиска [associated medication](SearchParameter-uz-core-medicationknowledge-associated-medication.html) находит цены препарата Medication, в том числе по регистрационному номеру или GTIN.

[UZ Core SupplyDelivery](StructureDefinition-uz-core-supply-delivery.html) фиксирует место, откуда отправлены предметы снабжения, например склад-отправитель, в новом расширении [Deliver from](StructureDefinition-supplydelivery-deliver-from.html), как в [примере перемещения между складами](SupplyDelivery-example-warehouse-transfer-supply-delivery.html). На странице профиля есть вводный раздел и Быстрый старт.

[UZ Core SupplyRequest](StructureDefinition-uz-core-supply-request.html) получил расширение [идентификатор группы](StructureDefinition-supplyrequest-group-identifier.html), заранее введённое из инкубатора HL7 Orders and Observations, чтобы поставщик обрабатывал запросы, отправленные вместе, как один заказ. [Параметр поиска по идентификатору группы](SearchParameter-uz-core-supplyrequest-group-identifier.html) находит все запросы группы.

[Коды единиц измерения](CodeSystem-unit-of-measurement-cs.html) дополнены девятью единицами реестра лекарственных средств Фармкомитета, сопоставленными с UCUM в [карте единиц измерения](ConceptMap-unit-of-measurement-cm.html).

[Коды физиотерапевтических процедур](CodeSystem-physiotherapy-procedure-cs.html) содержат 73 процедуры, сопоставленные со SNOMED CT в [карте физиотерапевтических процедур](ConceptMap-physiotherapy-procedure-to-snomed.html). [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) назначает 23 из них по коду SNOMED CT, а остальные 50 - по локальному коду, который также включают [коды процедур](ValueSet-procedure-code-vs.html). ServiceRequest добавляет элементы Must Support `orderDetail` для [пути введения](ValueSet-route-code-vs.html) и `location` - [UZ Core Location](StructureDefinition-uz-core-location.html) или [тип места](ValueSet-service-request-location-vs.html), например место жительства пациента, как в [назначении лекарственного электрофореза](ServiceRequest-example-electrophoresis-request.html).

[Лекарственные формы](CodeSystem-medication-doseform-cs.html) дополнены девятью кодами для лекарственных форм электронного рецепта DMED и реестра лекарственных средств Фармкомитета, у которых не было кода, например `CTP101` катаплазма, `KIT101` набор и `TEA101` сбор лекарственный растительный, с названиями на узбекском, русском и английском.

[Национальный классификатор медицинских услуг Узбекистана (TXMK)](CodeSystem-txmk-cs.html) содержит 10 699 медицинских услуг в 29 группах с названиями на узбекском, русском и английском языках, а также наборы значений [категорий услуг](ValueSet-txmk-service-categories-vs.html), [названий услуг](ValueSet-txmk-service-names-vs.html) и [услуг лучевой диагностики](ValueSet-txmk-radiology-vs.html). Коды Procedure, ActivityDefinition и ServiceRequest теперь включают услуги лучевой диагностики, как в [назначении КТ головного мозга](ServiceRequest-example-servicerequest-txmk-brain-ct.html).

[Поиск](search.html), который открывается из шапки страницы, находит ресурсы по заголовку, имени, URL или описанию, а также коды, термины и сопоставления на английском, русском и узбекском языках, с фильтром по типу ресурса.

[Причины статуса MedicationRequest](ValueSet-medicationrequest-status-reason-vs.html) дополнены кодом SNOMED CT `438833006` (применение лекарственного средства противопоказано) с названиями на узбекском и русском - для отмены электронного рецепта DMED.

Страницы всех профилей теперь содержат вводный раздел и Быстрый старт. Они добавлены для [UZ Core BiologicallyDerivedProduct](StructureDefinition-uz-core-biologically-derived-product.html), [UZ Core Claim](StructureDefinition-uz-core-claim.html), [UZ Core ClaimResponse](StructureDefinition-uz-core-claim-response.html), [UZ Core Composition](StructureDefinition-uz-core-composition.html), [UZ Core DiagnosticReport](StructureDefinition-uz-core-diagnostic-report.html), [UZ Core Group](StructureDefinition-uz-core-group.html), [UZ Core InventoryItem](StructureDefinition-uz-core-inventoryitem.html), [UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html), [UZ Core MedicationDispense](StructureDefinition-uz-core-medication-dispense.html), [UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html), [UZ Core Task Referral Approval](StructureDefinition-uz-core-referral-approval-task.html), [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html), [UZ Core SupplyRequest](StructureDefinition-uz-core-supply-request.html) и [UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html).

[Типы документов Composition](CodeSystem-composition-type-cs.html) дополнены кодом `emdoc-0010-0471` для формы 112 Приказа № 399 - лабораторного анализа на фолиевую кислоту, 25-OH витамин D и витамин B12.

[Типы продуктов крови](ValueSet-blood-product-type-snomed-vs.html) дополнены кодом SNOMED CT `789265003` (только альбумин человека) с названиями на узбекском и русском в [supplement](CodeSystem-blood-product-type-snomed-cs.html).

#### Изменено

ICCC-3 и WHO ICHI теперь требуют указания версии системы при передаче кодов, поскольку их классификационные иерархии зависят от версии.

JSON-копия ресурса на каждом языке теперь сохраняет остальные языки в расширениях `translation`, как в пакете; раньше они удалялись.

[Supplement FHIR-типов](CodeSystem-fhir-types-cs.html) теперь даёт каждому типу ресурса узбекское и русское название, например "Bemor" и "Пациент" для `Patient`, с отметкой `preferredForLanguage`, вместо переведённого определения.

[UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html) получил слайсы Must Support для категории и услуги TXMK. [Категории услуг](ValueSet-service-categories-vs.html), ранее только онкологические, теперь включают и лабораторные категории.

[UZ Core Medication](StructureDefinition-uz-core-medication.html) больше не требует `identifier`: нужен идентификатор с системой и значением или код (`uzcore-med-1`), поэтому лекарство, назначенное по МНН, можно передать только с кодом МНН или ATC, как в [примере лекарства по МНН](Medication-example-inn-medication.html).

[UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) привязывает `statusReason` как extensible вместо required.

[UZ Core Organization](StructureDefinition-uz-core-organization.html) и [UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) больше не фиксируют display типа идентификатора, который не совпадал с HL7 и вызывал предупреждение терминологии у каждого соответствующего профилю экземпляра: срезы фиксируют только систему и код `XX` или `HC`.

[UZ Core Patient](StructureDefinition-uz-core-patient.html) допускает несколько свидетельств о рождении и больше не фиксирует его `use`, поэтому прежнее свидетельство можно передать с `use = old` рядом с действующим с `use = official`.

[UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) допускает переводы текста сертификата специалиста в `qualification.code.text`.

[UZ Core Procedure](StructureDefinition-uz-core-procedure.html) делает `complication` Must Support и рекомендует [коды осложнений донации крови](ValueSet-procedure-complication-vs.html), например обморок, при `code` SNOMED CT `25179006` (забор цельной крови), как в [примере донации крови](Procedure-example-blood-donation-procedure.html). При `code` SNOMED CT `116859006` (переливание продукта крови) рекомендует [коды осложнений переливания крови](ValueSet-blood-transfusion-complication-vs.html), например фебрильную или гемолитическую реакцию.

Заголовки и описания систем кодов и наборов значений следуют шаблону именования из [руководства по моделированию](https://github.com/uzinfocom-org/digital-health-ig/blob/main/modelling-guidelines.md): supplement называется `[Concept] translations`, набор значений - `[Concept]`. Канонические URL, идентификаторы и коды не изменились.

Исправления сопоставлений, найденные проверками ConceptMap в IG Publisher 3.0.1: в [карте должностей DMED](ConceptMap-dmed-position-to-dhp-position-cm.html) изменены 24 должности, в том числе две должности медсестёр, ранее сопоставленные с кодами врачей. [Карта лабораторных кодов](ConceptMap-lab-pan-codes-to-loinc.html) исправляет коды микроскопии мочи, тромбокрита, сифилиса и сперматозоидов, а ручная лейкоцитарная формула, СОЭ и IgG к Ureaplasma больше не эквивалентны своим кодам. [Карта аллергенов](ConceptMap-substance-to-snomed.html) сопоставляет компоненты фундука и грецкого ореха с самим продуктом и исправляет коды ос.

[Как связаны ресурсы](workflows.html#как-связаны-ресурсы) теперь охватывает CarePlan, Flag и AllergyIntolerance, показывает `encounter` как необязательный и указывает, что Provenance подписывает Bundle документа.

[Карта единиц измерения](ConceptMap-unit-of-measurement-cm.html) дополнена целевыми кодами UCUM для 30 единиц, у которых их не было, например `[iU]`, `mg/{dose}` и `[CFU]`, сопоставляет `270` с `U/mL` вместо `[arb'U]/mL`, а `275` теперь шире `[CCID_50]`.

[Карта лабораторных методов](ConceptMap-lab-methods-to-loinc.html) сопоставляет масс-спектрометрию с SNOMED CT `1306402001` вместо части LOINC и исправляет строки секвенирования и экспресс-иммуноанализа, которые указывали на код соседней строки.

[Кодовая система веществ-аллергенов](CodeSystem-allergy-reaction-substance-cs.html) связывает каждый компонентный аллерген с его цельным экстрактом через `parent`, поэтому фильтры is-a находят компоненты под их экстрактом.

[Коды аллергенов](ValueSet-allergen-codes-vs.html) теперь включают и [МНН лекарств](CodeSystem-inn-medication-name-cs.html), поэтому аллергию на лекарство можно указать по действующему веществу, как теперь делает для парацетамола [пример аллергии на анальгетик](AllergyIntolerance-example-analgesic-allergy.html).

[Коды единиц измерения](CodeSystem-unit-of-measurement-cs.html) переименовывают `360` в ЛЕ (липаземическая единица), исправляют названия `570` на миллилитр на дозу и связывают 11 специфических единиц с их общей единицей через `parent`.

[Переводы статусов MedicationRequest](CodeSystem-medicationrequest-status-cs.html) теперь называют `ended` по-русски «Окончено» вместо «Завершено», которое совпадало с `completed`.

[Пример Procedure](Procedure-example-procedure.html) теперь ссылается на [амбулаторный визит на физиотерапию](Encounter-example-physiotherapy-encounter.html) и состояние [боль в правой стопе](Condition-example-foot-pain.html) того же пациента, а не на визит и состояние другого пациента.

Примеры Patient, Practitioner и RelatedPerson и страница [систем идентификаторов](identifiers.html) теперь используют вымышленные ПИНФЛ, которые не могут принадлежать реальному человеку, а примеры сертификата специалиста - вымышленные номер и даты.

Примеры больше не задают display у кодов HL7, если он отличался от display терминологии HL7 или был на узбекском или русском, например у типа идентификатора Organization и семейного положения Patient. Системы именования [номера медицинской карты](NamingSystem-patient-id-uzb-health-card.html) и [пенсионного номера](NamingSystem-patient-id-uzb-pension-number.html) теперь используют display HL7.

Ссылки в профилях UZ Core теперь указывают на профили UZ Core: каждая ссылка на Device - на [UZ Core Device](StructureDefinition-uz-core-device.html), `basedOn` в Observation, Immunization и Procedure - на [UZ Core CarePlan](StructureDefinition-uz-core-careplan.html), а `Procedure.complication` - на [UZ Core Condition](StructureDefinition-uz-core-condition.html).

[Статусы запасов](CodeSystem-inventoryitem-inventory-status-cs.html) теперь называют `in-fractionation` по-русски «На фракционировании» вместо «В фракционировании».

#### Несовместимые изменения

Срез идентификатора `uzpharmBoxGroupID` в [UZ Core Medication](StructureDefinition-uz-core-medication.html) теперь содержит идентификатор зарегистрированного препарата в реестре Фармкомитета, а не идентификатор отслеживания на уровне коробки. Отправители, передававшие там идентификаторы коробок, должны прекратить это.

Удалены supplements типов ресурсов-запросов и типа ресурса участника, `https://terminology.dhp.uz/fhir/core/CodeSystem/request-resource-types-cs` и `https://terminology.dhp.uz/fhir/core/CodeSystem/participant-resource-type-cs`: они дублировали [supplement FHIR-типов](CodeSystem-fhir-types-cs.html), который теперь используют [Типы ресурсов-запросов](ValueSet-request-resource-types-vs.html) и [Типы ресурсов](ValueSet-resource-type-vs.html). Загружайте вместо них `https://terminology.dhp.uz/fhir/core/CodeSystem/fhir-types-cs`.

### Версия 0.12.0

#### Добавлено

Добавлен [UZ Core MedicationAdministration](StructureDefinition-uz-core-medicationadministration.html) для введения лекарственного средства пациенту, например дозы в отделении. Он ссылается на исполняемый MedicationRequest и фиксирует, кто и как ввёл дозу. Расширение источника финансирования указывает, закуплен ли препарат по тендеру, за счёт гуманитарной помощи или другого национального источника; он может отличаться от покрытия пациента.

Добавлен [UZ Core InventoryItem](StructureDefinition-uz-core-inventoryitem.html) для учёта запаса, например компонента крови, лекарственного средства или изделия. Каждая позиция несёт национальный статус запаса, например карантин, ожидание анализов или доступен, и ссылается на хранимый продукт, с номером серии, сроком годности и местом хранения каждой физической единицы.

Для целей Nursing добавлены национальные коды [переписи населения и выдачи препаратов на дом](CodeSystem-nursing-visit-purpose-cs.html).

Направления Nursing помечаются категорией SNOMED CT `439708006` Home visit, а [набор услуг ServiceRequest](ValueSet-service-request-code-vs.html) включает `440068009` для патронажа новорождённых на 3-й, 15-й и 30-й день и `410620009` для профилактических визитов детей с 3 до 60 месяцев. Encounter визита на дом использует тип визита `mserv-0001-00009` «Патронаж» с `Encounter.class` = `HH`.

[Patient/$attach](OperationDefinition-patient-attach.html) одним вызовом прикрепляет пациента к поликлинике, семейному врачу или к обоим, проверяя их по реестру основных данных. На уровне типа она находит или создаёт пациента по ПИНФЛ и поэтому заменяет пару `$populate` + `$attach`.

[Patient/$relate](OperationDefinition-patient-relate.html) фиксирует связь родителя и ребёнка, подтверждённую по реестру детей Министерства юстиции. Она находит или создаёт ребёнка по ПИНФЛ и создаёт RelatedPerson для родителя.

[Patient/$detach](OperationDefinition-patient-detach.html) обратна `$attach`: одним вызовом снимает прикрепление к поликлинике и семейному врачу и дату прикрепления, с обязательным `reason`.

[UZ Core Medication](StructureDefinition-uz-core-medication.html) получил вводный раздел и Quick Start, как и другие профили. Он показывает, как найти существующий препарат по идентификатору реестра или по МНН либо коду ATC перед регистрацией нового.

#### Изменено

[UZ Core AllergyIntolerance](StructureDefinition-uz-core-allergy-intolerance.html) `reaction` может ссылаться на вызвавший реакцию MedicationAdministration через стандартное расширение `openEHR-administration`. Пример аллергии на анальгетик связывает кожную сыпь с дозой парацетамола.

В [категориях ServiceRequest](ValueSet-service-request-categories-vs.html) у SNOMED CT `20135006` теперь официальное отображение "Screening procedure" вместо "Screening and home visits", а русский и узбекский переводы больше не упоминают патронаж: для визитов на дом есть отдельная категория `439708006` "Home visit".

[UZ Core Patient](StructureDefinition-uz-core-patient.html) и [UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) объявляют расширение `translation` на `name.text`, `family`, `given` и `suffix`: имя записывается на узбекском, а его русская и каракалпакская формы передаются в том же `HumanName`, а не вторым именем. Примеры [Nodira](Patient-example-nodira.html) и [practitioner](Practitioner-example-practitioner.html) содержат русские формы, а страницы обоих профилей описывают этот подход.

[Дополнение кодов действий](CodeSystem-action-code-cs.html) содержит узбекское и русское обозначения для `order-service`, который используется в [примере PlanDefinition регионального скрининга](PlanDefinition-example-uz-core-regional-screening-plan-definition.html).

#### Несовместимые изменения

Система идентификаторов [сертификата специалиста](NamingSystem-uzb-specialist-certificate.html) перенесена из пространства документов в пространство медицинских работников, так как сертификат идентифицирует квалификацию специалиста, а не документ: `https://dhp.uz/fhir/core/sid/doc/uz/specialist-certificate` заменён на `https://dhp.uz/fhir/core/sid/pro/uz/specialist-certificate`. Отправители `Practitioner.qualification.identifier` переходят на новую систему; формат значения (серия и номер слитно, например `CA123456`) не меняется.

### Версия 0.11.1

#### Добавлено

[Типы программ скрининга и патронажа](ValueSet-screening-program-type-vs.html) перечисляют значения идентификатора программы скрининга: восемь концептов скрининга SNOMED CT и национальные [коды скрининга и патронажа](CodeSystem-screening-code-cs.html). В них вернулись `mserv-0007-00007` и `mserv-0007-00009`, удалённые в 0.11.0, как программы DMED по скринингу рака молочной железы и шейки матки, чтобы они отличались от программ скрининга HPV `268547008` и `171149006`. Сама услуга скрининга по-прежнему кодируется в SNOMED CT.

[Типы диагнозов](CodeSystem-diagnosis-type-cs.html) дополнены кодом `gencl-0001-00013` «Диагноз сочетанного заболевания» с узбекским и русским обозначениями, чтобы скрининговые системы могли передавать все типы диагноза из своих форм.

[Дополнение для анатомических локализаций](CodeSystem-body-site-cs.html) даёт узбекские и русские обозначения 1001 структуре тела SNOMED CT вместо 4, а новое [дополнение для лабораторных методов](CodeSystem-lab-methods-sct-cs.html) - 1865 методам SNOMED CT.

#### Изменено

Наборы значений на повторяющихся кодируемых элементах теперь применяются через открытый слайс, а не ко всему элементу, поэтому рядом с национальными кодами можно указывать коды из других систем; сам элемент сохраняет национальный набор как предпочтительную (preferred) связку. Это касается AllergyIntolerance `reaction.manifestation`; AuditEvent `agent.role`, `agent.authorization` и `entity.securityLabel`; Composition `category`; Consent `regulatoryBasis` и `provision.action`; DiagnosticReport `category`; Encounter `class`; EpisodeOfCare `reason.value` и `diagnosis.condition`; Immunization `protocolApplied.targetDisease`; ImmunizationRecommendation `recommendation.vaccineCode`; Observation `category`; ObservationDefinition `permittedUnit`; Procedure `bodySite`; RelatedPerson `relationship`; и ServiceRequest `reason`. В [UZ Core Observation](StructureDefinition-uz-core-observation.html) `interpretation` привязан как extensible вместо required, как в базовом FHIR. Существующие ресурсы остаются валидными.

Четыре набора значений, которые сохраняли лишь часть заменяемого ими базового набора FHIR, теперь включают его целиком. [Статус встречи](ValueSet-encounter-status-vs.html) добавляет `on-hold`, `discharged` и `discontinued`; [типы ресурсов-запросов](ValueSet-request-resource-types-vs.html), используемые в ActivityDefinition `kind`, перечисляют все 17 типов ресурсов-запросов вместо только ImmunizationRecommendation и MedicationRequest; [цели использования в согласии](ValueSet-consent-purpose-of-use-vs.html) включают все цели использования вместо только `RECORDMGT`, а Consent `provision.purpose` привязан к ним как extensible вместо required, как в базовом FHIR; [роли участников состояния](ValueSet-condition-participation-role-vs.html) добавляют `transmitter`. Новые статусы встречи и типы ресурсов имеют узбекские и русские обозначения.

В [UZ Core Observation](StructureDefinition-uz-core-observation.html) `bodySite` привязан к [анатомическим локализациям](ValueSet-body-site-vs.html), то есть ко всем структурам тела SNOMED CT, вместо базового набора локализаций FHIR, который в них входит. [Лабораторные методы](ValueSet-lab-method-vs.html), привязанные к `method`, дополняют национальные коды техниками, действиями и оценочными процедурами SNOMED CT из базового набора методов наблюдения FHIR. Существующие ресурсы остаются валидными.

#### Документация

[UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html) описывает шаблон приглашения на скрининг: `kind` равен `ServiceRequest`, `intent` равен `plan`, а `profile` указывает на UZ Core ServiceRequest. Примеры скрининга и контракт для приложений находятся в руководстве по интеграциям.

### Версия 0.11.0

#### Добавлено

Добавлен [UZ Core BiologicallyDerivedProduct](StructureDefinition-uz-core-biologically-derived-product.html) для единицы крови или компонента крови в [управлении кровью](components.html#blood-management). Единица несёт [номер единицы](NamingSystem-uzb-blood-unit-number.html), присвоенный службой крови, а в `biologicalSourceEvent` - [номер донации](NamingSystem-uzb-blood-donation-number.html), из которой она получена; этот номер сохраняют все компоненты, полученные из той же донации. Переработанный или пулированный компонент ссылается на исходные единицы в `parent`, а срезы `property` фиксируют группу крови ABO, резус-принадлежность RhD, объём и гематокрит. Вместе с ним добавлены наборы значений SNOMED CT для [типа продукта крови](ValueSet-blood-product-type-snomed-vs.html), [группы крови](ValueSet-blood-group-vs.html) и [типа RhD](ValueSet-blood-rh-vs.html), а также наборы [категории продукта](ValueSet-product-category-vs.html) и [статуса продукта](ValueSet-product-status-vs.html), все с узбекскими и русскими обозначениями.

Добавлен [UZ Core SupplyRequest](StructureDefinition-uz-core-supply-request.html) для заявки на поставку, например заявки больницы на компоненты крови в службу крови. Он несёт [номер заявки](NamingSystem-uzb-supply-request-number.html) больницы и [номер договора поставки](NamingSystem-uzb-supply-contract-number.html) как идентификаторы, а в `category` - национальный [тип заявки](ValueSet-request-type-vs.html): пополнение запаса, именная (для пациента) или между учреждениями. `item` привязан (extensible) к типам продуктов крови, срезы `parameter` передают группу крови и тип RhD, которым должны соответствовать компоненты, а `deliverFor` указывает пациента, для которого предназначена именная заявка. Набор значений [статуса](ValueSet-supply-request-status-vs.html) имеет узбекские и русские обозначения.

Добавлен [UZ Core SupplyDelivery](StructureDefinition-uz-core-supply-delivery.html) для поставки по SupplyRequest, например выдачи компонента крови службой крови в больницу. Он фиксирует [номер поставки](NamingSystem-uzb-supply-delivery-number.html) поставщика, поставщика, получателя и место назначения, а также поставленный предмет, который может ссылаться на UZ Core BiologicallyDerivedProduct. Наборы значений [статуса](ValueSet-supply-delivery-status-vs.html) и [типа](ValueSet-supply-delivery-type-vs.html) имеют узбекские и русские обозначения.

[Дополнение SNOMED CT для скрининга и патронажа](CodeSystem-screening-sct-cs.html) даёт узбекские и русские обозначения 15 концептам SNOMED CT, которыми теперь кодируются услуги скрининга и патронажа в наборе [процедур и исследований ServiceRequest](ValueSet-service-request-code-vs.html); набор перечисляет их по имени.

[Категории ServiceRequest](ValueSet-service-request-categories-vs.html) включают SNOMED CT `310422005` «Prevention/screening invitation» с узбекским и русским обозначениями в [дополнении категорий](CodeSystem-sr-sct-category-cs.html). Приглашение или плановый ServiceRequest скрининговой программы передаёт его в `category`, поэтому отдельный код приглашения в `code` не нужен.

#### Изменено

В [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) `supportingInfo` может ссылаться на любой ресурс, а не только на другой ServiceRequest. `category` теперь разделён на срезы: не более одной категории берётся из [ServiceRequestCategoriesVS](ValueSet-service-request-categories-vs.html) с обязательной (required) привязкой, а рядом с ней могут указываться любые другие категории из любых кодовых систем.

[UZ Core Observation](StructureDefinition-uz-core-observation.html) допускает несколько значений `basedOn` (0..* вместо 0..1): наблюдение может ссылаться и на назначение, которое оно выполняет, и на план, к которому относится это назначение. Например, результат скрининга ссылается на направление и на плановый ServiceRequest скрининговой программы. Существующие наблюдения остаются валидными.

`suspectEntity.instance` в [UZ Core AdverseEvent](StructureDefinition-uz-core-adverse-event.html) теперь ссылается на [UZ Core BiologicallyDerivedProduct](StructureDefinition-uz-core-biologically-derived-product.html), а не на любой BiologicallyDerivedProduct.

#### Несовместимые изменения

16 из 20 [кодов скрининга и патронажа](CodeSystem-screening-code-cs.html) удалены в пользу SNOMED CT. Набор [процедур и исследований ServiceRequest](ValueSet-service-request-code-vs.html) уже принимал эти концепты SNOMED CT через фильтр процедур. Четыре кода остаются, так как подходящего концепта SNOMED CT для них нет: `mserv-0007-00003` (опросник цереброваскулярной патологии), `mserv-0007-00011` (призыв к вакцинации), `mserv-0007-00012` (патронаж после вакцинации) и `mserv-0007-00017` (патронаж женщин детородного возраста). Отправители удалённого кода переходят на соответствующий концепт SNOMED CT:

| Удалённый код | Услуга | SNOMED CT |
|---|---|---|
| `mserv-0007-00001` | Опросник предтестовой вероятности ишемической болезни сердца | `171223006` Ischemic heart disease screening |
| `mserv-0007-00002` | Опросник фертильности | `408961002` Fertility care assessment |
| `mserv-0007-00004` | Опросник гельминтозных заболеваний | `171147008` Screening for intestinal helminthiasis |
| `mserv-0007-00005` | Опросник риска сердечно-сосудистых заболеваний | `300007000` Screening for cardiovascular system disease |
| `mserv-0007-00006` | Опросник сахарного диабета | `171183004` Diabetes mellitus screening |
| `mserv-0007-00007` | Опросник рака молочной железы | `268547008` Screening for malignant neoplasm of breast |
| `mserv-0007-00008` | Опросник онкогематологических заболеваний | `762445000` Screening for hematological disorder |
| `mserv-0007-00009` | Скрининг по раку шейки матки | `171149006` Screening for malignant neoplasm of cervix |
| `mserv-0007-00010` | Хронические заболевания | `170549007` Chronic disease monitoring |
| `mserv-0007-00013` | Стационар на дому | `60689008` Home care of patient |
| `mserv-0007-00014` | Профилактический осмотр | `103740001` Periodic physical examination |
| `mserv-0007-00015` | Беременные (12-31 недели) | `424525001` Antenatal care |
| `mserv-0007-00016` | Послеродовой (3-15-30 дней) | `133906008` Postpartum care |
| `mserv-0007-00018` | Дети (3-15-30 дней) | `408987002` Newborn care assessment |
| `mserv-0007-00019` | Дети (3-60 месяцев) | `409027005` Infant care assessment |
| `mserv-0007-00020` | Скрининг по раку молочной железы | `268547008` Screening for malignant neoplasm of breast |

Коды опросника и скрининга рака молочной железы оба соответствуют `268547008`. Диапазоны недель, дней и месяцев из прежних названий в концепты SNOMED CT не входят.

#### Документация

На странице [идентификаторов](identifiers.html) добавлено пространство имён `prd` для идентификаторов продуктов, например номеров единиц крови, для которых внешний реестр не публикует собственную систему.

Страница [Основы FHIR](fhir-basics.html) больше не требует, чтобы приложения обменивались только локальными кодами. DHP использует код международного стандарта, например ICD-10, SNOMED CT или LOINC, везде, где он подходит, и вводит локальный код только для понятия, которого нет ни в одном стандарте; ConceptMap сопоставляют такие локальные коды с международными терминологиями.

Новая страница [Информация о переводах](translationinfo.html) объясняет, что русская и узбекская версии - машинные переводы, которые проверяют редакторы, что при расхождении приоритет имеет английский текст, и как сообщить о проблеме с переводом.

### Версия 0.10.0

#### Добавлено

Добавлен [ICHI](CodeSystem-who-ichi.html) целиком - Международная классификация вмешательств в здравоохранении ВОЗ, 21 747 концептов из таблицы от 2026-09-17 - под собственным каноническим URI ВОЗ `http://id.who.int/icd/release/11/ichi`, вместе с набором значений [ICHI Codes](ValueSet-ichi-vs.html).

677 из этих концептов помечены как `inactive` со `status` `retired`. Это коды, которые DMED всё ещё использует, а ВОЗ уже убрала; они сохранены, чтобы уже имеющиеся в DMED записи оставались валидными. `ichi-vs` их не включает: для новых записей их использовать не следует.

[UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) теперь указывает, где действует расписание, через срез use context `jurisdiction` с привязкой required к новому набору значений [Uzbekistan Jurisdictions](ValueSet-jurisdiction-vs.html). Национальное расписание несёт одну запись с кодом страны `UZ`, региональное - по одной записи на регион, причём коды регионов те же, что в `Address.state`, поэтому регион пациента можно сопоставить с действующими для него расписаниями.

По запросу Министерства здравоохранения набор значений [причин статуса иммунизации](ValueSet-immunization-status-reason-vs.html) вырос с 4 до 8 кодов: добавлены `PHILISOP` (мировоззренческий отказ), `RELIG` (религиозный отказ), `VACEFF` (сомнения в эффективности вакцины) и `VACSAF` (опасения по безопасности вакцины), чтобы несостоявшаяся вакцинация могла указать причину точнее, чем просто возражение пациента. Их узбекские и русские designation находятся в [supplement act reason](CodeSystem-actreason-cs.html).

Добавлены `organizational-specialization-cs#176.0` для гериатрии взрослых, `coverage-type-cs#covtp-0001-00014` для благотворительного фонда «Вакф», `admit-source-local-cs#mserv-0006-00007` для направления из поликлиники и `benefits-cs#regis0004.00024` для лиц с гематологическими заболеваниями - право на бесплатную высокотехнологичную специализированную помощь по указу Президента УП-88 - пробелы, найденные при сверке формы 066 с живой системой DMED. Набор значений [приоритета обращения](ValueSet-encounter-priority-vs.html) теперь также включает `UR` (срочно) и `EL` (планово), а список [Provenance Participation Role Type](ValueSet-provenance-participation-role-type-vs.html) включает `attester`.

#### Изменено

[Коды процедур](ValueSet-procedure-code-vs.html) теперь включают ICHI наряду с SNOMED CT, поскольку DMED кодирует операцию только в ICHI, поэтому `Procedure.code` может нести статистический код, под которым процедура попадает в отчётность, вместе с её клиническим смыслом - оба как два coding в одном элементе, если процедуру и регистрируют, и включают в отчётность. Привязка теперь extensible, а не required, чтобы руководство могло сузить `Procedure.code` до национального подмножества, включающего коды, убранные ВОЗ.

Канонический URI ICHI теряет `beta`: [NamingSystem ICHI](NamingSystem-who-ichi.html) переехал с `http://id.who.int/icd/release/11/beta/ichi` на `http://id.who.int/icd/release/11/ichi`. NamingSystem публиковал URI с `beta` в 0.9.0 и 0.9.2, поэтому всё, что взяло оттуда URI системы ICHI, нужно перенести.

Пример ConceptMap SNOMED CT в ICHI, публиковавшийся с 0.9.0, удалён. ВОЗ лицензирует ICHI по CC BY-ND 3.0 IGO, и любое сопоставление ICHI с другой терминологией требует отдельного письменного соглашения с ВОЗ; до его заключения руководство такую карту публиковать не может.

`target` в [UZ Core Provenance](StructureDefinition-uz-core-provenance.html) теперь также принимает `Bundle`, поскольку для подписи целого FHIR-документа (как в форме 066) ранее не было допустимого типа цели.

#### Документация

На странице [UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) появился раздел «Национальное или региональное» с обеими формами use context `jurisdiction`.

Страница [UZ Core Procedure](StructureDefinition-uz-core-procedure.html) теперь называет обе системы кодов, допустимые в `code`, и указывает передавать SNOMED CT и ICHI как два coding, если процедуру и регистрируют, и включают в отчётность.

### Версия 0.9.2

#### Изменено

Пакет теперь собирается как публикационная сборка. Начиная с 0.2.0 его `package.json` содержал `notForPublication` и URL `file://`, поэтому [packages2.fhir.org](https://packages2.fhir.org/packages/uz.dhp.core) отклонял все версии начиная с 0.6.0, а гайды, зависящие от UZ Core, ссылались на его артефакты через пути `file://`. Теперь пакет объявляет `https://dhp.uz/fhir/core`. Содержимое не изменилось по сравнению с 0.9.1.

### Версия 0.9.1

#### Изменено

[ICD-O-3.2](CodeSystem-icd-o-3.html) объявляла версию `3.2`; теперь она объявляет `3.2.0` - идентификатор выпуска, который ожидают валидаторы. Коды, закрепляющие версию, нужно перевести с `http://terminology.hl7.org/CodeSystem/icd-o-3|3.2` на `|3.2.0`.

### Версия 0.9.0

#### Добавлено

Добавлен профиль [UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) для назначения лекарственных средств, с [расширением доверенного лица](StructureDefinition-trustee.html), указывающим родственника (RelatedPerson) или патронажную медсестру (PractitionerRole), уполномоченных получить лекарственное средство от имени пациента. Вместе с ним добавлена терминология [статуса](ValueSet-medicationrequest-status-vs.html), [причины статуса](ValueSet-medicationrequest-status-reason-vs.html), [намерения](ValueSet-medicationrequest-intent-vs.html) и [категории](ValueSet-medicationrequest-admin-location-vs.html) - категория дополнена национальным кодом [реимбурсационного заказа](CodeSystem-medication-request-order-type-cs.html), - а для режима приёма терминология [дней недели](ValueSet-days-of-week-vs.html), [времени события](ValueSet-event-timing-vs.html) и [сокращений режима приёма](ValueSet-timing-abbreviation-vs.html), вся с узбекскими и русскими обозначениями.

Добавлена в полном объёме [ICD-O-3.2](CodeSystem-icd-o-3.html) - 330 кодов топографии и 1143 кода морфологии с узбекскими и русскими обозначениями - под её каноническим URL HL7 Terminology `http://terminology.hl7.org/CodeSystem/icd-o-3`, с наборами значений [топографии](ValueSet-icd-o-3-topography-vs.html) и [морфологии](ValueSet-icd-o-3-morphology-vs.html).

Добавлены [CodeSystem единиц измерения](CodeSystem-unit-of-measurement-cs.html) со 181 локальным кодом единиц с узбекскими, русскими и английскими наименованиями, его [ValueSet](ValueSet-unit-of-measurement-vs.html) и [ConceptMap](ConceptMap-unit-of-measurement-cm.html), сопоставляющий 65 из них с UCUM.

`entity.detail` в [UZ Core AuditEvent](StructureDefinition-uz-core-auditevent.html) теперь Must Support, а `detail.type` привязан (example) к 13 новым кодам [типов деталей события аудита](ValueSet-audit-event-detail-type-vs.html) для аутентификации, клиента, поиска, версий ресурса и синхронизации.

[CodeSystem типов обращения](CodeSystem-encounter-type-cs.html) вырос с 7 до 8 кодов: добавлен `mserv-0001-00008` для скринингового обращения, доступный через слайс `nationalType` элемента `type` в [UZ Core Encounter](StructureDefinition-uz-core-encounter.html).

#### Изменено

[Система кодов ICCC-3](CodeSystem-iccc-3-cs.html) перенесена с `https://terminology.dhp.uz/fhir/core/CodeSystem/iccc-3-cs` на канонический URL HL7 Terminology `http://terminology.hl7.org/CodeSystem/iccc-3`, поскольку классификация принадлежит IARC, а не DHP. [Набор значений](ValueSet-iccc-3-vs.html) сохраняет свой URL.

Слайсы идентификаторов `passportLocal` и `passportInternational` в [UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) теперь имеют кардинальность 0..*, а не 0..1, как в [UZ Core Patient](StructureDefinition-uz-core-patient.html).

`authorizingPrescription` в [UZ Core MedicationDispense](StructureDefinition-uz-core-medication-dispense.html) теперь ссылается на [UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html), а не на любой MedicationRequest.

[ValueSet типов родственной связи](ValueSet-relationship-type-vs.html) в [UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) теперь включает `FTH` (отец) и `GUARD` (опекун), а их узбекские и русские обозначения добавлены в [RoleCodeCS](CodeSystem-role-code-cs.html).

[ValueSet путей введения](ValueSet-route-code-vs.html) теперь включает 8 локальных [кодов путей введения](CodeSystem-route-codes-cs.html) для путей, которых нет в SNOMED CT, например имплантацию, ионофорез и кожную скарификацию. ValueSet привязан (extensible) к `dosageInstruction.route` в UZ Core MedicationRequest и (example) к `route` в [UZ Core Immunization](StructureDefinition-uz-core-immunization.html).

[Supplement должностей DMED в SNOMED CT](CodeSystem-dmed-position-sct-cs.html) теперь несёт узбекские обозначения наряду с русскими вместо английских, которые были в 0.8.0.

[CapabilityStatement DHP](CapabilityStatement-DHPCapabilityStatement.html) теперь объявляет операции платформы - [Person/$populate](OperationDefinition-person-populate.html), [Patient/$populate](OperationDefinition-patient-populate.html), [Organization/$practitioners](OperationDefinition-organization-practitioners.html), [Practitioner/$organizations](OperationDefinition-practitioner-organizations.html) и [Practitioner/$specializations](OperationDefinition-practitioner-specializations.html), - каждую со ссылкой на её OperationDefinition. В нём также перечислены Bundle и Flag, и у него появились канонический URL, имя, заголовок и версия.

`prescription` в [UZ Core Claim](StructureDefinition-uz-core-claim.html) теперь ссылается на [UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html), а не на любой MedicationRequest, как было объявлено в 0.8.0.

#### Несовместимые изменения

Профиль UZ Core VaccinationActivityDefinition переименован в [UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html), поскольку он больше не ограничен вакцинацией. Это несовместимое изменение: канонический URL меняется с `https://dhp.uz/fhir/core/StructureDefinition/uz-core-vaccination-activity-definition` на `https://dhp.uz/fhir/core/StructureDefinition/uz-core-activitydefinition`, и экземпляры должны обновить `meta.profile`.

`code` больше не зафиксирован как `33879002` (активная иммунизация), а привязан (extensible) к [кодам процедур](ValueSet-procedure-code-vs.html). Привязка `product[x]` к [кодам вакцин](ValueSet-vaccine-code-vs.html) теперь extensible, с дополнительной привязкой required, когда `code` равен `33879002`, поэтому вакцинация по-прежнему указывает вакцину из этого ValueSet.

Опросник скрининга риска сердечно-сосудистых заболеваний удалён вместе с системами кодов CvdRiskCategoryCS и CvdTobaccoUseCS. Опросник и категории риска теперь находятся в интеграционном IG как `https://dhp.uz/fhir/integrations/Questionnaire/CVDRiskScreeningQuestionnaire` и `https://terminology.dhp.uz/fhir/integrations/CodeSystem/cvd-risk-category-cs`, где употребление табака кодируется SNOMED CT, поэтому ссылки на прежние канонические URL core нужно заменить.

Supplement классов ролей DMED `https://terminology.dhp.uz/fhir/core/CodeSystem/dmed-role-class-cs`, добавленный в 0.8.0, удалён, поэтому у `PAT` в [ValueSet должностей и профессий](ValueSet-position-and-profession-vs.html) больше нет узбекского и русского обозначений.

#### Документация

На странице [Компоненты](components.html) теперь описаны компоненты "Управление кровью", "Сестринское дело" и "Поставки". Раздел [Направления](components.html#referrals) теперь описывает семь признаков, по которым классифицируется направление, и то, как ServiceRequest направления связан с Task, которые ведут его согласование в рамках государственного медицинского страхования.

Компоненты, у которых есть страница процесса, теперь ссылаются на неё, а каждая страница процесса ссылается обратно. Раздел "Рецепты" указывает на процесс [Электронный рецепт и отпуск лекарственного средства](workflow-prescription.html), пока не готов его технический проект.

Страница "Компоненты" теперь завершается интерактивной диаграммой [межкомпонентной архитектуры ресурсов](components.html#межкомпонентная-архитектура-ресурсов), которая показывает, с какими FHIR-ресурсами работает каждый из одиннадцати компонентов и какие из них передаются в другой компонент. Она отмечает, какие ресурсы определены в этом руководстве, а знаком ★ - за какие отвечает сам компонент. При наведении курсора или переходе табуляцией к ресурсу показывается сервис платформы, в котором он хранится, а нажатие на карточку компонента раскрывает список его ресурсов.

Страница [Жизненный цикл электронного направления](workflow-referral.html) больше не называет профили ServiceRequest и Task неопубликованными. Оба опубликованы как [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) и [UZ Core Task Referral Approval](StructureDefinition-uz-core-referral-approval-task.html) и по-прежнему помечены как экспериментальные.

Ссылки и рабочий пример процесса [От назначения лабораторного исследования до получения результата](workflow-lab.html) теперь указывают на [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) вместо переименованного в 0.8.0 `uz-core-servicerequest-laboratory`.

[UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) теперь показывает, как связать родителя с ребёнком, чтобы система могла разрешить родителю действовать от его имени, с новым примером [example-mother-of-a-child](RelatedPerson-example-mother-of-a-child.html). Страница профиля объясняет поиск детей по PINFL, определение возраста ребёнка по `Patient.birthDate` и почему сама по себе связь не предоставляет доступ.

### Версия 0.8.0

#### Добавлено

Добавлен профиль [UZ Core Composition](StructureDefinition-uz-core-composition.html) как основа для медицинских документов и цифровых форм, с терминологией [типа документа](ValueSet-composition-type-vs.html) (470 национальных кодов документов, журналов и бланков), [категории](ValueSet-composition-category-vs.html), [статуса](ValueSet-composition-status-vs.html), [режима заверения](ValueSet-composition-att-mode-vs.html), а для каждого раздела - [статуса повествования](ValueSet-composition-narrative-status-vs.html), [порядка сортировки](ValueSet-composition-list-order-vs.html) и [причины, по которой раздел пуст](ValueSet-composition-list-empty-reason-vs.html).

Операции, которые предоставляет платформа, теперь опубликованы как OperationDefinition, чтобы разработчики видели их параметры, поведение при ошибках и идемпотентность, не обращаясь к документации платформы. [Person/$populate](OperationDefinition-person-populate.html) и [Patient/$populate](OperationDefinition-patient-populate.html) создают Person или Patient по документу, удостоверяющему личность - PINFL (`NI`), паспорту или ID-карте (`PPN`), свидетельству о рождении (`BCT`) - заполняя его данными из государственных реестров, и возвращают уже существующий ресурс вместо дубликата, если для этого PINFL он уже есть. [Organization/$practitioners](OperationDefinition-organization-practitioners.html), [Practitioner/$organizations](OperationDefinition-practitioner-organizations.html) и [Practitioner/$specializations](OperationDefinition-practitioner-specializations.html) раскрывают связи между медицинскими работниками и организациями, в которых они работают.

Добавлено [расширение истории статусов](StructureDefinition-plan-definition-status-history.html) для [UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html), фиксирующее каждый статус, в котором находилось определение, с периодом его действия, причиной изменения и тем, кто его выполнил.

`characteristic` в [UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html) теперь слайсится со слайсом `paymentType`, привязанным (required) к [типу оплаты](ValueSet-payment-type-vs.html), чтобы услуга могла указать, на каких условиях финансирования она оказывается. Слайс `labCategory` в `category.coding` теперь привязан к [категориям услуг](ValueSet-service-categories-vs.html), а не к переименованному лабораторному ValueSet (см. ниже).

Добавлена [Международная классификация онкологических заболеваний у детей, 3-е издание](CodeSystem-iccc-3-cs.html) со 140 диагностическими группами, подгруппами и разделами, а также [ValueSet](ValueSet-iccc-3-vs.html), отбирающий их, для классификации детских онкологических заболеваний по морфологии в регистровой отчётности. Он предназначен для использования в интеграционном IG.

[CodeSystem типов диагноза](CodeSystem-diagnosis-type-cs.html) вырос с 12 до 22 кодов: `cancer-0003-0001` - `cancer-0003-0010` называют документ, на основании которого онкологический диагноз поставлен на учёт - историю болезни (амбулаторную карту) или выписку из неё, историю болезни либо извещение онкологического, гематологического или другого медицинского учреждения, свидетельство о смерти, ЗАГС. Они попадают в [ValueSet типов диагноза](ValueSet-diagnosis-type-vs.html), привязанный (required) к [расширению типа диагноза](StructureDefinition-diagnosis-type.html) в [UZ Core Condition](StructureDefinition-uz-core-condition.html).

[CodeSystem исходов выписки](CodeSystem-encounter-discharge-disposition-home-cs.html) вырос с 6 до 9 кодов: `cancer-0001-0001` - `cancer-0001-0003` фиксируют, чем закончилось онкологическое диспансерное наблюдение - пациент жив, диагноз не подтвердился или пациент снят с учёта по истечении сроков наблюдения. Они попадают в [ValueSet исходов выписки](ValueSet-encounter-discharge-disposition-vs.html), привязанный (required) к `admission.dischargeDisposition` в [UZ Core Encounter](StructureDefinition-uz-core-encounter.html).

Добавлен [CodeSystem дня наблюдения](CodeSystem-observation-day-cs.html) с локальными кодами дня жизни, в который зафиксировано наблюдение новорождённого, для различения вложенных разделов Composition в форме 097.

#### Изменено

Слайсы идентификаторов `passportLocal` и `passportInternational` в [UZ Core Patient](StructureDefinition-uz-core-patient.html) теперь имеют кардинальность 0..*, а не 0..1, поэтому у пациента может быть более одного каждого вида - например, действующая ID-карта вместе с заменённым бумажным паспортом, как описано на странице [идентификаторов](identifiers.html).

`prescription` в [UZ Core Claim](StructureDefinition-uz-core-claim.html) теперь Must Support - для рецепта на возмещение, по которому выставляется счёт. Он ссылается на MedicationRequest и будет сужен до UZ Core MedicationRequest после публикации этого профиля.

Заголовок и описание [UZ Core ClaimResponse](StructureDefinition-uz-core-claim-response.html) больше не разделяют имя ресурса - "UZ Core Claim Response" теперь "UZ Core ClaimResponse". Канонический URL не изменился.

[ValueSet должностей и профессий](ValueSet-position-and-profession-vs.html), привязанный (required) к `code` в [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html), теперь также допускает систему кодов v3 RoleClass целиком, четыре кода v3 RoleCode (`TPA`, `PAYOR`, `ORG` и `VALIDATOR`) и десять поимённо перечисленных понятий SNOMED CT, чтобы каждая цель DMEDPositionToDHPPositionCM была допустима по привязке. Узбекские и русские обозначения для них несут новые supplement [должностей DMED в SNOMED CT](CodeSystem-dmed-position-sct-cs.html) и классов ролей DMED. В результате [DMEDRoleCS](CodeSystem-dmed-role-cs.html) вырос с 5 до 43 кодов, а [RoleCodeCS](CodeSystem-role-code-cs.html) - с 2 до 6.

Наименование кода `paytype-0001-0004` в [CodeSystem типов оплаты](CodeSystem-payment-type-cs.html) изменено с "Davlat tomonidan moliyalashtiriladigan" ("Финансируется государством") на "Davlat tarifi" ("Государственный тариф"). Сам код не изменился, поэтому системам, которые его хранят, следует проверить, что их собственная подпись всё ещё соответствует. Добавлен пятый код `paytype-0001-0005` ("Boshqalar", "Другие") для схем оплаты, которые не описываются остальными четырьмя.

Обозначения `routine` и `order` в supplement [приоритета запроса](CodeSystem-request-priority-cs.html) и [намерения запроса](CodeSystem-request-intent-cs.html) сокращены до одного термина - "Обычный" вместо "Обычный (плановый)", "Назначение" вместо "Назначение / Приказ", - а `urgent`, `asap` и `stat` получили узбекские и русские обозначения.

#### Несовместимые изменения

Профиль UZ Core ServiceRequest Laboratory переименован в [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) и обобщён с лабораторных заказов на любую запрашиваемую услугу - процедуры, диагностические исследования, консультации, скрининг и госпитализацию. Это несовместимое изменение: канонический URL меняется с `https://dhp.uz/fhir/core/StructureDefinition/uz-core-servicerequest-laboratory` на `https://dhp.uz/fhir/core/StructureDefinition/uz-core-servicerequest`, и экземпляры должны обновить `meta.profile`. `priority` теперь Must Support и привязан (required) к [приоритету запроса](ValueSet-request-priority-vs.html). Вместе с этим изменились привязки `category` и `code` - см. ниже.

LabServiceCategoriesVS переименован в [ServiceRequestCategoriesVS](ValueSet-service-request-categories-vs.html) и расширен на запросы услуг любого вида: добавлены категории SNOMED CT для лучевых, диагностических, хирургических, физиотерапевтических, лечебных и амбулаторных процедур, консультации, госпитализации, реабилитации, телемедицины, скрининга и донорства, а [supplement](CodeSystem-sr-sct-category-cs.html) несёт их узбекские и русские обозначения. Это несовместимое изменение: канонический URL меняется с `https://dhp.uz/fhir/core/ValueSet/lab-service-categories-vs` на `https://terminology.dhp.uz/fhir/core/ValueSet/service-request-categories-vs`.

ServiceRequestLabCodesVS заменён на [ServiceRequestCodesVS](ValueSet-service-request-code-vs.html), который добавляет новые [коды скрининга и патронажа](CodeSystem-screening-code-cs.html) - 20 кодов опросников и программ скрининга, среди них риск сердечно-сосудистых заболеваний, сахарный диабет, рак молочной железы и рак шейки матки, а также патронажные услуги на дому - к кодам заказов LOINC, национальным кодам лабораторных панелей и процедурам SNOMED CT, которые он содержал ранее. Это несовместимое изменение: канонический URL меняется с `https://terminology.dhp.uz/fhir/core/ValueSet/service-request-labresearch-code-vs` на `https://terminology.dhp.uz/fhir/core/ValueSet/service-request-code-vs`.

Профиль UZ Core Immunization PlanDefinition переименован в [UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html), поскольку теперь он охватывает не только календари иммунизации, но и календари донации цельной крови и скрининга. Это несовместимое изменение: канонический URL меняется с `https://dhp.uz/fhir/core/StructureDefinition/uz-core-immunization-plan-definition` на `https://dhp.uz/fhir/core/StructureDefinition/uz-core-plan-definition`, и экземпляры должны обновить `meta.profile`.

Профиль теперь несёт контекст использования `focus`, указывающий вид календаря - `33879002` (активная иммунизация), `25179006` (заготовка дозы цельной крови) или `360156006` (скрининг), - а ограничение требует ровно одного из них, поэтому календарь нужного вида находится запросом `GET [base]/PlanDefinition?context-type-value=focus$http://snomed.info/sct|33879002`. Связка [типа календаря иммунизации](ValueSet-immunization-schedule-type-vs.html) для контекста категории календаря теперь required, а не extensible, чтобы слайсинг поддавался валидации.

`code` в [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) теперь обязателен (1..1).

Слайс национального идентификатора в [UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) теперь фиксирует `system` как систему PINFL `https://dhp.uz/fhir/core/sid/pid/uz/ni` вместо `https://dhp.uz/fhir/core/sid/pro/uz/argos`. Это соответствует типу идентификатора `NI`, который слайс уже указывал, и системе, используемой для того же идентификатора в [UZ Core Patient](StructureDefinition-uz-core-patient.html) и [UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html).

Все 13 кодов [CodeSystem типа покрытия](CodeSystem-coverage-type-cs.html) перенумерованы с мнемонических кодов на шаблон `covtp-0001-000NN`, используемый другими национальными системами кодов: `dtsj-treated-case` теперь `covtp-0001-00001`, `moh-budget` - `covtp-0001-00008`, `self-pay` - `covtp-0001-00009` и так далее в порядке перечисления кодов. Наименования и значения не изменились. Это несовместимое изменение: коды типа покрытия, сохранённые в предыдущей версии, должны быть пересопоставлены.

ConceptMap DMEDPositionToSnomedCM удалён. Его сопоставления теперь являются группами внутри [DMEDPositionToDHPPositionCM](ConceptMap-dmed-position-to-dhp-position-cm.html), который в одном ConceptMap сопоставляет коды ролей и профессий DMED с национальными должностями, SNOMED CT, v3 RoleCode и v3 RoleClass. Разработчики, ссылающиеся на `https://terminology.dhp.uz/fhir/core/ConceptMap/dmed-position-to-snomed-cm`, должны использовать `https://terminology.dhp.uz/fhir/core/ConceptMap/dmed-position-to-dhp-position-cm`.

#### Документация

Страница «Формы» теперь называется [Опросники](forms.html), чтобы её не принимали за медицинские формы, используемые в Узбекистане. Адрес страницы не изменился.

Страница [как читать это руководство](how-to-read.html) теперь объясняет, что делать, когда ни один код привязанного ValueSet не подходит к данным, - для каждой силы привязки, с примерами JSON, где привязка extensible удовлетворяется сначала кодом из национального списка, а затем кодом SNOMED CT с сохранением исходной формулировки в `text`.

### Версия 0.7.0

#### Добавлено

Добавлены профили [UZ Core Claim](StructureDefinition-uz-core-claim.html) и [UZ Core ClaimResponse](StructureDefinition-uz-core-claim-response.html) для страховых счетов, предварительной авторизации и предварительного определения, а также для ответов с решением по оплате и возмещению. Их поддерживает терминология [типа счёта](ValueSet-claim-type-vs.html), [назначения счёта](ValueSet-claim-use-vs.html) и [статуса финансового управления](ValueSet-fm-status-vs.html), а также коды [категории ответа](ValueSet-claim-response-category-vs.html), [решения](ValueSet-claim-response-decision-vs.html) и [результата](ValueSet-claim-response-outcome-vs.html). [Расширение причины отмены](StructureDefinition-claim-response-cancellation-reason.html) фиксирует, почему ответ был отменён - например, когда срок действия предварительной авторизации истёк до завершения обработки счёта.

Добавлен профиль [UZ Core Task Referral Approval](StructureDefinition-uz-core-referral-approval-task.html) для отслеживания шагов процесса согласования направления и госпитализации в системе государственного медицинского страхования (Приложение 1 к постановлению Кабинета Министров № 694 от 04.11.2025), с терминологией [кодов задач](ValueSet-task-codes-vs.html), [статуса](ValueSet-task-status-vs.html), [намерения](ValueSet-task-intent-vs.html) и [бизнес-статуса](ValueSet-task-business-status-vs.html). Ограничение уровня предупреждения выявляет незавершённые задачи, у которых истёк запрошенный срок, но не проставлен статус просрочки - для контроля SLA.

Добавлен профиль [UZ Core Group](StructureDefinition-uz-core-group.html) для определённых наборов сущностей - целевых групп скрининга, вакцинации и донорства и их когорт по результатам - с терминологией [типа группы](ValueSet-group-type-vs.html), [вида группы](ValueSet-group-kind-vs.html), [основания членства](ValueSet-group-membership-basis-vs.html) и [вида характеристики](ValueSet-group-characteristic-kind-vs.html).

Добавлен опросник скрининга риска сердечно-сосудистых заболеваний - форма раннего выявления риска ССЗ, которая рассчитывает балл и категорию риска по ответам с помощью выражений SDC FHIRPath. Руководство теперь зависит от `hl7.fhir.uv.sdc`, чтобы эти выражения разрешались.

Добавлены supplement к SNOMED CT с узбекскими и русскими обозначениями для [степени тяжести состояния](CodeSystem-condition-severity-cs.html), [результата процедуры](CodeSystem-procedure-outcome-cs.html), [типа реакции](CodeSystem-reaction-type-cs.html), [описания цели](CodeSystem-goal-description-cs.html), [события начала цели](CodeSystem-goal-start-event-cs.html) и [кодов социально-экономических наблюдений](CodeSystem-socioeconomic-observation-codes-cs.html).

Добавлен [supplement единиц UCUM](CodeSystem-ucum-units-supp-cs.html) с узбекскими и русскими переводами наименований единиц, представленный как [ValueSet единиц UCUM](ValueSet-ucum-units-supp-vs.html). `permittedUnit` в [UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html) теперь привязан к нему (extensible), а не к общему ValueSet единиц UCUM, а `permittedDataType` теперь привязан (required) к новому ValueSet [типов значений лабораторных наблюдений](ValueSet-permitted-data-type-vs.html).

Добавлены [CodeSystem единиц измерения исходных лабораторных систем](CodeSystem-lab-units-cs.html) со строками единиц, используемыми исходными системами, его [ValueSet](ValueSet-lab-units-vs.html) и [ConceptMap для перевода их в UCUM](ConceptMap-lab-units-to-ucum-cm.html), чтобы результаты, поступающие с локальными обозначениями единиц, можно было нормализовать.

Добавлены терминологические мосты DMED для [путей введения](ConceptMap-dmed-administration-route-to-dhp-sct-cm.html), сопоставленных с национальными кодами и кодами SNOMED CT, а также расширены сопоставления [единиц измерения](ConceptMap-dmed-measure-unit-to-dhp-cm.html) и [кодов вакцин](ConceptMap-dmed-vaccine-to-cvx-cm.html); в [CodeSystem единиц измерения DMED](CodeSystem-dmed-measure-unit-cs.html) добавлены новые единицы.

#### Изменено

ValueSet на основе SNOMED CT теперь отбирают иерархию там, где она выражает замысел, вместо перечисления отдельных кодов: [часть тела](ValueSet-body-site-vs.html) - любая анатомическая структура, [код процедуры](ValueSet-procedure-code-vs.html) - любая процедура, [целевое заболевание](ValueSet-target-disease-vs.html) - любое заболевание, [код пути введения](ValueSet-route-code-vs.html) - любой путь введения, [степень тяжести состояния](ValueSet-condition-severity-vs.html) - любая степень тяжести, [исход нежелательного явления](ValueSet-adverse-event-outcome-vs.html) - любая нежелательная реакция, а [описание цели](ValueSet-goal-description-vs.html), [тип реакции](ValueSet-reaction-type-vs.html) и [причина рекомендации](ValueSet-recommendation-reason-vs.html) - любой клинический признак. Это расширяет набор допустимых значений по сравнению с 0.6.0. [Результат процедуры](ValueSet-procedure-outcome-vs.html), [коды социально-экономических наблюдений](ValueSet-socioeconomic-observation-codes-vs.html), [событие начала цели](ValueSet-goal-start-event-vs.html) и [роль участника действия](ValueSet-action-participant-role-vs.html) сохраняют явные списки кодов, так как их понятия не имеют общего предка, достаточно узкого для отбора.

[CodeSystem лабораторных панелей](CodeSystem-lab-pan-cs.html) теперь объявляет свойства `kind` и `parent`, поэтому клиент, разворачивающий ValueSet кодов наблюдений, может отличить панели от аналитов, входящих в них. Также исправлены языковые обозначения кодов панелей.

`component.code` в [UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html) получил дополнительную привязку для сценария пользовательского интерфейса: когда пользователь создаёт собственное лабораторное определение в портале пациента, код аналита должен выбираться из LOINC. Коды национальных лабораторных панелей остаются зарезервированными за предопределённым лабораторным справочником.

`method` в [UZ Core Observation](StructureDefinition-uz-core-observation.html) теперь явно указывает силу привязки как extensible.

`participant.actor` в [UZ Core Condition](StructureDefinition-uz-core-condition.html) теперь может ссылаться на [UZ Core Organization](StructureDefinition-uz-core-organization.html).

В [UZ Core Location](StructureDefinition-uz-core-location.html) удалён слайс налогового идентификатора, а `name` снова необязателен (0..1) - требование, введённое в 0.6.0, отменено.

#### Несовместимые изменения

ConceptMap типов организаций переименованы с префикса MIS2 на SSV в соответствии с SSV ValueSet, из которых выполняется сопоставление: [SSVLevelTypeToSubordinationGroupCM](ConceptMap-ssv-level-type-to-subordination-group-cm.html), [SSVMedicalTypeToOrganizationalStructureCM](ConceptMap-ssv-medical-type-to-organizational-structure-cm.html) и [SSVServiceTypeToOrganizationalServiceGroupCM](ConceptMap-ssv-service-type-to-organizational-service-group-cm.html). Дублирующие ConceptMap `mis2-*` удалены; разработчикам следует использовать канонические URL `ssv-*`. Сопоставления номенклатурных групп вынесены из SSVMedicalTypeToOrganizationalStructureCM в новый [SSVMedicalTypeToNomenclatureGroupCM](ConceptMap-ssv-medical-type-to-nomenclature-group-cm.html), чтобы каждый ConceptMap объявлял одну область источника и цели.

[UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) теперь требует второй `useContext` с указанием вида календаря, привязанный (extensible) к новому ValueSet [типа календаря иммунизации](ValueSet-immunization-schedule-type-vs.html). Слайсинг по типу для `action.definition[x]` удалён, поскольку из-за него валидатор отклонял `definitionCanonical`, и примеры теперь используют `definitionCanonical`.

Профиль UZ Core ActivityDefinition переименован в UZ Core VaccinationActivityDefinition, его канонический URL изменён с `.../uz-core-activity-definition` на `.../uz-core-vaccination-activity-definition`. Разработчики, ссылающиеся на прежний канонический URL, должны его обновить.

#### Документация

Добавлена страница [Формы](forms.html), на которой любой опросник, публикуемый этим руководством, можно заполнить как рабочую форму на узбекском, русском или английском языке, чтобы проверить формулировки, варианты ответов, логику переходов и рассчитываемые результаты до реализации. Страница может заполнить форму примерами ответов и содержит ссылку на итоговый JSON ресурса QuestionnaireResponse.

Руководство по моделированию теперь требует, чтобы версии терминологий были в формате SemVer (`MAJOR.MINOR.PATCH`), так как платформа терминологий DHP не распознаёт другие форматы, и описывает, как кодировать идентификаторы релизов, не соответствующие SemVer, например `2026-01` у SNOMED CT.

### Версия 0.6.0

#### Добавлено

Добавлен профиль [UZ Core DiagnosticReport](StructureDefinition-uz-core-diagnostic-report.html) для лабораторных и диагностических отчётов с сопутствующей терминологией для [категории услуг](ValueSet-diagnostic-report-service-category-vs.html), [статуса](ValueSet-diagnostic-report-status-vs.html) и [типов отчётов](ValueSet-lab-report-types-vs.html).

Добавлен профиль [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) для заказа услуг, таких как процедуры, диагностические исследования или комплексы исследований, включая терминологию для [типа оплаты](ValueSet-payment-type-vs.html) и [статуса запроса](ValueSet-service-request-status-vs.html).

Добавлен профиль [UZ Core Specimen](StructureDefinition-uz-core-specimen.html) для клинических образцов с терминологией для [метода сбора](ValueSet-specimen-collection-method-vs.html), [типа образца](ValueSet-specimen-types-vs.html), [роли](ValueSet-specimen-role-vs.html) и [статуса](ValueSet-specimen-status-vs.html). На него ссылаются профили ServiceRequest и DiagnosticReport.

Добавлен профиль [UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html), чтобы системы могли публиковать определения лабораторных тестов - допустимые единицы измерения, методы измерения и референсные диапазоны с учётом пола - для Портала пациента и интегрирующихся систем.

Добавлен профиль [UZ Core Immunization](StructureDefinition-uz-core-immunization.html) для регистрации вакцинаций с терминологией для [целевого заболевания](ValueSet-target-disease-vs.html), [места введения](ValueSet-immunization-site-vs.html), [пути введения](ValueSet-route-code-vs.html) и [источника финансирования](ValueSet-funding-source-vs.html), а также ConceptMap для перевода [национальных кодов вакцин DMED в CVX](ConceptMap-dmed-vaccine-to-cvx-cm.html).

Добавлен профиль [UZ Core ImmunizationRecommendation](StructureDefinition-uz-core-immunization-recommendation.html) для прогнозов вакцинации с терминологией для [статуса прогноза](ValueSet-recommendation-forecast-status-vs.html), [критерия даты](ValueSet-recommendation-date-criterion-vs.html) и [причины](ValueSet-recommendation-reason-vs.html).

Добавлен профиль [UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) для национальных календарей иммунизации.

Добавлен профиль [UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html) для определения переиспользуемых клинических активностей (процедур, тестов, протоколов медикаментозной терапии) независимо от конкретного пациента.

Добавлен профиль [UZ Core AdverseEvent](StructureDefinition-uz-core-adverse-event.html) для регистрации нежелательных явлений с терминологией для [фактичности](ValueSet-adverse-event-actuality-vs.html), [серьёзности](ValueSet-adverse-event-seriousness-vs.html), [исхода](ValueSet-adverse-event-outcome-vs.html) и [статуса](ValueSet-adverse-event-status-vs.html).

Добавлен профиль [UZ Core Medication](StructureDefinition-uz-core-medication.html) с характерными для Узбекистана идентификаторами медикаментов (ID маркировки, регистрационное удостоверение, GTIN, ID агрегации коробки, код национальной классификации продуктов и услуг) и терминологией на основе АТХ для [классификации](ValueSet-medication-classification-vs.html) и [лекарственной формы](ValueSet-medication-doseform-vs.html).

Добавлен профиль [UZ Core Procedure](StructureDefinition-uz-core-procedure.html) с терминологией для [статуса процедуры](ValueSet-procedure-event-status-vs.html), [кодов процедур](ValueSet-procedure-code-vs.html) на основе SNOMED CT и [исхода](ValueSet-procedure-outcome-vs.html), а также примером ConceptMap SNOMED CT в ICHI для отчётности по возмещению расходов.

Добавлены [коды лабораторных методов](CodeSystem-lab-methods-cs.html) с ConceptMap, сопоставляющими лабораторные [коды панелей и аналитов](ConceptMap-lab-pan-codes-to-loinc.html) с LOINC и [коды методов](ConceptMap-lab-methods-to-loinc.html) с SNOMED CT. Коды методов представлены [набором значений лабораторных методов](ValueSet-lab-method-vs.html), привязанным к элементу `method` профиля [UZ Core Observation](StructureDefinition-uz-core-observation.html).

Добавлено [расширение времени обработки](StructureDefinition-turnaround-time.html) в [UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html) для указания ожидаемого времени получения результатов по лабораторным услугам. Привязки категории и типа в этом профиле также смягчены с required на extensible, чтобы реализаторы могли добавлять локальные коды.

Добавлены терминологические мосты DMED для приёма данных из национальной системы DMED: [коды стран](ConceptMap-dmed-country-to-dhp-country-cm.html) сопоставлены с ISO 3166, [единицы измерения](ConceptMap-dmed-measure-unit-to-dhp-cm.html) - с UCUM, а профессии DMED сопоставлены как с SNOMED CT, так и с [должностями DHP](ConceptMap-dmed-position-to-dhp-position-cm.html).

Добавлены слайсы идентификаторов Государственного фонда медицинского страхования (SHIF) и Министерства здравоохранения (Минздрав) в [UZ Core Organization](StructureDefinition-uz-core-organization.html). Коды поставщиков, назначаемые SHIF, типизированы как `PRN` (номер поставщика). Новая страница [идентификация плательщиков](payor-identification.html) объясняет, как идентифицируются плательщики и их законтрактованные поставщики.

#### Изменено

Целевые ссылки в нескольких профилях теперь указывают на профили UZ Core там, где они существуют - например, [UZ Core Observation](StructureDefinition-uz-core-observation.html) `specimen` на UZ Core Specimen и `partOf` на UZ Core Procedure/Immunization, [UZ Core Immunization](StructureDefinition-uz-core-immunization.html) `administeredProduct` на UZ Core Medication и [UZ Core AdverseEvent](StructureDefinition-uz-core-adverse-event.html) `suspectEntity` на UZ Core Medication. Ресурсы, на которые ссылаются, теперь должны соответствовать соответствующему профилю UZ Core.

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) `reason` и [UZ Core Observation](StructureDefinition-uz-core-observation.html) `basedOn` теперь могут ссылаться на ImmunizationRecommendation.

Исправлены английские отображаемые названия в [OrganizationalSpecializationCS](CodeSystem-organizational-specialization-cs.html) (единообразный регистр; "Children" изменено на "Pediatric"). Коды не изменились.

`gender` в [UZ Core Patient](StructureDefinition-uz-core-patient.html) теперь привязан (required) к новому [набору значений административного пола](ValueSet-administrative-gender-vs.html) с русскими и узбекскими переводами.

`managingOrganization` в [UZ Core Patient](StructureDefinition-uz-core-patient.html) теперь Must Support и должен ссылаться на [UZ Core Organization](StructureDefinition-uz-core-organization.html).

В [UZ Core Patient](StructureDefinition-uz-core-patient.html) и [UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) локальный идентификатор паспорта больше не фиксирует `use` как `official`: используйте `official` для текущей ID-карты и `old` для устаревшего бумажного паспорта с той же системой. См. страницу [идентификаторы](identifiers.html).

#### Несовместимые изменения

В [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) `code` теперь привязан (required) к [набору значений должностей и профессий](ValueSet-position-and-profession-vs.html) (ранее - набор значений ролей медработников); `specialty` по-прежнему привязан (required) к [набору значений специализаций профессий](ValueSet-profession-specialization-vs.html). Реализаторы должны заполнять роли медработников кодами из этих наборов значений.

`type` в [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) и [UZ Core EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html), а также `signature.type` в [UZ Core Provenance](StructureDefinition-uz-core-provenance.html) теперь разбиты на слайсы, так что национальный код требуется, а дополнительные кодировки остаются разрешёнными.

Канонические URL наборов значений домена идентификаторов и EpisodeOfCare (а также наборов значений иностранных паспортов и водительских удостоверений) перемещены с `https://dhp.uz/fhir/core/ValueSet/...` на `https://terminology.dhp.uz/fhir/core/ValueSet/...`. Реализаторам, ссылающимся на эти канонические URL напрямую, необходимо их обновить.

[CodeSystem гражданства](CodeSystem-nationality-cs.html), на основе которого построен [набор значений гражданства](ValueSet-nationality-vs.html) в [UZ Core Patient](StructureDefinition-uz-core-patient.html), пересоздан на основе обновлённого списка гражданств dmp.uz: он вырос с 306 до 512 записей, отображаемые названия стандартизированы (верхний регистр), добавлены русские и английские переводы, а коды переназначены - один и тот же код теперь может обозначать другую национальность (например, `#1` изменился с "Ruslar" на "ADIGEY"). Это несовместимое изменение: коды гражданства, сохранённые в предыдущей версии, необходимо сопоставить заново.

Расширение для многоязычного перевода (базовое значение на узбекском плюс переводы на русский и каракалпакский) добавлено к `name` в [UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html) и к `title` в [UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html), [UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html), [UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) и [UZ Core Questionnaire](StructureDefinition-uz-core-questionnaire.html). Элемент `name` теперь обязателен в [UZ Core Organization](StructureDefinition-uz-core-organization.html) и [UZ Core Location](StructureDefinition-uz-core-location.html).

#### Документация

Добавлены страницы руководства по внедрению - [как читать это руководство](how-to-read.html), [общее руководство](general-guidance.html) и [Must Support](must-support.html) - а также сквозные [разборы рабочих процессов](workflows.html) для [лабораторного](workflow-lab.html), [иммунизационного](workflow-immunization.html), [направительного](workflow-referral.html) процессов, [пути пациента](workflow-patient-journey.html) и [процесса назначения лекарств](workflow-prescription.html). Каждый профиль теперь также имеет вводные разделы с описанием и примечаниями.

Добавлено [руководство по валидации ресурсов на соответствие UZ Core](api-access.html#validation) с использованием валидатора командной строки и validator.fhir.org.

Обновлено руководство по [доступу к API](api-access.html): на данный момент на песочнице валидируются только системы кодов ICD-10 и HL7, PKCE обязателен для фронтенд-клиентов, а детали аутентификации теперь ссылаются на внешнюю документацию SSO.

Страница Services переименована в [Компоненты](components.html) и дополнена описаниями компонентов и переводами на русский и узбекский.

### Версия 0.5.0

#### Добавлено

Добавлен профиль [UZ Core AllergyIntolerance](StructureDefinition-uz-core-allergy-intolerance.html) с сопутствующими CodeSystem и ValueSet ([AllergenCodesVS](ValueSet-allergen-codes-vs.html), [ReactionSubstanceVS](ValueSet-allergy-reaction-substance-vs.html), [ReactionManifestationVS](ValueSet-allergy-reaction-manifestation-vs.html), [AllergyCategoryVS](ValueSet-allergy-category-vs.html), [AllergyTypeVS](ValueSet-allergy-type-vs.html), [AllergyClinicalStatusVS](ValueSet-allergy-clinical-status-vs.html), [AllergyVerificationStatusVS](ValueSet-allergy-verification-status-vs.html), [AllergyReactionSeverityVS](ValueSet-allergy-reaction-severity-vs.html)), а также ConceptMap для перевода локальных кодов аллергенов и проявлений реакций в SNOMED CT.

Добавлены [коды лабораторных исследований](CodeSystem-lab-pan-cs.html) для панелей и аналитов, используемых в Узбекистане.

В [UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html) `category.coding` и `type.coding` теперь содержат слайсы, поддерживающие новый слайс `labCategory`, привязанный к [LabServiceCategoriesVS](ValueSet-service-request-categories-vs.html) (коды из [LabCategoriesCS](CodeSystem-lab-categories-cs.html)). Лабораторные службы должны заполнять слайс `labCategory` дополнительно к существующему `dhpCategory`.

В [UZ Core Patient](StructureDefinition-uz-core-patient.html) набор значений [MahallaVS](ValueSet-mahalla-vs.html) (используется для `address.city`) расширен кодами из новой системы [Mahalla COATO](CodeSystem-mahalla-coato-cs.html), что добавляет более 2 600 идентификаторов махаллей на основе СОАТО в дополнение к существующим кодам MahallaCS.

В [UZ Core Socioeconomic Observation](StructureDefinition-uz-core-socioeconomic-observation.html) система кодов **BenefitCS** была расширена новыми кодами (например, `#regis0004.00020`, `#regis0004.00021`, `#regis0004.00022`, `#regis0004.00023`).

В [UZ Core Socioeconomic Observation](StructureDefinition-uz-core-socioeconomic-observation.html) в систему кодов **EducationCS** добавлены новые коды (например, `#regis0005.00011` "Нет образования", `#regis0005.00012` "Специальность").

В [UZ Core Socioeconomic Observation](StructureDefinition-uz-core-socioeconomic-observation.html) система кодов **SocialStatusCS** была расширена (например, `#regis0010.00010` "Ученик школы", `#regis0010.00011` "Имеется льготная категория").

В [DisabilityCS](CodeSystem-disability-cs.html) добавлен новый термин:  
- `#regis0011.00005` "Инвалидность не установлена"

Для [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) создана новая система кодов [AdmitSourceLocalCS](CodeSystem-admit-source-local-cs.html) со следующими кодами:
- `#mserv-0006-00001` "Без направления"
- `#mserv-0006-00002` "Диспансер"
- `#mserv-0006-00003` "Районная психиатрия"
- `#mserv-0006-00004` "Скорая медицинская помощь"
- `#mserv-0006-00005` "По решению суда"
- `#mserv-0006-00006` "На экспертизу"

Дополнительно создан новый набор значений [AdmissionOriginVS](ValueSet-admission-origin-vs.html), включающий коды из [AdmitSourceHomeCS](CodeSystem-admit-source-home-cs.html).

Для [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) [EncounterPriorityCS](CodeSystem-encounter-priority-cs.html) был дополнен недостающими кодами на основе HL7 `v3-ActPriority` (например, `#A`, `#CR`, `#EL`, `#R`, `#RR`, `#S`, `#T`, `#UD`, `#UR`), а также создана новая система кодов [EncounterPriorityLocalCS](CodeSystem-encounter-local-priority-cs.html) с локальными кодами приоритета (например, `#transferred`, `#mandatory-treatment`, `#involuntary-hospitalization`).

Для [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) создана новая система кодов [ReAdmissionLocalCS](CodeSystem-re-admission-local-cs.html) для случаев повторной госпитализации (например, `#first-time`, `#repeat-current-year`).

Для [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) [EncounterDischargeDispositionHomeCS](CodeSystem-encounter-discharge-disposition-home-cs.html) была расширена новыми кодами:
- `#mserv-0004-00004` "Выписан"
- `#mserv-0004-00002` "Умер"
- `#mserv-0004-00005` "Переведен в учреждение МВД"
- `#mserv-0004-00006` "Переведён(а) в дом милосердия"

Для [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) создана новая система кодов [EncounterLocalSubjectStatusCS](CodeSystem-encounter-local-subject-status-cs.html), отражающая состояние пациента:
- `#loc-cs-001` "Выздоровел"
- `#loc-cs-002` "С положительной динамикой"
- `#loc-cs-003` "Без изменений"
- `#loc-cs-004` "Ухудшился"

Хотя в UZ Core отсутствует отдельный профиль для Coverage, в связи с требованиями форм ССВ создана новая система кодов **CoverageTypeCS**.  
Она включает типы финансирования через ДТСЖ и социальные фонды (например, `#dtsj-treated-case`, `#dtsj-privileged-category`, `#saxovat-komak-fund`, `#womens-notebook-fund`, `#youth-notebook-fund`).

Добавлено [пространство имён идентификаторов документов](identifiers.html#document-identifiers) (doc) в систему идентификаторов.

Добавлен слайс `type.coding[organizationGrouping]` в [UZ Core Organization](StructureDefinition-uz-core-organization.html) с использованием [OrganizationGroupingCS](CodeSystem-organization-grouping-uz-cs.html) для детальной группировки учреждений (напр. `#104` "Специализированные больницы", `#210` "Семейная поликлиника"). Разработчикам следует заполнять этот новый слайс.

Добавлен код I_6 "Организации с участием иностранных инвесторов" в [OrganizationalSubordinationGroupCS](CodeSystem-organizational-subordination-group-cs.html). Разработчикам следует использовать этот код в `type.coding[subordinationGroup]` для соответствующих организаций.

[OrganizationalStructureCS](CodeSystem-organizational-structure-cs.html) расширен новыми кодами для амбулаторных учреждений (напр. `#200` поликлиники), образовательных учреждений (`#300`), центров переливания крови (`#400`), санэпидслужб (`#500`) и других. Исправлены некоторые существующие переводы (напр. `#116` исправлено с "Медицинский центр Центр" на "Медицинский центр"). Разработчикам следует проверить, существует ли теперь более точный код для их учреждений.

Добавлено [расширение зоны обслуживания](StructureDefinition-coverage-area.html) для [UZ Core Organization](StructureDefinition-uz-core-organization.html), указывающее административную территорию, которую обслуживает организация, привязанное к [StateVS](ValueSet-state-vs.html). Коды территорий SSV можно преобразовать в StateCS с помощью [SSVAdministrativeTerritoryToRegionsCM](ConceptMap-ssv-administrative-territory-to-regions-cm.html).

Добавлен [пример](Organization-xonobod-medical-association.html), демонстрирующий преобразование организации из MIS2 JSON в ресурс UZ Core Organization с использованием ConceptMap.

Добавлены ConceptMap для перевода кодов MIS2 в терминологию UZ Core: [SSVMedicalTypeToOrganizationalStructureCM](ConceptMap-ssv-medical-type-to-organizational-structure-cm.html) для `type.coding[organizationalStructure]`, [SSVLevelTypeToSubordinationGroupCM](ConceptMap-ssv-level-type-to-subordination-group-cm.html) для `type.coding[subordinationGroup]` и [SSVServiceTypeToOrganizationalServiceGroupCM](ConceptMap-ssv-service-type-to-organizational-service-group-cm.html) для `type.coding[organizationalServiceGroup]`. Разработчикам, выполняющим перевод из MIS2, следует использовать эти карты для заполнения соответствующих слайсов.

#### Изменено

В [UZ Core Observation](StructureDefinition-uz-core-observation.html) привязка [ObservationCodesVS](ValueSet-observation-codes-vs.html) изменена с required на **preferred** и теперь включает коды SNOMED CT в дополнение к LOINC и локальным кодам. Разработчики могут использовать коды SNOMED CT, где это уместно.

Кардинальность `type.coding[organizationalServiceGroup]` и `type.coding[specialization]` в [UZ Core Organization](StructureDefinition-uz-core-organization.html) расширена с 0..1 до 0..\*. Теперь можно указывать несколько кодов сервисных групп и специализаций для одной организации.

#### Несовместимые изменения

`UZCoreClinicalCondition` удалён и объединён с [UZ Core Condition](StructureDefinition-uz-core-condition.html). Разработчикам необходимо обновить ссылки с `uz-core-clinical-condition` на `uz-core-condition`. Для `Condition.code` теперь используется новый набор значений [ConditionCodeVS](ValueSet-condition-code-vs.html), объединяющий коды ICD-10 и SNOMED CT (привязка preferred).

В [Опроснике удовлетворённости пациента](Questionnaire-PatientSatisfactionQuestionnaire.html) коды `answerOption` вынесены из URL самого Questionnaire в отдельную систему кодов [PatientSatisfactionCS](CodeSystem-patient-satisfaction-cs.html). Разработчикам, заполняющим QuestionnaireResponse для этого опросника, необходимо обновить значение `system` в Coding с `https://dhp.uz/fhir/core/Questionnaire/PatientSatisfactionQuestionnaire` на `https://terminology.dhp.uz/fhir/core/CodeSystem/patient-satisfaction-cs`. Сами коды не изменились.

Слайс `type.coding[organizationType]` в [UZ Core Organization](StructureDefinition-uz-core-organization.html) теперь использует OrganizationTypeUZCS вместо международного CodeSystem HL7 `organization-type`. Например, `$organization-type-cs#prov` необходимо заменить на код из `organization-types-uz-cs` (напр. `#I` "Распределение по управлению"). Прямого соответствия нет - каждую организацию необходимо классифицировать в новой системе (коды I-V).

#### Документация

В [UZ Core Patient](StructureDefinition-uz-core-patient.html) [документация по идентификаторам](identifiers.html) уточнена: национальный идентификатор - это **ПИНФЛ** (Персональный идентификационный номер физического лица), а также разъяснена разница между использованием идентификаторов `medicalRecordTemp` и `unknownPatient`.

Добавлены [пример транзакционного бандла](Bundle-example-transaction-bundle.html) и [пример PractitionerRole с произвольным текстом квалификации](PractitionerRole-example-practitionerrole-freetext.html) в качестве справочных шаблонов для разработчиков.

### Версия 0.4.0

Добавлен профиль [UZ Core Goal](StructureDefinition-uz-core-goal.html) с соответствующими кодовыми справочниками и наборами значений.

Добавлены профили [UZ Core Questionnaire](StructureDefinition-uz-core-questionnaire.html) и [QuestionnaireResponse](StructureDefinition-uz-core-questionnaire-response.html) с многоязычной поддержкой для переведённых вариантов ответов.

Добавлен [тип идентификатора для номера пенсионного удостоверения](NamingSystem-patient-id-uzb-pension-number.html) с поддержкой NamingSystem в ресурсе [Patient](StructureDefinition-uz-core-patient.html).

Уточнены требования к силе привязки (binding strength) в [руководстве по моделированию](https://github.com/uzinfocom-org/digital-health-ig/blob/main/modelling-guidelines.md).

Применена обратная связь с DHP Connectathon 1.

Исправлены ссылки на профили для использования профилей UZ Core вместо базовых ресурсов FHIR где возможно.

Гражданство [пациента](StructureDefinition-uz-core-patient.html) теперь использует коды ISO 3166-1 alpha-2 вместо пользовательских кодов МВД.

Исправлена консистентность кода [OrganizationalSpecialization](CodeSystem-organizational-specialization-cs.html) (101 → 101.0).

Исправлен русский перевод для I_3 в [OrganizationalSubordinationGroup](CodeSystem-organizational-subordination-group-cs.html).

Уточнены описания для [NomenclatureGroup](CodeSystem-nomenclature-group-cs.html), [OrganizationalStructure](CodeSystem-organizational-structure-cs.html) и [OrganizationalServiceGroup](CodeSystem-organizational-service-group-cs.html) для объяснения их назначения и иерархии.

Добавлено [расширение для отслеживания даты прикрепления пациента к управляющей организации](StructureDefinition-managing-organization-attachment.html).

Добавлен [ConceptMap](ConceptMap-countries-mvd-to-iso3166-alpha2-cm.html) для преобразования кодов стран МВД в коды ISO 3166-1 alpha-2.

Добавлены явные срезы для номеров иностранных паспортов и водительских удостоверений пациентов с поддержкой кодов стран.

Обновлено описание [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html).

Улучшена [документация по идентификаторам](identifiers.html), включая уточнение ПИНФЛ и переход на двухбуквенные коды стран (alpha-2).

Добавлен [раздел по витальным показателям](vital-signs.html) с руководством и примерами.

Добавлена поддержка каракалпакского языка (kaa) в правиле MultilingualName, которое используется для многоязычных названий в профилях [Organization](StructureDefinition-uz-core-organization.html) и [Location](StructureDefinition-uz-core-location.html).

Обновлён владелец интеллектуальной собственности на Министерство здравоохранения.

Добавлен профиль UZ Core Clinical Condition для разграничения клинических состояний, основанных на МКБ-10, и состояний, не основанных на МКБ-10.

Статус инвалидности пациента перенесён из ресурса [Patient](StructureDefinition-uz-core-patient.html) (где он реализовывался через стандартное расширение FHIR) в ресурс [Condition](StructureDefinition-uz-core-condition.html).

Из идентификаторов NamingSystem удалены символы подчёркивания.

Добавлен [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html), описывающий поддерживаемые ресурсы, профили, операции и параметры поиска в рамках DHP.

В Руководство по внедрению (IG) добавлены разделы: IP statements, globals table и dependency table.

Канонические URL идентификаторов NamingSystem теперь начинаются с https://terminology.dhp.uz.

Исправлено название дополнительного кодового справочника (supplement) для [Observation Interpretation](CodeSystem-observation-interpretation-cs.html).

Добавлена стратегия многоязычной терминологии с узбекскими авторскими CodeSystem и дополнениями к THO для локализации пользовательского интерфейса.

Документировано использование ConceptMap и соответствующей стратегии.

Обновлены имена срезов (slice names) в соответствии с рекомендуемым стилем именования — lowerCamelCase.

Добавлена поддержка международных адресов в ресурсах [Patient](StructureDefinition-uz-core-patient.html), [Practitioner](StructureDefinition-uz-core-practitioner.html) и [RelatedPerson](StructureDefinition-uz-core-relatedperson.html).

Добавлены переводы на узбекский язык.

### Версия 0.3.0
Добавлены UZ Core профили для [Encounter](StructureDefinition-uz-core-encounter.html), [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html) и [Observation](StructureDefinition-uz-core-observation.html).

Канонические URL изменены на `https://dhp.uz/fhir/core` для ресурсов соответствия и `https://terminology.dhp.uz/fhir/core` для терминологических ресурсов, чтобы обеспечить будущие IG, которые будут следовать шаблону `https://dhp.uz/fhir/<ig>`.

Добавлены переводы на русский язык.

### Версия 0.2.0
Это первый, находящийся в стадии разработки, выпуск IG (Implementation Guide Руководство по внедрению), в котором обновлены канонические URL всех ресурсов до их окончательной версии.

#### Основные изменения
Добавлены UZ Core профили для AuditEvent, Consent, Condition, HealthcareService, Location, Organization, Patient, Practitioner, PractitionerRole, RelatedPerson, Provenance и Socioeconomic Observation.

Канонические URL профилей, терминологических ресурсов и IG изменены с временного домена `medcore.uz` на официальный домен `dhp.uz`.
