> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Распространённые операции API для этого профиля. Для запросов требуется токен доступа JWT - см. раздел [Безопасность и аутентификация](api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](api-access.html#endpoints); `|` отделяет систему кодирования от значения и должен быть URL-кодирован как `%7C`.

**Чтение по серверному идентификатору**

```
GET [base]/Appointment/[id]
```

**Поиск записей**

```
GET [base]/Appointment?identifier=https://dhp.uz/fhir/core/sid/doc/uz/appointment%7Cdmed-6004649
GET [base]/Appointment?patient=Patient/[id]&status=booked&date=ge2026-11-02
GET [base]/Appointment?practitioner=PractitionerRole/[id]&date=ge2026-11-02&date=lt2026-11-03
GET [base]/Appointment?slot=Slot/[id]
```

Второй запрос находит предстоящие подтверждённые записи пациента; третий выводит записи одного врача за день.

**Создание**

```
POST [base]/Appointment
{
  "resourceType": "Appointment",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-appointment"]
  },
  "status": "booked",
  "start": "2026-11-02T09:30:00+05:00",
  "end": "2026-11-02T10:00:00+05:00",
  "slot": [{ "reference": "Slot/[id]" }],
  "subject": { "reference": "Patient/[id]" },
  "participant": [{
    "actor": { "reference": "Patient/[id]" },
    "status": "accepted"
  }]
}
```

**Обновление** (например, чтобы отменить запись): отправьте полный ресурс через `PUT [base]/Appointment/[id]`, установите `status` в `cancelled`, укажите `cancellationReason` и `cancellationDate` и добавьте заголовок `If-Match` с прочитанной версией.

Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html#Appointment1-4).

### Связанные разделы

- [UZ Core Slot](StructureDefinition-uz-core-slot.html) &middot; [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) &middot; [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html)
- [Путь пациента](workflow-patient-journey.html) &middot; [Must Support](must-support.html) &middot; [Общие рекомендации](general-guidance.html)
