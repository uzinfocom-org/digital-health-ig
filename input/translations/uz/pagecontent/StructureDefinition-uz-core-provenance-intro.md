> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

UZ Core Provenance Raqamli sog'liqni saqlash platformasidagi klinik yozuvning kelib chiqishi, mualliflik va imzosini qayd etadi. Klinik jihatdan muhim bo'lgan har bir yozuvda uni kim va qachon qayd etganini ko'rsatuvchi Provenance bo'lishi kerak; imzolangan hujjatlar uchun u raqamli imzoni - shifokor DHP da joylashtirilgan iframe orqali oneID yordamida autentifikatsiyadan o'tganda olinadigan - olib boradi va imzolangan resursga havola qiladi. Tizimingiz Provenance ni u yuborayotgan ma'lumotlar bilan birga yozadi - ham yozuvni kim yaratganini qayd etish uchun, ham imzolangan hujjatlar uchun imzoni olib borish uchun. U shuningdek yozuvni kim va qachon o'zgartirganini qayd etadi, masalan, terapevt [Flag](StructureDefinition-uz-core-flag.html) sifatida qayd etilgan qon donorining chetlatishini bekor qilganini yoki tez tibbiy yordam brigadasi vrachi tez tibbiy yordam dispetcherlik tizimi yuborgan [Observation](StructureDefinition-uz-core-observation.html) ni tuzatganini.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi kerak ([Must Support](must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz ma'lumotga ega bo'lganda har bir Must Support elementini to'ldirishi va qabul qilishda uni qayta ishlashi kerak. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, tiplar va terminologiya bog'lanishlarini beradi.

#### Har bir UZ Core Provenance quyidagiga ega bo'lishi shart

Ushbu profil o'zining hech qanday majburiy kardinalligini qo'shmaydi. Talab qilinadigan elementlar asosiy resursdan meros qilib olinganlar: kamida bitta target (ushbu Provenance tavsiflovchi resurs) va kamida bitta who ga ega agent (mas'ul aktor). Bu yerda target klinik yozuvning UZ Core profili, masalan [Observation](StructureDefinition-uz-core-observation.html), [Condition](StructureDefinition-uz-core-condition.html), [Encounter](StructureDefinition-uz-core-encounter.html), [ServiceRequest](StructureDefinition-uz-core-servicerequest.html), [MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) yoki [DocumentReference](StructureDefinition-uz-core-documentreference.html) (to'liq ro'yxat quyidagi [rasmiy ko'rinishlarda](#profile) keltirilgan) yoxud [Bundle](https://hl7.org/fhir/R5/bundle.html) yoki [ImagingStudy](https://hl7.org/fhir/R5/imagingstudy.html) resurslari bilan, agent.who esa UZ Core [PractitionerRole](StructureDefinition-uz-core-practitioner-role.html), [Organization](StructureDefinition-uz-core-organization.html) yoki [Device](StructureDefinition-uz-core-device.html) profillari bilan cheklangan. Shifokor yoki hamshiraga ularning PractitionerRole i orqali havola qilinadi, u ular qaysi lavozimda va qaysi tashkilotda ishlaganini ko'rsatadi.

#### Har bir UZ Core Provenance quyidagini qo'llab-quvvatlashi kerak



- target - ushbu Provenance tegishli bo'lgan yozuv;
- occurredDateTime - faoliyat sodir bo'lgan vaqt;
- bajarilgan activity (required bog'lanish);
- faoliyat tegishli bo'lgan bemor (patient);
- o'zining type i (ishtirok roli, required bog'lanish) va who i (PractitionerRole, Organization yoki Device) bilan agent;
- o'zining role i (required bog'lanish) va u nimaga ishora qilishi bilan entity;
- o'zining type i (required bog'lanish), qachon yaratilgani, kim imzolagani (PractitionerRole), sigFormat va imzo ma'lumotlarini olib boruvchi signature.

> Imzolangan hujjatlar uchun imzo blobi `signature.data` ichida yashaydi; `target` imzolangan hujjatga havola qiladi.

### JSON ni bosqichma-bosqich qurish

Siz klinik jihatdan muhim ma'lumotlarni yuborganingizda Provenance quring - uni kim yaratganini qayd etish va imzolangan hujjatlar uchun imzoni olib borish uchun. Quyidagi misollar server qabul qiladigan eng kichik yozuvdan to'liq imzolangan hujjat hodisasigacha, so'ngra yozuvni o'zgartirishgacha boradi. Bittasini nusxalab oling va moslang - ko'rsatilgan har bir qiymat ushbu profilga muvofiq validatsiyadan o'tadi. To'liq nusxa - bu [misol Provenance](Provenance-example-provenance.html).

#### Siz yuborishingiz kerak bo'lgan eng kichik Provenance

Provenance ga kamida bitta `target` (u tegishli bo'lgan yozuv) va `who` ga ega kamida bitta `agent` (mas'ul aktor) kerak. Ham `target`, ham `agent.who` oddiy References hisoblanadi. Amalda siz shuningdek `occurredDateTime` (faoliyat qachon sodir bo'lgani), bajarilgan `activity` va u tegishli bo'lgan `patient` ni ham yuborasiz:

```json
{
  "resourceType": "Provenance",
  "meta": { "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-provenance"] },
  "target": [
    { "reference": "DocumentReference/example-pdf-document" }
  ],
  "occurredDateTime": "2025-02-05T12:58:00+05:00",
  "activity": {
    "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/v3-DocumentCompletion", "code": "LA" }]
  },
  "patient": { "reference": "Patient/example-patient" },
  "agent": [
    {
      "type": {
        "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/provenance-participant-type", "code": "author" }]
      },
      "who": { "reference": "PractitionerRole/example-practitionerrole" }
    }
  ]
}
```

`activity` va `agent.type` ning har biri required bog'lanishdan foydalanadi - qiymat bog'langan qiymatlar to'plamidan kelishi kerak (quyidagi Snapshot ko'rinishi har birini sanab o'tadi).

#### Raqamli imzoni qo'shish

Ushbu profil mavjud bo'lishining sababi - shifokor DHP da joylashtirilgan iframe orqali oneID yordamida autentifikatsiyadan o'tgandan keyin platforma qaytaradigan raqamli imzoni olib borishdir. `signature` yozuvini qo'shing: uning `type` i u qanday yaratilganini bildiradi (required bog'lanish), `when` u qo'llanilgan moment, `who` xuddi shu PractitionerRole ga havola qiladi, `sigFormat` blobning media tipi, `data` esa base64 da kodlangan imzoning o'zi:

```json
{
  "resourceType": "Provenance",
  "meta": { "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-provenance"] },
  "target": [
    { "reference": "DocumentReference/example-pdf-document" }
  ],
  "occurredDateTime": "2025-02-05T12:58:00+05:00",
  "activity": {
    "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/v3-DocumentCompletion", "code": "LA" }]
  },
  "patient": { "reference": "Patient/example-patient" },
  "agent": [
    {
      "type": {
        "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/provenance-participant-type", "code": "author" }]
      },
      "who": { "reference": "PractitionerRole/example-practitionerrole" }
    }
  ],
  "signature": [
    {
      "type": [
        { "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/signature-type-cs", "code": "biometricAuth" }
      ],
      "when": "2025-02-05T12:58:00+05:00",
      "who": { "reference": "PractitionerRole/example-practitionerrole" },
      "sigFormat": "application/signature+xml",
      "data": "dGhpcyBibG9iIGlzIHNuaXBwZWQ="
    }
  ]
}
```

`target` bu yerda imzolangan [DocumentReference](https://hl7.org/fhir/R5/documentreference.html) ga havola qiladi. `data` qiymati - bu base64 imzo blobi (yuqorida qisqartirilgan); ishlab chiqarishda to'liq blobni yuboring.

#### Yozuvdagi o'zgarishni qayd etish

Tizimingiz yozuvni o'zgartirganda, masalan, terapevt qon donorining chetlatishini uning [Flag](StructureDefinition-uz-core-flag.html) `status` ini `inactive` ga o'zgartirib bekor qilganda, `target` i o'zgartirilgan yozuv bo'lgan Provenance yuboring. `activity` - `amend`, `agent.who` - o'zgartirishni kiritgan shifokorning PractitionerRole i. U kiritgan asos Flag ning o'zida, [workflow-statusReason](https://hl7.org/fhir/extensions/StructureDefinition-workflow-statusReason.html) kengaytmasida saqlanadi. Imzo talab qilinmaydi:

```json
{
  "resourceType": "Provenance",
  "meta": { "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-provenance"] },
  "language": "uz",
  "target": [
    { "reference": "Flag/example-donation-deferral-lifted-flag" }
  ],
  "occurredDateTime": "2026-12-10T11:30:00+05:00",
  "recorded": "2026-12-10T11:30:02+05:00",
  "activity": {
    "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/iso-21089-lifecycle", "code": "amend" }]
  },
  "patient": { "reference": "Patient/example-nodira" },
  "agent": [
    {
      "type": {
        "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/provenance-participant-type", "code": "author" }]
      },
      "who": { "reference": "PractitionerRole/example-internist-role" }
    }
  ]
}
```

To'liq misol - [chetlatish bekor qilingani haqidagi Provenance](Provenance-example-flag-amendment-provenance.html).

Foydalanuvchilari nomidan yozuvlarni o'zgartiradigan tizim ham xuddi shunday qiladi, chunki uning kirish tokeni faqat tizimni aniqlaydi: o'zgartirishni qaysi tibbiyot xodimi kiritganini DHP aynan Provenance orqali biladi. Tez tibbiy yordam brigadasi vrachi tizim yuborgan yurak urish tezligini tez tibbiy yordam dispetcherlik tizimida tuzatganda, tizim Observation ni yangilaydi va `agent.who` da vrachning PractitionerRole i, `encounter` da esa tez tibbiy yordam chaqiruvi ko'rsatilgan Provenance yuboradi. `occurredDateTime` - vrach tuzatishni kiritgan vaqt. Yozuv mazmunidagi har qanday o'zgarish, jumladan tuzatishlar uchun `activity` - `amend`:

```json
{
  "resourceType": "Provenance",
  "meta": { "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-provenance"] },
  "language": "uz",
  "target": [
    { "reference": "Observation/example-ambulance-heart-rate" }
  ],
  "encounter": { "reference": "Encounter/example-ambulance-encounter" },
  "occurredDateTime": "2026-03-14T22:10:00+05:00",
  "recorded": "2026-03-14T22:10:03+05:00",
  "activity": {
    "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/iso-21089-lifecycle", "code": "amend" }]
  },
  "patient": { "reference": "Patient/example-patient" },
  "agent": [
    {
      "type": {
        "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/provenance-participant-type", "code": "author" }]
      },
      "who": { "reference": "PractitionerRole/example-ambulance-doctor-role" }
    }
  ]
}
```

To'liq misol - [yurak urish tezligi tuzatilgani haqidagi Provenance](Provenance-example-ambulance-observation-correction-provenance.html).

API chaqiruvlari misollari va namunaviy yuk uchun ushbu sahifaning pastidagi [Tezkor boshlash](#quick-start) bo'limiga qarang.
