> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

UZ Core CareTeam описывает, кто участвует в оказании помощи пациенту и в какой период. На команду могут ссылаться, например, [CarePlan](StructureDefinition-uz-core-careplan.html), [Encounter](StructureDefinition-uz-core-encounter.html) и [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html). Пациент указан в `subject`.

### Обязательные и поддерживаемые (Must Support) элементы данных

Перечисленные ниже элементы либо обязательны, либо должны поддерживаться при наличии данных ([Must Support](must-support.html)). Не все из них обязательны. Система заполняет каждый элемент Must Support при наличии данных и обрабатывает его при получении. Точные кардинальности, типы и терминологические привязки приведены в [описании профиля](#profile).

#### Обязательные элементы UZ Core CareTeam

В каждой команде указываются `status` и ссылка на [пациента](StructureDefinition-uz-core-patient.html) в `subject`. Для каждого участника нужны ссылка `member` и период `coveragePeriod` с указанной датой начала в `start`. Расширение с причиной отсутствия даты не заменяет само значение.

#### Поддерживаемые элементы UZ Core CareTeam

- статус команды (`proposed`, `active`, `suspended`, `inactive`, `entered-in-error`)
- пациент в `subject` и общий период работы команды в `period`
- ссылки на участников и их периоды `coveragePeriod` с датой окончания, если она известна

### Участие на заданную дату {#participation}

Участие считается действующим на заданную дату, если статус команды — `active`, а дата входит в `participant.coveragePeriod` и в `CareTeam.period`, когда период команды указан. Обе указанные границы [периода FHIR](https://hl7.org/fhir/R5/datatypes-definitions.html#Period) включаются. Если `end` участника отсутствует, участие продолжается с `start`, пока команда активна и дата входит в её период работы, если он указан.

По планируемым правилам DHP действующее участие создаёт [лечебную связь](restricted-access.html#treatment-relationship), когда запрашивающий соответствует ссылке `member` по одному из следующих правил.

- `Practitioner` соответствует указанному медицинскому работнику.
- `PractitionerRole` соответствует запросу, если запрос делает указанный в роли медработник, действующий от имени указанной в ней организации. Роль без `organization` не даёт основания для доступа.
- `Organization` соответствует медицинским работникам, действующим от имени этой организации с ролью, которая позволяет получить доступ.

Ссылки на `Patient`, `RelatedPerson` и вложенную `CareTeam` позволяют указать других участников помощи. Для определения лечебной связи через CareTeam DHP использует три правила выше. Доступные записи и операции определяются применимой политикой доступа.

### Пошаговое построение JSON {#building-the-json}

#### Указать планируемую команду

```json
{
  "resourceType": "CareTeam",
  "language": "uz",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-careteam"]
  },
  "status": "proposed",
  "subject": { "reference": "Patient/example-salim" }
}
```

Команду со статусом `proposed` можно описать до назначения участников. В `subject` укажите ссылку на `Patient`.

#### Добавить медицинского работника в его организации

```json
{
  "resourceType": "CareTeam",
  "language": "uz",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-careteam"]
  },
  "status": "active",
  "subject": { "reference": "Patient/example-salim" },
  "participant": [
    {
      "member": { "reference": "PractitionerRole/example-practitionerrole-freetext" },
      "coveragePeriod": { "start": "2026-11-20" }
    }
  ]
}
```

В активной команде участник указан ссылкой на `PractitionerRole`. DHP учитывает организацию, указанную в этой роли. Период участия открыт.

#### Указать период команды и других участников

```json
{
  "resourceType": "CareTeam",
  "language": "uz",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-careteam"]
  },
  "status": "active",
  "subject": { "reference": "Patient/example-salim" },
  "period": { "start": "2026-10-01", "end": "2026-12-31" },
  "participant": [
    {
      "member": { "reference": "PractitionerRole/example-practitionerrole-freetext" },
      "coveragePeriod": { "start": "2026-11-20" }
    },
    {
      "member": { "reference": "Practitioner/example-internist" },
      "coveragePeriod": { "start": "2026-10-01", "end": "2026-11-15" }
    },
    {
      "member": { "reference": "Organization/xonobod-medical-association" },
      "coveragePeriod": { "start": "2026-11-01", "end": "2026-12-31" }
    }
  ]
}
```

На 1 декабря 2026 года роль врача и организация остаются действующими участниками. Участие терапевта закончилось 15 ноября. На 1 января 2027 года общий период команды уже закончился, хотя в ресурсе по-прежнему указан статус `active`.

См. [полный пример команды пациента](CareTeam-example-careteam-membership.html) и [Быстрый старт](#quick-start).
