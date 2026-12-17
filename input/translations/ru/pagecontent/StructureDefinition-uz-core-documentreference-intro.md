> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

UZ Core DocumentReference ссылается на документ любого вида и передаёт его содержимое внутри ресурса или указывает, откуда его можно скачать, например выписной эпикриз пациента в PDF или текст согласия на участие в добровольной группе исследования с версией. Текст согласия менеджер вводит в административной панели PHR, и система присваивает ему версию. Пациент читает текст в Портале пациента и нажимает «согласен» перед вступлением в группу, а [UZ Core Consent](StructureDefinition-uz-core-consent.html) пациента ссылается на прочитанную версию в `policyText`. Отдельной подписанной формы нет, поэтому Consent не использует `sourceReference`. [UZ Core Provenance](StructureDefinition-uz-core-provenance.html) может фиксировать, кто подписал документ, а [UZ Core DiagnosticReport](StructureDefinition-uz-core-diagnostic-report.html) может ссылаться на изображения через `media`.

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](must-support.html)). Не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый UZ Core DocumentReference должен содержать

Каждый DocumentReference содержит `status` и хотя бы один `content` с `attachment` (обязательны в базовом FHIR R5).

#### Каждый UZ Core DocumentReference должен поддерживать

- версию документа `version` (для текста согласия - версию, которую присваивает система);
- статус `status` (current / superseded / entered-in-error);
- вид документа в `type`, например тип документа LOINC (выписной эпикриз, документ согласия);
- о ком или о чём документ, в `subject` (обычно пациент);
- когда создана ссылка на документ (`date`) и кто написал документ (`author`);
- документ в `content.attachment` - формат (`contentType`), язык (`language`), содержимое внутри ресурса в `data` или ссылку в `url` и название `title`.

### Построение JSON шаг за шагом

Примеры ниже идут от минимальной ссылки на документ к документу пациента и тексту согласия с версией. В каждом примере этот профиль указан в `meta.profile`.

#### Минимальная ссылка на документ

Наименьший валидный DocumentReference содержит `status` и `attachment`:

```json
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "status": "current",
  "content": [{
    "attachment": { "contentType": "text/plain", "title": "Hujjat" }
  }]
}
```

#### Документ пациента

Выписной эпикриз указывает свой вид в `type` кодом LOINC, пациента в `subject`, госпитализацию, по итогам которой он составлен, в `context` и лечившего врача в `author`. PDF хранится в хранилище документов, и `attachment.url` указывает на него:

```json
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "language": "uz",
  "status": "current",
  "type": {
    "coding": [{ "system": "http://loinc.org", "code": "18842-5", "display": "Discharge Summary" }]
  },
  "subject": { "reference": "Patient/example-salim" },
  "context": [{ "reference": "Encounter/example-salim-inpatient-encounter" }],
  "date": "2026-12-12T15:30:00+05:00",
  "author": [{ "reference": "PractitionerRole/example-hospital-internist-role" }],
  "content": [{
    "attachment": {
      "contentType": "application/pdf",
      "language": "uz",
      "url": "https://example.uz/documents/discharge-summary-salim.pdf",
      "title": "Kasalxonadan chiqarish epikrizi"
    }
  }]
}
```

#### Текст согласия с версией

Текст согласия не относится к одному пациенту, поэтому `subject` в нём нет. Он содержит версию `version` и сам текст в `attachment.data` в кодировке base64. Здесь это текст «Men tadqiqotda ishtirok etishga roziman.». Текст на узбекском языке, поэтому и в ресурсе, и во вложении `language` равен `uz`:

```json
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "language": "uz",
  "version": "1.0.0",
  "status": "current",
  "type": {
    "coding": [{ "system": "http://loinc.org", "code": "59284-0", "display": "Consent Document" }]
  },
  "date": "2026-12-09T10:00:00+05:00",
  "content": [{
    "attachment": {
      "contentType": "text/plain",
      "language": "uz",
      "data": "TWVuIHRhZHFpcW90ZGEgaXNodGlyb2sgZXRpc2hnYSByb3ppbWFuLg==",
      "title": "Ishtirok etishga rozilik matni"
    }
  }]
}
```

Полные примеры: [выписной эпикриз](DocumentReference-example-discharge-summary-document.html) и [текст согласия на участие в исследовании](DocumentReference-example-consent-text-document.html).

Примеры вызовов API приведены в разделе [Быстрый старт](#quick-start) внизу страницы.
