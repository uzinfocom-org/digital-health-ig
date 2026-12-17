> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

UZ Core Schedule представляет доступность медицинских работников, помещений, оборудования или услуг на горизонте планирования, например расписание кабинета врача общей практики, открытое для онлайн-записи. Расписание указывает, чьё это время, - свой `actor`, например [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html), помещение как [UZ Core Location](StructureDefinition-uz-core-location.html), [UZ Core Device](StructureDefinition-uz-core-device.html) или [UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html). Само расписание не содержит времени: каждый интервал, доступный для записи, занятый или заблокированный, - это [UZ Core Slot](StructureDefinition-uz-core-slot.html), который ссылается на расписание через `Slot.schedule`.

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](must-support.html)). Не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый UZ Core Schedule должен содержать

Каждый Schedule содержит хотя бы один `actor` (обязателен в базовом FHIR R5) - того, чью доступность он описывает.

#### Каждый UZ Core Schedule должен поддерживать

- бизнес-идентификатор расписания `identifier`, всегда вместе с его `system`;
- `active` - используется ли расписание (false, если оно больше не используется);
- широкую категорию предлагаемых услуг в `serviceCategory` (например, консультация, диагностика или лаборатория);
- медицинскую специальность `specialty`, необходимую для услуг (например, общая врачебная практика или кардиология);
- название расписания `name`, отображаемое пользователям, на узбекском языке, с русским и каракалпакским вариантами в расширении `translation`;
- `actor` - пациент, медицинский работник, роль медицинского работника, команда лечения, родственник, изделие, медицинская услуга или помещение (Location);
- `planningHorizon` - период, на который расписание задаёт доступность;
- текстовый комментарий `comment` на узбекском языке, с русским и каракалпакским вариантами в расширении `translation`.

### Построение JSON шаг за шагом

Примеры ниже идут от минимального расписания к расписанию кабинета врача общей практики. В каждом примере этот профиль указан в `meta.profile`.

#### Минимальное расписание

Наименьший валидный Schedule указывает свой `actor`, здесь - роль медицинского работника:

```json
{
  "resourceType": "Schedule",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-schedule"]
  },
  "actor": [{ "reference": "PractitionerRole/example-general-practitioner-role" }]
}
```

#### Расписание кабинета врача общей практики

Расписание, переданное из медицинской информационной системы, содержит свой `identifier` (см. [ниже](#identifier-slices)). Расписание, открытое для записи, сообщает пациенту, на что можно записаться: категорию услуг `serviceCategory` из категорий услуг TXMK и специальность `specialty` из системы кодов специализаций профессий. Оно может содержать несколько `actor` - здесь роль медицинского работника и кабинет. `planningHorizon` задаёт период, который охватывает расписание, - один день или несколько недель вперёд, если рабочее время врача открыто для записи на такой срок, здесь один рабочий день; интервалы для записи внутри него - это Slot. Отображаемые названия локальных кодов и `name` и `comment` - на узбекском языке, поэтому в ресурсе `language` равно `uz`, а расширение `translation` содержит `name` и `comment` на русском языке:

```json
{
  "resourceType": "Schedule",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-schedule"]
  },
  "language": "uz",
  "identifier": [
    { "system": "https://dhp.uz/fhir/core/sid/doc/uz/schedule", "value": "dmed-doctor-38059-20261102" }
  ],
  "active": true,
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
  "name": "Umumiy amaliyot kabineti jadvali",
  "_name": {
    "extension": [{
      "url": "http://hl7.org/fhir/StructureDefinition/translation",
      "extension": [
        { "url": "lang", "valueCode": "ru" },
        { "url": "content", "valueString": "Расписание кабинета общей практики" }
      ]
    }]
  },
  "actor": [
    { "reference": "PractitionerRole/example-general-practitioner-role" },
    { "reference": "Location/example-gp-office-room" }
  ],
  "planningHorizon": {
    "start": "2026-11-02T08:00:00+05:00",
    "end": "2026-11-02T18:00:00+05:00"
  },
  "comment": "Oldindan yozilish bo'yicha qabul",
  "_comment": {
    "extension": [{
      "url": "http://hl7.org/fhir/StructureDefinition/translation",
      "extension": [
        { "url": "lang", "valueCode": "ru" },
        { "url": "content", "valueString": "Приём по предварительной записи" }
      ]
    }]
  }
}
```

#### Идентификатор расписания {#identifier-slices}

`identifier` разделён на срезы по URI `system`, поэтому система должна совпадать точно:

| Идентификатор | `system` | Кем выдаётся |
|---|---|---|
| [Идентификатор расписания](NamingSystem-uzb-schedule-identifier.html) | `https://dhp.uz/fhir/core/sid/doc/uz/schedule` | Конвертер, передающий расписания медицинской информационной системы в DHP |

Конвертер составляет идентификатор из названия системы-источника, ID медицинского работника в этой системе и дня, который охватывает расписание, поэтому `dmed-doctor-38059-20261102` - это расписание врача DMED 38059 на 2 ноября 2026 года: DMED передаёт одно расписание на медицинского работника в день. Название системы-источника в начале разделяет идентификаторы разных систем, поэтому идентификатор уникален в масштабах страны.

Полный пример: [расписание кабинета врача общей практики](Schedule-example-gp-schedule.html).

Примеры вызовов API приведены в разделе [Быстрый старт](#quick-start) внизу страницы.
