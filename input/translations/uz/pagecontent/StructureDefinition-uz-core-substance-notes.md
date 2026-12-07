> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tez boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API amallari. So'rovlar JWT kirish tokenini talab qiladi - [Xavfsizlik va autentifikatsiya](api-access.html#security) bo'limiga qarang. `[base]` - [FHIR-serverning bazaviy URL manzili](api-access.html#endpoints); `|` kod tizimini qiymatdan ajratadi va `%7C` ko'rinishida URL-kodlanishi kerak.

**Moddani server id bo'yicha va uning oldingi versiyalarini o'qish**
```
GET [base]/Substance/[id]
GET [base]/Substance/[id]/_history
```
**Qidiruv**
```
GET [base]/Substance?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample%7C247-1
GET [base]/Substance?code=http://snomed.info/sct%7C226863004
GET [base]/Substance?category=food&status=active
```
**Namunani qayd etish**
```
POST [base]/Substance
{
  "resourceType": "Substance",
  "meta": { "profile": [ "https://dhp.uz/fhir/core/StructureDefinition/uz-core-substance" ] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample", "value": "..." } ],
  "instance": true,
  "status": "active",
  "code": { "concept": { "coding": [ { "system": "http://snomed.info/sct", "code": "..." } ], "text": "..." } },
  ...
}
```
**Mavjud moddani yangilash** (masalan, namuna olish dalolatnomasi o'chirilganda `status` ni `entered-in-error` ga o'rnatish)
```
PUT [base]/Substance/[id]
If-Match: W/"3"   # the ETag from your last read; 412 if it changed since
{
  "resourceType": "Substance",
  "id": "[id]",
  "meta": { "profile": [ "https://dhp.uz/fhir/core/StructureDefinition/uz-core-substance" ] },
  "instance": true,
  "status": "entered-in-error",
  ...
}
```
Substance hali [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) da ko'rsatilmagan; yuqoridagi so'rovlar FHIR R5 ning standart qidiruv parametrlaridan foydalanadi.

### Bog'liq bo'limlar

- [UZ Core Specimen](StructureDefinition-uz-core-specimen.html) &middot; [UZ Core Organization](StructureDefinition-uz-core-organization.html)
- [Ish jarayonlari](workflows.html)
- [Ushbu qo'llanmani qanday o'qish kerak](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [Umumiy ko'rsatmalar](general-guidance.html)
