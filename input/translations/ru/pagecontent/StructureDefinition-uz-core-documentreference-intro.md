> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

UZ Core DocumentReference ссылается на документ и передаёт его содержимое, например текст согласия на участие в добровольной группе исследования с версией. Менеджер вводит текст согласия в административной панели PHR, система присваивает ему версию. Пациент читает текст в Портале пациента перед вступлением в группу, а [согласие UZ Core](StructureDefinition-uz-core-consent.html) пациента ссылается на прочитанную версию.

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](must-support.html)). Не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый UZ Core DocumentReference должен содержать

Каждый DocumentReference содержит `status` и хотя бы один `content` с `attachment` (обязательны в базовом FHIR R5).

#### Каждый UZ Core DocumentReference должен поддерживать

- версию документа `version` (для текста согласия - версию, которую присваивает система);
- статус `status` (current / superseded / entered-in-error);
- документ в `content.attachment` - формат (`contentType`), язык (`language`), содержимое в `data` и название `title`.

### Построение JSON шаг за шагом

Примеры ниже идут от минимальной ссылки на документ к тексту согласия с версией. В каждом примере этот профиль указан в `meta.profile`.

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

#### Текст согласия с версией

Текст согласия содержит версию `version` и сам текст в `attachment.data` в кодировке base64. Здесь это текст «Men tadqiqotda ishtirok etishga roziman.». Текст на узбекском языке, поэтому и в ресурсе, и во вложении `language` равен `uz`:

```json
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "language": "uz",
  "version": "1",
  "status": "current",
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

Полный пример FSH: [текст согласия на участие в исследовании](DocumentReference-example-consent-text-document.html).

Примеры вызовов API приведены в разделе [Быстрый старт](#quick-start) внизу страницы.
