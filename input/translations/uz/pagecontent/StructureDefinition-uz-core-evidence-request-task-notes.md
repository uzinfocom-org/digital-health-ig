> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tezkor boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API amallari. So'rovlar uchun JWT kirish tokeni talab qilinadi - [Xavfsizlik va autentifikatsiya](api-access.html#security) bo'limiga qarang. `[base]` - bu [FHIR server bazaviy URL manzili](api-access.html#endpoints); `|` kod tizimini koddan ajratadi va URL da `%7C` sifatida kodlanishi shart.

**Server identifikatori bo'yicha o'qish**

```
GET [base]/Task/[id]
```

**Dalil yig'ish so'rovlarini qidirish**

```
GET [base]/Task?code=https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs%7Cevidence-request
GET [base]/Task?code=https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs%7Cevidence-request&status=requested
GET [base]/Task?code=https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs%7Cevidence-request&authored-on=ge2026-12-01
```

Birinchi so'rov PHR boshqaruv panelining «Dalil yig'ish so'rovlari» bo'limidagi ro'yxatni qaytaradi.

**Yaratish**

```
POST [base]/Task
{
  "resourceType": "Task",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-evidence-request-task"]
  },
  "status": "requested",
  "intent": "order",
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
      "code": "evidence-request"
    }]
  },
  "description": "[subject and description]",
  "authoredOn": "2026-12-09",
  "requester": { "reference": "PractitionerRole/example-practitionerrole" },
  "input": [{
    "type": {
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
        "code": "evidence-basis"
      }]
    },
    "valueReference": { "reference": "Condition/[id]" }
  }]
}
```

**Yangilash** (so'rovni bajarilgan deb belgilash yoki bekor qilish uchun): to'liq resursni `PUT [base]/Task/[id]` orqali yuboring - `status` ni `completed` ga o'zgartirib, bajarilgan sanani `lastModified` ga yozib `note` qo'shing yoki `status` ni `cancelled` yoki `entered-in-error` ga o'zgartirib, `statusReason` qo'shib bekor qilingan sanani `lastModified` ga yozing - va bir vaqtdagi o'zgarish ustidan yozilmasligi uchun o'qilgan versiya bilan `If-Match` sarlavhasini qo'shing.

Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html#Task1-70) da keltirilgan.

### Bog'liq bo'limlar

- [UZ Core Condition](StructureDefinition-uz-core-condition.html) &middot; [UZ Core Observation](StructureDefinition-uz-core-observation.html)
- [Ushbu qo'llanmani qanday o'qish kerak](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [Umumiy ko'rsatmalar](general-guidance.html)
