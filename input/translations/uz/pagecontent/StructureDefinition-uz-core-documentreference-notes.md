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
GET [base]/DocumentReference?identifier=[system]%7C[value]
GET [base]/DocumentReference?status=current
```

**Yaratish**

```
POST [base]/DocumentReference
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "language": "uz",
  "version": "1.0.0",
  "status": "current",
  "content": [{
    "attachment": {
      "contentType": "text/plain",
      "language": "uz",
      "data": "[text in base64]",
      "title": "[title]"
    }
  }]
}
```

**Yangilash** (masalan, xato bilan yaratilgan hujjatni belgilash uchun): to'liq resursni `PUT [base]/DocumentReference/[id]` orqali yuboring, `status` ni `entered-in-error` ga o'zgartiring va bir vaqtdagi o'zgarish ustidan yozilmasligi uchun o'qilgan versiya bilan `If-Match` sarlavhasini qo'shing.

DocumentReference hali [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) da ko'rsatilmagan; yuqoridagi so'rovlar FHIR R5 ning standart qidiruv parametrlaridan foydalanadi.

### Bog'liq bo'limlar

- [UZ Core Consent](StructureDefinition-uz-core-consent.html)
- [Ushbu qo'llanmani qanday o'qish kerak](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [Umumiy ko'rsatmalar](general-guidance.html)
