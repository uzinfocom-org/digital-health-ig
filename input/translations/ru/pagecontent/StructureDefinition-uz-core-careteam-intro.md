> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

UZ Core CareTeam описывает, кто участвует в оказании помощи пациенту и в какой период. На команду могут ссылаться [CarePlan](StructureDefinition-uz-core-careplan.html), [Encounter](StructureDefinition-uz-core-encounter.html) и [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html). Пациент указан в `subject`.

### Обязательные и поддерживаемые (Must Support) элементы данных

Элементы ниже должны всегда присутствовать (обязательные) или поддерживаться при наличии данных ([Must Support](must-support.html)). Система заполняет элементы Must Support при наличии данных и обрабатывает их при получении. Точные кардинальности, типы и терминологические привязки приведены в [описании профиля](#profile).

#### Обязательные элементы UZ Core CareTeam

В каждой команде указываются `status` и [пациент](StructureDefinition-uz-core-patient.html) в `subject`. Для каждого указанного участника требуется ссылка `member` на [Practitioner](StructureDefinition-uz-core-practitioner.html), [PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) или [Organization](StructureDefinition-uz-core-organization.html) и период `coveragePeriod` с началом `start`.

#### Поддерживаемые элементы UZ Core CareTeam

Система поддерживает статус команды, пациента, участников, ссылки на них и периоды участия. Указывайте `coveragePeriod.end`, когда известно окончание участия.

### Участие на заданную дату {#participation}

Период участия отдельного члена команды указывайте в `participant.coveragePeriod`, а период работы всей команды — в `CareTeam.period`. Участник считается действующим на заданную дату, если статус команды — `active`, а дата входит в его `coveragePeriod`. Обе границы [периода FHIR](https://hl7.org/fhir/R5/datatypes-definitions.html#Period) включаются. Если `end` отсутствует, участие продолжается с `start`, пока команда активна. Доступ к записям пациента регулируют отдельные политики доступа DHP.

### Пример {#careteam-example}

В [примере команды пациента](CareTeam-example-careteam-membership.html) команда активна на 1 декабря 2026 года. Роль врача участвует с 20 ноября без даты окончания, организация — с 1 ноября по 31 декабря. Участие другого врача закончилось 15 ноября.

Способы чтения и поиска команд приведены в разделе [Быстрый старт](#quick-start).
