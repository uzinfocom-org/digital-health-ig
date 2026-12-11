> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

UZ Core Flag фиксирует предупреждение или уведомление о [пациенте UZ Core](StructureDefinition-uz-core-patient.html), о котором пользователи Платформы цифрового здравоохранения должны знать при работе с этим пациентом. Сейчас код отметки охватывает допуск к донации крови: допущен ли пациент к донации крови или имеет временный или постоянный медицинский отвод. Отметка может ссылаться на [посещение](StructureDefinition-uz-core-encounter.html), в ходе которого она создана, и на автора.

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](must-support.html)). Не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый UZ Core Flag должен содержать

Каждый Flag содержит `status`, `code`, указывающий, о чём отметка, и `subject` (пациента) - все три элемента обязательны в базовом FHIR R5.

#### Каждый UZ Core Flag должен поддерживать

- бизнес-`identifier` с его `system`, если исходная система его присваивает;
- `status` отметки (active / inactive / entered-in-error) - он описывает саму отметку, а не то, что она фиксирует, поэтому действующий медицинский отвод - это отметка со статусом `active`;
- `code` - о чём отметка (допуск к донации крови / временный или постоянный медицинский отвод);
- `subject` - пациент, к которому относится отметка;
- расширение `statusReason` - почему у отметки текущий статус, например обоснование снятия отвода.

`category` (административная, клиническая и т. д.), `period` действия отметки, [посещение](StructureDefinition-uz-core-encounter.html), в ходе которого она создана, и её `author` ([Practitioner](StructureDefinition-uz-core-practitioner.html), [PractitionerRole](StructureDefinition-uz-core-practitioner-role.html), [Organization](StructureDefinition-uz-core-organization.html), [Device](StructureDefinition-uz-core-device.html), [Patient](StructureDefinition-uz-core-patient.html) или [RelatedPerson](StructureDefinition-uz-core-relatedperson.html)) необязательны; передавайте их, если они известны.

### Сборка JSON, шаг за шагом

Примеры ниже ведут от минимального решения о донации крови к более ранней отметке пациента о допуске и к сменившему её медицинскому отводу, а затем к досрочному снятию отвода. Каждый пример указывает этот профиль в `meta.profile`.

#### Минимальный Flag для отправки

Минимальный Flag содержит статус, решение о допуске к донации крови и пациента. Код решения берётся из локальной системы кодов допуска доноров крови, поэтому его отображаемое название на узбекском языке, а `language` ресурса равен `uz`:

```json
{
  "resourceType": "Flag",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-flag"]
  },
  "language": "uz",
  "status": "active",
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/blood-donor-eligibility-cs",
      "code": "blood-donation-eligible",
      "display": "Qon donorligiga ruxsat berilgan"
    }]
  },
  "subject": { "reference": "Patient/example-nodira" }
}
```

#### Более раннее решение о допуске

Добавьте категорию отметки HL7, период и автора. Коды категорий HL7 сохраняют исходную систему. Эта отметка `inactive`: она перестала действовать, когда был записан отвод ниже, и `period.end` содержит это время. У действующей отметки `period.end` не заполняется, если это не временный отвод:

```json
{
  "resourceType": "Flag",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-flag"]
  },
  "language": "uz",
  "status": "inactive",
  "category": [{
    "coding": [{
      "system": "http://terminology.hl7.org/CodeSystem/flag-category",
      "code": "admin"
    }]
  }],
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/blood-donor-eligibility-cs",
      "code": "blood-donation-eligible",
      "display": "Qon donorligiga ruxsat berilgan"
    }]
  },
  "subject": { "reference": "Patient/example-salim" },
  "period": {
    "start": "2026-10-12T10:00:00+05:00",
    "end": "2026-11-09T09:00:00+05:00"
  },
  "author": { "reference": "Practitioner/example-practitioner" }
}
```

#### Медицинский отвод

Медицинский отвод бывает временным или постоянным. Временный отвод использует код `blood-donation-deferred-temporary`, а в `period.end` указывается дата его окончания; до неё отметка остаётся `active`, поэтому, чтобы понять, действует ли отвод, читайте `period.end` вместе со `status`. Постоянный отвод использует код `blood-donation-deferred-permanent` и не имеет `period.end`, пока действует. Чтобы снять любой из них досрочно, установите `status` в `inactive`, а в `period.end` - время снятия:

```json
{
  "resourceType": "Flag",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-flag"]
  },
  "language": "uz",
  "status": "active",
  "category": [{
    "coding": [{
      "system": "http://terminology.hl7.org/CodeSystem/flag-category",
      "code": "clinical"
    }]
  }],
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/blood-donor-eligibility-cs",
      "code": "blood-donation-deferred-temporary",
      "display": "Tibbiy sabablarga ko'ra qon donorligidan vaqtincha chetlatilgan"
    }]
  },
  "subject": { "reference": "Patient/example-salim" },
  "period": {
    "start": "2026-11-09T09:00:00+05:00",
    "end": "2027-05-09T09:00:00+05:00"
  },
  "author": { "reference": "Practitioner/example-practitioner" }
}
```

#### Досрочное снятие отвода

У отметки остаётся прежний `author` - врач, записавший отвод, - и в ней нет элемента для того, кто снял отвод. Обоснование, введённое врачом, запишите в расширение [workflow-statusReason](https://hl7.org/fhir/extensions/StructureDefinition-workflow-statusReason.html) как `valueCodeableConcept.text`, а кто и когда снял отвод - в [UZ Core Provenance](StructureDefinition-uz-core-provenance.html), у которого `target` - эта отметка, `activity` = `amend`, а PractitionerRole этого врача указан в `agent.who`, как в [Provenance о снятии отвода](Provenance-example-flag-amendment-provenance.html).

Этот временный отвод снят до запланированного окончания, поэтому его `period.end` - время снятия:

```json
{
  "resourceType": "Flag",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-flag"]
  },
  "language": "uz",
  "extension": [{
    "url": "http://hl7.org/fhir/StructureDefinition/workflow-statusReason",
    "valueCodeableConcept": {
      "text": "Takroriy tekshiruvda gemoglobin darajasi me'yorga qaytdi, donorlikka qarshi ko'rsatma yo'q."
    }
  }],
  "status": "inactive",
  "category": [{
    "coding": [{
      "system": "http://terminology.hl7.org/CodeSystem/flag-category",
      "code": "clinical"
    }]
  }],
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/blood-donor-eligibility-cs",
      "code": "blood-donation-deferred-temporary",
      "display": "Tibbiy sabablarga ko'ra qon donorligidan vaqtincha chetlatilgan"
    }]
  },
  "subject": { "reference": "Patient/example-nodira" },
  "period": {
    "start": "2026-11-02T10:00:00+05:00",
    "end": "2026-12-10T11:30:00+05:00"
  },
  "author": { "reference": "Practitioner/example-practitioner" }
}
```

Полные FSH-примеры: [минимальная отметка](Flag-example-donation-minimal-flag.html), [отметка о допуске](Flag-example-donation-eligible-flag.html), [отметка о временном медицинском отводе](Flag-example-donation-deferred-flag.html) и [отметка о снятом медицинском отводе](Flag-example-donation-deferral-lifted-flag.html).

Примеры вызовов API см. в разделе [Быстрый старт](#quick-start) внизу этой страницы.
