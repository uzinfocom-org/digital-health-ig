> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tezkor boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API amallari. So'rovlar uchun JWT kirish tokeni talab qilinadi - [Xavfsizlik va autentifikatsiya](api-access.html#security) bo'limiga qarang. `[base]` - bu [FHIR server bazaviy URL manzili](api-access.html#endpoints); `|` kod tizimini koddan ajratadi va URL da `%7C` sifatida kodlanishi shart.

**Server identifikatori bo'yicha o'qish**

```
GET [base]/Appointment/[id]
```

**Qabullarni qidirish**

```
GET [base]/Appointment?identifier=https://dhp.uz/fhir/core/sid/doc/uz/appointment%7Cdmed-6004649
GET [base]/Appointment?patient=Patient/[id]&status=booked&date=ge2026-11-02
GET [base]/Appointment?practitioner=PractitionerRole/[id]&date=ge2026-11-02&date=lt2026-11-03
GET [base]/Appointment?slot=Slot/[id]
```

Ikkinchi so'rov bemorning kelgusi tasdiqlangan qabullarini topadi; uchinchisi bitta shifokorning bir kundagi qabullarini chiqaradi.

**Yaratish**

```
POST [base]/Appointment
{
  "resourceType": "Appointment",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-appointment"]
  },
  "status": "booked",
  "start": "2026-11-02T09:30:00+05:00",
  "end": "2026-11-02T10:00:00+05:00",
  "slot": [{ "reference": "Slot/[id]" }],
  "subject": { "reference": "Patient/[id]" },
  "participant": [{
    "actor": { "reference": "Patient/[id]" },
    "status": "accepted"
  }]
}
```

**Yangilash** (masalan, qabulni bekor qilish uchun): to'liq resursni `PUT [base]/Appointment/[id]` orqali yuboring, `status` ni `cancelled` ga o'zgartiring, `cancellationReason` va `cancellationDate` ni ko'rsating hamda o'qilgan versiyani o'z ichiga olgan `If-Match` sarlavhasini qo'shing.

Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html#Appointment1-4) da keltirilgan.

### Bog'liq bo'limlar

- [UZ Core Slot](StructureDefinition-uz-core-slot.html) &middot; [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) &middot; [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html)
- [Bemor yo'li](workflow-patient-journey.html) &middot; [Must Support](must-support.html) &middot; [Umumiy ko'rsatmalar](general-guidance.html)
