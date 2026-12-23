# Руководство по моделированию национальных профилей Узбекистана

## 1) Назначение и область применения

Данное руководство описывает подходы и методики создания национальных профилей FHIR ресурсов, адаптированных к требованиям здравоохранения Узбекистана используя HL7 FHIR R5.

## 2) Конвенции именования

### 2.1 Общие принципы именования

Все артефакты в национальных профилях должны следовать единым конвенциям именования для обеспечения консистентности и поддерживаемости кода.

### 2.2 Именование профилей

Каждый национальный профиль должен следовать единой структуре:

```fsh
Profile: UZCoreCondition
Parent: Condition
Id: uz-core-condition
Title: "UZ Core Condition"
Description: "Uzbekistan Core Condition profile, used for documenting a patient's clinical symptoms, conditions, and their characteristics"
```

**Конвенции для профилей:**
- **Profile**: `UZCore[ResourceName]` (например, `UZCorePatient`, `UZCoreObservation`)
- **Parent**: Соответствующий базовый FHIR ресурс
- **Id**: `uz-core-[resourcename]` в нижнем регистре, имя ресурса одним словом (например, `uz-core-medicationrequest`)
- **Title**: `"UZ Core [ResourceName]"`
- **Description**: `"Uzbekistan Core [ResourceName] profile, used to [описание назначения]"`

**Описание профиля:**

Профиль UZ Core - национальный профиль своего ресурса для всей Республики, а не профиль одной системы или одного процесса. В Description сначала укажите общее назначение ресурса, а затем приведите текущие сценарии использования как примеры после "such as":

```fsh
Description: "Uzbekistan Core Communication profile, used to record information conveyed to patients, practitioners or organizations, such as a public health alert shown to patients in the Patient Portal"
```

**Неправильно:** `"Uzbekistan Core Communication profile, used to record a public health alert shown to patients in the Patient Portal"` - описание сводит профиль к первому сценарию, и для следующего (например, напоминания о приёме) кажется, что нужен отдельный профиль.

**Имена ресурсов из нескольких слов:**

Имя FHIR-ресурса пишется ровно так, как его пишет спецификация FHIR — одним словом в CamelCase. Пробел в шаблонах выше отделяет только префикс (`UZ Core`, `Uzbekistan Core`), а не части имени ресурса.

| Ресурс | Profile | Title | Description |
|---|---|---|---|
| `MedicationRequest` | `UZCoreMedicationRequest` | `"UZ Core MedicationRequest"` | `"Uzbekistan Core MedicationRequest profile, used to ..."` |
| `ClaimResponse` | `UZCoreClaimResponse` | `"UZ Core ClaimResponse"` | `"Uzbekistan Core ClaimResponse profile, used to ..."` |
| `PractitionerRole` | `UZCorePractitionerRole` | `"UZ Core PractitionerRole"` | `"Uzbekistan Core PractitionerRole profile, used to ..."` |

**Неправильно:** `Title: "UZ Core Medication Request"`, `Description: "Uzbekistan Core Claim Response profile, ..."` — имя ресурса разделено на два слова.

В `Id` имя ресурса тоже пишется одним словом, в нижнем регистре; дефис отделяет только префикс `uz-core-`: `uz-core-medicationrequest`, `uz-core-claimresponse`, `uz-core-practitionerrole`, `uz-core-inventoryitem`. Так уже названы `uz-core-auditevent`, `uz-core-episodeofcare`, `uz-core-healthcareservice`, `uz-core-relatedperson`, `uz-core-servicerequest`, `uz-core-activitydefinition` и `uz-core-medicationrequest`.

**Существующие исключения — не исправлять:** эти профили опубликованы с `Id`, в котором слова имени ресурса разделены дефисами:

`uz-core-practitioner-role`, `uz-core-questionnaire-response`, `uz-core-allergy-intolerance`, `uz-core-immunization-recommendation`, `uz-core-adverse-event`, `uz-core-plan-definition`, `uz-core-diagnostic-report`, `uz-core-laboratory-observation-definition`, `uz-core-medication-dispense`, `uz-core-claim-response`, `uz-core-biologically-derived-product`, `uz-core-supply-request`, `uz-core-supply-delivery`

Их канонические URL уже опубликованы, поэтому переименование сломает ссылки у разработчиков и адреса страниц IG. Оставьте их как есть; правило одного слова действует для новых профилей.

### 2.3 Именование файлов

**Исходные Excel-файлы:** В `input/excel/` храните только последнюю версию каждого файла. Исторические версии не коммитятся.

**Основные профили:**
- Формат: `UZCore[ResourceName].fsh`
- Примеры: `UZCorePatient.fsh`, `UZCoreCondition.fsh`, `UZCoreObservation.fsh`

**Терминологические артефакты:**
- CodeSystem: `[PurposeName]CS.fsh` (например, `ClinicalStatusCS.fsh`)
- ValueSet: `[PurposeName]VS.fsh` (например, `ClinicalStatusVS.fsh`)

**Специальные файлы:**
- `Extensions.fsh` - все расширения
- `Aliases.fsh` - все псевдонимы
- `Rulesets.fsh` - наборы правил

### 2.4 Канонические URL артефактов

Все артефакты должны использовать стандартизированные шаблоны URL:

| Тип артефакта | Шаблон URL |
|---------------|------------|
| **Profile** | `https://dhp.uz/fhir/core/StructureDefinition/{id}` |
| **Extension** | `https://dhp.uz/fhir/core/StructureDefinition/{id}` |
| **CodeSystem** | `https://terminology.dhp.uz/fhir/core/CodeSystem/{id}` |
| **ValueSet** | `https://terminology.dhp.uz/fhir/core/ValueSet/{id}` |

**Важно:**
- Всегда используйте `https://` (не `http://`)
- Домен `dhp.uz` — для профилей и расширений
- Домен `terminology.dhp.uz` — для терминологических артефактов (CodeSystem, ValueSet)

### 2.5 Именование расширений (Extensions)

**Структура именования Extensions:**
```fsh
Extension: DiagnosisType
Id: diagnosis-type
Title: "Diagnosis Type"
Description: "Extension to differentiate the diagnosis type"
Context: Condition
```

**Конвенции для Extensions:**
- **Extension name**: CamelCase, описательное имя
- **Id**: `[purpose-name]` в нижнем регистре с дефисами
- **Title**: Человекочитаемое название в Title Case
- **Context**: Используйте ключевое слово `Context:` для указания контекста применения расширения. Для нескольких контекстов перечислите их через запятую:

```fsh
Context: Patient.gender, RelatedPerson.gender, Practitioner.gender
```

### 2.6 Именование инвариантов

**Формат именования инвариантов:**
- Для ресурсов: `uzcore-[resource-abbreviation]-[number]`
- Для расширений: `uzcore-[extension-purpose]-[number]`
- Примеры:
  - Ресурсы: `uzcore-con-1`, `uzcore-pat-1`, `uzcore-obs-1`
  - Расширения: `uzcore-gender-other-1`, `uzcore-diagnosis-type-1`

```fsh
* obeys uzcore-con-1
* ^constraint[0].key = "uzcore-con-1"
* ^constraint[=].severity = #error
* ^constraint[=].human = "Condition must have either a code or a bodySite"
* ^constraint[=].expression = "code.exists() or bodySite.exists()"
```

### 2.7 Именование поисковых параметров

**Формат для национальных поисковых параметров:**
**Конвенции:**
- **Id**: `uz-core-[resource]-[parameter-name]` в нижнем регистре с дефисами
- **Name**: PascalCase с префиксом UZ

```fsh
SearchParameter: uz-core-condition-diagnosis-type
Id: uz-core-condition-diagnosis-type
* name = "UZConditionDiagnosisType"
* description = "Search for conditions by diagnosis type"
```

### 2.8 Системы идентификаторов

Все системы идентификаторов (`Identifier.system`) строятся по шаблону со страницы [Identifiers](https://dhp.uz/fhir/core/identifiers.html):

```
https://dhp.uz/fhir/core/sid/{namespace}/{country}/{type}[/subtype]
```

- Сегмент `namespace` обязателен. Выбирайте его по тому, что идентифицируется, а не по тому, кто присваивает идентификатор: номер случая, записи или документа относится к `doc`, даже если его выдаёт организация. Номер продукта (например, единицы продукта крови) относится к `prd`; если номер выдаёт внешний реестр с собственным URI системы (например, Asl Belgisi или uzpharminfo.uz для лекарственных средств), используйте этот URI.
- Прежде чем создавать систему, проверьте [IdentifierDomainCS](https://dhp.uz/fhir/core/CodeSystem-identifier-domain-cs.html) и NamingSystem ядра. Если система уже есть, используйте её: ПИНФЛ - всегда `https://dhp.uz/fhir/core/sid/pid/uz/ni`, отдельная система или NamingSystem для него не создаётся.
- Для каждой новой системы создайте NamingSystem с `kind = #identifier`, этим URI в `uniqueId.value` и составом значения в `description`.
- Значение должно указывать на один объект в пределах системы по всей платформе, а не только у выдавшего его источника. Если источник уже включает в номер то, что делает его уникальным (эмитент, регион, год), значение используется как есть: номер карты вызова скорой помощи `01.CM1376/26` содержит код региона и год. Если номера уникальны только у одного эмитента, система ограничивается этим эмитентом, как `https://dhp.uz/fhir/core/sid/pid/uz/prn/{soliq-id}/mrt` на странице [Identifiers](https://dhp.uz/fhir/core/identifiers.html), вместо добавления к номеру собственного префикса.
- Идентификатор без системы не идентифицирует ничего: каждый `Identifier` передаётся вместе с `system`. В профиле система фиксируется в слайсе (`system 1..1` и `system = ...`), в примерах заполняется всегда, а в таблицах сопоставления указывается рядом со значением.
- Правило действует и для руководств, построенных на UZ Core. Используйте только пространства имён, перечисленные на странице [Identifiers](https://dhp.uz/fhir/core/identifiers.html); новые пространства имён не создаются.

Если новое пространство имён кажется необходимым, сначала проверьте его:
- Подходит ли существующее пространство имён, если выбирать по тому, что идентифицируется?
- Есть ли уже система для этого в IdentifierDomainCS или NamingSystem ядра?

Только если пространство имён проходит проверку, его сначала добавляют в UZ Core - на страницу Identifiers (en/ru/uz), в IdentifierDomainCS и в NamingSystem - и используют в зависимых руководствах только после слияния этого изменения.

## 3) Конвенции слайсинга

### 3.1 Основные принципы слайсинга

Слайсинг используется для разделения массивов элементов на подмножества с определёнными характеристиками. При создании слайсов в национальных профилях следуйте этим принципам:

**Типы дискриминаторов:**: использовать по потребности.

**Правила слайсинга:**  `#open` - дополнительные слайсы разрешены, рекомендуется по умолчанию

### 3.2 Конвенции именования слайсов

- Имена слайсов должны быть в lower camelCase (согласно FSH best practice)
- Используйте описательные имена, отражающие назначение слайса
- Примеры имен слайсов: `problemListItem`, `encounterDiagnosis`, `primaryAsserter`

### 3.3 Примеры слайсинга

**Слайсинг идентификаторов (Patient.identifier) из UZCorePatient:**

```fsh
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Способы идентификации пациента"
* identifier ^slicing.ordered = false
* identifier contains
    nationalId 0..1 MS and
    passportLocal 0..1 MS and
    passportInternational 0..1 MS and
    birthCertificate 0..1 MS and
    driversLicense 0..1 MS

* identifier[nationalId]
  * ^short = "PINFL of the patient"
  * system 1..1 MS
  * system = $nationaluniqueID
  * type 1..1 MS
  * type = $identifier-type#NI "National unique individual identifier"
  * use = #official
  * value 1..1 MS

* identifier[passportLocal]
  * system 1..1 MS
  * system = $passport-local
  * type 1..1 MS
  * type = $identifier-type#PPN "Passport number"
  * use = #official
  * value 1..1 MS
```

**Ключевые элементы:**
- `discriminator.type = #value` - различение по точному значению
- `discriminator.path = "system"` - различение по полю system
- `rules = #open` - разрешены дополнительные слайсы
- `ordered = false` - порядок слайсов не важен
- Каждый слайс имеет четкое назначение и ограничения


## 4) Правила профиля (кардинальности, MustSupport, связки)

При определении правил профиля необходимо учитывать следующие принципы:

- **MustSupport (MS)**: Все элементы, которые должны поддерживаться всеми системами в Узбекистане, должны быть помечены как MS. Подробное описание MustSupport можно найти в [документации](https://build.fhir.org/ig/uzinfocom-org/digital-health-ig/en/api-access.html#must-support).
- **Кардинальности**: Указывайте кардинальности элементов только если они отличаются от базового FHIR ресурса. Если кардинальность совпадает с базовым ресурсом, не дублируйте эту информацию.
- **Связки**: При указании связки с ValueSet всегда явно указывайте силу связки (`required`, `extensible`, `preferred` или `example`). Используйте `required` связку для обязательных элементов с фиксированным набором значений. Используйте `extensible` связку когда разрешены дополнительные коды. Используйте `preferred` связку когда DHP не может или не хочет принудительно применять определённые коды, но даёт рекомендацию по их использованию. Используйте `example` связку когда ValueSet служит только примером без какой-либо рекомендации. **Предупреждение**: если использовать `extensible` связку, валидатор не сможет различить опечатки от новых допустимых кодов.
- **Сужение базовых ValueSet**: Не сужайте ValueSet, к которому элемент привязан в базовом FHIR, до подмножества его кодов, если нет конкретной причины запретить остальные. Такое сужение делает невалидными корректные ресурсы и требует менять ValueSet при каждом новом сценарии. Чтобы добавить переводы, включайте весь базовый набор вместе с supplement.
- **Связки повторяющихся элементов**: Не привязывайте ValueSet со связкой `required` или `extensible` к повторяющемуся кодируемому элементу (`0..*`, `1..*`) целиком: связка действует на каждое повторение и не даёт добавить рядом коды из других систем. Создайте открытый слайс и привяжите ValueSet к нему.
- **Инварианты**: Не используйте инвариант для того, что выражается средствами профиля: кардинальностью, фиксированным значением, связкой (в том числе на слайсе) или ограничением типа и цели ссылки. Ограничения профиля видны в формальных представлениях и проверяются валидатором напрямую. Инвариант добавляется, только когда правило нельзя выразить этими средствами, например «должен присутствовать code или bodySite».
- **Дополнительные связки (Additional Bindings)**: Используйте `^binding.additional` когда есть возможность объединить несколько профилей в один. Это позволяет указать разные ValueSet для разных контекстов использования одного элемента. Пример из UZCoreSocioeconomicObservation:

```fsh
* value[x] from BenefitsVS (example)
  * ^binding.additional[+].purpose = #required
  * ^binding.additional[=].valueSet = Canonical(BenefitsVS)
  * ^binding.additional[=].usage.code = $socieeconomic-observation#Observation.code
  * ^binding.additional[=].usage.valueCodeableConcept = $sct#1303306008 "Eligible for benefit"
  * ^binding.additional[+].purpose = #required
  * ^binding.additional[=].valueSet = Canonical(EducationVS)
  * ^binding.additional[=].usage.code = $socieeconomic-observation#Observation.code
  * ^binding.additional[=].usage.valueCodeableConcept = $sct#105421008 "Educational achievement"
```

В этом примере один профиль UZCoreSocioeconomicObservation используется для наблюдений о льготах, образовании, профессии и социальном статусе — каждый с соответствующим ValueSet в зависимости от типа наблюдения, вместо создания четырёх отдельных профилей.

- **Целевые профили ссылок (Reference и Canonical)**: Если для целевого ресурса ссылки существует национальный профиль UZ Core, ограничивайте ссылку этим профилем через `only Reference(...)`, а не базовым ресурсом FHIR. Базовый ресурс оставляйте только если национального профиля для него нет. То же правило применяется к каноническим ссылкам (`only Canonical(...)`). Благодаря этому IG Publisher отображает ссылки на страницы национальных профилей, а валидатор проверяет, что целевые ресурсы соответствуют требованиям UZ Core. Пример из UZCoreObservation:

```fsh
// UZ Core профили существуют — указываем их
* performer only Reference(UZCorePractitioner or UZCorePractitionerRole or UZCoreOrganization)
* encounter only Reference(UZCoreEncounter)
```

## 5) Терминологические артефакты

Везде, где это возможно, используйте коды из международных стандартов (SNOMED CT, LOINC, МКБ-10, МКБ-11, ATC, UCUM, терминологии HL7 и других), а не локальные коды. Стандартный код более интероперабелен, чем локальный: локальный код для обмена данными за пределами платформы требует сопоставления через ConceptMap.

Поэтому каждый локальный код должен проходить проверку: прежде чем добавить концепт в оригинальную CodeSystem (или оставить уже существующий), найдите стандартный код с тем же значением и, если он есть, используйте его вместо локального.

Локальный код допустим только тогда, когда эквивалентного стандартного концепта нет: стандартный концепт шире или уже по значению либо отсутствует вовсе (например, национальные административные категории). Если стандарт покрывает только часть списка, ValueSet может сочетать стандартные и локальные коды - локальными остаются только непокрытые концепты.

Когда вы сопоставляете каталог другой системы (например, DMED), сопоставляйте каждый её код с тем кодом, который уже есть в национальном ValueSet для этого концепта, стандартным или локальным, и добавляйте новый локальный код, только если такого нет. Если в каталоге несколько кодов для одного концепта, сопоставляйте их все с одним кодом, чтобы платформа получала один код без дубликатов. Код, который добавляет только область тела, препарат, аппарат или число сеансов, сопоставляется с общим концептом как `source-is-narrower-than-target`.

Каждый концепт SNOMED CT берите из иерархии, подходящей элементу, - её показывает семантический тег в полном названии концепта: элемент-продукт, например `BiologicallyDerivedProduct.productCode`, получает `789265003` "Albumin human only product" `(medicinal product)`, а не вещество `789261007` "Albumin human" `(substance)`.

### 5.1 Почему нужен supplement для CodeSystem и ValueSet

При создании национальных профилей часто возникает необходимость локализации терминологий. Создание **supplement** к существующим CodeSystem HL7 (например, `condition-clinical` для профиля Condition) позволяет:

- Добавить локальные переводы (RU/UZ) без дублирования исходного набора кодов.
- Сохранить совместимость с международными профилями, продолжая использовать канонические коды HL7.
- Избежать конфликтов при обновлении HL7-терминологий, так как supplement не меняет структуру исходной код‑системы, а лишь расширяет её описания.

Далее приведены пошаговые действия по созданию supplement, за которыми следуют конкретные FSH‑примеры.

**Как создавать supplement:**

Для стандартизации процесса создания supplement используйте существующие RuleSets из файла `Rulesets.fsh`:

- `SupplementCodeSystemDraft` - для черновых версий supplement
- `SupplementCodeSystem` - для активных версий supplement

Следуйте этим шагам:

1. Определите локальную CodeSystem с использованием соответствующего RuleSet.
2. Добавьте переводы дисплеев на нужных языках (RU/UZ).
3. Создайте локальный ValueSet, который включает и оригинальную систему, и ваш supplement.

**Важно:** Версия supplement должна отражать версию оригинальной CodeSystem, которую он дополняет. Это единственный случай, когда версия должна быть указана явно — оригинальные CodeSystem и все ValueSets не должны иметь явной версии, так как она автоматически наследуется от версии IG. Версия supplement при этом обязана быть в формате SemVer — см. следующий раздел.

### Требование к формату версии терминологий

Если версия терминологического артефакта указывается явно (например, в supplement), она должна быть в формате **SemVer**: `MAJOR.MINOR.PATCH` (например, `5.0.0`).

FHIR технически допускает указывать версию CodeSystem в другом формате, например в виде даты (`20042026`). Однако такая версия не должна использоваться: система обработки терминологий платформы DHP ожидает именно SemVer-формат и не сможет корректно распознать версию в формате даты.

**Правильно:**

```fsh
* ^version = "5.0.0"
```

**Неправильно:**

```fsh
* ^version = "20042026"
```

**Важно:** требование распространяется на все терминологические артефакты — CodeSystem, ValueSet, ConceptMap и другие.

**Кодирование не-SemVer версий оригинальных систем.** У внешних терминологий идентификаторы релизов часто не в формате SemVer. Так как версия supplement должна отражать релиз оригинальной системы и одновременно быть SemVer, такие идентификаторы кодируются по следующим правилам:

| Оригинальный релиз | SemVer-версия supplement | Правило |
|---|---|---|
| `2026-01` (SNOMED CT) | `2026.1.0` | год.месяц.0 |
| `20210222` (дата YYYYMMDD) | `2021.2.22` | год.месяц.день |
| `2.82` (LOINC), `2.9` (HL7 v2) | `2.82.0`, `2.9.0` | добавить `.0` |
| `2025` (ATC) | `2025.0.0` | добавить `.0.0` |

### Создание оригинальных CodeSystems

Для создания собственных (не-supplement) CodeSystems используйте соответствующие RuleSets из файла `Rulesets.fsh`:

- `OriginalCodeSystemDraft` - для черновых версий оригинальных CodeSystems
- `OriginalCodeSystem` - для активных версий оригинальных CodeSystems

**Важно:**
- В оригинальных CodeSystems не указывайте версию явно — она автоматически наследуется от версии IG.
- В оригинальных CodeSystems язык по умолчанию — узбекский (`#uz`), поэтому добавляются переводы на русский и английский языки.
- В supplements язык по умолчанию — английский (`#en`), поэтому добавляются переводы на русский и узбекский языки.

**Лучшие практики качества CodeSystems:**

При создании CodeSystems следуйте методологии обеспечения качества терминологий согласно [чек-листу обеспечения качества терминологий](terminology-quality-checklist.md) ([источник](https://doi.org/10.5281/zenodo.14609494)).

**Конвенции иерархических CodeSystems:**

При создании иерархических CodeSystems соблюдайте следующие правила:

- **Разделение родительских и дочерних кодов**: родительские коды НЕ ДОЛЖНЫ присутствовать в дочерних кодах
- **Отдельные пространства имен**: родительские и дочерние коды должны использовать отдельные схемы именования
- **Запрет на встраивание**: дочерние коды НЕ МОГУТ включать в себя родительские коды

**Примеры правильного именования:**
- Родительские коды: `AAA`, `AAB`, `AAC` (количество букв зависит от ожидаемого количества категорий)
- Дочерние коды: `1`, `2`, `3` (независимо от иерархии, в которой они находятся)

**Неправильно:** Если родительский код `A`, то дочерний код `A1` недопустим (встраивает родительский код)

**Установка родительских связей:**

Для определения иерархических отношений используйте свойство `parent`:

```fsh
* property[0].code = #parent
* property[=].uri = "http://hl7.org/fhir/concept-properties#parent"
* property[=].type = #code

* concept[0] = #AAA "Категория A"
* concept[+] = #1 "Подкатегория 1"
  * property[0].code = #parent
  * property[=].valueCode = #AAA
* concept[+] = #2 "Подкатегория 2"
  * property[0].code = #parent
  * property[=].valueCode = #AAA
```

**Пример оригинальной CodeSystem:**

```fsh
CodeSystem: DiagnosisTypeCS
Id: diagnosis-type-cs
Title: "Diagnosis type"
Description: "Diagnosis types in Uzbekistan"
* insert OriginalCodeSystemDraft(diagnosis-type-cs)

* #gencl-0001-00001 "Yo'naltiruvchi muassasaning tashxisi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Диагноз направившего учреждения"
  * ^designation[+].language = #en
  * ^designation[=].value = "Diagnosis of the referring institution"
```

**Вывод кодов из употребления:**

Код, который уже вошёл в релиз, нельзя удалять или переиспользовать с другим значением, так как системы уже хранят и передают его. Вместо этого задайте его свойство `status`, выбрав значение в зависимости от того, можно ли ещё использовать код в новых данных:

- `retired` - в новых данных код использовать нельзя. Также задайте свойству `inactive` значение `true` и укажите дату в `retirementDate`. Код остаётся в CodeSystem, чтобы сохранённые данные можно было прочитать.
- `deprecated` - код ещё можно использовать в переходный период, например пока отправители переходят на замену. Укажите дату в `deprecationDate`; код остаётся допустимым и проходит валидацию с предупреждением, а в одном из следующих релизов выводится из употребления.

Если код заменяется другим, назовите заменяющий код в свойстве `comment`. Вывод из употребления кода, который системы уже передают, записывайте в changelog в категорию *Breaking changes*, остальные изменения - в *Changed*. Код, который ещё не входил ни в один релиз, можно просто удалить.

```fsh
* ^property[0].code = #status
* ^property[=].uri = "http://hl7.org/fhir/concept-properties#status"
* ^property[=].type = #code
* ^property[+].code = #inactive
* ^property[=].uri = "http://hl7.org/fhir/concept-properties#inactive"
* ^property[=].type = #boolean
* ^property[+].code = #retirementDate
* ^property[=].uri = "http://hl7.org/fhir/concept-properties#retirementDate"
* ^property[=].type = #dateTime
* ^property[+].code = #comment
* ^property[=].uri = "http://hl7.org/fhir/concept-properties#comment"
* ^property[=].type = #string

* #gencl-0001-00002 "Eskirgan tashxis turi"
  * ^property[0].code = #status
  * ^property[=].valueCode = #retired
  * ^property[+].code = #inactive
  * ^property[=].valueBoolean = true
  * ^property[+].code = #retirementDate
  * ^property[=].valueDateTime = "2026-12-07"
  * ^property[+].code = #comment
  * ^property[=].valueString = "Replaced by gencl-0001-00003"
```

Выведенный из употребления код отклоняется, только если ValueSet исключает неактивные коды через `compose.inactive = false`; иначе терминологические серверы по-прежнему включают его, а валидатор выдаёт лишь предупреждение. SUSHI отбрасывает этот элемент, поэтому такой ValueSet пишется в JSON в `input/vocabulary/`; FSH по-прежнему ссылается на него по имени, так как SUSHI загружает эти файлы:

```json
"compose": {
  "inactive": false,
  "include": [{ "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/diagnosis-type-cs" }]
}
```

### 5.2 Пример FSH для ClinicalStatusCS (на примере Condition)

```fsh
CodeSystem: ClinicalStatusCS
Id: clinical-status-cs
Title: "Clinical status translations"
Description: "Clinical status supplement with translations in Uzbek and Russian"
* insert SupplementCodeSystemDraft(clinical-status-cs, $condition-clinical, 3.0.0)

* #active
  * ^designation[0].language = #ru
  * ^designation[=].value = "Активный"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Faol"
```

### 5.3 Пример FSH для ClinicalStatusVS (на примере Condition)

При создании ValueSets, которые включают коды из supplement CodeSystems, необходимо добавить специальное расширение. ValueSets, использующие только оригинальные коды, не требуют этого расширения.

```fsh
ValueSet: ClinicalStatusVS
Id: clinical-status-vs
Title: "Clinical status"
Description: "Clinical statuses"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/clinical-status-vs"
* ^status = #active
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(ClinicalStatusCS)
* include codes from system $condition-clinical

```

**Важно:**
- Расширение `valueset-supplement` необходимо только для ValueSets, которые включают коды из supplement CodeSystems. Для ValueSets с только оригинальными кодами это расширение не требуется.
- При использовании supplement CodeSystems в ValueSet необходимо включать коды из **оригинальной** CodeSystem (например, `$condition-clinical`), а не из supplement CodeSystem. Расширение `valueset-supplement` указывает на supplement, который предоставляет переводы к оригинальным кодам.

**Title и Description supplement и ValueSet:**

Supplement и ValueSet над ним называют одно и то же понятие, поэтому их Title и Description строятся по одному шаблону:

| Артефакт | Title | Description |
|---|---|---|
| Supplement CodeSystem | `"[Понятие] translations"` | `"[Понятие] supplement with translations in Uzbek and Russian"` |
| ValueSet | `"[Понятие]"` | `"[Понятие во множественном числе]"` |

Например, для категорий изделий: `"Device category translations"` / `"Device category supplement with translations in Uzbek and Russian"` и `"Device category"` / `"Device categories"`.

- Пишите Title с заглавной буквы только в первом слове (sentence case); имена FHIR-ресурсов (например, `AdverseEvent`) пишутся как в спецификации.
- Не добавляйте к Title тип артефакта: `"Code System"`, `"Value Set"`, `"CS"`, `"VS"`, `"Supplement CodeSystem"`. Тип уже виден на странице артефакта.
- Не перечисляйте коды в Description: список кодов показан на странице артефакта и устаревает при изменении системы.
- Существующие артефакты с другими Title приводите к шаблону, когда меняете их. Title и Description не входят в канонический URL, поэтому их изменение ничего не ломает.

### 5.4 Почему и как создавать Extensions

При создании национальных профилей часто требуются дополнительные атрибуты, которые отсутствуют в базовых ресурсах FHIR. В таких случаях создаются **Extensions**. Например, для профиля Condition может потребоваться «Тип диагноза» (первичный, направившего учреждения, уточнённый и т.д.). Расширения позволяют:

- Добавить новые данные, не нарушая совместимость с базовой спецификацией.
- Учитывать национальные требования, обеспечивая обмен необходимой информацией.

**Сначала стандартные расширения.** Прежде чем создавать собственное расширение, пройдите по порядку:

1. Убедитесь, что в базовом ресурсе нет подходящего элемента.
2. Проверьте [реестр расширений HL7 FHIR](https://hl7.org/fhir/extensions/extension-registry.html) (пакет `hl7.fhir.uv.extensions`). Если там есть подходящее расширение, используйте его и добавьте для него Alias в `Aliases.fsh` (как `$translation-extension`). Например, если в ресурсе нет элемента для места проведения события, используйте стандартное `event-location`, а не собственное расширение для той же цели.
3. Если стандартного расширения нет, поищите расширения, определённые сообществом, в [реестре XIG](https://packages2.fhir.org/xig?offset=0&type=ext). Если найдётся расширение с нужной семантикой, подходящим контекстом и типом значения, переиспользуйте его.
4. Собственное расширение DHP создавайте только когда ни стандартного, ни подходящего расширения сообщества нет. Моделируйте его с той же семантикой (структура, типы данных), что и у ближайшего существующего расширения: так расширения останутся совместимыми и дальнейшая интеграция будет проще.

Ниже показаны основные шаги и сразу после них — пример FSH.

**Как:**

1. Создайте отдельный файл FSH для Extension, определив его ID, название, canonical URL и описание.
2. Определите тип данных (в нашем случае `CodeableConcept`).
3. Создайте CodeSystem (`DiagnosisTypeCS`) с нужными кодами и переводами.
4. Создайте ValueSet (`DiagnosisTypeVS`), включающий коды из созданного CodeSystem.
5. В профиле (`UZCoreCondition`) укажите Extension с биндингом на этот ValueSet.

> **Примечание:** все Extensions сохраняются в отдельном файле `Extensions.fsh`.

**Пример FSH для Extension (DiagnosisType для Condition):**

```fsh
Extension: DiagnosisType
Id: diagnosis-type
Title: "Diagnosis Type"
* ^url = "https://dhp.uz/fhir/core/StructureDefinition/diagnosis-type"
Context: Condition
* valueCodeableConcept 1..1
* valueCodeableConcept from DiagnosisTypeVS (required)
```

### 5.5 Почему и как создавать Aliases

**Зачем:**

- Aliases используются для сокращения и упрощения кода в FSH‑файлах.
- Позволяют задать короткое имя для длинного canonical URL (например, `$sct` вместо `http://snomed.info/sct`).
- Облегчают чтение и поддержку профилей, сокращают риск опечаток.
- Если canonical URL меняется, достаточно обновить его в одном месте — в файле Aliases.

**Как:**

1. Создайте файл `Aliases.fsh`.
2. Определите алиасы в формате: `Alias: $<короткое_имя> = <полный_URL>`.
3. Используйте алиасы во всех FSH‑файлах вместо длинных URL.

> **Примечание:** все Aliases сохраняются в отдельном файле `Aliases.fsh`.

**Пример Aliases.fsh:**

```fsh
Alias: $sct = http://snomed.info/sct
Alias: $icd-10 = http://hl7.org/fhir/sid/icd-10
Alias: $condition-clinical = http://terminology.hl7.org/CodeSystem/condition-clinical
Alias: $condition-ver-status = http://terminology.hl7.org/CodeSystem/condition-ver-status
Alias: $provenance-participant-type = http://terminology.hl7.org/CodeSystem/provenance-participant-type
```

**Поддержка файла Aliases.fsh:**

- **Алфавитный порядок**: Поддерживайте алфавитный порядок alias для удобства поиска.
- **Очистка**: Периодически проверяйте файл на наличие неиспользуемых или дублирующихся alias и удаляйте их.

### 5.6 Почему всегда нужно создавать Instance‑примеры для профилей

**Зачем:**

- Instance‑примеры демонстрируют, как правильно заполнять ресурс в соответствии с любым профилем.
- Обеспечивают разработчиков и тестировщиков готовыми шаблонами для интеграции.
- Позволяют валидировать профиль на реальных данных, выявляя ошибки в биндингах, кардинальностях и MustSupport элементах.
- Упрощают процесс обучения и документации.

**Как:**

1. Создайте отдельный FSH‑файл или раздел для `Instance` каждого профиля.
2. Задайте `InstanceOf` = `<имя_профиля>`.
3. Заполните все MustSupport элементы и обязательные поля.
4. При необходимости создайте несколько примеров для разных сценариев (например, для Condition: активное состояние, ремиссия, опровергнутое состояние).

**Конвенции именования примеров (Usage: #example):**

- **Instance**: `example-[descriptive-name]` в нижнем регистре с дефисами (kebab-case)
- **Title**: `"Example [Profile Title] - [Scenario]"` в Title Case
- **Description**: Описание сценария на английском языке
- **Usage**: Всегда указывайте `Usage: #example` для примеров — это обязательное ключевое слово FSH, которое помечает Instance как пример в IG

Примеры правильного именования:
- `example-headache` для примера головной боли
- `example-pregnancy` для примера беременности
- `example-practitioner` для примера врача

**Язык и переводы в примерах:**

- Указывайте `* language = #uz` для установки узбекского языка по умолчанию
- Для элементов, требующих перевода на русский или каракалпакский, используйте расширение `translation`:

```fsh
* name.text = "Тошкент шаҳар поликлиникаси"
* name.text.extension[+].url = $translation-extension
* name.text.extension[=].extension[0].url = "lang"
* name.text.extension[=].extension[=].valueCode = #ru
* name.text.extension[=].extension[+].url = "content"
* name.text.extension[=].extension[=].valueString = "Ташкентская городская поликлиника"
```

**Пример Instance для UZCoreCondition:**

```fsh
Instance:  example-headache
InstanceOf: UZCoreCondition
Title: "Example Uz Core Condition - Headache"
Description: "Example instance of a headache condition documented during a patient encounter"
* clinicalStatus = $condition-clinical#active
* verificationStatus = $condition-ver-status#unconfirmed
* code = $icd-10#R51 "Headache"
* subject = Reference(Patient/example)
* recordedDate = "2025-07-29"
```

### 5.7 Описательные страницы профилей (intro и notes)

У каждого профиля должны быть два markdown-фрагмента в `input/pagecontent/`; IG Publisher вставляет их на страницу профиля до и после формальных представлений:

- `StructureDefinition-<id>-intro.md` - вводная часть над таблицами;
- `StructureDefinition-<id>-notes.md` - Quick Start под таблицами.

Образцы: Organization, Location, Medication. Новый профиль без этих фрагментов считается незавершённым.

**Структура intro:**

1. Абзац-резюме: что представляет ресурс, какие ресурсы на него ссылаются (со ссылками на их страницы). Для справочных сущностей (Patient, Organization, Practitioner, Medication) - совет искать существующий ресурс по идентификатору перед созданием нового.
2. `### Mandatory and Must Support data elements` со стандартным вводным абзацем (скопируйте из существующего intro), затем `#### Each UZ Core <Resource> Must Have` прозой и `#### Each UZ Core <Resource> Must Support` списком - одна строка на элемент или группу: простыми словами, что в нём хранится, с основными значениями в скобках, где это полезно, например: «статус (active / suspended / inactive)». Связки не перечисляйте и на ValueSet не ссылайтесь - их показывает формальный профиль. В Must Have учитывайте и обязательные элементы базового ресурса R5, не только добавленные профилем.
3. Для справочных сущностей - короткий раздел `### Finding an existing <Resource> {#finding}` с примерами поиска по идентификатору и коду.
4. `### Building the JSON, step by step`: три-четыре примера от минимального валидного экземпляра до полного, после каждого - короткое пояснение (связки, типы Reference / CodeableReference, срезы). Ссылки на полные эталонные Instance. Если `identifier` нарезан - таблица срезов `{#identifier-slices}` с URI `system`.
5. Заключительная строка со ссылкой на `[Quick Start](#quick-start)`.

**Структура notes:**

- `### Quick Start` со стандартным абзацем про JWT, `[base]` и `%7C`;
- чтение по id, поиск (сначала по идентификатору и коду, затем прочие полезные запросы), создание, обновление с `If-Match`;
- заключительная строка со ссылкой на раздел ресурса в CapabilityStatement: `See the [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html#<Type>1-<N>) for the full list of supported search parameters.` `<N>` - позиция ресурса в `rest.resource` файла `input/vocabulary/CapabilityStatement-DHPCapabilityStatement.json`, считая с 1 (Patient - `#Patient1-1`); проверьте якорь на собранной странице, он сдвигается, когда сервер меняет порядок ресурсов. Не перечисляйте параметры в тексте. Если ресурса ещё нет в CapabilityStatement, пишите `<Type> is not yet listed in the [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html); the searches above use standard FHIR R5 search parameters.` В RU и UZ используется то же предложение, что и на других страницах (`Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](…).`, `Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](…) da keltirilgan.`);
- `### Related` со ссылками на рабочие процессы и общие страницы руководства.

**Правила:**

- Каждый JSON-пример должен проходить валидацию по профилю (команда в `AGENTS.md`): всегда `meta.profile`; `display` кодов локальных CodeSystem должен соответствовать `language` ресурса; необязательный `display` у кодов HL7 лучше опустить.
- Строки в блоках кода не длиннее ~120 символов - длинные объекты разбивайте на несколько строк, иначе страница расползается по ширине.
- Используйте только параметры поиска, на которые клиент может положиться: перечисленные для ресурса в CapabilityStatement (стандартные параметры FHIR R5, если ресурса там ещё нет), а также SearchParameter UZ Core из этого руководства со ссылкой на их страницу.
- Не повторяйте одно правило в нескольких местах страницы.
- RU и UZ копии обоих фрагментов кладите в `input/translations/<lang>/pagecontent/` под тем же именем файла, с баннером машинного перевода в начале. Блоки кода и JSON идентичны английским. Якоря `{#quick-start}`, `{#finding}`, `{#identifier-slices}` проставляйте явно - переведённые заголовки их не генерируют.
- Добавьте запись в changelog (en, ru, uz) на её место в алфавитном порядке внутри категории, а не в конец - см. `AGENTS.md`. Changelog описывает изменения относительно последнего релиза: если артефакт добавлен в разделе *In development*, последующие правки в нём меняют его запись в *Added*, а не добавляют отдельные записи в *Changed*, *Removed* или *Breaking changes*.

## 6) Переводы и локализация

### Принципы работы с переводами

**Важное правило**: В FSH файлах используется **только английский язык**. Это касается всех текстовых элементов, включая:
- `^short` - краткие описания
- `^description` - подробные описания
- `^definition` - определения элементов
- Все другие текстовые метаданные

### Рабочий процесс перевода

Переводы выполняются через систему .po файлов после сборки IG:

**Шаг 1: Создание FSH файлов**
- Создайте профили, расширения и терминологии на английском языке

**Шаг 2: Сборка IG**
```bash
# Соберите IG для генерации базовых .po файлов
./_genOnce.sh # Linux, macOS
_genOnce.bat  # Windows
```

**Шаг 3: Копирование .po файлов**
- Скопируйте нужные .po файлы из `/translations/lang/po/*.po` в `/input/translations/lang/`
- Например, для русского языка: `/translations/ru/po/` → `/input/translations/ru/`

**Шаг 4: Перевод .po файлов**

Используйте один из способов:

**Вариант А: Текстовый редактор**
```po
# Пример структуры .po файла
msgid "Patient"
msgstr "Пациент"

msgid "A person who is receiving or has received medical care"
msgstr "Лицо, которое получает или получало медицинскую помощь"
```

**Вариант Б: Онлайн редактор**
- Откройте https://localise.biz/free/poeditor (бесплатный инструмент)
- Загрузите .po файл
- Выполните перевод в удобном интерфейсе
- Скачайте переведенный файл

**Шаг 5: Пересборка IG**
 - Соберите IG опять и переводы будут там

### Структура папок переводов

```
input/
└── translations/
    ├── ru/
    │   ├── StructureDefinition-uz-core-patient.po
    │   ├── StructureDefinition-uz-core-condition.po
    │   └── ...
    └── uz/
        ├── StructureDefinition-uz-core-patient.po
        ├── StructureDefinition-uz-core-condition.po
        └── ...
```

### Рекомендации по переводу

**Терминология:**
- Используйте консистентную медицинскую терминологию
- Ведите глоссарий ключевых терминов
- Согласовывайте переводы с медицинскими экспертами

**Качество:**
- Переводите не дословно, а по смыслу
- Учитывайте контекст использования в медицинских системах

