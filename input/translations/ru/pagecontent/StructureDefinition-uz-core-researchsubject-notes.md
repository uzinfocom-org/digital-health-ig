> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Распространённые операции API для этого профиля. Для запросов требуется токен доступа JWT - см. раздел [Безопасность и аутентификация](api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](api-access.html#endpoints); `|` отделяет систему кодирования от значения и должен быть URL-кодирован как `%7C`.

**Чтение по серверному идентификатору**

```
GET [base]/ResearchSubject/[id]
```

**Поиск записей об участии**

```
GET [base]/ResearchSubject?subject=Patient/[id]
GET [base]/ResearchSubject?study=ResearchStudy/[id]
```

Первый запрос возвращает группы исследования, в которых участвует пациент, как их показывает Портал пациента; второй - участников исследования.

**Создание**

```
POST [base]/ResearchSubject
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
    }
  }],
  "period": { "start": "2026-12-09" },
  "study": { "reference": "ResearchStudy/[id]" },
  "subject": { "reference": "Patient/[id]" },
  "consent": [{ "reference": "Consent/[id]" }]
}
```

**Обновление** (например, когда пациент выходит из группы): отправьте полный ресурс через `PUT [base]/ResearchSubject/[id]`, укажите `endDate` у записи `on-study` в `progress`, добавьте новую запись `progress` с `subjectState` `off-study`, установите `period.end` в дату выхода и добавьте заголовок `If-Match` с прочитанной версией, чтобы не перезаписать одновременное изменение.

ResearchSubject пока не указан в [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html); запросы выше используют стандартные параметры поиска FHIR R5.

### Связанные разделы

- [UZ Core Patient](StructureDefinition-uz-core-patient.html) &middot; [UZ Core Consent](StructureDefinition-uz-core-consent.html)
- [Как читать это руководство](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [Общие рекомендации](general-guidance.html)
