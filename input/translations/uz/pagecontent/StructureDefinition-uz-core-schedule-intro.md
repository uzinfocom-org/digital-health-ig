> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

UZ Core Schedule rejalashtirish ufqida tibbiyot xodimlari, xonalar, uskunalar yoki xizmatlarning mavjudligini ifodalaydi, masalan onlayn yozilish uchun ochilgan umumiy amaliyot shifokori kabinetining jadvali. Jadval bu kimning vaqti ekanini ko'rsatadi - o'zining `actor` i, masalan [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html), xona sifatida [UZ Core Location](StructureDefinition-uz-core-location.html), [UZ Core Device](StructureDefinition-uz-core-device.html) yoki [UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html). Jadvalning o'zida vaqtlar yo'q: yozilish mumkin bo'lgan, band yoki bloklangan har bir oraliq - bu `Slot.schedule` orqali jadvalga havola qiladigan [UZ Core Slot](StructureDefinition-uz-core-slot.html).

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](must-support.html)). Hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir UZ Core Schedule da bo'lishi shart

Har bir Schedule da kamida bitta `actor` (asosiy FHIR R5 da majburiy) bo'ladi - kimning mavjudligini ifodalashi.

#### Har bir UZ Core Schedule qo'llab-quvvatlashi shart

- jadvalning biznes identifikatori `identifier`, doimo o'z `system` i bilan;
- `active` - jadval ishlatilayotganmi (endi ishlatilmasa false);
- taklif qilinadigan xizmatlarning keng toifasi `serviceCategory` (masalan, konsultatsiya, diagnostika yoki laboratoriya);
- xizmatlar uchun zarur tibbiy mutaxassislik `specialty` (masalan, umumiy tibbiy amaliyot yoki kardiologiya);
- foydalanuvchilarga ko'rsatiladigan jadval nomi `name` o'zbek tilida, rus va qoraqalpoq tillaridagi shakllari `translation` kengaytmasida;
- `actor` - bemor, tibbiyot xodimi, tibbiyot xodimi roli, davolash jamoasi, qarindosh, buyum, tibbiy xizmat yoki xona (Location);
- `planningHorizon` - jadval mavjudlikni belgilaydigan davr;
- matnli izoh `comment` o'zbek tilida, rus va qoraqalpoq tillaridagi shakllari `translation` kengaytmasida.

### JSON ni bosqichma-bosqich tuzish

Quyidagi misollar minimal jadvaldan umumiy amaliyot shifokori kabinetining jadvaliga qadar boradi. Har bir misolda ushbu profil `meta.profile` da ko'rsatilgan.

#### Minimal jadval

Eng kichik yaroqli Schedule o'zining `actor` ini ko'rsatadi, bu yerda - tibbiyot xodimi roli:

```json
{
  "resourceType": "Schedule",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-schedule"]
  },
  "actor": [{ "reference": "PractitionerRole/example-general-practitioner-role" }]
}
```

#### Umumiy amaliyot shifokori kabinetining jadvali

Tibbiyot axborot tizimidan yuborilgan jadval o'zining `identifier` ini o'z ichiga oladi ([quyida](#identifier-slices) qarang). Yozilish uchun ochilgan jadval bemorga unda nimaga yozilish mumkinligini aytadi: TXMK xizmat toifalaridan `serviceCategory` va kasb mutaxassisliklari kod tizimidan `specialty`. Unda bir nechta `actor` bo'lishi mumkin - bu yerda tibbiyot xodimi roli va kabinet. `planningHorizon` jadval qamrab oladigan davrni beradi - bir kun yoki, shifokorning ish vaqti shuncha muddatga yozilish uchun ochiq bo'lsa, bir necha hafta oldinga, bu yerda bitta ish kuni; uning ichidagi yozilish oraliqlari - Slot. Mahalliy kodlarning ko'rsatiladigan nomlari va `name` hamda `comment` o'zbek tilida, shuning uchun resursda `language` `uz` ga teng, `translation` kengaytmasi esa ruscha `name` va `comment` ni beradi:

```json
{
  "resourceType": "Schedule",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-schedule"]
  },
  "language": "uz",
  "identifier": [
    { "system": "https://dhp.uz/fhir/core/sid/doc/uz/schedule", "value": "dmed-doctor-38059-20261102" }
  ],
  "active": true,
  "serviceCategory": [{
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/txmk-cs",
      "code": "A01",
      "display": "Shifokor qabullari va konsultatsiyalari"
    }]
  }],
  "specialty": [{
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/profession-specialization-cs",
      "code": "394814009",
      "display": "Umumiy amaliyot"
    }]
  }],
  "name": "Umumiy amaliyot kabineti jadvali",
  "_name": {
    "extension": [{
      "url": "http://hl7.org/fhir/StructureDefinition/translation",
      "extension": [
        { "url": "lang", "valueCode": "ru" },
        { "url": "content", "valueString": "Расписание кабинета общей практики" }
      ]
    }]
  },
  "actor": [
    { "reference": "PractitionerRole/example-general-practitioner-role" },
    { "reference": "Location/example-gp-office-room" }
  ],
  "planningHorizon": {
    "start": "2026-11-02T08:00:00+05:00",
    "end": "2026-11-02T18:00:00+05:00"
  },
  "comment": "Oldindan yozilish bo'yicha qabul",
  "_comment": {
    "extension": [{
      "url": "http://hl7.org/fhir/StructureDefinition/translation",
      "extension": [
        { "url": "lang", "valueCode": "ru" },
        { "url": "content", "valueString": "Приём по предварительной записи" }
      ]
    }]
  }
}
```

#### Jadval identifikatori {#identifier-slices}

`identifier` `system` URI bo'yicha bo'laklarga ajratilgan, shuning uchun tizim aniq mos kelishi kerak:

| Identifikator | `system` | Kim beradi |
|---|---|---|
| [Jadval identifikatori](NamingSystem-uzb-schedule-identifier.html) | `https://dhp.uz/fhir/core/sid/doc/uz/schedule` | Tibbiyot axborot tizimining jadvallarini DHP ga yuboruvchi konverter |

Konverter identifikatorni manba tizim nomi, shu tizimdagi tibbiyot xodimi ID si va jadval qamrab oladigan kundan tuzadi, shuning uchun `dmed-doctor-38059-20261102` - DMED dagi 38059-shifokorning 2026-yil 2-noyabr jadvali: DMED har bir tibbiyot xodimi uchun kuniga bitta jadval yuboradi. Boshidagi manba tizim nomi turli tizimlarning identifikatorlarini ajratib turadi, shuning uchun identifikator butun mamlakat bo'yicha yagona.

To'liq misol: [umumiy amaliyot shifokori kabinetining jadvali](Schedule-example-gp-schedule.html).

API chaqiruvlari misollari sahifa pastidagi [Tezkor boshlash](#quick-start) bo'limida keltirilgan.
