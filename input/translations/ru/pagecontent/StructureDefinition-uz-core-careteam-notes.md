> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типовые варианты взаимодействия с API для данного профиля. Запросы требуют JWT-токена доступа - см. [Безопасность и аутентификация](api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](api-access.html#endpoints); `|` разделяет систему идентификатора и его значение и должен быть закодирован в URL как `%7C`. Ниже описаны планируемые операции с CareTeam в DHP.

**Чтение команды по серверному id**

```
GET [base]/CareTeam/[id]
```

**Поиск команд**

```
GET [base]/CareTeam?patient=[id]&status=active
GET [base]/CareTeam?patient=[id]&participant=Practitioner/[id],PractitionerRole/[id],Organization/[id]&status=active
```

Второй запрос находит активные команды, в которых участвует запрашивающий: перечислите все ссылки, которыми может быть указан запрашивающий, затем проверьте даты в результатах по [правилу участия](#participation).

**Создание новой команды**

```
POST [base]/CareTeam
{
  "resourceType": "CareTeam",
  "meta": { "profile": [ "https://dhp.uz/fhir/core/StructureDefinition/uz-core-careteam" ] },
  ...
}
```

**Обновление существующей команды**

```
PUT [base]/CareTeam/[id]
If-Match: W/"3"   # the ETag from your last read; 412 if it changed since
{
  "resourceType": "CareTeam",
  "id": "[id]",
  "meta": { "profile": [ "https://dhp.uz/fhir/core/StructureDefinition/uz-core-careteam" ] },
  ...
}
```

CareTeam пока не указан в [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html); запросы выше используют стандартные параметры поиска FHIR R5.

### Связанные разделы

- [Ограниченный доступ](restricted-access.html#treatment-relationship) &middot; [UZ Core EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html)
- [Рабочие процессы](workflows.html)
- [Как читать это руководство](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [Общие рекомендации](general-guidance.html)
