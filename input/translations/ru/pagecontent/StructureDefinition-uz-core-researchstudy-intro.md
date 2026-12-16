> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

UZ Core ResearchStudy описывает исследование, в котором могут участвовать пациенты, например добровольную группу исследования. Менеджер создаёт группу в административной панели PHR: название, краткое описание того, для кого исследование и что даёт участие, текст согласия на участие с версией и опросник исследования. Активные исследования, в которые идёт набор, показываются пациентам в Портале пациента. Пациент, который дал согласие и ответил на опросник, становится участником - это фиксируется в ResearchSubject; опросник - [опросник UZ Core](StructureDefinition-uz-core-questionnaire.html), текст согласия - ресурс DocumentReference.

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](must-support.html)). Не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый UZ Core ResearchStudy должен содержать

Каждый ResearchStudy содержит `status` (обязателен в базовом FHIR R5).

#### Каждый UZ Core ResearchStudy должен поддерживать

- название исследования `title`, которое видят пациенты;
- статус исследования `status` (активные исследования показываются пациентам);
- состояние набора `progressStatus.state`: `recruiting`, пока пациенты могут вступить, `closed-to-accrual`, когда исследование больше не принимает пациентов;
- описание `description` - для кого исследование и что даёт участие;
- ресурсы, которые использует исследование, в `relatedArtifact`, например опросник исследования по каноническому URL и версии и текст согласия по ссылке, каждый с кодом `classifier`.

### Построение JSON шаг за шагом

Примеры ниже идут от минимального исследования к добровольной группе исследования с опросником и текстом согласия. В каждом примере этот профиль указан в `meta.profile`.

#### Минимальное исследование

Наименьший валидный ResearchStudy содержит `status`:

```json
{
  "resourceType": "ResearchStudy",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchstudy"]
  },
  "status": "active"
}
```

#### Добровольная группа исследования

Менеджер задаёт группе название `title` и описание `description`, указывает состояние набора `recruiting` в `progressStatus.state` и связывает опросник и текст согласия в `relatedArtifact`. Опросник - канонический ресурс, поэтому он указывается в `resource` как `url|version`; текст согласия - DocumentReference, поэтому он указывается в `resourceReference`. У обоих тип `depends-on`: пациент не может вступить без текста согласия и опросника. Код `classifier` из [артефактов исследования](CodeSystem-research-study-artifact-cs.html) показывает, что есть что, `questionnaire` или `consent-text`, поэтому клиенту не нужно открывать каждый ресурс, чтобы их различить. Текст на узбекском языке, поэтому в ресурсе `language` равен `uz`:

```json
{
  "resourceType": "ResearchStudy",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchstudy"]
  },
  "language": "uz",
  "title": "Yurak-qon tomir kasalliklari tadqiqoti",
  "status": "active",
  "progressStatus": [{
    "state": {
      "coding": [{
        "system": "http://hl7.org/fhir/research-study-status",
        "code": "recruiting"
      }]
    }
  }],
  "description": "Tadqiqot 40 yoshdan oshgan bemorlar uchun. Ishtirokchilar bepul tekshiruvdan o'tadi.",
  "relatedArtifact": [{
    "type": "depends-on",
    "classifier": [{
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/research-study-artifact-cs",
        "code": "questionnaire"
      }]
    }],
    "display": "Tadqiqot so'rovnomasi",
    "resource": "https://dhp.uz/fhir/core/Questionnaire/example-research-questionnaire|1.0.0"
  }, {
    "type": "depends-on",
    "classifier": [{
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/research-study-artifact-cs",
        "code": "consent-text"
      }]
    }],
    "display": "Ishtirok etishga rozilik matni",
    "resourceReference": { "reference": "DocumentReference/example-research-consent-text" }
  }]
}
```

Полные примеры: [добровольная группа исследования](ResearchStudy-example-voluntary-research-study.html), её [опросник](Questionnaire-example-research-questionnaire.html) и [текст согласия](DocumentReference-example-research-consent-text.html).

Примеры вызовов API приведены в разделе [Быстрый старт](#quick-start) внизу страницы.
