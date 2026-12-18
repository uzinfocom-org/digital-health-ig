> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

UZ Core ResearchStudy описывает исследование, в котором могут участвовать пациенты, например добровольную группу исследования. Менеджер создаёт группу в административной панели PHR: название, краткое описание того, для кого исследование и что даёт участие, текст согласия на участие с версией и опросник исследования. Активные исследования, в которые идёт набор, показываются пациентам в Портале пациента. Пациент, который дал согласие и ответил на опросник, становится участником - это фиксируется в ResearchSubject; опросник - [опросник UZ Core](StructureDefinition-uz-core-questionnaire.html), текст согласия - ресурс DocumentReference.

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](must-support.html)). Не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый UZ Core ResearchStudy должен содержать

Каждый ResearchStudy содержит `status` (обязателен в базовом FHIR R5).

#### Каждый UZ Core ResearchStudy должен поддерживать

- название исследования `title`, которое видят пациенты, с переводами на русский и каракалпакский языки в расширении `translation`;
- статус исследования `status` (активные исследования показываются пациентам);
- состояние набора как история в `progressStatus`: у каждой записи есть `state`, `actual` = `true` и `period`; текущее состояние - запись с `actual` = `true` и без `period.end` (см. [Состояние набора](#recruitment-state));
- краткое описание `descriptionSummary`, которое видят пациенты, - для кого исследование и что даёт участие, с переводами в расширении `translation`; `description` необязателен и содержит полное описание, например аннотацию исследования;
- ресурсы, которые использует исследование, в `relatedArtifact`, например опросник исследования по каноническому URL и версии и текст согласия по ссылке, каждый с кодом `classifier`.

### Состояние набора {#recruitment-state}

Административная панель PHR задаёт два состояния набора. Когда менеджер создаёт исследование, оно получает `status` = `active` и одну запись `progressStatus` с `state` = `recruiting`, `actual` = `true` и `period.start`. Когда менеджер закрывает набор, панель задаёт `period.end` у записи `recruiting` и добавляет запись `closed-to-accrual` с `actual` = `true` и `period.start`; после этого Портал пациента больше не предлагает исследование новым пациентам. `status` остаётся `active`. PHR не использует состояния набора `active` и `enrolling-by-invitation` и статус `retired`: каждое исследование видят все пациенты в Портале пациента, поэтому групп только по приглашению нет, а менеджер не может ни завершить или удалить исследование, ни снова открыть закрытый набор. Поэтому `closed-to-accrual` - последнее состояние исследования. Параметр поиска [progress-state](SearchParameter-uz-core-researchstudy-progress-state.html) учитывает только текущую запись, поэтому закрытое исследование не находится по `progress-state=recruiting`; см. [пример закрытого исследования](ResearchStudy-example-closed-research-study.html).

### Редакции текста согласия

Каждая редакция текста согласия - отдельный DocumentReference с `type` LOINC `59284-0` «Consent Document», и он никогда не редактируется. Когда менеджер меняет текст, создаётся новый DocumentReference с `relatesTo.code` = `replaces`, который ссылается на прежний; прежний получает `status` = `superseded`, у обоих один и тот же `identifier` в системе `https://dhp.uz/fhir/core/sid/doc/uz/research-consent-text` ([идентификатор текста согласия на исследование](NamingSystem-uzb-research-consent-text-number.html)), поэтому поиск по нему возвращает все редакции. `relatedArtifact` исследования ссылается на текущую редакцию; пациенты, согласившиеся с прежней редакцией, сохраняют ссылку на неё. Когда пациент вступает в группу, Портал пациента записывает согласие как [UZ Core Consent](StructureDefinition-uz-core-consent.html), `policyText` которого ссылается на ту редакцию, которую прочитал пациент, а ResearchSubject пациента ссылается на это согласие в `consent`. Когда пациент выходит из исследования или по ответу не подходит для участия, согласие становится `inactive`. См. [первую редакцию](DocumentReference-example-research-consent-text.html) и [текущую редакцию](DocumentReference-example-research-consent-text-v2.html).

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

Менеджер задаёт группе название `title` и краткое описание `descriptionSummary`, указывает состояние набора `recruiting` в `progressStatus` с `actual` = `true` и датой начала и связывает опросник и текст согласия в `relatedArtifact`. Опросник - канонический ресурс, поэтому он указывается в `resource` как `url|version`; текст согласия - DocumentReference, поэтому он указывается в `resourceReference`. У обоих тип `depends-on`: пациент не может вступить без текста согласия и опросника. Код `classifier` из [артефактов исследования](CodeSystem-research-study-artifact-cs.html) показывает, что есть что, `questionnaire` или `consent-text`, поэтому клиенту не нужно открывать каждый ресурс, чтобы их различить. Текст на узбекском языке, поэтому в ресурсе `language` равен `uz`:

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
    },
    "actual": true,
    "period": { "start": "2026-12-01" }
  }],
  "descriptionSummary": "Tadqiqot 40 yoshdan oshgan bemorlar uchun. Ishtirokchilar bepul tekshiruvdan o'tadi.",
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
    "resourceReference": { "reference": "DocumentReference/example-research-consent-text-v2" }
  }]
}
```

Полные примеры: [добровольная группа исследования](ResearchStudy-example-voluntary-research-study.html), её [опросник](Questionnaire-example-research-questionnaire.html), [текущая](DocumentReference-example-research-consent-text-v2.html) и [первая](DocumentReference-example-research-consent-text.html) редакции текста согласия и [исследование с закрытым набором](ResearchStudy-example-closed-research-study.html).

Примеры вызовов API приведены в разделе [Быстрый старт](#quick-start) внизу страницы.
