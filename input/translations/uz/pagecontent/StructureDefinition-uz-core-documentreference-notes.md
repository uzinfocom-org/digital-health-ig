> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tezkor boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API amallari. So'rovlar uchun JWT kirish tokeni talab qilinadi - [Xavfsizlik va autentifikatsiya](api-access.html#security) bo'limiga qarang. `[base]` - bu [FHIR server bazaviy URL manzili](api-access.html#endpoints); `|` kod tizimini koddan ajratadi va URL da `%7C` sifatida kodlanishi shart.

**Server identifikatori bo'yicha o'qish**

```
GET [base]/DocumentReference/[id]
```

Bemor portali bemor ixtiyoriy tadqiqot guruhiga qo'shilishidan oldin rozilik matnini shu tarzda o'qiydi.

**Hujjatlarni qidirish**

```
GET [base]/DocumentReference?patient=Patient/[id]
GET [base]/DocumentReference?patient=Patient/[id]&type=http://loinc.org%7C18842-5
GET [base]/DocumentReference?type=http://loinc.org%7C59284-0&status=current
```

Ikkinchi so'rov bemorning chiqarish epikrizlarini, uchinchisi esa amaldagi rozilik matnlarini topadi.

**Yaratish**

```
POST [base]/DocumentReference
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "language": "uz",
  "status": "current",
  "type": {
    "coding": [{ "system": "http://loinc.org", "code": "18842-5", "display": "Discharge Summary" }]
  },
  "subject": { "reference": "Patient/[id]" },
  "date": "[dateTime]",
  "author": [{ "reference": "PractitionerRole/[id]" }],
  "content": [{
    "attachment": {
      "contentType": "application/pdf",
      "language": "uz",
      "url": "[url of the document]",
      "title": "[title]"
    }
  }]
}
```

**Yangilash** (masalan, xato bilan yaratilgan hujjatni belgilash uchun): to'liq resursni `PUT [base]/DocumentReference/[id]` orqali yuboring, `status` ni `entered-in-error` ga o'zgartiring va bir vaqtdagi o'zgarish ustidan yozilmasligi uchun o'qilgan versiya bilan `If-Match` sarlavhasini qo'shing.

DocumentReference hali [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) da ko'rsatilmagan; yuqoridagi so'rovlar FHIR R5 ning standart qidiruv parametrlaridan foydalanadi.

### Bog'liq bo'limlar

- [UZ Core Consent](StructureDefinition-uz-core-consent.html)
- [UZ Core DiagnosticReport](StructureDefinition-uz-core-diagnostic-report.html)
- [UZ Core Provenance](StructureDefinition-uz-core-provenance.html)
- [Ushbu qo'llanmani qanday o'qish kerak](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [Umumiy ko'rsatmalar](general-guidance.html)
