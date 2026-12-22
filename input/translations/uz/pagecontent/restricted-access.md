> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

DHP so'rov yuboruvchining bemor bilan [davolash munosabati](#treatment-relationship) bo'lmaguncha mijoz ko'radigan bemor ma'lumotlarini cheklaydi. Shuningdek, platforma [maxfiy yozuvlarni va bemor roziligi kirishni taqiqlagan yozuvlarni](#hidden-records) yashiradi. Bu sahifada birinchi bosqichda davolash munosabati, bemorni qidirish, yozuvlarni yashirish va foydalanish maqsadi qanday ishlashi bayon qilingan.

So'rov yuboruvchi - kirish tokeni aniqlaydigan foydalanuvchi, ya'ni tashkilotda [`PractitionerRole`](StructureDefinition-uz-core-practitioner-role.html) doirasida ishlaydigan tibbiyot xodimi, mijoz esa so'rovni yuboradigan tizimdir. Tizimlararo (M2M) mijozda so'rov yuboruvchi bo'lmaydi, shuning uchun uning kirish huquqi [foydalanish maqsadi](#purpose-of-use) bilan belgilanadi.

Bu yerda tavsiflangan qoidalar rejalashtirilgan va hali amalda emas. Qoidalar barcha tizimlar uchun bir vaqtda o'zgargani sababli, DHP ularni test muhitlariga butun o'zgarish to'liq tekshirilgandan keyingina joriy qiladi.

### Davolash munosabati {#treatment-relationship}

[Bemorni qidirish](#patient-search) natijalaridan tashqari, so'rov yuboruvchi bemor ma'lumotlarini faqat u bilan davolash munosabati bo'lgandagina ko'radi, hatto bemor hech narsani cheklamagan bo'lsa ham. Quyidagilardan istalgani davolash munosabatini yaratadi.

- Kirish tokenida ko'rsatilgan tibbiyot xodimi `Encounter.participant` maydonida ko'rsatilgan kirishga ruxsat beruvchi holatdagi (quyidagi jadvalga qarang) [`Encounter`](StructureDefinition-uz-core-encounter.html). Ochiq `Encounter` (`in-progress` yoki `on-hold`) tashkiloti `Encounter.serviceProvider` maydonida ko'rsatilgan va roli kirishga ruxsat beradigan tibbiyot xodimlari uchun ham davolash munosabatini yaratadi.
- Shu xodim `Appointment.participant` maydonida ko'rsatilgan, `booked` holatidagi [`Appointment`](StructureDefinition-uz-core-appointment.html). U xodim tashrifga tayyorlana olishi uchun qabuldan 1-2 kun oldin o'qish huquqini beradi. Aniq muddat keyinroq tasdiqlanadi.
- Shu xodim `EpisodeOfCare.careManager` sifatida ko'rsatilgan ochiq [`EpisodeOfCare`](StructureDefinition-uz-core-episodeofcare.html).
- Jamoa, ishtirok sanalari va so'rov yuboruvchi ishtirok qoidasiga mos kelsa, bemorning [UZ Core CareTeam](StructureDefinition-uz-core-careteam.html#participation) jamoasidagi faol ishtirok.
- Bemorning so'rov yuboruvchi tashkilotiga biriktirilganligi, ya'ni `Patient.managingOrganization` so'rov yuboruvchining `PractitionerRole` resursidagi tashkilotga ishora qilganda.
- Bemorning shu xodimga biriktirilganligi, ya'ni `Patient.generalPractitioner` unga ishora qilganda. U `Patient.managingOrganization` to'ldirilmagan bo'lsa ham o'qish va yozish huquqini beradi. Mijozlar ikkala turdagi biriktirishni [`Patient/$attach`](OperationDefinition-patient-attach.html) orqali qayd etadi.

Yo'llanmaning o'zi davolash munosabatini yaratmaydi. Maxfiy yozuvlarga kirish so'rov yuboruvchining roliga ham bog'liq. [Kirish siyosati yashiradigan klinik yozuvlar](#hidden-records) bo'limiga qarang. Jadvalda tashrifning o'zi holatiga qarab qaysi amallarga ruxsat berishi ko'rsatilgan.

| `Encounter.status` | Kirish |
|---|---|
| `planned` | Kirish yo'q |
| `in-progress`, `on-hold` | O'qish va yozish |
| `discharged`, `completed`, `discontinued` | Tashrif tugaganidan keyin kirish oynasi davomida o'qish, tugaganidan keyin 2 kun davomida yozish |
| `cancelled`, `entered-in-error`, `unknown` | Kirish yo'q |

Kirish oynasi tashrif tugagan sanadan boshlab hisoblanadi va `Encounter.class` ga bog'liq: ambulator, statsionar va uyga tashriflar uchun bir oy, shoshilinch tashriflar va kunduzgi statsionar uchun bir hafta, virtual tashriflar uchun 3 kun. `EpisodeOfCare` uchun oyna bir oy. Tugash sanasi bo'lmagan tashrifda kirish oynasi bo'lmaydi.

`planned` holatidagi tashrif rejalashtirilgan boshlanish sanasidan qat'i nazar kirish huquqini bermaydi. Tashrif `in-progress` holatiga o'tkazilgandan boshlab kirish huquqini beradi. Mijozlar avvalgidek `planned` tashriflarni yaratishi mumkin, kelgusidagi qabullarga yozish uchun esa [`Appointment`](StructureDefinition-uz-core-appointment.html) dan foydalanadi.

DHP `encounter` maydonida `Encounter` ga havola bo'lmagan `Observation`, `Condition` yoki `Procedure` yozuvini rad etadi. Platforma bu resurs turlari ro'yxatini sozlashi mumkin.

### Davolash boshlanishidan oldin bemorni qidirish {#patient-search}

[Davolash munosabati](#treatment-relationship) o'rnatilishidan oldin bemorni tizimi ko'rsatilgan `identifier` bo'yicha yoki `family`, `given` va `birthdate` parametrlarini birga berib qidirish mumkin. Ikkinchi holatda `gender` ixtiyoriy. [`Patient`](StructureDefinition-uz-core-patient.html) bo'yicha qolgan barcha qidiruvlarda so'rov yuboruvchi bilan davolash munosabati mavjud bo'lmagan bemorlar natijalardan chiqarib tashlanadi. [Bemor identifikatorlari tizimlari](identifiers.html) sahifasiga qarang.

Jadvalda chegara 10 ta moslik bo'lgandagi javoblar ko'rsatilgan. Platformada bu chegarani sozlash mumkin.

| Mosliklar | Mijoz ko'radigan ma'lumot |
|---|---|
| Moslik yo'q | `Patient` yozuvlari yo'q. [Moslik topilmagan qidiruv](#patient-search-no-matches) bo'limiga qarang. |
| 1 dan 10 gacha | Har bir bemor uchun ism va familiya ma'lumotlari (`Patient.name`), tug'ilgan sana (`Patient.birthDate`), ma'muriy jins (`Patient.gender`) va identifikatorlar (`Patient.identifier`) qaytariladi. `Patient.meta.security` maydonida `SUBSETTED` belgisi ko'rsatiladi. |
| 10 dan ortiq | `HTTP 200` va `searchset` turidagi `Bundle` qaytariladi. Unda bitta `OperationOutcome` yozuvi bo'ladi, `Patient` yozuvlari bo'lmaydi. Natija yozuvida `search.mode` qiymati `outcome`, `issue.severity` qiymati `warning` va `issue.code` qiymati `too-costly` bo'ladi. Qidiruv mezonlarini aniqlashtiring. |

Davolash munosabati o'rnatilgach, bemorning to'liq kartasini o'qish imkonini tegishli kirish siyosati belgilaydi.

#### Moslik topilmagan qidiruv {#patient-search-no-matches}

Moslik topilmagan qidiruv `HTTP 200` va `searchset` turidagi `Bundle`ni qaytaradi. Unda `search.mode` qiymati `outcome` bo'lgan bitta `OperationOutcome` yozuvi bo'ladi, `Patient` yozuvlari va `Bundle.total` maydoni bo'lmaydi. Identifikator bo'yicha qidiruv ham xuddi shu tuzilishdagi javobni qaytaradi.

```
GET [base]/Patient?family=Karimov&given=Aziz&birthdate=1985-04-12
Authorization: Bearer <access-token>
Accept: application/fhir+json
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
        "issue": [{ "severity": "information", "code": "not-found" }]
      },
      "search": { "mode": "outcome" }
    }
  ]
}
```

### Kirish siyosati yashiradigan klinik yozuvlar {#hidden-records}

Yozuv maxfiy ma'lumotlarning olti toifasidan biriga tegishli bo'lsa, maxfiy hisoblanadi: reproduktiv salomatlik, genetika, OIV, narkologiya, psixiatriya va jinsiy yo'l bilan yuqadigan infeksiyalar. Platforma bunday yozuvlarni qabul qilinganda avtomatik belgilaydi. [Davolash munosabati](#treatment-relationship) bo'lgan shifokor bemorning maxfiy yozuvlarini, jumladan boshqa klinikada qayd etilgan yozuvlarni ham o'qishi mumkin. Bunda bemor belgilagan cheklovlar hisobga olinadi. Hamshira va tabib davolash munosabati bo'lsa ham maxfiy yozuvlarni ko'rmaydi. Maxfiy ma'lumotlar uchun bemorning alohida roziligi birinchi bosqichga kirmaydi va keyinroq qo'shilishi mumkin.

Bemor `decision` qiymati `deny` bo'lgan [UZ Core Consent](StructureDefinition-uz-core-consent.html) rasmiylashtirgan bo'lsa, bemor roziligi kirishni taqiqlaydi.

Birinchi bosqich uchun quyidagi standart sozlamalar Sog'liqni saqlash vazirligi bilan kelishilishi kerak.

| Yozuv nima sababdan yashirilgan | Mijoz ko'radigan ma'lumot |
|---|---|
| So'rov yuboruvchida maxfiy yozuvga kirish huquqi yo'q | Yozuv javobdan chiqarib tashlanadi. Uning mavjudligini bildiruvchi bildirishnoma berilmaydi. |
| Bemor roziligi boshqa klinikaning yozuviga kirishni taqiqlaydi | Yozuv javobdan chiqarib tashlanadi va o'rniga ayrim ma'lumotlar yashirilganini bildiruvchi bitta umumiy `OperationOutcome` qo'shiladi. `OperationOutcome` yashirilgan yozuvning turi va identifikatorini ko'rsatmaydi. |

Taklif etilgan qoidalarga ko'ra, maxfiy yozuvga kirishni bemor roziligi ham taqiqlasa, yozuv o'rniga bildirishnoma qo'yilmasdan javobdan chiqarib tashlanadi. `OperationOutcome` kodi va `Bundle.total` maydonini to'ldirish qoidalarini platforma jamoasi tasdiqlashi kerak.

### Foydalanish maqsadi {#purpose-of-use}

Foydalanish maqsadi mijoz nima sababdan ma'lumot so'rayotganini bildiradi. Tizim mijozlari uchun platforma maqsadni SSO tizimidagi OAuth mijozi sozlamalarida belgilaydi. Rejalashtirilgan tartibga ko'ra, `client_credentials` orqali berilgan token maqsadni `purpose_of_use` maydonida uzatadi. Birinchi bosqichda foydalanish maqsadi ikki kirish darajasidan birini beradi: o'qish yoki o'qish va yozish. U ma'muriy kirish huquqini ham, maxfiy yozuvlarga kirishni ham bermaydi. Platforma mavjud mijozlarga foydalanish maqsadlarini belgilamaguncha, ular joriy huquqlarini saqlab qoladi. Qoida mijozga tatbiq etilgach, DHP unga bemor ma'lumotlarini faqat foydalanish maqsadi sozlangan bo'lsa beradi. DHP maqsadni tegishli avtorizatsiya konteksti bilan birga baholaydi. Mijozni sozlashda kerakli foydalanish maqsadini so'rang. [API autentifikatsiyasi](api-access.html#security) bo'limiga qarang.

[DHP foydalanish maqsadlari](ValueSet-dhp-purpose-of-use-vs.html) to'plami birinchi bosqich uchun taklif etilgan maqsadlarni o'z ichiga oladi.

| HL7 kodi | O'zbekistonda foydalanish misoli |
|---|---|
| `TREAT` | Tibbiyot xodimi o'rnatilgan davolash munosabati doirasida tibbiy yordam ko'rsatadi. |
| `COC` | Tibbiy yordam koordinatori yo'llanmani, jumladan avtomatik shakllantirilgan yo'llanmani muvofiqlashtiradi. |
| `PATADMIN` | Registratura bemorning demografik ma'lumotlarini so'raydi yoki yangilaydi. |
| `HPAYMT` | Sug'urta jamg'armasi to'lov talablari va xarajatlarni qoplashni ko'rib chiqadi. |
| `GOV` | Davlat organi qonunchilikda nazarda tutilgan so'rovni ko'rib chiqadi. |
| `PATRQT` | Bemor portalda o'z tibbiy yozuvlarini so'raydi. |
| `HPRGRP` | Sog'liqni saqlash dasturi yoki kasalliklar registri majburiy hisobotni tayyorlaydi. |
| `CAREMGT` | Tibbiyot tashkiloti surunkali kasalliklarda ko'rsatilgan tibbiy yordam sifati va xarajatlarini tahlil qiladi. |
| `HOPERAT` | Tibbiyot tashkiloti qon donorligi xizmati yoki muassasa akkreditatsiyasi kabi ishlarni yuritadi. |

[Auditda](StructureDefinition-uz-core-auditevent.html) foydalanish maqsadi kirish tokenidagi kodi bilan qayd etiladi. Tizim mijozlari uchun maqsadlar tasdiqlangach, platforma ularni [audit uchun foydalanish maqsadlari to'plamiga](ValueSet-audit-purpose-of-use-vs.html) qo'shadi. [HL7 ActReason](https://terminology.hl7.org/en/CodeSystem-v3-ActReason.html) sahifasiga qarang.
