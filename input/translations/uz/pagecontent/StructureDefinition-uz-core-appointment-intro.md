> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

UZ Core Appointment bemor va tibbiy yordam ishtirokchilari o'rtasidagi rejalashtirilgan o'zaro ta'sirni ifodalaydi, masalan umumiy amaliyot shifokoriga yozilgan ambulator konsultatsiya. Qabulga yozuv `slot` orqali bir yoki bir nechta [UZ Core Slot](StructureDefinition-uz-core-slot.html)ni egallashi mumkin, bo'lib o'tgan tashrifni qayd etuvchi [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) esa unga `Encounter.appointment` orqali havola qiladi.

### Majburiy va Must Support ma'lumot elementlari {#mandatory-and-must-support-data-elements}

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](must-support.html)). Hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologik bog'lanishlarni beradi.

#### Har bir UZ Core Appointment da bo'lishi shart

Har bir Appointment da `status` va o'z `status` iga ega kamida bitta ishtirokchi `participant` bo'ladi; bu talablar asosiy resursdan keladi.

#### Har bir UZ Core Appointment qo'llab-quvvatlashi shart

- qabul identifikatori (manba tizim va undagi qabul ID si) va holat (proposed / pending / booked / arrived / fulfilled / cancelled / noshow / entered-in-error / checked-in / waitlist);
- bekor qilish sababi va qabul bekor qilingan sana;
- sinf, xizmat toifasi, mutaxassislik va qabul turi;
- qabul sababi, uning ustuvorligi va tavsifi;
- u almashtiradigan qabul, boshlanish va tugash vaqti hamda davomiyligi;
- egallagan slotlari va yaratilgan vaqti;
- bemor yoki guruh va ishtirokchilar, ularning rollari, davrlari va ijrochilari bilan.

Har bir qabul alohida yoziladi: O'zbekistondagi qabulga yozish tizimlari takrorlanuvchi seriyalar yaratmaydi, shuning uchun tashriflar kursi alohida qabullar to'plamidan iborat bo'ladi.

### JSON ni bosqichma-bosqich tuzish {#building-the-json-step-by-step}

Quyidagi misollar minimal qabuldan yozilgan konsultatsiya va bekor qilingan qabulgacha boradi. Har bir misolda ushbu profil `meta.profile` da ko'rsatilgan.

#### Minimal qabul

Eng kichik yaroqli Appointment da `status` va o'z `status` iga ega bitta ishtirokchi `participant` bo'ladi. Tasdiqlangan qabul qachon bo'lishini ham ko'rsatadi: `start` va `end` `instant` turida, shuning uchun har doim soniyalar va vaqt mintaqasi siljishini o'z ichiga oladi, O'zbekistonda `+05:00`:

```json
{
  "resourceType": "Appointment",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-appointment"]
  },
  "status": "booked",
  "start": "2026-11-02T09:00:00+05:00",
  "end": "2026-11-02T09:30:00+05:00",
  "subject": { "reference": "Patient/example-patient" },
  "participant": [{
    "actor": { "reference": "Patient/example-patient" },
    "status": "accepted"
  }]
}
```

#### Yozilgan konsultatsiya

Tasdiqlangan qabul [qabul identifikatorini](NamingSystem-uzb-appointment-identifier.html) ([quyida](#identifier-slices) qarang) o'z ichiga oladi - manba tizim nomi va undagi qabul ID si, masalan `dmed-6004649` - va tashrif turini ko'rsatadi: uchrashuv sinflaridan `class`, TXMK xizmat toifalaridan `serviceCategory`, kasb mutaxassisliklaridan `specialty` va HL7 v2 `appointmentType`. `slot` qabul shifokor jadvalida egallagan [UZ Core Slot](StructureDefinition-uz-core-slot.html)ga havola qiladi, shifokor esa o'zining PractitionerRole i orqali ishtirok etadi. `reason` `CodeableReference` turida: unda kod, bemor holatiga havola yoki ikkalasi ham bo'lishi mumkin. Mahalliy kodlarning ko'rsatiladigan nomlari o'zbek tilida, shuning uchun resurs `language` ni `uz` ga tenglashtiradi:

```json
{
  "resourceType": "Appointment",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-appointment"]
  },
  "language": "uz",
  "identifier": [{ "system": "https://dhp.uz/fhir/core/sid/doc/uz/appointment", "value": "dmed-6004649" }],
  "status": "booked",
  "class": [{
    "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/v3-ActCode", "code": "AMB" }]
  }],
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
  "appointmentType": {
    "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/v2-0276", "code": "FOLLOWUP" }]
  },
  "reason": [{
    "reference": { "reference": "Condition/example-headache" }
  }],
  "start": "2026-11-02T09:30:00+05:00",
  "end": "2026-11-02T10:00:00+05:00",
  "minutesDuration": 30,
  "slot": [{ "reference": "Slot/example-slot-busy" }],
  "subject": { "reference": "Patient/example-patient" },
  "participant": [
    {
      "actor": { "reference": "Patient/example-patient" },
      "status": "accepted"
    },
    {
      "type": [{
        "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/v3-ParticipationType", "code": "ATND" }]
      }],
      "actor": { "reference": "PractitionerRole/example-general-practitioner-role" },
      "status": "accepted"
    }
  ]
}
```

#### Bekor qilingan qabul

Qabul bekor qilinganda uning `status` i `cancelled` ga aylanadi, `cancellationDate` qachon, `cancellationReason` esa nima sababdan bekor qilinganini milliy qabulni bekor qilish sabablari yordamida ko'rsatadi:

```json
{
  "resourceType": "Appointment",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-appointment"]
  },
  "status": "cancelled",
  "cancellationReason": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/appointment-cancellation-reason-cs",
      "code": "apcan-0001-00002"
    }]
  },
  "start": "2026-11-02T09:00:00+05:00",
  "end": "2026-11-02T09:30:00+05:00",
  "cancellationDate": "2026-11-01T09:00:00+05:00",
  "subject": { "reference": "Patient/example-patient" },
  "participant": [{
    "actor": { "reference": "Patient/example-patient" },
    "status": "accepted"
  }]
}
```

#### Qabul identifikatori {#identifier-slices}

`identifier` `system` URI bo'yicha bo'laklarga ajratilgan, shuning uchun tizim aniq mos kelishi kerak:

| Identifikator | `system` | Kim beradi |
|---|---|---|
| [Qabul identifikatori](NamingSystem-uzb-appointment-identifier.html) | `https://dhp.uz/fhir/core/sid/doc/uz/appointment` | Tibbiyot axborot tizimining qabullarini DHP ga yuboruvchi konverter |

To'liq misollar - [tasdiqlangan qabul](Appointment-example-appointment.html) va [bekor qilingan qabul](Appointment-example-appointment-cancelled.html).

API chaqiruvlari misollari uchun ushbu sahifa pastidagi [Tezkor boshlash](#quick-start) bo'limiga qarang.
