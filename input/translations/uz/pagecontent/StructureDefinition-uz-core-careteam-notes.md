> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tezkor boshlash {#quick-start}

So'rovlar uchun JWT kirish tokeni talab etiladi. [Xavfsizlik va autentifikatsiya](api-access.html#security) bo'limida autentifikatsiya tartibi, [FHIR serverining bazaviy URL-manzillari](api-access.html#endpoints) ro'yxatida esa `[base]` qiymati keltirilgan.

**Jamoani resurs identifikatori bo'yicha o'qish**

```http
GET [base]/CareTeam/[id]
```

**Bemorning faol jamoalarini qidirish**

```http
GET [base]/CareTeam?patient=[id]&status=active
```

Topilgan jamoada ishtirokchi sanalarini [ishtirokni aniqlash qoidasi](#participation) bo'yicha tekshiring.

CareTeam hali [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) da ko'rsatilmagan. Misollarda standart FHIR R5 amallari va qidiruv parametrlari ishlatiladi.
