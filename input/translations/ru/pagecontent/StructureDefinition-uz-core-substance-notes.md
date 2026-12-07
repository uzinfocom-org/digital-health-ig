> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Распространённые операции API для этого профиля. Для запросов требуется токен доступа JWT - см. раздел [Безопасность и аутентификация](api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](api-access.html#endpoints); `|` отделяет систему кодирования от значения и должен быть URL-кодирован как `%7C`.

**Чтение вещества по серверному id и его предыдущих версий**
```
GET [base]/Substance/[id]
GET [base]/Substance/[id]/_history
```
**Поиск**
```
GET [base]/Substance?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample%7C247-1
GET [base]/Substance?code=http://snomed.info/sct%7C226863004
GET [base]/Substance?category=food&status=active
```
**Регистрация пробы**
```
POST [base]/Substance
{
  "resourceType": "Substance",
  "meta": { "profile": [ "https://dhp.uz/fhir/core/StructureDefinition/uz-core-substance" ] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample", "value": "..." } ],
  "instance": true,
  "status": "active",
  "code": { "concept": { "coding": [ { "system": "http://snomed.info/sct", "code": "..." } ], "text": "..." } },
  ...
}
```
**Обновление существующего вещества** (например, установить `status` в `entered-in-error`, когда акт отбора пробы удалён)
```
PUT [base]/Substance/[id]
If-Match: W/"3"   # the ETag from your last read; 412 if it changed since
{
  "resourceType": "Substance",
  "id": "[id]",
  "meta": { "profile": [ "https://dhp.uz/fhir/core/StructureDefinition/uz-core-substance" ] },
  "instance": true,
  "status": "entered-in-error",
  ...
}
```
Substance пока не указан в [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html); запросы выше используют стандартные параметры поиска FHIR R5.

### Связанные разделы

- [UZ Core Specimen](StructureDefinition-uz-core-specimen.html) &middot; [UZ Core Organization](StructureDefinition-uz-core-organization.html)
- [Рабочие процессы](workflows.html)
- [Как читать это руководство](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [Общие рекомендации](general-guidance.html)
