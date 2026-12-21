> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

UZ Core Appointment представляет запланированное взаимодействие пациента с участниками оказания медицинской помощи, например амбулаторную консультацию, записанную к врачу общей практики. Запись может занимать один или несколько [UZ Core Slot](StructureDefinition-uz-core-slot.html) через `slot`, а [UZ Core Encounter](StructureDefinition-uz-core-encounter.html), фиксирующий состоявшийся визит, ссылается на неё через `Encounter.appointment`.

### Обязательные и поддерживаемые (Must Support) элементы данных {#mandatory-and-must-support-data-elements}

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](must-support.html)). Не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть эти данные, и обрабатывать его при получении. Это краткое описание для чтения человеком; точные кардинальности, типы и терминологические привязки приведены в [формальных представлениях](#profile) ниже.

#### Каждый UZ Core Appointment должен содержать

Каждый Appointment содержит `status` и хотя бы одного участника `participant` с собственным `status`; эти требования заданы базовым ресурсом.

#### Каждый UZ Core Appointment должен поддерживать

- идентификатор записи (система-источник и ID записи в ней) и статус (proposed / pending / booked / arrived / fulfilled / cancelled / noshow / entered-in-error / checked-in / waitlist);
- причину отмены и дату отмены записи;
- класс, категорию услуги, специальность и тип приёма;
- причину записи, её приоритет и описание;
- запись, которую она заменяет, время начала и окончания и продолжительность;
- занимаемые слоты и время создания записи;
- пациента или группу и участников, с их ролями, периодами и исполнителями.

Каждая запись создаётся отдельно: системы записи на приём в Узбекистане не создают повторяющиеся серии, поэтому курс посещений - это набор отдельных записей.

### Построение JSON пошагово {#building-the-json-step-by-step}

Примеры ниже идут от минимальной записи к записанной консультации и отменённой записи. В каждом примере этот профиль указан в `meta.profile`.

#### Минимальная запись

Наименьший допустимый Appointment содержит `status` и одного участника `participant` с собственным `status`. Подтверждённая запись также указывает, когда состоится приём: `start` и `end` имеют тип `instant`, поэтому всегда содержат секунды и часовое смещение, `+05:00` в Узбекистане:

```json
{
  "resourceType": "Appointment",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-appointment"]
  },
  "status": "booked",
  "start": "2026-11-02T09:00:00+05:00",
  "end": "2026-11-02T09:30:00+05:00",
  "subject": { "reference": "Patient/example-patient" },
  "participant": [{
    "actor": { "reference": "Patient/example-patient" },
    "status": "accepted"
  }]
}
```

#### Записанная консультация

Подтверждённая запись содержит [идентификатор записи](NamingSystem-uzb-appointment-identifier.html) (см. [ниже](#identifier-slices)) - название системы-источника и ID записи в ней, например `dmed-6004649`, - и указывает вид визита: класс `class` из классов встреч, `serviceCategory` из категорий услуг TXMK, `specialty` из специализаций профессий и HL7 v2 `appointmentType`. `slot` ссылается на [UZ Core Slot](StructureDefinition-uz-core-slot.html), который запись занимает в расписании врача, а врач участвует через свою PractitionerRole. `reason` имеет тип `CodeableReference`: он может содержать код, ссылку на состояние пациента или и то, и другое. Отображаемые названия локальных кодов приведены на узбекском языке, поэтому ресурс задаёт `language` равным `uz`:

```json
{
  "resourceType": "Appointment",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-appointment"]
  },
  "language": "uz",
  "identifier": [{ "system": "https://dhp.uz/fhir/core/sid/doc/uz/appointment", "value": "dmed-6004649" }],
  "status": "booked",
  "class": [{
    "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/v3-ActCode", "code": "AMB" }]
  }],
  "serviceCategory": [{
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/txmk-cs",
      "code": "A01",
      "display": "Shifokor qabullari va konsultatsiyalari"
    }]
  }],
  "specialty": [{
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/profession-specialization-cs",
      "code": "394814009",
      "display": "Umumiy amaliyot"
    }]
  }],
  "appointmentType": {
    "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/v2-0276", "code": "FOLLOWUP" }]
  },
  "reason": [{
    "reference": { "reference": "Condition/example-headache" }
  }],
  "start": "2026-11-02T09:30:00+05:00",
  "end": "2026-11-02T10:00:00+05:00",
  "minutesDuration": 30,
  "slot": [{ "reference": "Slot/example-slot-busy" }],
  "subject": { "reference": "Patient/example-patient" },
  "participant": [
    {
      "actor": { "reference": "Patient/example-patient" },
      "status": "accepted"
    },
    {
      "type": [{
        "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/v3-ParticipationType", "code": "ATND" }]
      }],
      "actor": { "reference": "PractitionerRole/example-general-practitioner-role" },
      "status": "accepted"
    }
  ]
}
```

#### Отменённая запись

Когда запись отменяют, её `status` становится `cancelled`, `cancellationDate` указывает, когда это произошло, а `cancellationReason` - почему, с использованием национальных причин отмены записи:

```json
{
  "resourceType": "Appointment",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-appointment"]
  },
  "status": "cancelled",
  "cancellationReason": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/appointment-cancellation-reason-cs",
      "code": "apcan-0001-00002"
    }]
  },
  "start": "2026-11-02T09:00:00+05:00",
  "end": "2026-11-02T09:30:00+05:00",
  "cancellationDate": "2026-11-01T09:00:00+05:00",
  "subject": { "reference": "Patient/example-patient" },
  "participant": [{
    "actor": { "reference": "Patient/example-patient" },
    "status": "accepted"
  }]
}
```

#### Идентификатор записи {#identifier-slices}

`identifier` разделён на срезы по URI `system`, поэтому система должна совпадать точно:

| Идентификатор | `system` | Кем выдаётся |
|---|---|---|
| [Идентификатор записи](NamingSystem-uzb-appointment-identifier.html) | `https://dhp.uz/fhir/core/sid/doc/uz/appointment` | Конвертер, передающий записи на приём медицинской информационной системы в DHP |

Полные примеры - [подтверждённая запись](Appointment-example-appointment.html) и [отменённая запись](Appointment-example-appointment-cancelled.html).

Примеры вызовов API приведены в разделе [Быстрый старт](#quick-start) внизу этой страницы.
