> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

UZ Core ResearchStudy bemorlar ishtirok etishi mumkin bo'lgan tadqiqotni tavsiflaydi, masalan ixtiyoriy tadqiqot guruhini. Menejer guruhni PHR boshqaruv panelida yaratadi: nomi, tadqiqot kim uchun ekanligi va ishtirok nima berishi haqida qisqa tavsif, versiyali ishtirok etishga rozilik matni va tadqiqot so'rovnomasi. Qabul ochiq bo'lgan faol tadqiqotlar bemorlarga Bemor portalida ko'rsatiladi. Rozilik bergan va so'rovnomaga javob bergan bemor ishtirokchiga aylanadi - bu ResearchSubject da qayd etiladi; so'rovnoma - [UZ Core so'rovnomasi](StructureDefinition-uz-core-questionnaire.html), rozilik matni - DocumentReference resursi.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](must-support.html)). Hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir UZ Core ResearchStudy da bo'lishi shart

Har bir ResearchStudy da `status` bo'ladi (asosiy FHIR R5 da majburiy).

#### Har bir UZ Core ResearchStudy qo'llab-quvvatlashi shart

- bemorlar ko'radigan tadqiqot nomi `title`;
- tadqiqot holati `status` (faol tadqiqotlar bemorlarga ko'rsatiladi);
- `progressStatus.state` dagi qabul holati: bemorlar qo'shila olganda `recruiting`, tadqiqot boshqa bemor qabul qilmaganda `closed-to-accrual`;
- tavsif `description` - tadqiqot kim uchun va ishtirok nima beradi;
- tadqiqot foydalanadigan resurslar `relatedArtifact` da, masalan kanonik URL va versiya bo'yicha tadqiqot so'rovnomasi va havola bo'yicha rozilik matni.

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

Menejer guruhga `title` nomi va `description` tavsifini beradi, `progressStatus.state` da `recruiting` qabul holatini qo'yadi hamda `relatedArtifact` da so'rovnoma va rozilik matnini bog'laydi. So'rovnoma kanonik resurs, shuning uchun u `resource` da `url|version` ko'rinishida beriladi; rozilik matni DocumentReference, shuning uchun u `resourceReference` da beriladi. Ikkalasining turi `depends-on`: bemor rozilik matni va so'rovnomasiz qo'shila olmaydi. Matn o'zbek tilida, shuning uchun resursda `language` `uz` ga teng:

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
    }
  }],
  "description": "Tadqiqot 40 yoshdan oshgan bemorlar uchun. Ishtirokchilar bepul tekshiruvdan o'tadi.",
  "relatedArtifact": [{
    "type": "depends-on",
    "display": "Tadqiqot so'rovnomasi",
    "resource": "https://dhp.uz/fhir/core/Questionnaire/example-research-questionnaire|1.0.0"
  }, {
    "type": "depends-on",
    "display": "Ishtirok etishga rozilik matni",
    "resourceReference": { "reference": "DocumentReference/example-research-consent-text" }
  }]
}
```

To'liq FSH misollari: [ixtiyoriy tadqiqot guruhi](ResearchStudy-example-voluntary-research-study.html), uning [so'rovnomasi](Questionnaire-example-research-questionnaire.html) va [rozilik matni](DocumentReference-example-research-consent-text.html).

API chaqiruvlari misollari sahifa pastidagi [Tezkor boshlash](#quick-start) bo'limida keltirilgan.
