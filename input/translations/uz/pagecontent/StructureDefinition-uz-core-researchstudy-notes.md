> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tezkor boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API amallari. So'rovlar uchun JWT kirish tokeni talab qilinadi - [Xavfsizlik va autentifikatsiya](api-access.html#security) bo'limiga qarang. `[base]` - bu [FHIR server bazaviy URL manzili](api-access.html#endpoints); `|` kod tizimini koddan ajratadi va URL da `%7C` sifatida kodlanishi shart.

**Server identifikatori bo'yicha o'qish**

```
GET [base]/ResearchStudy/[id]
```

**Tadqiqotlarni qidirish**

```
GET [base]/ResearchStudy?status=active&progress-state=http://hl7.org/fhir/research-study-status%7Crecruiting
GET [base]/ResearchStudy?identifier=[system]%7C[value]
```

Birinchi so'rov Bemor portali bemorlarga ko'rsatadigan tadqiqotlarni qaytaradi: faol va qabul ochiq. U UZ Core ning [progress-state](SearchParameter-uz-core-researchstudy-progress-state.html) qidiruv parametridan foydalanadi, chunki asosiy FHIR R5 da `progressStatus.state` bo'yicha faqat tarkibiy qidiruv parametrlari bor, masalan `progress-status-state-actual`. Parametr faqat joriy qabul holatini hisobga oladi (`actual` = `true` va `period.end` siz yozuv), shuning uchun qabuli yopilgan tadqiqotlar qaytarilmaydi.

**Yaratish**

```
POST [base]/ResearchStudy
{
  "resourceType": "ResearchStudy",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchstudy"]
  },
  "language": "uz",
  "title": "[study name]",
  "status": "active",
  "progressStatus": [{
    "state": {
      "coding": [{
        "system": "http://hl7.org/fhir/research-study-status",
        "code": "recruiting"
      }]
    },
    "actual": true,
    "period": { "start": "[date recruitment opened]" }
  }],
  "descriptionSummary": "[who the study is for and what participation gives]",
  "relatedArtifact": [{
    "type": "depends-on",
    "classifier": [{
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/research-study-artifact-cs",
        "code": "questionnaire"
      }]
    }],
    "resource": "[questionnaire url]|[version]"
  }, {
    "type": "depends-on",
    "classifier": [{
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/research-study-artifact-cs",
        "code": "consent-text"
      }]
    }],
    "resourceReference": { "reference": "DocumentReference/[id]" }
  }]
}
```

**Yangilash** (masalan, tavsifni tuzatish uchun): to'liq resursni `PUT [base]/ResearchStudy/[id]` orqali yuboring va bir vaqtdagi o'zgarish ustidan yozilmasligi uchun o'qilgan versiya bilan `If-Match` sarlavhasini qo'shing.

**Qabulni yopish**: tadqiqotni o'qing, `progressStatus` dagi joriy `recruiting` yozuviga `period.end` ni qo'ying, `actual` = `true` va `period.start` bilan `closed-to-accrual` yozuvini qo'shing va to'liq resursni yuqoridagidek `PUT` va `If-Match` bilan yuboring.

ResearchStudy hali [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) da ko'rsatilmagan; yuqoridagi so'rovlar FHIR R5 ning standart qidiruv parametrlaridan va UZ Core ning `progress-state` qidiruv parametridan foydalanadi.

### Bog'liq bo'limlar

- [UZ Core Questionnaire](StructureDefinition-uz-core-questionnaire.html)
- [Ushbu qo'llanmani qanday o'qish kerak](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [Umumiy ko'rsatmalar](general-guidance.html)
