> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

UZ Core ResearchStudy bemorlar ishtirok etishi mumkin bo'lgan tadqiqotni tavsiflaydi, masalan ixtiyoriy tadqiqot guruhini. Menejer guruhni PHR boshqaruv panelida yaratadi: nomi, tadqiqot kim uchun ekanligi va ishtirok nima berishi haqida qisqa tavsif, versiyali ishtirok etishga rozilik matni va tadqiqot so'rovnomasi. Qabul ochiq bo'lgan faol tadqiqotlar bemorlarga Bemor portalida ko'rsatiladi. Rozilik bergan va so'rovnomaga javob bergan bemor ishtirokchiga aylanadi - bu ResearchSubject da qayd etiladi; so'rovnoma - [UZ Core so'rovnomasi](StructureDefinition-uz-core-questionnaire.html), rozilik matni - DocumentReference resursi.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](must-support.html)). Hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir UZ Core ResearchStudy da bo'lishi shart

Har bir ResearchStudy da `status` bo'ladi (asosiy FHIR R5 da majburiy).

#### Har bir UZ Core ResearchStudy qo'llab-quvvatlashi shart

- bemorlar ko'radigan tadqiqot nomi `title`, `translation` kengaytmasida rus va qoraqalpoq tillaridagi tarjimalari bilan;
- tadqiqot holati `status` (faol tadqiqotlar bemorlarga ko'rsatiladi);
- `progressStatus` dagi qabul holati tarixi: har bir yozuvda `state`, `actual` = `true` va `period` bor; joriy holat - `actual` = `true` va `period.end` siz yozuv ([Qabul holati](#recruitment-state) ga qarang);
- bemorlar ko'radigan qisqa tavsif `descriptionSummary` - tadqiqot kim uchun va ishtirok nima beradi, `translation` kengaytmasidagi tarjimalar bilan; `description` ixtiyoriy va to'liq tavsifni, masalan tadqiqot annotatsiyasini saqlaydi;
- tadqiqot foydalanadigan resurslar `relatedArtifact` da, masalan kanonik URL va versiya bo'yicha tadqiqot so'rovnomasi va havola bo'yicha rozilik matni, har biri `classifier` kodi bilan.

### Qabul holati {#recruitment-state}

PHR boshqaruv paneli ikkita qabul holatini qo'yadi. Menejer tadqiqotni yaratganda u `status` = `active` va `state` = `recruiting`, `actual` = `true` va `period.start` bilan bitta `progressStatus` yozuvini oladi. Menejer qabulni yopganda panel `recruiting` yozuviga `period.end` ni qo'yadi va `actual` = `true` va `period.start` bilan `closed-to-accrual` yozuvini qo'shadi; shundan keyin Bemor portali tadqiqotni yangi bemorlarga taklif qilmaydi. `status` `active` bo'lib qoladi. PHR `active` va `enrolling-by-invitation` qabul holatlaridan va `retired` holatidan foydalanmaydi: har bir tadqiqotni Bemor portalida barcha bemorlar ko'radi, shuning uchun faqat taklif bilan kiriladigan guruhlar yo'q, menejer esa tadqiqotni tugata yoki o'chira olmaydi va yopilgan qabulni qayta ocha olmaydi. Shuning uchun `closed-to-accrual` tadqiqotning oxirgi holatidir. [progress-state](SearchParameter-uz-core-researchstudy-progress-state.html) qidiruv parametri faqat joriy yozuvni hisobga oladi, shuning uchun yopilgan tadqiqot `progress-state=recruiting` bo'yicha topilmaydi; [qabuli yopilgan tadqiqot misoli](ResearchStudy-example-closed-research-study.html) ga qarang.

### Rozilik matni tahrirlari

Rozilik matnining har bir tahriri LOINC `59284-0` «Consent Document» `type` li alohida DocumentReference bo'lib, u hech qachon tahrirlanmaydi. Menejer matnni o'zgartirganda eskisiga havola qiluvchi `relatesTo.code` = `replaces` bilan yangi DocumentReference yaratiladi; eskisi `status` = `superseded` ni oladi, ikkalasida `https://dhp.uz/fhir/core/sid/doc/uz/research-consent-text` tizimida bir xil `identifier` bo'ladi ([tadqiqot rozilik matni identifikatori](NamingSystem-uzb-research-consent-text-number.html)), shuning uchun u bo'yicha qidiruv barcha tahrirlarni qaytaradi. Tadqiqotning `relatedArtifact` i joriy tahrirga havola qiladi; oldingi tahrirga rozilik bergan bemorlar unga havolani saqlab qoladi. Bemor guruhga qo'shilganda Bemor portali rozilikni [UZ Core Consent](StructureDefinition-uz-core-consent.html) sifatida yozadi: uning `policyText` i bemor o'qigan aynan shu tahrirga havola qiladi, bemorning ResearchSubject i esa `consent` da shu rozilikka havola qiladi. Bemor tadqiqotdan chiqqanda yoki javobi bo'yicha ishtirok etishga mos kelmaganda rozilik `inactive` bo'ladi. [Birinchi tahrir](DocumentReference-example-research-consent-text.html) va [joriy tahrir](DocumentReference-example-research-consent-text-v2.html) ga qarang.

### JSON ni bosqichma-bosqich tuzish

Quyidagi misollar minimal tadqiqotdan so'rovnoma va rozilik matniga ega ixtiyoriy tadqiqot guruhiga qadar boradi. Har bir misolda ushbu profil `meta.profile` da ko'rsatilgan.

#### Minimal tadqiqot

Eng kichik yaroqli ResearchStudy da `status` bo'ladi:

```json
{
  "resourceType": "ResearchStudy",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchstudy"]
  },
  "status": "active"
}
```

#### Ixtiyoriy tadqiqot guruhi

Menejer guruhga `title` nomi va `descriptionSummary` qisqa tavsifini beradi, `progressStatus` da `actual` = `true` va boshlanish sanasi bilan `recruiting` qabul holatini qo'yadi hamda `relatedArtifact` da so'rovnoma va rozilik matnini bog'laydi. So'rovnoma kanonik resurs, shuning uchun u `resource` da `url|version` ko'rinishida beriladi; rozilik matni DocumentReference, shuning uchun u `resourceReference` da beriladi. Ikkalasining turi `depends-on`: bemor rozilik matni va so'rovnomasiz qo'shila olmaydi. [Tadqiqot artefakti](CodeSystem-research-study-artifact-cs.html) dagi `classifier` kodi qaysi biri ekanini ko'rsatadi, `questionnaire` yoki `consent-text`, shuning uchun mijoz ularni ajratish uchun har bir resursni ochishi shart emas. Matn o'zbek tilida, shuning uchun resursda `language` `uz` ga teng:

```json
{
  "resourceType": "ResearchStudy",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchstudy"]
  },
  "language": "uz",
  "title": "Yurak-qon tomir kasalliklari tadqiqoti",
  "status": "active",
  "progressStatus": [{
    "state": {
      "coding": [{
        "system": "http://hl7.org/fhir/research-study-status",
        "code": "recruiting"
      }]
    },
    "actual": true,
    "period": { "start": "2026-12-01" }
  }],
  "descriptionSummary": "Tadqiqot 40 yoshdan oshgan bemorlar uchun. Ishtirokchilar bepul tekshiruvdan o'tadi.",
  "relatedArtifact": [{
    "type": "depends-on",
    "classifier": [{
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/research-study-artifact-cs",
        "code": "questionnaire"
      }]
    }],
    "display": "Tadqiqot so'rovnomasi",
    "resource": "https://dhp.uz/fhir/core/Questionnaire/example-research-questionnaire|1.0.0"
  }, {
    "type": "depends-on",
    "classifier": [{
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/research-study-artifact-cs",
        "code": "consent-text"
      }]
    }],
    "display": "Ishtirok etishga rozilik matni",
    "resourceReference": { "reference": "DocumentReference/example-research-consent-text-v2" }
  }]
}
```

To'liq misollar: [ixtiyoriy tadqiqot guruhi](ResearchStudy-example-voluntary-research-study.html), uning [so'rovnomasi](Questionnaire-example-research-questionnaire.html), rozilik matnining [joriy](DocumentReference-example-research-consent-text-v2.html) va [birinchi](DocumentReference-example-research-consent-text.html) tahriri hamda [qabuli yopilgan tadqiqot](ResearchStudy-example-closed-research-study.html).

API chaqiruvlari misollari sahifa pastidagi [Tezkor boshlash](#quick-start) bo'limida keltirilgan.
