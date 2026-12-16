> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tezkor boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API o'zaro ta'sirlari. So'rovlar JWT kirish tokenini talab qiladi - [Xavfsizlik va autentifikatsiya](api-access.html#security) bo'limiga qarang. `[base]` - bu [FHIR server bazaviy URL manzili](api-access.html#endpoints); `|` belgisi identifikator tizimini uning qiymatidan ajratadi va URL'da `%7C` ko'rinishida kodlanishi shart. Quyida DHPda CareTeam bilan rejalashtirilgan amallar ko'rsatilgan.

**Jamoani server id bo'yicha o'qish**

```
GET [base]/CareTeam/[id]
```

**Jamoalarni topish**

```
GET [base]/CareTeam?patient=[id]&status=active
GET [base]/CareTeam?patient=[id]&participant=Practitioner/[id],PractitionerRole/[id],Organization/[id]&status=active
```

Ikkinchi so'rov so'rov yuboruvchi ishtirok etadigan faol jamoalarni topadi: so'rov yuboruvchini ko'rsatishi mumkin bo'lgan barcha havolalarni sanab o'ting, so'ng natijalardagi sanalarni [ishtirok qoidasi](#participation) bo'yicha tekshiring.

**Yangi jamoa yaratish**

```
POST [base]/CareTeam
{
  "resourceType": "CareTeam",
  "meta": { "profile": [ "https://dhp.uz/fhir/core/StructureDefinition/uz-core-careteam" ] },
  ...
}
```

**Mavjud jamoani yangilash**

```
PUT [base]/CareTeam/[id]
If-Match: W/"3"   # the ETag from your last read; 412 if it changed since
{
  "resourceType": "CareTeam",
  "id": "[id]",
  "meta": { "profile": [ "https://dhp.uz/fhir/core/StructureDefinition/uz-core-careteam" ] },
  ...
}
```

CareTeam hali [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) da ko'rsatilmagan; yuqoridagi so'rovlar FHIR R5 ning standart qidiruv parametrlaridan foydalanadi.

### Bog'liq bo'limlar

- [Cheklangan kirish](restricted-access.html#treatment-relationship) &middot; [UZ Core EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html)
- [Ish jarayonlari](workflows.html)
- [Ushbu qo'llanmani qanday o'qish kerak](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [Umumiy ko'rsatmalar](general-guidance.html)
