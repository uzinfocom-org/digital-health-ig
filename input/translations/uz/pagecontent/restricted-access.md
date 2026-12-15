> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Bu sahifada DHP kirishni boshqarish tizimining birinchi bosqichida rejalashtirilgan qoidalar va Playground'da tekshirilgan natijalar bayon qilingan. Integratsiyada foydalanishdan oldin rejalashtirilgan qoidalar amal qilishini platforma jamoasidan aniqlashtiring.

### Davolash boshlanishidan oldin bemorni qidirish {#patient-search}

Davolash munosabati o'rnatilishidan oldin bemorni tizimi ko'rsatilgan `identifier` bo'yicha yoki `family`, `given` va `birthdate` parametrlarini birga berib qidirish mumkin. Ikkinchi holatda `gender` ixtiyoriy. `Patient` bo'yicha qolgan barcha qidiruvlarda so'rov yuboruvchi bilan davolash munosabati mavjud bo'lmagan bemorlar natijalardan chiqarib tashlanadi. [Bemor identifikatorlari tizimlari](identifiers.html)

Mosliklar soni chegarasi sozlanadi. Standart qiymat 10.

| Mosliklar | Mijoz ko'radigan ma'lumot |
|---|---|
| Moslik yo'q | `Patient` yozuvlari yo'q. [Playground'da moslik topilmagan qidiruv](#patient-search-no-matches) bo'limiga qarang. |
| 1 dan chegaragacha | Har bir bemor uchun ism va familiya ma'lumotlari (`Patient.name`), tug'ilgan sana (`Patient.birthDate`), ma'muriy jins (`Patient.gender`) va identifikatorlar (`Patient.identifier`) qaytariladi. `Patient.meta.security` maydonida `SUBSETTED` belgisi ko'rsatiladi. |
| Chegaradan yuqori | `OperationOutcome` qidiruv mezonlarini aniqlashtirishni so'raydi. Javobda `Patient` yozuvlari bo'lmaydi. |

Davolash munosabati o'rnatilgach, bemorning to'liq kartasini o'qish imkonini tegishli kirish siyosati belgilaydi. Chegaradan oshganda qaytariladigan HTTP holati va `OperationOutcome.issue.code` qiymatini platforma jamoasi tasdiqlashi kerak.

#### Playground'da moslik topilmagan qidiruv {#patient-search-no-matches}

2026-yil 12-dekabrda to'qima familiya, ism va tug'ilgan sana bo'yicha avtorizatsiyalangan qidiruv `HTTP 200` qaytardi. To'qima identifikator bo'yicha qidiruv javobi ham xuddi shu tuzilishga ega edi. Qidiruv `Bundle`ida bitta `OperationOutcome` yozuvi bor edi. `Patient` yozuvlari va `Bundle.total` maydoni yo'q edi.

```http
GET [base]/Patient?family=DhpSynthetic3569b978e5c99b8b473a&given=DhpSynthetic3569b978e5c99b8b473a&birthdate=2000-01-01
Authorization: Bearer <access-token>
Accept: application/fhir+json
Prefer: handling=strict
```

Qidiruv natijasini ko'rsatuvchi javob parchasi.

```json
{
  "resourceType": "Bundle",
  "type": "searchset",
  "entry": [
    {
      "resource": {
        "resourceType": "OperationOutcome",
        "issue": [{ "severity": "error", "code": "not-found" }]
      },
      "search": { "mode": "outcome" }
    }
  ]
}
```

### Kirish siyosati yashiradigan klinik yozuvlar {#hidden-records}

Birinchi bosqich uchun quyidagi standart sozlamalar Sog'liqni saqlash vazirligi bilan kelishilishi kerak. Platforma ikki holatni mustaqil sozlashi mumkin.

| Yozuv nima sababdan yashirilgan | Mijoz ko'radigan ma'lumot |
|---|---|
| So'rov yuboruvchida maxfiy yozuvga kirish huquqi yo'q | Yozuv javobdan chiqarib tashlanadi. Uning mavjudligini bildiruvchi bildirishnoma berilmaydi. |
| Yopiq rozilik boshqa klinikaning yozuvini yashiradi | Umumiy `OperationOutcome` ayrim ma'lumotlar yashirilganini bildiradi. Bu elementda `Bundle.entry.fullUrl`, yashirilgan resurs turi va identifikatori berilmaydi. |

Taklif etilgan qoidalarga ko'ra, maxfiy yozuvga yopiq rozilik ham tatbiq etilsa, yozuv o'rniga bildirishnoma qo'yilmasdan javobdan chiqarib tashlanadi. `OperationOutcome` kodi va `Bundle.total` maydonini to'ldirish qoidalarini platforma jamoasi tasdiqlashi kerak.

### Foydalanish maqsadi {#purpose-of-use}

Foydalanish maqsadi mijoz nima sababdan ma'lumot so'rayotganini bildiradi. Platforma uni SSO tizimidagi OAuth mijozi uchun sozlaydi. `client_credentials` orqali berilgan token maqsadni `purpose_of_use` maydonida uzatadi. Foydalanish maqsadi sozlanmagan tizim mijozi bemor ma'lumotlarini ololmaydi. DHP maqsadni tegishli avtorizatsiya konteksti bilan birga baholaydi. Mijozni sozlashda kerakli foydalanish maqsadini so'rang. [API autentifikatsiyasi](api-access.html#security)

[DHP foydalanish maqsadlari](ValueSet-dhp-purpose-of-use-vs.html) to'plami birinchi bosqich uchun taklif etilgan maqsadlarni o'z ichiga oladi.

| HL7 kodi | O'zbekistonda foydalanish misoli |
|---|---|
| `TREAT` | Tibbiyot xodimi o'rnatilgan davolash munosabati doirasida tibbiy yordam ko'rsatadi. |
| `COC` | Tibbiy yordam koordinatori yo'llanmani, jumladan avtomatik shakllantirilgan yo'llanmani muvofiqlashtiradi. |
| `ERTREAT` | Tibbiyot xodimi shoshilinch yordam bo'limida tibbiy yordam ko'rsatadi. |
| `PATADMIN` | Registratura bemorning demografik ma'lumotlarini so'raydi yoki yangilaydi. |
| `HPAYMT` | Sug'urta jamg'armasi to'lov talablari va xarajatlarni qoplashni ko'rib chiqadi. |
| `GOV` | Davlat organi qonunchilikda nazarda tutilgan so'rovni ko'rib chiqadi. |
| `PATRQT` | Bemor portalda o'z tibbiy yozuvlarini so'raydi. |
| `HPRGRP` | Sog'liqni saqlash dasturi yoki kasalliklar registri majburiy hisobotni tayyorlaydi. |
| `CAREMGT` | Tibbiyot tashkiloti surunkali kasalliklarda ko'rsatilgan tibbiy yordam sifati va xarajatlarini tahlil qiladi. |
| `HOPERAT` | Tibbiyot tashkiloti qon donorligi xizmati yoki muassasa akkreditatsiyasi kabi ishlarni yuritadi. |

[Audit uchun foydalanish maqsadlari to'plami](ValueSet-audit-purpose-of-use-vs.html) `AuditEvent.agent.authorization` maydonining `dhpAuthorization` kesimi uchun majburiy. Bu to'plam shoshilinch davolash uchun `ETREAT` kodini o'z ichiga oladi. `COC`, `ERTREAT`, `HPAYMT` va `CAREMGT` kodlari hozircha unga kiritilmagan. Platforma jamoasi tizim mijozlari uchun taklif etilgan maqsadlar auditda qanday qayd etilishini va birinchi bosqichda qaysi kod ishlatilishini tasdiqlashi kerak. `ERTREAT` shoshilinch yordam bo'limida davolashni, `ETREAT` esa kengroq ma'nodagi shoshilinch davolashni bildiradi. [HL7 ActReason](https://terminology.hl7.org/en/CodeSystem-v3-ActReason.html)
