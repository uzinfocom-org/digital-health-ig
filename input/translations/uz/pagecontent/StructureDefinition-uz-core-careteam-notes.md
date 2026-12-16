> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tezkor boshlash {#quick-start}

So'rovlar uchun JWT kirish tokeni talab etiladi. [Xavfsizlik va autentifikatsiya](api-access.html#security) hamda `[base]` qiymati uchun [FHIR serverining bazaviy URL-manzillari](api-access.html#endpoints) bo'limlariga qarang. Quyida DHPda CareTeam bilan rejalashtirilgan amallar ko'rsatilgan.

**Jamoani resurs identifikatori bo'yicha o'qish**

```http
GET [base]/CareTeam/[id]
```

**Bemor va ishtirokchi bo'yicha faol jamoalarni qidirish**

```http
GET [base]/CareTeam?patient=[id]&participant=[id]&status=active
```

`participant` uchun resurs turi ko'rsatilgan havoladan foydalaning, masalan `PractitionerRole/[role-id]`. Natijalardagi sanalar va so'rov yuboruvchining mosligini [ishtirok qoidasi](#participation) bo'yicha tekshiring.

**Jamoa yaratish**

```http
POST [base]/CareTeam
Content-Type: application/fhir+json
```

[CareTeam JSON misoli](#building-the-json) ni bemor va ishtirokchilar ma'lumotlariga moslab yuboring.

**Jamoani yangilash**

```http
PUT [base]/CareTeam/[id]
Content-Type: application/fhir+json
If-Match: W/"3"
```

CareTeam resursini `id` bilan birga to'liq yuboring. `If-Match` maydonida oxirgi o'qishdagi ETag qiymatini ko'rsating. Versiya o'zgargan bo'lsa, FHIR `412 Precondition Failed` qaytaradi. Joriy versiyani o'qing va o'zgarishni qayta kiriting.

CareTeam hali [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) da ko'rsatilmagan. Yuqoridagi qidiruvlar FHIR R5 standart parametrlaridan foydalanadi.

### Tegishli bo'limlar

- [Cheklangan kirish](restricted-access.html#treatment-relationship)
- [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html)
