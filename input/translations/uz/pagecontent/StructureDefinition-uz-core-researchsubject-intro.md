> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

UZ Core ResearchSubject bemorning tadqiqotdagi ishtirokini qayd etadi, masalan bemor Bemor portalida qo'shiladigan ixtiyoriy tadqiqot guruhida. Bemor guruhni ochadi, ishtirok etishga rozilik beradi va tadqiqot so'rovnomasiga javob beradi. Agar hech bir javob ishtirokni istisno qilmasa, bemor guruhga qo'shiladi; aks holda ishtirok yozuvida bemor mos kelmasligi qayd etiladi. Ishtirokchi - odatda [UZ Core bemori](StructureDefinition-uz-core-patient.html), rozilik - [UZ Core roziligi](StructureDefinition-uz-core-consent.html), tadqiqot - ResearchStudy resursi. Bemor guruhdan chiqqanda, o'sha ishtirok yozuvida chiqish sanasi saqlanadi.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](must-support.html)). Hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir UZ Core ResearchSubject da bo'lishi shart

Har bir ResearchSubject da `status`, tadqiqot `study` va ishtirokchi `subject` bo'ladi (uchalasi ham asosiy FHIR R5 da majburiy).

#### Har bir UZ Core ResearchSubject qo'llab-quvvatlashi shart

- ishtirok yozuvining holati `status` (yozuv ishlatilayotganda active);
- `progress.subjectState` dagi ishtirok holati (on-study / ineligible / off-study);
- ishtirok davri `period` - bemorning qo'shilgan va chiqqan sanasi;
- bemor ishtirok etayotgan tadqiqot `study` - [UZ Core ResearchStudy](StructureDefinition-uz-core-researchstudy.html);
- ishtirokchi `subject` - odatda bemor;
- bemorning ishtirok etishga roziligi `consent`.

### JSON ni bosqichma-bosqich tuzish

Quyidagi misollar minimal ishtirok yozuvidan ixtiyoriy tadqiqot guruhiga qo'shilgan bemorga va undan chiqqan bemorga qadar boradi. Har bir misolda ushbu profil `meta.profile` da ko'rsatilgan.

#### Minimal ishtirok yozuvi

Eng kichik yaroqli ResearchSubject da `status`, `study` va `subject` bo'ladi:

```json
{
  "resourceType": "ResearchSubject",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchsubject"]
  },
  "status": "active",
  "study": { "reference": "ResearchStudy/example-voluntary-research-study" },
  "subject": { "reference": "Patient/example-salim" }
}
```

#### Bemor ixtiyoriy tadqiqot guruhiga qo'shiladi

Bemor rozilik beradi va so'rovnomaga javob beradi, hech bir javob ishtirokni istisno qilmaydi. Ishtirok yozuvida `progress` da `on-study` holati, `period.start` da qo'shilish sanasi va rozilik qayd etiladi. `status` `active` bo'lib qoladi: bu yozuvning holati, ishtirokning borishi esa `progress.subjectState` da beriladi. Agar javob ishtirokni istisno qilsa, `progress.subjectState` `ineligible` bo'ladi, `period` to'ldirilmaydi, javoblar saqlanadi, rozilik esa nofaol bo'ladi:

```json
{
  "resourceType": "ResearchSubject",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchsubject"]
  },
  "status": "active",
  "progress": [{
    "type": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state-type",
        "code": "Enrollment"
      }]
    },
    "subjectState": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state",
        "code": "on-study"
      }]
    },
    "startDate": "2026-12-09"
  }],
  "period": { "start": "2026-12-09" },
  "study": { "reference": "ResearchStudy/example-voluntary-research-study" },
  "subject": { "reference": "Patient/example-salim" },
  "consent": [{ "reference": "Consent/example-research-consent" }]
}
```

#### Bemor guruhdan chiqadi

Bemor chiqqanda o'sha ResearchSubject yangilanadi: `progress` dagi `on-study` yozuviga `endDate` qo'shiladi, yangi `progress` yozuvi `off-study` ni qayd etadi, `period.end` esa chiqish sanasini saqlaydi. Rozilik o'zining Consent resursida faol emas holatiga o'tadi:

```json
{
  "resourceType": "ResearchSubject",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchsubject"]
  },
  "status": "active",
  "progress": [{
    "type": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state-type",
        "code": "Enrollment"
      }]
    },
    "subjectState": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state",
        "code": "on-study"
      }]
    },
    "startDate": "2026-12-09",
    "endDate": "2026-12-15"
  }, {
    "type": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state-type",
        "code": "Enrollment"
      }]
    },
    "subjectState": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state",
        "code": "off-study"
      }]
    },
    "startDate": "2026-12-15"
  }],
  "period": { "start": "2026-12-09", "end": "2026-12-15" },
  "study": { "reference": "ResearchStudy/example-voluntary-research-study" },
  "subject": { "reference": "Patient/example-salim" },
  "consent": [{ "reference": "Consent/example-research-consent-inactive" }]
}
```

To'liq misollar: [guruhga qo'shilgan](ResearchSubject-example-research-subject-on-study.html), [ishtirok etishga mos kelmagan](ResearchSubject-example-research-subject-ineligible.html) va [guruhdan chiqqan](ResearchSubject-example-research-subject-off-study.html) bemor ishtiroki, shuningdek tadqiqotda ishtirok etishga roziliklar: [berilgan](Consent-example-research-consent.html), [chiqqandan keyingi](Consent-example-research-consent-inactive.html) va [mos kelmagan bemorning](Consent-example-research-consent-ineligible.html).

API chaqiruvlari misollari sahifa pastidagi [Tezkor boshlash](#quick-start) bo'limida keltirilgan.
