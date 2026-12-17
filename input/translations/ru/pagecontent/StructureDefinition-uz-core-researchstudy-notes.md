> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Распространённые операции API для этого профиля. Для запросов требуется токен доступа JWT - см. раздел [Безопасность и аутентификация](api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](api-access.html#endpoints); `|` отделяет систему кодирования от значения и должен быть URL-кодирован как `%7C`.

**Чтение по серверному идентификатору**

```
GET [base]/ResearchStudy/[id]
```

**Поиск исследований**

```
GET [base]/ResearchStudy?status=active&progress-state=http://hl7.org/fhir/research-study-status%7Crecruiting
GET [base]/ResearchStudy?identifier=[system]%7C[value]
```

Первый запрос возвращает исследования, которые Портал пациента показывает пациентам: активные и с открытым набором. Он использует параметр поиска UZ Core [progress-state](SearchParameter-uz-core-researchstudy-progress-state.html), так как в базовом FHIR R5 поиск по `progressStatus.state` есть только в составных параметрах, например `progress-status-state-actual`. Параметр учитывает только текущее состояние набора (запись с `actual` = `true` и без `period.end`), поэтому исследования, набор в которые уже закрыт, не возвращаются.

**Создание**

```
POST [base]/ResearchStudy
{
  "resourceType": "ResearchStudy",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchstudy"]
  },
  "language": "uz",
  "title": "[study name]",
  "status": "active",
  "progressStatus": [{
    "state": {
      "coding": [{
        "system": "http://hl7.org/fhir/research-study-status",
        "code": "recruiting"
      }]
    },
    "actual": true,
    "period": { "start": "[date recruitment opened]" }
  }],
  "descriptionSummary": "[who the study is for and what participation gives]",
  "relatedArtifact": [{
    "type": "depends-on",
    "classifier": [{
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/research-study-artifact-cs",
        "code": "questionnaire"
      }]
    }],
    "resource": "[questionnaire url]|[version]"
  }, {
    "type": "depends-on",
    "classifier": [{
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/research-study-artifact-cs",
        "code": "consent-text"
      }]
    }],
    "resourceReference": { "reference": "DocumentReference/[id]" }
  }]
}
```

**Обновление** (например, чтобы исправить описание): отправьте полный ресурс через `PUT [base]/ResearchStudy/[id]` и добавьте заголовок `If-Match` с прочитанной версией, чтобы не перезаписать одновременное изменение.

**Закрытие набора**: прочитайте исследование, задайте `period.end` текущей записи `recruiting` в `progressStatus`, добавьте запись `closed-to-accrual` с `actual` = `true` и `period.start` и отправьте полный ресурс через `PUT` с `If-Match`, как выше.

ResearchStudy пока не указан в [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html); запросы выше используют стандартные параметры поиска FHIR R5 и параметр поиска UZ Core `progress-state`.

### Связанные разделы

- [UZ Core Questionnaire](StructureDefinition-uz-core-questionnaire.html)
- [Как читать это руководство](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [Общие рекомендации](general-guidance.html)
