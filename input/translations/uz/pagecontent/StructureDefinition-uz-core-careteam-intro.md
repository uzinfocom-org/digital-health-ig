> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

UZ Core CareTeam bemorga tibbiy yordam ko'rsatishda kim va qaysi davrda ishtirok etishini qayd etadi. [CarePlan](StructureDefinition-uz-core-careplan.html), [Encounter](StructureDefinition-uz-core-encounter.html) yoki [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html) jamoaga havola berishi mumkin. Bemor `subject` maydonida ko'rsatiladi.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi kerak ([Must Support](must-support.html)). Tizim Must Support elementlarini ma'lumot bo'lganda to'ldiradi va qabul qilganda qayta ishlaydi. Aniq kardinalliklar, turlar va terminologiya bog'lanishlari [profil tavsifida](#profile) berilgan.

#### UZ Core CareTeam uchun majburiy elementlar

Har bir jamoaning `status` maydoni va `subject` maydonida [bemorga havola](StructureDefinition-uz-core-patient.html) bo'lishi kerak. Ro'yxatdagi har bir ishtirokchida `member` orqali [Practitioner](StructureDefinition-uz-core-practitioner.html), [PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) yoki [Organization](StructureDefinition-uz-core-organization.html) resursiga havola va `start` bilan `coveragePeriod` bo'lishi kerak.

#### UZ Core CareTeam qo'llab-quvvatlashi kerak bo'lgan elementlar

Tizim jamoa holati, bemor, ishtirokchilar, ularga havolalar va ishtirok davrlarini qo'llab-quvvatlaydi. Ishtirok tugashi ma'lum bo'lganda `coveragePeriod.end` maydonini kiriting.

### Berilgan sanadagi ishtirok {#participation}

Jamoa a'zosining ishtirok davrini `participant.coveragePeriod`, butun jamoaning faoliyat davrini esa `CareTeam.period` maydonida ko'rsating. Jamoa holati `active` bo'lsa va sana ishtirokchining `coveragePeriod` davriga to'g'ri kelsa, ro'yxatdagi ishtirokchi shu sanada faol hisoblanadi. [FHIR Period](https://hl7.org/fhir/R5/datatypes-definitions.html#Period) davrining ikkala chegarasi ham davrga kiradi. `end` bo'lmasa, ishtirok `start` dan boshlab jamoa faol bo'lgan vaqt davomida amal qiladi. Bemor yozuvlariga kirish DHPning alohida kirish siyosatlari bilan tartibga solinadi.

### Misol {#careteam-example}

[Bemor jamoasi misolida](CareTeam-example-careteam-membership.html) jamoa 2026-yil 1-dekabrda faol. Shifokor roli 20-noyabrdan tugash sanasisiz, tashkilot esa 1-noyabrdan 31-dekabrgacha ishtirok etadi. Boshqa shifokorning ishtiroki 15-noyabrda tugagan.

Jamoalarni o'qish va qidirish bo'yicha [Tezkor boshlash](#quick-start) bo'limiga qarang.
