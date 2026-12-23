> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Ushbu qo'llanma O'zbekiston Raqamli Sog'liqni Saqlash Platformasi doirasida bemorlar, sog'liqni saqlash xodimlari va tashkilotlarni identifikatsiya qilish uchun identifikator tizimlaridan qanday foydalanishni tushuntiradi.

### Umumiy ko'rinish

UZ Core implementatsiyasi identifikator domenlarining ierarxik tizimidan foydalanadi. Barcha identifikatorlar quyidagi strukturaga amal qiladi:

```
https://dhp.uz/fhir/core/sid/{namespace}/{country}/{type}[/subtype]
```

Bu yerda:
- `namespace`: `pid` (shaxsiy), `pro` (kasbiy), `org` (tashkiliy), `doc` (hujjat), `prd` (mahsulot) yoki `prg` (dastur);
- `country`: ISO 3166-1 bo'yicha mamlakatning ikki harfli kodi (masalan, O'zbekiston uchun `uz`);
- `type`: identifikator turi (masalan, pasport uchun `ppn`, milliy ID uchun `ni`);
- `subtype`: ixtiyoriy qo'shimcha tasnif (masalan, pasport turlari uchun `local`, `intl`).

Barcha mamlakatlar bo'yicha qo'llab-quvvatlanadigan identifikator tizimlarining to'liq ro'yxati [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html) sahifasida keltirilgan.

### Bemor identifikatorlari

#### Milliy ID (PINFL)

Milliy noyob identifikator (PINFL — Personal Identification Number for Foreign and Local citizens) O'zbekiston fuqarolari va rezidentlari uchun asosiy identifikator hisoblanadi.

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

#### Pasport — ichki (local)

Ichki pasportlar O'zbekiston ichidagi identifikatsiya uchun ishlatiladi.

**System URI**: `https://dhp.uz/fhir/core/sid/pid/uz/ppn/local`

Bitta mahalliy pasport tizimi ham zamonaviy ID-kartani, ham u almashtirayotgan eski kitobcha ko'rinishidagi pasportni qamrab oladi - ular bir xil ichki pasport raqamini saqlaydi, shuning uchun ID-karta uchun alohida System URI mavjud emas. Ularni `use` orqali ajrating:

- `use = official` - hozirda amalda bo'lgan hujjat, odatda ID-karta. Buni kundalik oddiy yozuvlarda ishlating.
- `use = old` - eskirgan qog'oz pasport raqami; egasi ID-kartaga o'tgandan keyin tarixiy yoki moslashtirish maqsadida saqlanadi.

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

#### Shaxsi aniqlanmagan bemorlar uchun identifikatorlar

Bemorni darhol identifikatsiya qilib bo'lmaydigan hollarda (masalan, hujjatsiz hushsiz holatdagi bemor), platforma ikkita identifikator turini taqdim etadi. Imkon bo'lganda har doim tashkilot doirasidagi vaqtinchalik tibbiy karta raqamidan foydalanishga ustunlik bering.

| Stsenariy | Qaysi identifikator ishlatiladi |
|----------|-------------------|
| Shaxsi aniqlanmagan bemor ma'lum tibbiy tashkilotga qabul qilingan | `medicalRecordTemp` (afzal) |
| Shaxsi aniqlanmagan bemor, tashkilot noma'lum yoki uning soliq ID'si yo'q | `unknownPatient` (zaxira variant) |

##### Vaqtinchalik tibbiy karta raqami (afzal)

Shaxsi aniqlanmagan bemor tibbiy tashkilotga qabul qilingan va tashkilotning soliq ID'si (Soliq) ma'lum bo'lgan hollarda ushbu identifikatordan foydalaning. Bu variant afzal, chunki u identifikatorni bergan tashkilotgacha kuzatish imkonini beradi.

**System URI namunasi**: `https://dhp.uz/fhir/core/sid/pid/uz/prn/{soliq-id}/mrt`

Misol (soliq ID'si `200935935` bo'lgan tashkilot uchun):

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

##### Noma'lum bemor identifikatori (zaxira variant)

Ushbu identifikatordan faqat shaxsi aniqlanmagan bemorni qabul qilgan tashkilot noma'lum bo'lganda yoki uning soliq ID'si mavjud bo'lmaganda foydalaning. Imkon bo'lganda har doim tashkilot doirasidagi vaqtinchalik tibbiy karta raqamidan foydalanishga ustunlik bering.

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

#### Xorijiy pasportlar va haydovchilik guvohnomalari

Platforma xorijiy fuqarolarning pasport raqami va haydovchilik guvohnomalari orqali identifikatsiyalashni qo'llab-quvvatlaydi. System URI ISO 3166-1 bo'yicha mamlakatning ikki harfli kodi bilan o'sha namunaga amal qiladi:

**System URI namunalari**: pasportlar uchun `https://dhp.uz/fhir/core/sid/pid/{country-code}/ppn`, haydovchilik guvohnomalari uchun `https://dhp.uz/fhir/core/sid/pid/{country-code}/dl`.

Estoniya pasporti uchun misol:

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

Qo'llab-quvvatlanadigan barcha bemor identifikatorlari, jumladan xorijiy pasportlar va haydovchilik guvohnomalari uchun barcha mamlakatlar to'liq ro'yxati [PatientIdentifierDomainVS](ValueSet-patient-identifier-domain-vs.html) qiymatlar to'plamida keltirilgan.

### Sog'liqni saqlash xodimlari identifikatorlari

#### Tibbiyot xodimi ID'si (HRM Argos)

Tibbiyot xodimlari kadrlar bilan ishlash (Human Resource Management, HRM) Argos tizimi orqali identifikatsiya qilinadi.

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

#### Mutaxassis sertifikati

Sog'liqni saqlash vazirligi bergan mutaxassis sertifikati tibbiyot xodimining malakasini identifikatsiya qiladi, shuning uchun u `Practitioner.identifier` da emas, `Practitioner.qualification.identifier` da yoziladi. Qiymat - seriya va raqam ajratuvchisiz. Maydonlarning to'liq moslashuvi [Mutaxassis sertifikatlari](StructureDefinition-uz-core-practitioner.html#specialist-certificates) bo'limida keltirilgan.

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

Qo'llab-quvvatlanadigan barcha tibbiyot xodimi identifikatorlarining to'liq ro'yxati [PractitionerIdentifierDomainVS](ValueSet-practitioner-identifier-domain-vs.html) qiymatlar to'plamida keltirilgan.

### Tashkilot identifikatorlari

#### Soliq ID'si (Soliq)

Tashkilotlar Davlat soliq qo'mitasi tomonidan beriladigan soliq identifikatsiya raqami bo'yicha identifikatsiyalanadi.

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

#### Davlat tibbiy sug'urta jamg'armasi (DTSJ)

O'zbekiston Respublikasi Davlat tibbiy sug'urta jamg'armasi (DTSJ) bilan shartnoma asosida ishlovchi tibbiy tashkilotlar o'zlarining DTSJ kodi orqali identifikatsiyalanadi. Kod `^[A-Z]{3}[0-9]{6}$` namunasiga amal qiladi — 3 ta bosh harf, undan keyin 6 ta raqam (masalan, `OAA000024`).

DTSJ kodi — bu Fond (biriktiruvchi organ) tomonidan shartnoma asosidagi har bir tashkilotga Fondning identifikatorlar fazosida beriladigan provayder raqami (HL7 v2-0203 `PRN`). U Fondning o'zini emas, balki shartnoma asosidagi provayderni identifikatsiyalaydi: Fond to'lovchi sifatida o'zining soliq identifikatori (Soliq) orqali identifikatsiyalanadi. Bu O'zbekistonda sug'urtalovchilar tomonidan beriladigan provayder identifikatorlarining umumiy modeliga mos keladi, bunda har bir to'lovchi o'z fazosida provayder raqamlarini beradi.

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

Qo'llab-quvvatlanadigan barcha tashkilot identifikatorlarining to'liq ro'yxati [OrganizationIdentifierDomainVS](ValueSet-organization-identifier-domain-vs.html) qiymatlar to'plamida keltirilgan.

### Hujjat identifikatorlari {#document-identifiers}

Hujjatlar `doc` nom maydoni orqali identifikatsiya qilinadi. Bu klinik hujjatlar, hisobotlar va boshqa tibbiy hujjatlarni kuzatish imkonini beradi.

**System URI namunasi**: `https://dhp.uz/fhir/core/sid/doc/{country}/{type}[/subtype]`

#### Tibbiy axborot tizimi beradigan raqamlar {#mis-scoped-identifiers}

Ba'zi raqamlarni yozuvni yurituvchi tibbiy axborot tizimi beradi, masalan, kasalxonaga yotqizish yoki dispanser hisobi yozuvining identifikatori. Bunday raqam faqat o'sha tizim ichida yagona: ikki tizim turli yozuvlarga bir xil raqam berishi mumkin. Shuning uchun bunday tizimlarning ildiz URI'si bor, uning ostida esa har bir axborot tizimi uchun alohida tizim kichik tur segmentida joylashadi. Identifikatorlar raqamni bergan axborot tizimining tizimida yuboriladi, hech qachon ildizda emas.

| Ildiz | DMED tizimi | Nimani identifikatsiya qiladi |
|---|---|---|
| `https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number` | [`…/medical-record-number/dmed`](NamingSystem-uzb-medical-record-number-dmed.html) | statsionarga yotqizishni |
| `https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration` | [`…/dispensary-registration/dmed`](NamingSystem-uzb-dispensary-registration-number-dmed.html) | dispanser hisobi yozuvini va u bo'yicha yuborilgan resurslarni |

Dispanser hisobi yozuvi bir nechta resurs sifatida yuboriladi va ularning har biri yozuv raqamini resursni nomlovchi qo'shimcha bilan olib yuradi, masalan, EpisodeOfCare uchun `72414-dispensary` va kuzatuv olib borilayotgan Condition uchun `72414-dispensary-diagnosis`:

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

Bunday raqamlarni yubora boshlagan axborot tizimi o'z tizimini oladi: u ma'lumot yuborishdan oldin NamingSystem bilan birga UZ Core'ga qo'shiladi.

### Mahsulot identifikatorlari {#product-identifiers}

Mahsulotlar `prd` nom maydoni orqali identifikatsiya qilinadi. U nom maydonini platformaning o'zi belgilaydigan raqamlar uchun mo'ljallangan, masalan, qon xizmatlari qon mahsulotlariga beradigan birlik raqamlari. Agar tashqi reestr mahsulot raqami uchun o'z tizim URI'sini e'lon qilsa, o'sha URI'dan foydalaning: masalan, dori vositalari identifikatorlari Asl Belgisi va uzpharminfo.uz reestri tizimlaridan foydalanadi.

**System URI namunasi**: `https://dhp.uz/fhir/core/sid/prd/{country}/{type}[/subtype]`

### Dastur identifikatorlari {#program-identifiers}

`prg` nom maydoni resurs qaysi milliy sog'liqni saqlash dasturi doirasida yaratilganini bildiradi - skrining dasturi, emlash kampaniyasi, surunkali kasallikda dispanser kuzatuvi va hokazo. Barcha dasturlar uchun bitta [tizim](NamingSystem-uzb-health-program.html) ishlatiladi: dastur identifikator qiymatidir, shuning uchun yangi dasturga yangi identifikator tizimi emas, yangi qiymat kerak bo'ladi.

**System URI**: `https://dhp.uz/fhir/core/sid/prg/uz/program`

Qiymat dasturni identifikatsiya qiladi va kod emas: dastur nimani qamrab olishi uning PlanDefinition resursida tavsiflanadi. Har bir milliy dasturga qiymatni Sog'liqni saqlash vazirligi beradi, shuning uchun qiymatlar yagona va qayta ishlatilmaydi. Xususiy provayderlar yuritadigan dasturlar bu tizimga kirmaydi. Allaqachon ishlatilayotgan qiymatlar SNOMED CT konsepti yoki [ScreeningCodeCS](CodeSystem-screening-code-cs.html) kodiga mos kelsa ham amalda qoladi - masalan `171183004` (qandli diabet skriningi), `300007000` (yurak-qon tomir tizimi kasalliklari skriningi) yoki `mserv-0007-00007` (DMED ko'krak bezi saratoni skrining dasturi) - lekin qiymatni shu kod sifatida talqin qilmang. Milliy skrining dasturlari qiymatlari [skrining va patronaj dasturlari turlari](ValueSet-screening-program-type-vs.html) ro'yxatida keltirilgan.

- Dasturning PlanDefinition va ActivityDefinition resurslarida hamda dastur doirasida yaratilgan klinik va ish jarayoni resurslarida ko'rsatiladi: Observation, DiagnosticReport, ServiceRequest, Condition, Procedure, Immunization, Consent, Specimen, Composition, Questionnaire va QuestionnaireResponse.
- Barcha dasturlar uchun umumiy bo'lgan Patient, Practitioner, PractitionerRole va Organization da ko'rsatilmaydi. Bemorning dasturdagi ishtiroki uning doirasida yaratilgan resurslar orqali aks etadi.
- Resurs bir nechta dasturga tegishli bo'lsa, identifikator takrorlanadi.
- Bir xil kasallik bo'yicha skrining o'tkazadigan, lekin turli tizimlar yuritadigan dasturlar turli dasturlar hisoblanadi va turli qiymatlarga ega: DMED ko'krak bezi saratoni skrining dasturi - `mserv-0007-00007`, HPV skrining tizimining dasturi esa `268547008`.
- Resursning o'z biznes identifikatori o'rnini bosmaydi. Boshqa identifikatorlardan farqli o'laroq, dasturning barcha resurslari bir xil qiymatga ega, shuning uchun u alohida resursni identifikatsiya qilmaydi va uni qaysi tizim yaratganini ko'rsatmaydi.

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

### To'liq misol: bir nechta identifikatorga ega bemor

Bemorning bir nechta identifikatori bo'lishi mumkin. Quyida to'g'ri foydalanishni ko'rsatuvchi to'liq misol keltirilgan:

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

### Joriy etish bo'yicha qo'llanma

IdentifierDomainCS CodeSystem dagi barcha tushunchalar tanlanadigan emas. Ota-ona/guruhlovchi tushunchalarda `notSelectable` xususiyati `true` qiymati bilan o'rnatilgan. FHIR resurslarida faqat barg-tushunchalar (haqiqiy identifikator tizimlari) ishlatilishi mumkin:

**Tanlanadigan** (FHIR resurslarida shulardan foydalaning):
- `https://dhp.uz/fhir/core/sid/pid/uz/ni`
- `https://dhp.uz/fhir/core/sid/pid/uz/ppn/local`
- `https://dhp.uz/fhir/core/sid/pro/uz/argos`
- `https://dhp.uz/fhir/core/sid/pro/uz/specialist-certificate`

**Tanlanmaydigan** (faqat ota-ona guruhlari):
- `https://dhp.uz/fhir/core/sid/pid` (root)
- `https://dhp.uz/fhir/core/sid/pid/uz` (mamlakat root)
- `https://dhp.uz/fhir/core/sid/pid/uz/ppn` (pasport root)


#### Qidiruv

Resurslarni identifikator bo'yicha qidirish uchun FHIR standart qidiruv parametrlaridan foydalaning:

```
# | belgisi system va value'ni ajratadi, URL'da %7C sifatida kodlanishi kerak

GET [base]/Patient?identifier=https://dhp.uz/fhir/core/sid/pid/uz/ni|12345678912345
GET [base]/Practitioner?identifier=https://dhp.uz/fhir/core/sid/pro/uz/argos|9876543210
GET [base]/Organization?identifier=https://dhp.uz/fhir/core/sid/org/uz/soliq|200935935
GET [base]/Observation?identifier=https://dhp.uz/fhir/core/sid/prg/uz/program|171183004
```

### Bog'liq resurslar

- [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html)
- [UZCorePatient profili](StructureDefinition-uz-core-patient.html)
- [UZCorePractitioner profili](StructureDefinition-uz-core-practitioner.html)
- [UZCoreOrganization profili](StructureDefinition-uz-core-organization.html)
- [Nomlash tizimlari (NamingSystems)](artifacts.html)
