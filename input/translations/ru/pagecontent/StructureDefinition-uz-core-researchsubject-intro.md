> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

UZ Core ResearchSubject фиксирует участие пациента в исследовании, например в добровольной группе исследования, в которую пациент вступает в Портале пациента. Пациент открывает группу, даёт согласие на участие и отвечает на опросник исследования. Если ни один ответ не исключает участие, пациент вступает в группу; иначе в записи об участии фиксируется, что пациент не подходит. Участник - обычно [пациент UZ Core](StructureDefinition-uz-core-patient.html), согласие - [согласие UZ Core](StructureDefinition-uz-core-consent.html), исследование - ресурс ResearchStudy. Когда пациент выходит из группы, в той же записи об участии сохраняется дата выхода.

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](must-support.html)). Не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый UZ Core ResearchSubject должен содержать

Каждый ResearchSubject содержит `status`, исследование `study` и участника `subject` (все три обязательны в базовом FHIR R5).

#### Каждый UZ Core ResearchSubject должен поддерживать

- статус записи об участии `status` (active, пока запись используется);
- состояние участия в `progress.subjectState` (on-study / ineligible / off-study);
- период участия `period` - дату вступления и дату выхода пациента;
- исследование `study`, в котором участвует пациент, - [UZ Core ResearchStudy](StructureDefinition-uz-core-researchstudy.html);
- участника `subject` - обычно пациента;
- согласие пациента на участие `consent`.

### Построение JSON шаг за шагом

Примеры ниже идут от минимальной записи об участии к пациенту, который вступает в добровольную группу исследования, и пациенту, который из неё выходит. В каждом примере этот профиль указан в `meta.profile`.

#### Минимальная запись об участии

Наименьший валидный ResearchSubject содержит `status`, `study` и `subject`:

```json
{
  "resourceType": "ResearchSubject",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchsubject"]
  },
  "status": "active",
  "study": { "reference": "ResearchStudy/example-voluntary-research-study" },
  "subject": { "reference": "Patient/example-salim" }
}
```

#### Пациент вступает в добровольную группу исследования

Пациент даёт согласие и отвечает на опросник, и ни один ответ не исключает участие. В записи об участии фиксируются состояние `on-study` в `progress`, дата вступления в `period.start` и согласие. `status` остаётся `active`: это статус записи, а ход участия передаётся в `progress.subjectState`. Если ответ исключает участие, `progress.subjectState` равен `ineligible`, `period` не заполняется, ответы сохраняются, а согласие становится неактивным:

```json
{
  "resourceType": "ResearchSubject",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchsubject"]
  },
  "status": "active",
  "progress": [{
    "type": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state-type",
        "code": "Enrollment"
      }]
    },
    "subjectState": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state",
        "code": "on-study"
      }]
    },
    "startDate": "2026-12-09"
  }],
  "period": { "start": "2026-12-09" },
  "study": { "reference": "ResearchStudy/example-voluntary-research-study" },
  "subject": { "reference": "Patient/example-salim" },
  "consent": [{ "reference": "Consent/example-research-consent" }]
}
```

#### Пациент выходит из группы

Когда пациент выходит, обновляется тот же ResearchSubject: запись `on-study` в `progress` получает `endDate`, новая запись `progress` фиксирует `off-study`, а `period.end` хранит дату выхода. Согласие становится неактивным в своём ресурсе Consent:

```json
{
  "resourceType": "ResearchSubject",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchsubject"]
  },
  "status": "active",
  "progress": [{
    "type": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state-type",
        "code": "Enrollment"
      }]
    },
    "subjectState": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state",
        "code": "on-study"
      }]
    },
    "startDate": "2026-12-09",
    "endDate": "2026-12-15"
  }, {
    "type": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state-type",
        "code": "Enrollment"
      }]
    },
    "subjectState": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state",
        "code": "off-study"
      }]
    },
    "startDate": "2026-12-15"
  }],
  "period": { "start": "2026-12-09", "end": "2026-12-15" },
  "study": { "reference": "ResearchStudy/example-voluntary-research-study" },
  "subject": { "reference": "Patient/example-salim" },
  "consent": [{ "reference": "Consent/example-research-consent-inactive" }]
}
```

Полные примеры: участие пациента, [вступившего в группу](ResearchSubject-example-research-subject-on-study.html), [не подходящего для участия](ResearchSubject-example-research-subject-ineligible.html) и [вышедшего из группы](ResearchSubject-example-research-subject-off-study.html), а также согласия на участие в исследовании: [данное](Consent-example-research-consent.html), [после выхода](Consent-example-research-consent-inactive.html) и [пациента, не подходящего для участия](Consent-example-research-consent-ineligible.html).

Примеры вызовов API приведены в разделе [Быстрый старт](#quick-start) внизу страницы.
