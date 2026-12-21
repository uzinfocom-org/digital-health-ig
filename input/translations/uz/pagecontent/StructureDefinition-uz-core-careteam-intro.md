> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

UZ Core CareTeam bemorga tibbiy yordam ko'rsatishda kim va qaysi davrda ishtirok etishini qayd etadi. Boshqa profillar, masalan [CarePlan](StructureDefinition-uz-core-careplan.html), [Encounter](StructureDefinition-uz-core-encounter.html) va [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html), jamoaga havola berishi mumkin. Bemor `subject` maydonida ko'rsatiladi.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar majburiy yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi kerak ([Must Support](must-support.html)). Ularning hammasi majburiy emas. Tizim ma'lumot bo'lganda har bir Must Support elementini to'ldiradi va qabul qilganda qayta ishlaydi. Aniq kardinalliklar, turlar va terminologiya bog'lanishlari [profil tavsifida](#profile) berilgan.

#### UZ Core CareTeam uchun majburiy elementlar

Har bir jamoada `status` va `subject` maydonida [bemorga havola](StructureDefinition-uz-core-patient.html) bo'lishi kerak. Har bir ishtirokchi uchun `member` havolasi va `start` maydonida boshlanish sanasi ko'rsatilgan `coveragePeriod` bo'lishi kerak. Sana nima uchun yo'qligini bildiruvchi kengaytma sana qiymatining o'rnini bosa olmaydi.

#### UZ Core CareTeam qo'llab-quvvatlashi kerak bo'lgan elementlar

- jamoa holati (`proposed`, `active`, `suspended`, `inactive`, `entered-in-error`)
- `subject` maydonida bemor va `period` maydonida jamoaning umumiy faoliyat davri
- ishtirokchilarga havolalar va ularning `coveragePeriod` davrlari, tugash sanasi ma'lum bo'lganda uni ham ko'rsating

### Berilgan sanadagi ishtirok {#participation}

Jamoa holati `active` bo'lsa va sana `participant.coveragePeriod` ichiga hamda jamoa davri ko'rsatilgan bo'lsa, `CareTeam.period` ichiga tushsa, ishtirok shu sanada faol hisoblanadi. [FHIR Period](https://hl7.org/fhir/R5/datatypes-definitions.html#Period) davrining ko'rsatilgan ikkala chegarasi ham davrga kiradi. Ishtirokchining `end` maydoni bo'lmasa, ishtirok `start` dan boshlanadi va jamoa faol bo'lib, sana ko'rsatilgan jamoa davriga to'g'ri kelganicha davom etadi.

Rejalashtirilgan DHP siyosatiga ko'ra, so'rov yuboruvchi `member` havolasiga quyidagi qoidalardan biri bo'yicha mos kelsa, faol ishtirok [davolash munosabatini](restricted-access.html#treatment-relationship) belgilaydi.

- `Practitioner` ko'rsatilgan tibbiyot xodimiga mos keladi.
- `PractitionerRole` so'rov yuboruvchi rolda ko'rsatilgan tibbiyot xodimi bo'lsa va shu rolda ko'rsatilgan tashkilot nomidan ishlayotgan bo'lsa, so'rovga mos keladi. `organization` maydoni bo'lmagan rol kirish uchun asos bo'lmaydi.
- `Organization` shu tashkilot nomidan kirishga ruxsat beradigan rol bilan ish yurituvchi tibbiyot xodimlariga mos keladi.

`Patient`, `RelatedPerson` va ichki `CareTeam` havolalari yordam ko'rsatishning boshqa ishtirokchilarini qayd etadi. CareTeam orqali davolash munosabatini aniqlash uchun DHP yuqoridagi uchta qoidani qo'llaydi. Qaysi yozuvlar va amallar uchun ruxsat berilishini tegishli kirish siyosati belgilaydi.

### JSON tuzilishini bosqichma-bosqich yaratish {#building-the-json}

#### Rejalashtirilgan jamoani qayd etish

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

`proposed` holatidagi jamoani ishtirokchilar tayinlanishidan oldin qayd etish mumkin. `subject` maydonida `Patient` resursiga havola ko'rsatiladi.

#### Tibbiyot xodimini o'z tashkilotidagi roli bilan qo'shish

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

Faol jamoa ishtirokchisi `PractitionerRole` orqali ko'rsatilgan. DHP shu rolda ko'rsatilgan tashkilotni hisobga oladi. Ishtirok davrining tugash sanasi ochiq.

#### Jamoa davri va boshqa ishtirokchilarni ko'rsatish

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

2026-yil 1-dekabrda shifokor roli va tashkilot faol ishtirokchilar hisoblanadi. Terapevtning ishtiroki 15-noyabrda tugagan. 2027-yil 1-yanvarda resursda `active` holati turgan bo'lsa ham, jamoaning umumiy faoliyat davri tugagan.

[Bemor jamoasining to'liq misoli](CareTeam-example-careteam-membership.html) va [Tezkor boshlash](#quick-start) bo'limiga qarang.
