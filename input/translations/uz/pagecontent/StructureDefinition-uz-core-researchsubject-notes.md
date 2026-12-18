> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tezkor boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API amallari. So'rovlar uchun JWT kirish tokeni talab qilinadi - [Xavfsizlik va autentifikatsiya](api-access.html#security) bo'limiga qarang. `[base]` - bu [FHIR server bazaviy URL manzili](api-access.html#endpoints); `|` kod tizimini koddan ajratadi va URL da `%7C` sifatida kodlanishi shart.

**Server identifikatori bo'yicha o'qish**

```
GET [base]/ResearchSubject/[id]
```

**Ishtirok yozuvlarini qidirish**

```
GET [base]/ResearchSubject?subject=Patient/[id]
GET [base]/ResearchSubject?study=ResearchStudy/[id]
```

Birinchi so'rov bemor ishtirok etayotgan tadqiqot guruhlarini Bemor portali ko'rsatgandek qaytaradi; ikkinchisi - tadqiqot ishtirokchilarini.

**Yaratish**

```
POST [base]/ResearchSubject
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
    }
  }],
  "period": { "start": "2026-12-09" },
  "study": { "reference": "ResearchStudy/[id]" },
  "subject": { "reference": "Patient/[id]" },
  "consent": [{ "reference": "Consent/[id]" }]
}
```

**Yangilash** (masalan, bemor guruhdan chiqqanda): to'liq resursni `PUT [base]/ResearchSubject/[id]` orqali yuboring, `progress` dagi `on-study` yozuviga `endDate` qo'shing, `subjectState` qiymati `off-study` bo'lgan yangi `progress` yozuvini qo'shing, `period.end` ni chiqish sanasiga o'zgartiring hamda bir vaqtdagi o'zgarish ustidan yozilmasligi uchun o'qilgan versiya bilan `If-Match` sarlavhasini qo'shing.

ResearchSubject hali [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) da ko'rsatilmagan; yuqoridagi so'rovlar FHIR R5 ning standart qidiruv parametrlaridan foydalanadi.

### Bog'liq bo'limlar

- [UZ Core Patient](StructureDefinition-uz-core-patient.html) &middot; [UZ Core Consent](StructureDefinition-uz-core-consent.html)
- [Ushbu qo'llanmani qanday o'qish kerak](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [Umumiy ko'rsatmalar](general-guidance.html)
