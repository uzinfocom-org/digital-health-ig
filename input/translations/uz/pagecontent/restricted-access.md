> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Tafovut bo'lsa, inglizcha versiya ustuvor hisoblanadi.

Bu sahifada DHP kirishni boshqarish tizimining birinchi bosqichida rejalashtirilgan qoidalar va Playground'da tekshirilgan natijalar bayon qilingan. Integratsiyada foydalanishdan oldin rejalashtirilgan qoidalar amal qilishini platforma jamoasidan aniqlashtiring.

### Davolash boshlanishidan oldin bemorni qidirish {#patient-search}

Ruxsat berilgan mijoz davolash munosabati o'rnatilishidan oldin bemorni qidirishi mumkin. Qidiruv identifikator va uning tizimi bo'yicha yoki familiya, ism va tug'ilgan sana bo'yicha amalga oshiriladi. Jins demografik qidiruvni aniqlashtirish uchun ishlatilishi mumkin. Telefon raqami, manzil va bog'liq resurslar bo'yicha qidiruv faqat so'rov yuboruvchi bilan davolash munosabati mavjud bemorlarni topadi. [Bemor identifikatorlari tizimlari](identifiers.html)

| Mosliklar | Mijoz ko'radigan ma'lumot |
|---|---|
| Moslik yo'q | `Patient` yozuvlari yo'q. [Playground'da moslik topilmagan qidiruv](#patient-search-no-matches) bo'limiga qarang. |
| 1 dan 10 tagacha | Har bir bemor uchun ism va familiya ma'lumotlari (`Patient.name`), tug'ilgan sana (`Patient.birthDate`), ma'muriy jins (`Patient.gender`) va identifikatorlar (`Patient.identifier`) qaytariladi. `Patient.meta.security` maydonida `SUBSETTED` belgisi ko'rsatiladi. |
| 10 tadan ko'p | `OperationOutcome` qidiruv mezonlarini aniqlashtirishni so'raydi. Javobda `Patient` yozuvlari bo'lmaydi. |

Davolash munosabati o'rnatilgach, bemorning to'liq kartasini o'qish imkonini tegishli kirish siyosati belgilaydi. Moslik chegarasi va moslik topilganda qaytariladigan FHIR javoblarining aniq shaklini platforma jamoasi tasdiqlashi kerak.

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
| Yopiq rozilik boshqa klinikaning yozuvini yashiradi | Umumiy `OperationOutcome` ayrim ma'lumotlar yashirilganini bildiradi. Unda yashirilgan yozuv turi yoki identifikatori ko'rsatilmaydi. |

Taklif etilgan qoidalarga ko'ra, maxfiy yozuvga yopiq rozilik ham tatbiq etilganda u yashirin qoladi. `OperationOutcome` javobning qayerida kelishi, bildirishnoma kodi va `Bundle.total` maydonini to'ldirish qoidalarini platforma jamoasi tasdiqlashi kerak.

### Foydalanish maqsadi {#purpose-of-use}

Foydalanish maqsadi mijoz nima sababdan ma'lumot so'rayotganini bildiradi. DHP siyosatlari kirish tokenidagi `purpose_of_use` qiymatini tegishli avtorizatsiya konteksti bilan birga tekshiradi. Maqsadning o'zi resursga yoki amalga ruxsat bermaydi. Jadvalda birinchi bosqich uchun taklif etilgan holatlar keltirilgan. [DHP foydalanish maqsadlari](ValueSet-dhp-purpose-of-use-vs.html) · [API autentifikatsiyasi](api-access.html#security)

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
| `CAREMGT` | Tibbiy yordam jamoasi surunkali kasallikni uzoq muddat boshqarishni muvofiqlashtiradi. |
| `HOPERAT` | Tibbiyot tashkiloti qon donorligi xizmati yoki muassasa akkreditatsiyasi kabi ishlarni yuritadi. |

HL7 dagi `ERTREAT` kodi shoshilinch yordam bo'limida davolashni bildiradi. Kengroq ma'nodagi shoshilinch tibbiy yordam uchun `ETREAT` kodining qo'llanish doirasini tasdiqlash kerak. [HL7 ActReason](https://terminology.hl7.org/CodeSystem-v3-ActReason.html)
