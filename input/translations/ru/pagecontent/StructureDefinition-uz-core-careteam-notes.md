> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Для запросов требуется токен доступа JWT. См. [Безопасность и аутентификация](api-access.html#security) и [Базовые URL серверов FHIR](api-access.html#endpoints), где указано значение `[base]`. Ниже описаны планируемые операции с CareTeam в DHP.

**Прочитать команду по идентификатору ресурса**

```http
GET [base]/CareTeam/[id]
```

**Найти активные команды для пациента и участника**

```http
GET [base]/CareTeam?patient=[id]&participant=[id]&status=active
```

Для `participant` указывайте ссылку с типом ресурса, например `PractitionerRole/[role-id]`. Проверьте даты и соответствие запрашивающего в найденных командах по [правилу участия](#participation).

**Создать команду**

```http
POST [base]/CareTeam
Content-Type: application/fhir+json
```

Передайте [пример CareTeam в JSON](#building-the-json), подставив данные пациента и участников.

**Обновить команду**

```http
PUT [base]/CareTeam/[id]
Content-Type: application/fhir+json
If-Match: W/"3"
```

Передайте ресурс CareTeam целиком, включая его `id`. В `If-Match` укажите ETag из последнего чтения. Если версия изменилась, FHIR вернёт `412 Precondition Failed`. Прочитайте актуальную версию и повторите изменение.

CareTeam пока не указан в [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html). В примерах поиска используются стандартные параметры FHIR R5.

### Связанные разделы

- [Ограниченный доступ](restricted-access.html#treatment-relationship)
- [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html)
