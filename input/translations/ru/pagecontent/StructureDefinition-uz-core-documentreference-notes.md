> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Распространённые операции API для этого профиля. Для запросов требуется токен доступа JWT - см. раздел [Безопасность и аутентификация](api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](api-access.html#endpoints); `|` отделяет систему кодирования от значения и должен быть URL-кодирован как `%7C`.

**Чтение по серверному идентификатору**

```
GET [base]/DocumentReference/[id]
```

Так Портал пациента читает текст согласия перед вступлением пациента в добровольную группу исследования.

**Поиск документов**

```
GET [base]/DocumentReference?patient=Patient/[id]
GET [base]/DocumentReference?patient=Patient/[id]&type=http://loinc.org%7C18842-5
GET [base]/DocumentReference?type=http://loinc.org%7C59284-0&status=current
```

Второй запрос находит выписные эпикризы пациента, третий - действующие тексты согласий.

**Создание**

```
POST [base]/DocumentReference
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
  "subject": { "reference": "Patient/[id]" },
  "date": "[dateTime]",
  "author": [{ "reference": "PractitionerRole/[id]" }],
  "content": [{
    "attachment": {
      "contentType": "application/pdf",
      "language": "uz",
      "url": "[url of the document]",
      "title": "[title]"
    }
  }]
}
```

**Обновление** (например, чтобы отметить документ, созданный по ошибке): отправьте полный ресурс через `PUT [base]/DocumentReference/[id]`, установите `status` в `entered-in-error` и добавьте заголовок `If-Match` с прочитанной версией, чтобы не перезаписать одновременное изменение.

DocumentReference пока не указан в [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html); запросы выше используют стандартные параметры поиска FHIR R5.

### Связанные разделы

- [UZ Core Consent](StructureDefinition-uz-core-consent.html)
- [UZ Core DiagnosticReport](StructureDefinition-uz-core-diagnostic-report.html)
- [UZ Core Provenance](StructureDefinition-uz-core-provenance.html)
- [Как читать это руководство](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [Общие рекомендации](general-guidance.html)
