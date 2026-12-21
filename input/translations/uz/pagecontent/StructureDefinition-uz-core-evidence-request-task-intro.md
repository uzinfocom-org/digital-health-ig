> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

UZ Core Task Evidence Request dalil yig'ish so'rovini qayd etadi. Sog'liqni saqlash vazirligi xodimi PHR boshqaruv panelida bemorlar holatlarini ([UZ Core Condition](StructureDefinition-uz-core-condition.html)) yoki namunalar tahlili natijalarini ([UZ Core Observation](StructureDefinition-uz-core-observation.html)) belgilaydi, so'rov mavzusi va tavsifini kiritadi va uni `requested` holati bilan saqlaydi. Tanlangan holatlar va natijalar so'rovga asos sifatida biriktiriladi. Keyinroq xodim so'rovni bajarilgan deb belgilaydi, kerak bo'lsa izoh bilan, yoki uni bekor qiladi. Bildirishnomalar yuborilmaydi, ijro nazorati (topshiriqlar, muddatlar, ijrochilar) olib borilmaydi.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](must-support.html)). Hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir UZ Core Task Evidence Request da bo'lishi shart

Har bir so'rovda `status`, har doim `order` ga teng `intent` (ikkalasi ham asosiy FHIR R5 da majburiy), har doim `evidence-request` ga teng `code`, so'rov mavzusi va tavsifi yozilgan `description` hamda kamida bitta `input` - so'rov asosi bo'lgan bemor holati yoki namuna tahlili natijasi bo'lishi shart.

#### Har bir UZ Core Task Evidence Request qo'llab-quvvatlashi shart

- so'rovni yaratgan Sog'liqni saqlash vazirligi xodimi (`requester`);
- so'rov bekor qilinganda `statusReason` sababi;
- so'rov yaratilgan sana (`authoredOn`);
- so'rov bajarilgan yoki bekor qilingan sana (`lastModified`);
- so'rov bajarilgan deb belgilanganda izohli `note`.

### Holatlar

| Holat | Qachon |
|---|---|
| `requested` | so'rov yaratilgan |
| `completed` | xodim so'rovni bajarilgan deb belgilagan |
| `cancelled` | so'rov endi kerak emas |
| `entered-in-error` | so'rov xato bilan yaratilgan (noto'g'ri asos, dublikat) |

So'rov `requested` holati bilan yaratiladi va uchta yakuniy holatdan biriga o'tadi. Yozuvlar o'chirilmaydi, buning o'rniga holat o'zgaradi:

<div>{% include evidence-request-task-states.svg %}</div><br clear="all"/>

### JSON ni bosqichma-bosqich tuzish

Quyidagi misollar yangi so'rovdan bajarilgan so'rovga qadar boradi. Har bir misolda ushbu profil `meta.profile` da ko'rsatilgan.

#### Yangi so'rov

Yangi so'rovda `requested` holati, belgilangan `intent` va `code`, `description` va kamida bitta `input` bo'ladi:

```json
{
  "resourceType": "Task",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-evidence-request-task"]
  },
  "status": "requested",
  "intent": "order",
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
      "code": "evidence-request"
    }]
  },
  "description": "[subject and description]",
  "input": [{
    "type": {
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
        "code": "evidence-basis"
      }]
    },
    "valueReference": { "reference": "Condition/[id]" }
  }]
}
```

#### Bajarilgan so'rov

So'rov bemor holati va tahlil natijasiga asoslangan. Xodim uni bajarilgan deb belgilaganda holat `completed` ga o'zgaradi, bajarilgan sana `lastModified` ga, izoh esa `note` ga yoziladi. Matn o'zbek tilida, shuning uchun resursda `language` `uz` ga teng:

```json
{
  "resourceType": "Task",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-evidence-request-task"]
  },
  "language": "uz",
  "status": "completed",
  "intent": "order",
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
      "code": "evidence-request",
      "display": "Dalil yig'ish so'rovi"
    }]
  },
  "description": "Ko'rsatilgan holatlar va tahlil natijalari bo'yicha qo'shimcha ma'lumot yig'ish kerak",
  "authoredOn": "2026-12-09",
  "requester": { "reference": "PractitionerRole/example-practitionerrole" },
  "lastModified": "2026-12-15",
  "input": [{
    "type": {
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
        "code": "evidence-basis"
      }]
    },
    "valueReference": { "reference": "Condition/example-headache" }
  }, {
    "type": {
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
        "code": "evidence-basis"
      }]
    },
    "valueReference": { "reference": "Observation/cbc-panel-example" }
  }],
  "note": [{ "text": "Dalillar yig'ildi" }]
}
```

#### Bekor qilingan so'rov

Bekor qilishda holat `cancelled` (yoki `entered-in-error`) ga o'zgaradi, sabab `statusReason` ga, bekor qilingan sana esa `lastModified` ga yoziladi. Matn o'zbek tilida, shuning uchun resursda `language` `uz` ga teng:

```json
{
  "resourceType": "Task",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-evidence-request-task"]
  },
  "language": "uz",
  "status": "cancelled",
  "statusReason": { "concept": { "text": "So'rov endi kerak emas" } },
  "intent": "order",
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
      "code": "evidence-request",
      "display": "Dalil yig'ish so'rovi"
    }]
  },
  "description": "Ko'rsatilgan holatlar va tahlil natijalari bo'yicha qo'shimcha ma'lumot yig'ish kerak",
  "authoredOn": "2026-12-09",
  "requester": { "reference": "PractitionerRole/example-practitionerrole" },
  "lastModified": "2026-12-10",
  "input": [{
    "type": {
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
        "code": "evidence-basis"
      }]
    },
    "valueReference": { "reference": "Condition/example-headache" }
  }]
}
```

To'liq misol: [dalil yig'ish so'rovi](Task-example-evidence-request.html).

API chaqiruvlari misollari sahifa pastidagi [Tezkor boshlash](#quick-start) bo'limida keltirilgan.
