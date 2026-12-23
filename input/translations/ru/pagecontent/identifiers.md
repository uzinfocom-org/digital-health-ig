> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Данное руководство описывает использование систем идентификаторов в рамках Цифровой платформы здравоохранения Узбекистана для идентификации пациентов, медицинских работников и организаций.

### Обзор

Реализация UZ Core использует иерархическую систему доменов идентификаторов. Все идентификаторы следуют следующей структуре:

```
https://dhp.uz/fhir/core/sid/{namespace}/{country}/{type}[/subtype]
```

Где:
- `namespace`: `pid` (персональный), `pro` (профессиональный), `org` (организация), `doc` (документ), `prd` (продукт) или `prg` (программа)
- `country`: двухбуквенный код страны ISO 3166-1 (например, `uz` для Узбекистана)
- `type`: тип идентификатора (например, `ppn` для паспорта, `ni` для национального ID)
- `subtype`: дополнительная классификация (например, `local` или `intl` для типов паспортов)

Полный перечень всех поддерживаемых систем идентификаторов для всех стран приведён в [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html).

### Идентификаторы пациентов

#### Национальный идентификатор (ПИНФЛ)

Национальный уникальный идентификатор — ПИНФЛ (Персональный идентификационный номер физического лица) является основным идентификатором для граждан и резидентов Узбекистана.

**System URI**: `https://dhp.uz/fhir/core/sid/pid/uz/ni`

```json
{
  "resourceType": "Patient",
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/ni",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "NI",
            "display": "National unique individual identifier"
          }
        ]
      },
      "use": "official",
      "value": "12345678912345"
    }
  ]
}
```

#### Локальный паспорт (внутренний)

Локальные паспорта используются для внутренней идентификации на территории Узбекистана.

**System URI**: `https://dhp.uz/fhir/core/sid/pid/uz/ppn/local`

Одна и та же система локального паспорта охватывает как современную ID-карту, так и более старый паспорт в виде книжки, который она заменяет, - они содержат один и тот же внутренний номер паспорта, поэтому для ID-карты нет отдельного System URI. Различайте их с помощью `use`:

- `use = official` - действующий в настоящее время документ, обычно ID-карта. Используйте это значение в обычных повседневных записях.
- `use = old` - устаревший номер бумажного паспорта, сохраняемый в исторических целях или для сопоставления после перехода владельца на ID-карту.

```json
{
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/ppn/local",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "PPN",
            "display": "Passport number"
          }
        ]
      },
      "use": "official",
      "value": "AC1234567"
    }
  ]
}
```

#### Идентификаторы для неустановленных пациентов

Если пациент не может быть немедленно идентифицирован (например, пациент без сознания, который не может предоставить документы, удостоверяющие личность), платформа предусматривает два типа идентификаторов. По возможности всегда предпочтительнее использовать временный номер медицинской карты в рамках организации.

| Сценарий | Используемый идентификатор |
|----------|-------------------|
| Неустановленный пациент поступил в известную медицинскую организацию | `medicalRecordTemp` (предпочтительно) |
| Неустановленный пациент, организация неизвестна или ИНН недоступен | `unknownPatient` (резервный вариант) |

##### Временный номер медицинской карты (предпочтительно)

Данный идентификатор используется, когда неустановленный пациент поступает в медицинскую организацию и известен ИНН организации (Soliq). Такой подход является предпочтительным, поскольку обеспечивает возможность отслеживания организации, выдавшей идентификатор.

**System URI pattern**: `https://dhp.uz/fhir/core/sid/pid/uz/prn/{soliq-id}/mrt`

Пример (для организации с ИНН `200935935`):

```json
{
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/prn/200935935/mrt",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "MRT",
            "display": "Temporary Medical Record Number"
          }
        ]
      },
      "use": "temp",
      "value": "550e8400-e29b-41d4-a716-446655440000"
    }
  ]
}
```

##### Идентификатор неустановленного пациента (резервный вариант)

Данный идентификатор используется только в случае, если медицинская организация, принявшая неустановленного пациента, неизвестна либо ИНН организации недоступен. По возможности предпочтительнее использовать временный номер медицинской карты в рамках организации.

**System URI**: `https://dhp.uz/fhir/core/sid/pid/uz/mrt`

```json
{
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/mrt",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "MR",
            "display": "Medical record number"
          }
        ]
      },
      "use": "temp",
      "value": "550e8400-e29b-41d4-a716-446655440001"
    }
  ]
}
```

#### Иностранные паспорта и водительские удостоверения

Платформа поддерживает идентификацию иностранных граждан с использованием номеров паспортов и водительских удостоверений. System URI формируется по аналогичному шаблону с использованием двухбуквенного кода страны ISO 3166-1:

**System URI pattern**: `https://dhp.uz/fhir/core/sid/pid/{country-code}/ppn` для паспортов, `https://dhp.uz/fhir/core/sid/pid/{country-code}/dl` для водительских удостоверений

Пример для паспорта Эстонии:

```json
{
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/ee/ppn",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "PPN",
            "display": "Passport number"
          }
        ]
      },
      "use": "official",
      "value": "K1234567"
    }
  ]
}
```

Полный перечень всех поддерживаемых систем идентификаторов пациентов, включая поддерживаемые страны для иностранных паспортов и водительских удостоверений, приведён в value set [PatientIdentifierDomainVS](ValueSet-patient-identifier-domain-vs.html).

### Идентификаторы медицинских работников

#### Идентификатор медицинского работника (HRM Argos)

Медицинские работники идентифицируются с использованием системы Human Resource Management (HRM) Argos.

**System URI**: `https://dhp.uz/fhir/core/sid/pro/uz/argos`

```json
{
  "resourceType": "Practitioner",
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/pro/uz/argos",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "NI",
            "display": "National unique individual identifier"
          }
        ]
      },
      "use": "official",
      "value": "9876543210"
    }
  ],
  "active": true,
  "name": [{"use": "official", "family": "Karimov", "given": ["Ahmed"]}]
}
```

#### Сертификат специалиста

Сертификат специалиста, выданный Министерством здравоохранения, идентифицирует квалификацию медицинского работника, поэтому он записывается в `Practitioner.qualification.identifier`, а не в `Practitioner.identifier`. Значение - серия и номер без разделителя. Полное сопоставление полей приведено в разделе [Сертификаты специалиста](StructureDefinition-uz-core-practitioner.html#specialist-certificates).

**System URI**: `https://dhp.uz/fhir/core/sid/pro/uz/specialist-certificate`

```json
{
  "resourceType": "Practitioner",
  "qualification": [
    {
      "identifier": [
        {
          "system": "https://dhp.uz/fhir/core/sid/pro/uz/specialist-certificate",
          "value": "CA123456"
        }
      ],
      "code": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0360",
            "code": "CER",
            "display": "Certificate"
          }
        ],
        "text": "Psixiatriya, oliy toifa, shifokor"
      },
      "period": {
        "start": "2025-03-10",
        "end": "2030-03-10"
      }
    }
  ]
}
```

Полный перечень всех поддерживаемых систем идентификаторов медицинских работников приведён в value set [PractitionerIdentifierDomainVS](ValueSet-practitioner-identifier-domain-vs.html).

### Идентификаторы организаций

#### ИНН (Soliq)

Организации идентифицируются по идентификационному номеру налогоплательщика, присвоенному Государственным налоговым комитетом.

**System URI**: `https://dhp.uz/fhir/core/sid/org/uz/soliq`

```json
{
  "resourceType": "Organization",
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/org/uz/soliq",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "TAX",
            "display": "Tax ID number"
          }
        ]
      },
      "use": "official",
      "value": "200935935"
    }
  ]
}
```

#### Фонд государственного медицинского страхования (ФГМС)

Медицинские организации, имеющие договор с Фондом государственного медицинского страхования (ФГМС) Республики Узбекистан, идентифицируются по своему коду ФГМС. Код соответствует шаблону `^[A-Z]{3}[0-9]{6}$` — 3 заглавные латинские буквы, за которыми следуют 6 цифр (например, `OAA000024`).

Код ФГМС — это номер поставщика (HL7 v2-0203 `PRN`), присваиваемый Фондом (регистрирующей стороной) каждой законтрактованной организации в пространстве идентификаторов Фонда. Он идентифицирует законтрактованного поставщика, а не сам Фонд: Фонд как плательщик идентифицируется своим налоговым идентификатором (Soliq). Это соответствует общей модели идентификаторов поставщиков, присваиваемых страховщиками в Республике Узбекистан, где каждый плательщик присваивает номера поставщиков в собственном пространстве идентификаторов.

**System URI**: `https://dhp.uz/fhir/core/sid/org/uz/shif`

```json
{
  "resourceType": "Organization",
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/org/uz/shif",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "PRN",
            "display": "Provider number"
          }
        ]
      },
      "use": "official",
      "value": "OAA000024"
    }
  ]
}
```

Полный перечень всех поддерживаемых систем идентификаторов организаций приведён в value set [OrganizationIdentifierDomainVS](ValueSet-organization-identifier-domain-vs.html).

### Идентификаторы документов {#document-identifiers}

Документы идентифицируются с использованием пространства имён `doc`. Это позволяет отслеживать клинические документы, отчёты и другую медицинскую документацию.

**Шаблон System URI**: `https://dhp.uz/fhir/core/sid/doc/{country}/{type}[/subtype]`

#### Номера, которые присваивает медицинская информационная система {#mis-scoped-identifiers}

Некоторые номера присваивает медицинская информационная система, которая ведёт запись, например идентификатор госпитализации или записи диспансерного учёта. Такой номер уникален только в этой системе: две системы могут дать один и тот же номер разным записям. Поэтому у таких систем есть корневой URI, а под ним - отдельная система для каждой информационной системы в сегменте подтипа. Идентификаторы передаются в системе той информационной системы, которая присвоила номер, и никогда - в корневой.

| Корень | Система DMED | Что идентифицирует |
|---|---|---|
| `https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number` | [`…/medical-record-number/dmed`](NamingSystem-uzb-medical-record-number-dmed.html) | стационарную госпитализацию |
| `https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration` | [`…/dispensary-registration/dmed`](NamingSystem-uzb-dispensary-registration-number-dmed.html) | запись диспансерного учёта и ресурсы, переданные по ней |

Запись диспансерного учёта передаётся несколькими ресурсами, и каждый несёт номер записи с суффиксом, который называет ресурс, например `72414-dispensary` для EpisodeOfCare и `72414-dispensary-diagnosis` для Condition, по которому ведётся наблюдение:

```json
{
  "resourceType": "Condition",
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration/dmed",
      "value": "72414-dispensary-diagnosis"
    }
  ]
}
```

Информационная система, которая начинает передавать такие номера, получает собственную систему: её добавляют в UZ Core вместе с NamingSystem до начала передачи данных.

### Идентификаторы продуктов {#product-identifiers}

Продукты идентифицируются с использованием пространства имён `prd`. Оно предназначено для номеров, пространство имён которых задаёт сама платформа, например номеров единиц, которые службы крови присваивают продуктам крови. Если внешний реестр публикует собственный URI системы для номера продукта, используйте этот URI: например, идентификаторы лекарственных средств используют системы Asl Belgisi и реестра uzpharminfo.uz.

**Шаблон System URI**: `https://dhp.uz/fhir/core/sid/prd/{country}/{type}[/subtype]`

### Идентификаторы программ {#program-identifiers}

Пространство имён `prg` указывает, в рамках какой национальной программы здравоохранения создан ресурс, - программы скрининга, кампании вакцинации, диспансерного наблюдения при хроническом заболевании и т. д. Для всех программ используется одна [система](NamingSystem-uzb-health-program.html): программа является значением идентификатора, поэтому новой программе нужно новое значение, а не новая система идентификаторов.

**System URI**: `https://dhp.uz/fhir/core/sid/prg/uz/program`

Значение идентифицирует программу и не является кодом: содержание программы описывается в её PlanDefinition. Значение каждой национальной программе присваивает Министерство здравоохранения, поэтому значения уникальны и не используются повторно. Программы частных поставщиков в эту систему не входят. Уже используемые значения остаются действительными, даже если совпадают с концептом SNOMED CT или кодом из [ScreeningCodeCS](CodeSystem-screening-code-cs.html), - например, `171183004` (скрининг сахарного диабета), `300007000` (скрининг заболеваний сердечно-сосудистой системы) или `mserv-0007-00007` (программа DMED по скринингу рака молочной железы), - но не трактуйте значение как этот код. Значения национальных программ скрининга перечислены в [типах программ скрининга и патронажа](ValueSet-screening-program-type-vs.html).

- Указывается в PlanDefinition и ActivityDefinition программы и в клинических и рабочих ресурсах, созданных в её рамках: Observation, DiagnosticReport, ServiceRequest, Condition, Procedure, Immunization, Consent, Specimen, Composition, Questionnaire и QuestionnaireResponse.
- Не указывается в Patient, Practitioner, PractitionerRole и Organization, которые являются общими для всех программ. Участие пациента в программе отражают ресурсы, созданные в её рамках.
- Если ресурс относится к нескольким программам, идентификатор повторяется.
- Программы, которые проводят скрининг одного и того же заболевания, но ведутся разными системами, - это разные программы с разными значениями: программа DMED по скринингу рака молочной железы - `mserv-0007-00007`, а программа системы скрининга HPV - `268547008`.
- Не заменяет собственный бизнес-идентификатор ресурса. В отличие от других идентификаторов, все ресурсы программы несут одно и то же значение, поэтому он не идентифицирует отдельный ресурс и не указывает, какая система его создала.

```json
{
  "resourceType": "Observation",
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/prg/uz/program",
      "value": "171183004"
    }
  ]
}
```

### Полный пример: пациент с несколькими идентификаторами

Пациент может иметь несколько идентификаторов. Ниже приведён полный пример корректного использования:

```json
{
  "resourceType": "Patient",
  "language": "uz",
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/ni",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "NI",
            "display": "National unique individual identifier"
          }
        ]
      },
      "use": "official",
      "value": "12345678912345"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/ppn/local",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "PPN",
            "display": "Passport number"
          }
        ]
      },
      "use": "official",
      "value": "AC1234567"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/hc",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "HC",
            "display": "Health card number"
          }
        ]
      },
      "use": "official",
      "value": "01234567890123"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/prn/200935935/mrt",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "MRT",
            "display": "Temporary Medical Record Number"
          }
        ]
      },
      "use": "temp",
      "value": "550e8400-e29b-41d4-a716-446655440000"
    }
  ],
  "active": true,
  "name": [
    {
      "use": "usual",
      "family": "Usmanov",
      "given": ["Salim"],
      "suffix": ["Saliyevich"]
    }
  ],
  "gender": "male",
  "birthDate": "1994-01-27"
}
```

### Руководство по реализации

Не все концепты в CodeSystem IdentifierDomainCS доступны для выбора. Для родительских и группирующих концептов свойство `notSelectable` установлено в значение `true`. Использоваться могут только конечные концепты (фактические системы идентификаторов):

**Доступны для выбора** (используются в FHIR-ресурсах):
- `https://dhp.uz/fhir/core/sid/pid/uz/ni`
- `https://dhp.uz/fhir/core/sid/pid/uz/ppn/local`
- `https://dhp.uz/fhir/core/sid/pro/uz/argos`
- `https://dhp.uz/fhir/core/sid/pro/uz/specialist-certificate`

**Недоступны для выбора** (только родительские группировки):
- `https://dhp.uz/fhir/core/sid/pid` (корневой уровень)
- `https://dhp.uz/fhir/core/sid/pid/uz` (корневой уровень страны)
- `https://dhp.uz/fhir/core/sid/pid/uz/ppn` (корневой уровень паспортов)


#### Поиск

Для поиска ресурсов по идентификатору используются стандартные параметры поиска FHIR:

```
# | используется для разделения system и value и должен быть URL-кодирован как %7C

GET [base]/Patient?identifier=https://dhp.uz/fhir/core/sid/pid/uz/ni|12345678912345
GET [base]/Practitioner?identifier=https://dhp.uz/fhir/core/sid/pro/uz/argos|9876543210
GET [base]/Organization?identifier=https://dhp.uz/fhir/core/sid/org/uz/soliq|200935935
GET [base]/Observation?identifier=https://dhp.uz/fhir/core/sid/prg/uz/program|171183004
```

### Связанные ресурсы

- [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html)
- [Профиль UZCorePatient](StructureDefinition-uz-core-patient.html)
- [Профиль UZCorePractitioner](StructureDefinition-uz-core-practitioner.html)
- [Профиль UZCoreOrganization](StructureDefinition-uz-core-organization.html)
- [NamingSystems](artifacts.html)
