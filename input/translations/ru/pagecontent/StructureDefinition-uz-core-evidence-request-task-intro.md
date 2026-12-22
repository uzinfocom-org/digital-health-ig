> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

UZ Core Task Evidence Request фиксирует запрос на сбор доказательств. Сотрудник Минздрава в административной панели PHR отмечает случаи пациентов ([UZ Core Condition](StructureDefinition-uz-core-condition.html)) или результаты исследований проб ([UZ Core Observation](StructureDefinition-uz-core-observation.html)), указывает тему и описание запроса и сохраняет его со статусом `requested`. Выбранные случаи и результаты прикрепляются к запросу как основание. Позже сотрудник отмечает выполнение запроса, при необходимости с комментарием, или отменяет его. Уведомления не отправляются, контроль исполнения (задания, сроки, исполнители) не ведётся.

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](must-support.html)). Не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый UZ Core Task Evidence Request должен содержать

Каждый запрос содержит `status`, `intent`, который всегда равен `order` (оба обязательны в базовом FHIR R5), `code`, который всегда равен `evidence-request`, `description` с темой и описанием запроса и хотя бы один `input` - случай пациента или результат исследования пробы, на основании которого создан запрос.

#### Каждый UZ Core Task Evidence Request должен поддерживать

- сотрудника Министерства здравоохранения, создавшего запрос (`requester`);
- причину `statusReason` при отмене запроса;
- дату создания запроса (`authoredOn`);
- дату выполнения или отмены запроса (`lastModified`);
- `note` с комментарием при отметке о выполнении.

### Статусы

| Статус | Когда |
|---|---|
| `requested` | запрос создан |
| `completed` | сотрудник отметил выполнение запроса |
| `cancelled` | запрос больше не нужен |
| `entered-in-error` | запрос создан ошибочно (неверное основание, дубликат) |

Запрос создаётся со статусом `requested` и переходит в один из трёх конечных статусов. Записи не удаляются, вместо этого меняется статус:

<div>{% include evidence-request-task-states.svg %}</div><br clear="all"/>

### Построение JSON шаг за шагом

Примеры ниже идут от нового запроса к выполненному. В каждом примере этот профиль указан в `meta.profile`.

#### Новый запрос

Новый запрос содержит статус `requested`, фиксированные `intent` и `code`, `description` и хотя бы один `input`:

```json
{
  "resourceType": "Task",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-evidence-request-task"]
  },
  "status": "requested",
  "intent": "order",
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
      "code": "evidence-request"
    }]
  },
  "description": "[subject and description]",
  "input": [{
    "type": {
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
        "code": "evidence-basis"
      }]
    },
    "valueReference": { "reference": "Condition/[id]" }
  }]
}
```

#### Выполненный запрос

Запрос основан на случае пациента и результате исследования. Когда сотрудник отмечает выполнение, статус становится `completed`, дата выполнения записывается в `lastModified`, а комментарий - в `note`. Текст на узбекском языке, поэтому в ресурсе `language` равен `uz`:

```json
{
  "resourceType": "Task",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-evidence-request-task"]
  },
  "language": "uz",
  "status": "completed",
  "intent": "order",
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
      "code": "evidence-request",
      "display": "Dalil yig'ish so'rovi"
    }]
  },
  "description": "Ko'rsatilgan holatlar va tahlil natijalari bo'yicha qo'shimcha ma'lumot yig'ish kerak",
  "authoredOn": "2026-12-09",
  "requester": { "reference": "PractitionerRole/example-practitionerrole" },
  "lastModified": "2026-12-15",
  "input": [{
    "type": {
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
        "code": "evidence-basis"
      }]
    },
    "valueReference": { "reference": "Condition/example-headache" }
  }, {
    "type": {
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
        "code": "evidence-basis"
      }]
    },
    "valueReference": { "reference": "Observation/cbc-panel-example" }
  }],
  "note": [{ "text": "Dalillar yig'ildi" }]
}
```

#### Отменённый запрос

При отмене статус становится `cancelled` (или `entered-in-error`), причина записывается в `statusReason`, а дата отмены - в `lastModified`. Текст на узбекском языке, поэтому в ресурсе `language` равен `uz`:

```json
{
  "resourceType": "Task",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-evidence-request-task"]
  },
  "language": "uz",
  "status": "cancelled",
  "statusReason": { "concept": { "text": "So'rov endi kerak emas" } },
  "intent": "order",
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
      "code": "evidence-request",
      "display": "Dalil yig'ish so'rovi"
    }]
  },
  "description": "Ko'rsatilgan holatlar va tahlil natijalari bo'yicha qo'shimcha ma'lumot yig'ish kerak",
  "authoredOn": "2026-12-09",
  "requester": { "reference": "PractitionerRole/example-practitionerrole" },
  "lastModified": "2026-12-10",
  "input": [{
    "type": {
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
        "code": "evidence-basis"
      }]
    },
    "valueReference": { "reference": "Condition/example-headache" }
  }]
}
```

Полный пример: [запрос на сбор доказательств](Task-example-evidence-request.html).

Примеры вызовов API приведены в разделе [Быстрый старт](#quick-start) внизу страницы.
