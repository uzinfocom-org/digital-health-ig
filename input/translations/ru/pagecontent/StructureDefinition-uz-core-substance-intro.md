> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

UZ Core Substance фиксирует вещество или конкретную единицу либо партию продукции: например, пробу пищевого продукта, которую санитарно-эпидемиологическая лаборатория берёт на исследование, с производителем и датой изготовления. Ресурс указывает, что это за вещество или продукт, к какой категории оно относится, а для партии продукции - кто и когда её изготовил. [Specimen](StructureDefinition-uz-core-specimen.html), взятый из него, ссылается на него в `subject`; [AdverseEvent](StructureDefinition-uz-core-adverse-event.html) может указать его как предполагаемую причину, а [SupplyDelivery](StructureDefinition-uz-core-supply-delivery.html) - как поставленный предмет.

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](must-support.html)). Не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый UZ Core Substance должен содержать

Базовый ресурс Substance требует `instance` - описывает ли ресурс конкретную единицу или партию продукции либо вид вещества - и `code` - что это за вещество или продукт. Этот профиль не добавляет других обязательных элементов. Номер пробы должен передаваться вместе со своим `system`.

#### Каждый UZ Core Substance должен поддерживать

- номер пробы, присвоенный системой-источником, всегда вместе с его `system` (см. [срезы идентификаторов](#identifier-slices));
- производителя продукции и дату её изготовления (расширение `manufacturingBatch`);
- является ли ресурс конкретной единицей или партией (`instance`: true) или видом вещества (false);
- статус записи `status` (active / inactive / entered-in-error);
- общую категорию вещества `category`, например пищевое, химическое вещество или лекарственное средство;
- само вещество или продукт (`code.concept`): код SNOMED CT или национальный код, с наименованием из системы-источника в `text`.

### Сборка JSON, шаг за шагом

Примеры ниже ведут от наименьшего экземпляра, который примет сервер, к пробе пищевого продукта, отправленной лабораторной информационной системой санитарно-эпидемиологической службы. Каждый из них проходит валидацию по этому профилю. Полный эталонный экземпляр - [проба йогурта](Substance-example-substance-food-sample.html).

#### Наименьший Substance, который вам следует отправлять

`instance` и `code` обязательны. Каждый ресурс UZ Core также указывает свой профиль в `meta.profile`, что сообщает серверу, по каким правилам выполнять валидацию. Этого достаточно для прохождения валидации:
```json
{
  "resourceType": "Substance",
  "meta": { "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-substance"] },
  "instance": true,
  "code": {
    "concept": {
      "coding": [ { "system": "http://snomed.info/sct", "code": "226863004", "display": "Yogurt" } ],
      "text": "Qatiq"
    }
  }
}
```
`code` имеет тип CodeableReference: код передаётся в `code.concept`, а `code.concept.text` сохраняет наименование, используемое в системе-источнике. Берите код SNOMED CT из иерархии веществ, полные названия которой оканчиваются на `(substance)`. Если подходящего кода нет, передавайте только наименование в `text`.

#### Проба пищевого продукта из санитарно-эпидемиологической лаборатории

Лаборатория берёт в магазине пробу йогурта (катыка) и фиксирует номер пробы, производителя и дату изготовления, указанные на упаковке:
```json
{
  "resourceType": "Substance",
  "meta": { "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-substance"] },
  "identifier": [
    { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample", "value": "247-1" }
  ],
  "extension": [
    {
      "url": "http://hl7.org/fhir/StructureDefinition/medication-manufacturingBatch",
      "extension": [
        { "url": "assignedManufacturer", "valueReference": { "display": "\"Musaffo sut\" MChJ" } },
        { "url": "manufacturingDate", "valueDateTime": "2026-11-20" }
      ]
    }
  ],
  "instance": true,
  "status": "active",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/substance-category", "code": "food" } ] }
  ],
  "code": {
    "concept": {
      "coding": [ { "system": "http://snomed.info/sct", "code": "226863004", "display": "Yogurt" } ],
      "text": "Qatiq"
    }
  }
}
```
Производитель и дата изготовления передаются в расширении HL7 [manufacturingBatch](https://hl7.org/fhir/extensions/StructureDefinition-medication-manufacturingBatch.html). Если в системе-источнике есть только наименование производителя, передайте его в `valueReference.display` и не создавайте ресурс Organization; если производитель известен как организация, сошлитесь на его [UZ Core Organization](StructureDefinition-uz-core-organization.html). `status` и `category` используют коды HL7, узбекские и русские отображаемые названия которых берутся из дополнений DHP, поэтому `display` можно не указывать. Вес или объём пробы фиксируется в `collection.quantity` ресурса Specimen, а не в `quantity` здесь, а `type` ресурса Specimen - это тип образца, например `EFOD` (Environmental, Food) из таблицы HL7 v2 0487, а не код вещества.

#### Номер пробы {#identifier-slices}

`identifier` разделён на срезы по URI `system`, поэтому система должна совпадать точно:

| Идентификатор | `system` | Кем выдаётся |
|---|---|---|
| [Номер санитарной пробы](NamingSystem-uzb-sanitary-sample-number.html) | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample` | Лабораторная информационная система санитарно-эпидемиологической службы |

Повторная отправка Substance с тем же номером пробы обновляет существующий ресурс, а не создаёт новый. Если лаборатория удаляет акт отбора пробы, установите `status` в `entered-in-error`.

Примеры вызовов API приведены в разделе [Быстрый старт](#quick-start) внизу этой страницы.
