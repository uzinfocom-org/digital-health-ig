> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

UZ Core DocumentReference hujjatga havola beradi va uning mazmunini uzatadi, masalan ixtiyoriy tadqiqot guruhida ishtirok etishga versiyali rozilik matnini. Menejer rozilik matnini PHR boshqaruv panelida kiritadi, tizim unga versiya beradi. Bemor guruhga qo'shilishdan oldin matnni Bemor portalida o'qiydi, bemorning [UZ Core Consent](StructureDefinition-uz-core-consent.html) resursi esa o'qilgan versiyaga havola beradi.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](must-support.html)). Hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir UZ Core DocumentReference da bo'lishi shart

Har bir DocumentReference da `status` va `attachment` ga ega kamida bitta `content` bo'ladi (asosiy FHIR R5 da majburiy).

#### Har bir UZ Core DocumentReference qo'llab-quvvatlashi shart

- hujjat versiyasi `version` (rozilik matni uchun - tizim beradigan versiya);
- holat `status` (current / superseded / entered-in-error);
- `content.attachment` dagi hujjat - formati (`contentType`), tili (`language`), `data` dagi mazmuni va nomi `title`.

### JSON ni bosqichma-bosqich tuzish

Quyidagi misollar minimal hujjat havolasidan versiyali rozilik matniga qadar boradi. Har bir misolda ushbu profil `meta.profile` da ko'rsatilgan.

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

#### Versiyali rozilik matni

Rozilik matnida `version` versiyasi va `attachment.data` da base64 ko'rinishida matnning o'zi bo'ladi. Bu yerda matn «Men tadqiqotda ishtirok etishga roziman.». Matn o'zbek tilida, shuning uchun resursda ham, ilovada ham `language` `uz` ga teng:

```json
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
      "data": "TWVuIHRhZHFpcW90ZGEgaXNodGlyb2sgZXRpc2hnYSByb3ppbWFuLg==",
      "title": "Ishtirok etishga rozilik matni"
    }
  }]
}
```

To'liq misol: [tadqiqotda ishtirok etishga rozilik matni](DocumentReference-example-consent-text-document.html).

API chaqiruvlari misollari sahifa pastidagi [Tezkor boshlash](#quick-start) bo'limida keltirilgan.
