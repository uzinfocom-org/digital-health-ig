> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tezkor boshlash {#quick-start}

So'rovlar uchun JWT kirish tokeni talab etiladi. [Xavfsizlik va autentifikatsiya](api-access.html#security) hamda `[base]` qiymati uchun [FHIR serverining bazaviy URL-manzillari](api-access.html#endpoints) bo'limlariga qarang. Quyida DHPda CareTeam bilan rejalashtirilgan amallar ko'rsatilgan.

**Jamoani resurs identifikatori bo'yicha o'qish**

```http
GET [base]/CareTeam/[id]
```

**Bemor va ishtirokchi bo'yicha faol jamoalarni qidirish**

Agar server `participant` uchun vergul bilan ajratilgan muqobil qiymatlar bo'yicha qidiruvni qo'llab-quvvatlasa, quyidagi so'rovdan foydalaning:

```http
GET [base]/CareTeam?patient=[patient-id]&participant=Practitioner/[id],PractitionerRole/[role-id],Organization/[org-id]&status=active
```

[Ishtirok qoidasiga](#participation) ko'ra, so'rov yuboruvchini ishtirokchining uchala shakli bo'yicha tekshiring. Agar server bir so'rovda faqat bitta `participant` qiymatini qabul qilsa, har bir havola bo'yicha alohida qidirib, natijalarni birlashtiring. So'ng sanalar va so'rov yuboruvchining mosligini ishtirok qoidasi bo'yicha tekshiring.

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

CareTeam hali [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) da ko'rsatilmagan; yuqoridagi so'rovlar FHIR R5 ning standart qidiruv parametrlaridan foydalanadi.

### Tegishli bo'limlar

- [Cheklangan kirish](restricted-access.html#treatment-relationship)
- [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html)
