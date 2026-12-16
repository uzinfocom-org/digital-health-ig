> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

UZ Core Substance moddani yoki mahsulotning muayyan birligi yoxud partiyasini qayd etadi: masalan, sanitariya-epidemiologiya laboratoriyasi tekshirish uchun oladigan oziq-ovqat mahsuloti namunasini, uning ishlab chiqaruvchisi va ishlab chiqarilgan sanasi bilan. Resurs modda yoki mahsulot nima ekanligini, qaysi toifaga kirishini, mahsulot partiyasi uchun esa uni kim va qachon ishlab chiqarganini ko'rsatadi. Undan olingan [Specimen](StructureDefinition-uz-core-specimen.html) unga `subject` da havola qiladi; [AdverseEvent](StructureDefinition-uz-core-adverse-event.html) uni gumon qilingan sabab sifatida, [SupplyDelivery](StructureDefinition-uz-core-supply-delivery.html) esa yetkazilgan buyum sifatida ko'rsatishi mumkin.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](must-support.html)). Hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir UZ Core Substance quyidagilarga ega bo'lishi shart

Bazaviy Substance resursi `instance` (resurs mahsulotning muayyan birligi yoki partiyasini yoxud modda turini tavsiflashi) va `code` (modda yoki mahsulot nima ekanligi) elementlarini talab qiladi. Modda `code.concept` da yuborilsa, uning nomi `text` da bo'lishi shart, namuna raqami esa o'zining `system` i bilan yuborilishi shart.

#### Har bir UZ Core Substance quyidagilarni qo'llab-quvvatlashi shart

- manba tizim bergan namuna raqami, har doim `system` i bilan (qarang: [identifikator slayslari](#identifier-slices));
- mahsulot ishlab chiqaruvchisi va ishlab chiqarilgan sanasi (`manufacturingBatch` kengaytmasi);
- resurs muayyan birlik yoki partiya (`instance`: true) yoxud modda turi (false) ekanligi;
- yozuv holati `status` (active / inactive / entered-in-error);
- moddaning umumiy toifasi `category`, masalan oziq-ovqat, kimyoviy modda yoki dori vositasi;
- moddaning yoki mahsulotning o'zi (`code.concept`): uning manba tizimdagi nomi, `text` da.

### JSON ni bosqichma-bosqich qurish

Quyidagi misollar server qabul qiladigan eng kichik nusxadan sanitariya-epidemiologiya xizmati laboratoriya axborot tizimi yuborgan oziq-ovqat namunasigacha boradi. Ularning har biri ushbu profil bo'yicha validatsiyadan o'tadi. To'liq namunaviy nusxa - [qatiq namunasi](Substance-example-substance-food-sample.html).

#### Yuborishingiz kerak bo'lgan eng kichik Substance

`instance` va `code` majburiy. Har bir UZ Core resursi o'z profilini `meta.profile` da ham ko'rsatadi, bu serverga qaysi qoidalar bo'yicha validatsiya qilishni bildiradi. Validatsiyadan o'tish uchun shuning o'zi yetarli:
```json
{
  "resourceType": "Substance",
  "meta": { "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-substance"] },
  "instance": true,
  "code": { "concept": { "text": "Qatiq" } }
}
```
`code` CodeableReference turiga ega. Platforma moddalar uchun kod tizimidan foydalanmaydi, shuning uchun manba tizimdagi nomni majburiy `code.concept.text` da yuboring, `coding` siz.

#### Sanitariya-epidemiologiya laboratoriyasidan oziq-ovqat namunasi

Laboratoriya do'kondan qatiq namunasini oladi va namuna raqamini, qadoqda ko'rsatilgan ishlab chiqaruvchi va ishlab chiqarilgan sanani qayd etadi:
```json
{
  "resourceType": "Substance",
  "meta": { "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-substance"] },
  "identifier": [
    { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample", "value": "247-1" }
  ],
  "extension": [
    {
      "url": "http://hl7.org/fhir/StructureDefinition/medication-manufacturingBatch",
      "extension": [
        { "url": "assignedManufacturer", "valueReference": { "display": "\"Musaffo sut\" MChJ" } },
        { "url": "manufacturingDate", "valueDateTime": "2026-11-20" }
      ]
    }
  ],
  "instance": true,
  "status": "active",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/substance-category", "code": "food" } ] }
  ],
  "code": { "concept": { "text": "Qatiq" } }
}
```
Ishlab chiqaruvchi va ishlab chiqarilgan sana HL7 [manufacturingBatch](https://hl7.org/fhir/extensions/StructureDefinition-medication-manufacturingBatch.html) kengaytmasida yuboriladi. Manba tizimda faqat ishlab chiqaruvchi nomi bo'lsa, uni `valueReference.display` da yuboring va Organization resursini yaratmang; ishlab chiqaruvchi tashkilot sifatida ma'lum bo'lsa, uning [UZ Core Organization](StructureDefinition-uz-core-organization.html) resursiga havola qiling. `status` va `category` HL7 kodlaridan foydalanadi, ularning o'zbekcha va ruscha ko'rsatiladigan nomlari DHP qo'shimchalaridan olinadi, shuning uchun `display` ni ko'rsatmaslik mumkin. Namunaning og'irligi yoki hajmi bu yerdagi `quantity` da emas, Specimen resursining `collection.quantity` sida qayd etiladi, Specimen resursining `type` i esa modda kodi emas, balki HL7 v2 0487-jadvalidagi `EFOD` (Environmental, Food) kabi namuna turidir.

#### Namuna raqami {#identifier-slices}

`identifier` `system` URI bo'yicha slayslarga bo'lingan, shuning uchun tizim aniq mos kelishi kerak:

| Identifikator | `system` | Kim beradi |
|---|---|---|
| [Sanitariya namunasi raqami](NamingSystem-uzb-sanitary-sample-number.html) | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample` | Sanitariya-epidemiologiya xizmatining laboratoriya axborot tizimi |

Namuna raqami - LIS dagi namuna QR-kodining qiymati: namuna olish dalolatnomasining ID si, defis va namunaning dalolatnomadagi tartib raqami, ya'ni `247-1` - 247-dalolatnomaning birinchi namunasi. Mamlakatdagi barcha sanitariya-epidemiologiya laboratoriyalari bitta LIS da ishlaydi, u namuna olish dalolatnomalarini yagona ketma-ketlikda raqamlaydi, shuning uchun namuna raqami faqat bitta laboratoriya ichida emas, butun mamlakat bo'yicha takrorlanmaydi. Laboratoriya dalolatnomani qabul qilganda beradigan tartib raqamini (Dalolatnoma tartib raqami) yubormang: bu raqam Specimen resursining `accessionIdentifier` ida qayd etiladi.

Substance ni xuddi shu namuna raqami bilan qayta yuborish yangisini yaratmasdan mavjud resursni yangilaydi. Laboratoriya namuna olish dalolatnomasini o'chirsa, `status` ni `entered-in-error` ga o'rnating.

API chaqiruvlari misollari ushbu sahifa pastidagi [Tez boshlash](#quick-start) bo'limida keltirilgan.
