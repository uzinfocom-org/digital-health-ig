> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

UZ Core DocumentReference istalgan turdagi hujjatga havola beradi va uning mazmunini resurs ichida uzatadi yoki uni qayerdan yuklab olish mumkinligini ko'rsatadi, masalan bemorning PDF ko'rinishidagi chiqarish epikrizi yoki bemorlar rozilik beradigan rozilik matni. [UZ Core Provenance](StructureDefinition-uz-core-provenance.html) hujjatni kim imzolaganini qayd etishi, [UZ Core DiagnosticReport](StructureDefinition-uz-core-diagnostic-report.html) esa `media` orqali tasvirlarga havola berishi mumkin.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](must-support.html)). Hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir UZ Core DocumentReference da bo'lishi shart

Har bir DocumentReference da `status` va `attachment` ga ega kamida bitta `content` bo'ladi (asosiy FHIR R5 da majburiy).

#### Har bir UZ Core DocumentReference qo'llab-quvvatlashi shart

- hujjat versiyasi `version` (rozilik matni uchun - tizim beradigan versiya);
- holat `status` (current / superseded / entered-in-error);
- yangi versiya almashtiradigan oldingi versiya, `relatesTo` da `replaces` kodi va `target` havolasi bilan;
- `type` dagi hujjat turi, masalan LOINC hujjat turi (chiqarish epikrizi, rozilik hujjati);
- hujjat kim yoki nima haqida ekanligi, `subject` da (odatda bemor);
- hujjat havolasi qachon yaratilgani (`date`) va hujjatni kim yozgani (`author`);
- `content.attachment` dagi hujjat - formati (`contentType`), tili (`language`), resurs ichidagi mazmuni `data` da yoki havolasi `url` da va nomi `title`.

### JSON ni bosqichma-bosqich tuzish

Quyidagi misollar minimal hujjat havolasidan bemor hujjatiga va versiyali rozilik matniga qadar boradi. Har bir misolda ushbu profil `meta.profile` da ko'rsatilgan.

#### Minimal hujjat havolasi

Eng kichik yaroqli DocumentReference da `status` va `attachment` bo'ladi:

```json
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "status": "current",
  "content": [{
    "attachment": { "contentType": "text/plain", "title": "Hujjat" }
  }]
}
```

#### Bemor hujjati

Chiqarish epikrizi o'z turini `type` da LOINC kodi bilan, bemorni `subject` da, epikriz yozilgan statsionar davolanishni `context` da va bemorni davolagan shifokorni `author` da ko'rsatadi. PDF hujjatlar omborida saqlanadi va `attachment.url` unga havola beradi:

```json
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
  "subject": { "reference": "Patient/example-salim" },
  "context": [{ "reference": "Encounter/example-salim-inpatient-encounter" }],
  "date": "2026-12-12T15:30:00+05:00",
  "author": [{ "reference": "PractitionerRole/example-hospital-internist-role" }],
  "content": [{
    "attachment": {
      "contentType": "application/pdf",
      "language": "uz",
      "url": "https://example.uz/documents/discharge-summary-salim.pdf",
      "title": "Kasalxonadan chiqarish epikrizi"
    }
  }]
}
```

#### Versiyali rozilik matni

Rozilik matni, masalan ixtiyoriy tadqiqot guruhida ishtirok etishga rozilik, bitta bemorga tegishli emas, shuning uchun unda `subject` yo'q. Menejer matnni PHR boshqaruv panelida kiritadi va tizim unga `version` versiyasini beradi. Bemor matnni Bemor portalida o'qiydi va «roziman» tugmasini bosadi, bemorning [UZ Core Consent](StructureDefinition-uz-core-consent.html) resursi esa `policyText` da shu versiyaga havola beradi. Alohida imzolangan shakl yo'q, shuning uchun Consent `sourceReference` dan foydalanmaydi. DocumentReference matnning o'zini `attachment.data` da base64 ko'rinishida uzatadi. Bu yerda matn «Men tadqiqotda ishtirok etishga roziman.». Matn o'zbek tilida, shuning uchun resursda ham, ilovada ham `language` `uz` ga teng:

```json
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "language": "uz",
  "version": "1.0.0",
  "status": "current",
  "type": {
    "coding": [{ "system": "http://loinc.org", "code": "59284-0", "display": "Consent Document" }]
  },
  "date": "2026-12-09T10:00:00+05:00",
  "content": [{
    "attachment": {
      "contentType": "text/plain",
      "language": "uz",
      "data": "TWVuIHRhZHFpcW90ZGEgaXNodGlyb2sgZXRpc2hnYSByb3ppbWFuLg==",
      "title": "Ishtirok etishga rozilik matni"
    }
  }]
}
```

#### Rozilik matnining yangi versiyasi

Menejer matnni o'zgartirganda tizim eskisini yangilamaydi, balki keyingi `version` bilan yangi DocumentReference yaratadi, shuning uchun har bir bemorning Consent resursi o'sha bemor o'qigan matnga havola berishda davom etadi. Yangi versiya o'zi almashtiradigan versiyani `relatesTo` da `replaces` kodi bilan ko'rsatadi, eski versiyaning `status` holati esa `superseded` bo'ladi. Bu yerda matn «Men tadqiqotda ixtiyoriy ishtirok etishga roziman.»:

```json
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "language": "uz",
  "version": "1.1.0",
  "status": "current",
  "type": {
    "coding": [{ "system": "http://loinc.org", "code": "59284-0", "display": "Consent Document" }]
  },
  "relatesTo": [{
    "code": {
      "coding": [{ "system": "http://hl7.org/fhir/document-relationship-type", "code": "replaces" }]
    },
    "target": { "reference": "DocumentReference/example-consent-text-document" }
  }],
  "date": "2026-12-20T10:00:00+05:00",
  "content": [{
    "attachment": {
      "contentType": "text/plain",
      "language": "uz",
      "data": "TWVuIHRhZHFpcW90ZGEgaXh0aXlvcml5IGlzaHRpcm9rIGV0aXNoZ2Egcm96aW1hbi4=",
      "title": "Ishtirok etishga rozilik matni"
    }
  }]
}
```

To'liq misollar: [chiqarish epikrizi](DocumentReference-example-discharge-summary-document.html), tadqiqotda ishtirok etishga rozilik matnining [1.0.0 versiyasi](DocumentReference-example-consent-text-document.html) va [1.1.0 versiyasi](DocumentReference-example-consent-text-document-v2.html), hamda `policyText` da 1.0.0 versiyaga havola beradigan [Consent](Consent-example-research-consent-text-agreed.html).

API chaqiruvlari misollari sahifa pastidagi [Tezkor boshlash](#quick-start) bo'limida keltirilgan.
