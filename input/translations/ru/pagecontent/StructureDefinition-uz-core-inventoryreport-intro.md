> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

UZ Core InventoryReport фиксирует подсчёт запасов в одном или нескольких местах хранения, например в больничной аптеке, в шкафу с лекарствами отделения, на складе или на полке банка крови. Отчёт-снимок (snapshot) показывает, сколько каждой позиции имеется в наличии на момент подсчёта. Отчёт об изменениях (difference) показывает, сколько поступило или выбыло и почему: новое поступление, перемещение, списание просроченного. Каждая подсчитанная позиция ссылается на то, что подсчитано, - [Medication](StructureDefinition-uz-core-medication.html), [Device](StructureDefinition-uz-core-device.html), [InventoryItem](StructureDefinition-uz-core-inventoryitem.html), [BiologicallyDerivedProduct](StructureDefinition-uz-core-biologically-derived-product.html) или NutritionProduct, а каждый перечень ссылается на [Location](StructureDefinition-uz-core-location.html), где проводился подсчёт.

### Обязательные элементы и Must Support

Элементы ниже должны присутствовать всегда (mandatory) или поддерживаться, когда данные доступны ([Must Support](must-support.html)). Системы должны заполнять Must Support элементы при наличии данных и обрабатывать их при получении. Точные типы, кардинальности и связки приведены в [формальном представлении профиля](#profile).

#### Обязательные элементы UZ Core InventoryReport

Помимо требований базового FHIR - `status`, `countType` и `reportedDateTime` - каждому отчёту нужен хотя бы один `inventoryListing`, а каждому перечню - `location`, к которому он относится. Каждой подсчитанной позиции, если она указана, также нужны `quantity` и `item`, на который она ссылается.

#### Must Support для UZ Core InventoryReport

- номер отчёта об остатках, присвоенный складской информационной системой, всегда вместе с его `system` (см. [слайсы идентификатора](#identifier-slices));
- статус (draft / requested / active / entered-in-error) и тип подсчёта (snapshot или difference);
- тип операции (поступление, выбытие или без изменений) и её причина, например новое поступление, перемещение или списание, - для отчёта об изменениях или для операции, после которой сделан снимок;
- когда составлен отчёт, кто его составил (медицинский работник, пациент, его представитель или устройство, например автоматизированный шкаф для выдачи лекарств) и за какой период;
- каждый перечень: место подсчёта, статус запасов в нём (в наличии, на карантине, просрочено и т. д.) и время подсчёта;
- каждая подсчитанная позиция: её категория инвентаризации (например, ожидает повторного подсчёта или повреждено), количество с единицей - единицей SNOMED CT, например коробка или флакон, или национальной, например пачка, - и что подсчитано;
- примечания.

### Пошаговое построение JSON

#### Наименьший InventoryReport, который вам следует отправлять

Помимо базовых `status`, `countType` и `reportedDateTime` профиль требует хотя бы один `inventoryListing`, и в каждом указывается его `location`: запасы всегда подсчитываются в каком-то месте. `countType` - `snapshot` для имеющихся запасов или `difference` для изменения запасов. Каждый элемент `item` перечня - один подсчитанный товар со своим `quantity` и `item`, на который он ссылается. `quantity` берёт единицу из [единиц учёта запасов](ValueSet-inventory-unit-vs.html): в основном единицы SNOMED CT, например `418445004` Box или `733026001` Vial, и национальные единицы, например пачку, там, где в SNOMED CT их нет. `item.item` имеет тип `CodeableReference`, поэтому ссылка находится на уровень глубже, в `reference`. Перечень без позиций тоже допустим: в отчёте-снимке он фиксирует пустое место хранения, а в отчёте со статусом `requested` указывает место, которое ещё предстоит подсчитать.

```json
{
  "resourceType": "InventoryReport",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-inventoryreport"]
  },
  "status": "active",
  "countType": "snapshot",
  "reportedDateTime": "2026-10-27T10:00:00+05:00",
  "inventoryListing": [{
    "location": { "reference": "Location/example-location" },
    "item": [{
      "quantity": { "value": 100, "system": "http://snomed.info/sct", "code": "418445004" },
      "item": { "reference": { "reference": "Medication/example-medication" } }
    }]
  }]
}
```

#### Подсчёт имеющихся запасов

Более полный отчёт-снимок также указывает, кто составил отчёт, статус запасов в месте хранения и время подсчёта, а для количества - читаемое название единицы в `unit`. Отображаемые названия национальных кодов даны на узбекском языке в соответствии с `language` ресурса.

```json
{
  "resourceType": "InventoryReport",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-inventoryreport"]
  },
  "language": "uz",
  "status": "active",
  "countType": "snapshot",
  "reportedDateTime": "2026-10-27T10:00:00+05:00",
  "reporter": { "reference": "Practitioner/example-practitioner" },
  "inventoryListing": [{
    "location": { "reference": "Location/example-location" },
    "itemStatus": {
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-inventory-status-cs",
        "code": "available",
        "display": "Mavjud"
      }]
    },
    "countingDateTime": "2026-10-27T09:30:00+05:00",
    "item": [{
      "quantity": {
        "value": 100,
        "unit": "Quti",
        "system": "http://snomed.info/sct",
        "code": "418445004"
      },
      "item": { "reference": { "reference": "Medication/example-medication" } }
    }]
  }]
}
```

#### Отчёт об изменении запасов

Отчёт об изменениях указывает в `operationType`, поступили запасы или выбыли, а в `operationTypeReason` - почему. Здесь в течение октября новым поступлением пришло 20 коробок. В отчёте-снимке `operationType` необязателен и называет операцию, после которой получился этот остаток.

```json
{
  "resourceType": "InventoryReport",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-inventoryreport"]
  },
  "language": "uz",
  "status": "active",
  "countType": "difference",
  "operationType": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventory-operation-type-cs",
      "code": "invop-0001-00001",
      "display": "Kirim"
    }]
  },
  "operationTypeReason": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventory-operation-reason-cs",
      "code": "invrs-0001-00004",
      "display": "Yangi kirim"
    }]
  },
  "reportedDateTime": "2026-11-01T09:00:00+05:00",
  "reporter": { "reference": "Practitioner/example-practitioner" },
  "reportingPeriod": { "start": "2026-10-01", "end": "2026-10-31" },
  "inventoryListing": [{
    "location": { "reference": "Location/example-location" },
    "item": [{
      "quantity": {
        "value": 20,
        "unit": "Quti",
        "system": "http://snomed.info/sct",
        "code": "418445004"
      },
      "item": { "reference": { "reference": "Medication/example-medication" } }
    }]
  }]
}
```

Полный пример: [отчёт о поступлении лекарственного средства](InventoryReport-example-inventory-report-medication-receipt.html).

#### Номер отчёта об остатках {#identifier-slices}

`identifier` нарезан по URI `system`, поэтому система должна совпадать точно:

| Идентификатор | `system` | Кем присваивается |
|---|---|---|
| [Номер отчёта об остатках](NamingSystem-uzb-inventory-report-number.html) | `https://dhp.uz/fhir/core/sid/doc/uz/inventory-report` | Складской информационной системой, которая формирует отчёт |

Номер идентифицирует отчёт, например по складской транзакции, в результате которой он создан, чтобы повторно отправленный отчёт можно было распознать.

API-запросы приведены в разделе [Быстрый старт](#quick-start).
