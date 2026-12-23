### Versiya 0.16.0

#### Qo'shildi

[DHP foydalanish maqsadlari](ValueSet-dhp-purpose-of-use-vs.html) to'plamida kirishni boshqarishning birinchi bosqichi uchun taklif etilgan to'qqizta HL7 kodi keltirilgan. [Cheklangan kirish](restricted-access.html) sahifasida davolash munosabati, jumladan rejalashtirilgan tashrif orqali kirish huquqi berilmasligi va tasdiqlangan yozilish orqali qabuldan biroz oldin o'qish huquqi berilishi, tashrifga bog'liq ma'lumot yozish, bemorni qidirish, maxfiy va yashirilgan yozuvlarni taqdim etish hamda foydalanish maqsadi qoidalari bayon qilingan.

[Guruh a'zosini chiqarish sababi](StructureDefinition-group-member-exclusion-reason.html) - `Group.member` uchun yangi kengaytma bo'lib, a'zoning guruhdan chiqarilish sababini saqlaydi, masalan menejer bemorni vaqtincha xavf guruhidan chiqarganda; a'zo guruhda `inactive` = `true` va `period.end` bilan qoladi. Sabab yangi [guruh a'zosini chiqarish sababi](ValueSet-group-member-exclusion-reason-vs.html) qiymatlar to'plamidan kodlanadi (kengaytiriladigan bog'lanish): SNOMED CT `723510000` «xato bilan qo'shilgan» va `74964007` «boshqa», o'zbekcha va ruscha nomlari [qo'shimchada](CodeSystem-group-member-exclusion-reason-snomed-cs.html), hamda guruh mezonlariga endi mos kelmaydigan a'zo uchun yangi [guruh a'zosini chiqarish sababi](CodeSystem-group-member-exclusion-reason-cs.html) kod tizimidagi mahalliy `group-0002-00001` kodi. Tafsilotlar `text` da.

[Reyestrdagi holat](ValueSet-registry-status-vs.html) bemor reyestrda ro'yxatda turishini, ro'yxatdan chiqarilganini yoki hech qachon ro'yxatda turmaganini bildiradi va o'zbek, rus va ingliz tilidagi nomlari bilan yangi mahalliy [Registry status](CodeSystem-registry-status-cs.html) kod tizimi kodlaridan foydalanadi.

[UZ Core Appointment](StructureDefinition-uz-core-appointment.html) bemorning rejalashtirilgan tashrifini ifodalaydi, masalan [UZ Core Slot](StructureDefinition-uz-core-slot.html)ga yozilgan umumiy amaliyot shifokorining takroriy konsultatsiyasi. Slotdagi kabi uning `serviceCategory` elementi [TXMK xizmat toifalari](ValueSet-txmk-service-categories-vs.html)dan, `specialty` [kasb mutaxassisliklari](ValueSet-profession-specialization-vs.html)dan, `appointmentType` esa HL7 [qabul turi](ValueSet-appointment-type-vs.html)dan olinadi. Uning `reason` elementi uchrashuv sabablari va maqsadlari kodlarini SNOMED CT kodlaridan iborat HL7 [encounter reason](https://hl7.org/fhir/R5/valueset-encounter-reason.html) qiymatlar to'plami bilan birlashtiruvchi yangi [qabul sababi](ValueSet-appointment-reason-vs.html) qiymatlar to'plamidan olinadi. Uning [holati](ValueSet-appointment-status-vs.html) va [bekor qilish sababi](ValueSet-appointment-cancellation-reason-vs.html) qo'shimchalarida o'zbekcha va ruscha nomlari bo'lgan HL7 kodlaridan foydalanadi. Uning [qabul identifikatori](NamingSystem-uzb-appointment-identifier.html) manba tizim nomi va undagi qabul ID sidan iborat, masalan `dmed-6004649`.

[UZ Core CareTeam](StructureDefinition-uz-core-careteam.html) bemorning tibbiy yordam jamoasi, uning holati, umumiy faoliyat davri va har bir a'zoning boshlanish sanasi majburiy bo'lgan ishtirok davrini qayd etadi. [Jamoa holatlari](ValueSet-care-team-status-vs.html) o'zbek va rus tillaridagi nomlari bilan HL7 kodlaridan foydalanadi. [Jamoa misolida](CareTeam-example-careteam-membership.html) joriy va tugagan ishtirok ko'rsatilgan.

[UZ Core DocumentReference](StructureDefinition-uz-core-documentreference.html) istalgan turdagi hujjatga havola beradi va uning mazmunini yoki unga havolani uzatadi, masalan bemorning PDF ko'rinishidagi chiqarish epikrizini yoki bemorlar rozilik beradigan versiyali rozilik matnini, bunda yangi versiya oldingisini [almashtiradi](DocumentReference-example-consent-text-document-v2.html), bemorning [Consent](Consent-example-research-consent.html) resursi esa u o'qigan versiyaga havola beradi; holat o'zbekcha va ruscha [tarjimalari](CodeSystem-document-reference-status-cs.html) bilan [hujjat havolasi holatlari](ValueSet-document-reference-status-vs.html) to'plamidan olinadi.

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) uchun uyga chiqarish bilan yakunlangan [statsionar davolanish misoli](Encounter-example-salim-inpatient-encounter.html) qo'shildi.

[UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) va [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) uchun [umumiy amaliyot shifokori](Practitioner-example-general-practitioner.html) va [uning roli](PractitionerRole-example-general-practitioner-role.html), [statsionar terapevti](Practitioner-example-hospital-internist.html) va [uning roli](PractitionerRole-example-hospital-internist-role.html), shuningdek [tez tibbiy yordam vrachi](Practitioner-example-ambulance-doctor.html) va [uning roli](PractitionerRole-example-ambulance-doctor-role.html) misollari qo'shildi.

[UZ Core ResearchStudy](StructureDefinition-uz-core-researchstudy.html) bemorlar ishtirok etishi mumkin bo'lgan tadqiqotni tavsiflaydi, masalan menejer PHR boshqaruv panelida yaratadigan ixtiyoriy tadqiqot guruhini; tadqiqot [so'rovnomasi](Questionnaire-example-research-questionnaire.html) va [rozilik matni](DocumentReference-example-consent-text-document-v2.html) havolalari `relatedArtifact` da, qabul holati esa `progressStatus.state` da beriladi; u yangi [progress-state](SearchParameter-uz-core-researchstudy-progress-state.html) qidiruv parametri bilan qidiriladi. [Tadqiqot artefakti](CodeSystem-research-study-artifact-cs.html) dagi `classifier` kodi so'rovnomani rozilik matnidan ajratadi. Rozilik matnining har bir tahriri hech qachon tahrirlanmaydigan DocumentReference bo'lib, yangi tahrir `relatesTo.code` = `replaces` bilan oldingisining o'rnini egallaydi.

[UZ Core ResearchSubject](StructureDefinition-uz-core-researchsubject.html) bemorning tadqiqotdagi ishtirokini qayd etadi, masalan bemor Bemor portalida ishtirok etishga rozilik bergan va tadqiqot so'rovnomasiga javob bergandan keyin qo'shiladigan ixtiyoriy tadqiqot guruhida; ishtirok holati (on-study, ineligible, off-study) o'zbekcha va ruscha [tarjimalari](CodeSystem-research-subject-state-cs.html) bilan [tadqiqot ishtirokchisi holatlari](ValueSet-research-subject-state-vs.html) to'plamidan olinadi. UZ Core Consent ga [tadqiqotda ishtirok etishga rozilik](Consent-example-research-consent.html), [bemor chiqqandan keyingi o'sha rozilik](Consent-example-research-consent-inactive.html) va [mos kelmagan bemorning roziligi](Consent-example-research-consent-ineligible.html) misollari qo'shildi; ular `category` `research` va `provision.purpose` `HRESCH` bilan tadqiqot roziliklari sifatida belgilangan, UZ Core Consent sahifasida esa kirishni nazorat qilishni faqat ma'lumot almashish bo'yicha Consent boshqarishi qayd etilgan.

[UZ Core Schedule](StructureDefinition-uz-core-schedule.html) rejalashtirish ufqida tibbiyot xodimlari, xonalar, uskunalar yoki xizmatlarning mavjudligini ifodalaydi, masalan onlayn yozilish uchun ochilgan umumiy amaliyot shifokori kabinetining jadvali; uning ichidagi yozilish oraliqlari - [UZ Core Slot](StructureDefinition-uz-core-slot.html). Uning `serviceCategory` si [TXMK xizmat kategoriyalari](ValueSet-txmk-service-categories-vs.html) dan, `specialty` si esa [kasb mutaxassisliklari](ValueSet-profession-specialization-vs.html) dan olinadi. U [jadval identifikatori](NamingSystem-uzb-schedule-identifier.html) bilan `https://dhp.uz/fhir/core/sid/doc/uz/schedule` tizimida aniqlanadi, bu tizim [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html) da keltirilgan. Uning [namunasi](Schedule-example-gp-schedule.html) - umumiy amaliyot shifokori va [uning kabineti](Location-example-gp-office-room.html) jadvali.

[UZ Core Slot](StructureDefinition-uz-core-slot.html) jadvaldagi qabulga yozilish mumkin bo'lgan yoki band yoki bloklangan vaqt oralig'ini ifodalaydi, masalan onlayn yozilish uchun ochilgan umumiy amaliyot shifokorining 30 daqiqalik qabuli. Uning `serviceCategory` si [TXMK xizmat kategoriyalari](ValueSet-txmk-service-categories-vs.html) dan, `specialty` si [kasb mutaxassisliklari](ValueSet-profession-specialization-vs.html) dan, `appointmentType` va `status` esa o'zbekcha va ruscha nomlari supplement'larida bo'lgan HL7 [qabul turi](ValueSet-appointment-type-vs.html) va [slot holati](ValueSet-slot-status-vs.html) dan olinadi.

[UZ Core Substance](StructureDefinition-uz-core-substance.html) moddani yoki mahsulotning muayyan birligi yoxud partiyasini qayd etadi, masalan sanitariya-epidemiologiya laboratoriyasi olgan oziq-ovqat namunasini, ishlab chiqaruvchisi va ishlab chiqarilgan sanasi bilan HL7 `manufacturingBatch` kengaytmasida. Uni `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample` tizimidagi [sanitariya namunasi raqami](NamingSystem-uzb-sanitary-sample-number.html) identifikatsiya qiladi, bu tizim [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html) da keltirilgan. Uning [holati](ValueSet-substance-status-vs.html) va [toifasi](ValueSet-substance-category-vs.html) HL7 kodlaridan foydalanadi, o'zbekcha va ruscha nomlari qo'shimchalarda.

[UZ Core Task Evidence Request](StructureDefinition-uz-core-evidence-request-task.html) Sog'liqni saqlash vazirligi xodimi PHR boshqaruv panelida tanlangan bemor holatlari yoki namunalar tahlili natijalari asosida yaratadigan dalil yig'ish so'rovini qayd etadi; [vazifa kodlari](CodeSystem-task-codes-cs.html) ga `evidence-request` qo'shildi, yangi [vazifa kirish ma'lumotlari turi](CodeSystem-task-input-type-cs.html) kodlar tizimi esa `input` dagi har bir holat yoki natijani belgilovchi `evidence-basis` ni o'z ichiga oladi.

#### O'zgartirildi

[Act reason supplement](CodeSystem-actreason-cs.html) ichida `CAREMGT`, `COC`, `HPAYMT` va `HRESCH` uchun o'zbekcha va ruscha nomlar qo'shildi, `DISASTER`, `ETREAT`, `FAMRQT`, `GOV`, `HDIRECT`, `HOPERAT`, `HPRGRP`, `HSYSADMIN`, `PATRQT`, `PWATRNY`, `RECORDMGT` va `TREAT` uchun esa inglizcha nomlar o'rniga o'zbekcha nomlar berildi.

[Buyum mahsulot turi](CodeSystem-device-product-type-cs.html) va [buyum xususiyati turi](CodeSystem-device-property-type-cs.html) kod tizimlari endi Farmatsevtika qo'mitasi tibbiy buyumlar reyestri ma'lumotnomalarining fragmenti (`content` = `fragment`) deb belgilangan, xususiyat turiga 13 ta fizik xususiyat, masalan yuza, zichlik va radius, mahsulot turiga esa `10800` steril bo'lmagan kesuvchi asboblar qo'shildi.

[Buyum xususiyati turi](CodeSystem-device-property-type-cs.html) ga `country-of-origin` - buyum ishlab chiqarilgan mamlakat qo'shildi, u ishlab chiqaruvchi mamlakatidan farq qilishi mumkin, [UZ Core Device](StructureDefinition-uz-core-device.html) da esa ISO 3166 mamlakat kodlari bilan mos `countryOfOrigin` xususiyat kesimi qo'shildi.

[Emlash](PlanDefinition-example-uz-core-immunization-plan-definition.html) va [hududiy skrining](PlanDefinition-example-uz-core-regional-screening-plan-definition.html) PlanDefinition misollari `action.participant.actorId` ko'rsatadigan `actor` ni belgilaydi.

[DHP CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) ga CareTeam, ChargeItem, DeviceRequest, DeviceUsage va FamilyMemberHistory o'zaro ta'sirlari va qidiruv parametrlari bilan qo'shildi, Device uchun esa `create` e'lon qilindi. Device, GuidanceResponse, Library, Measure va RiskAssessment endi shartli yaratishni (conditional create) qo'llab-quvvatlaydi. `_sort`, `_total`, `_summary` va `_count` natija parametrlari endi har bir resurs uchun ko'rsatilgan.

[Encounter sinflari](ValueSet-encounter-class-vs.html) `OBSENC` kuzatuv va kunduzgi statsionar uchun `SS` kodlari bilan to'ldirildi, ularning o'zbekcha va ruscha nomlari [act code qo'shimchasida](CodeSystem-actcode-cs.html) berilgan, shuning uchun UZ Core Encounter va UZ Core Appointment ularni qabul qiladi.

[Encounter sababi qo'llanilishi](ValueSet-encounter-reason-use-vs.html) tez tibbiy yordam chaqiruvining ikkita mahalliy sababi, `emer6-0001-00004` to'satdan yuz bergan kasallik va `emer6-0001-00006` feldsherlik tekshiruvi, hamda o'zbekcha va ruscha nomlari [to'ldiruvchisida](CodeSystem-encounter-reason-use-ambulance-sct-cs.html) berilgan SNOMED CT `27624003` surunkali kasallik kodi bilan to'ldirildi.

[Holat kodlari](ValueSet-condition-code-vs.html) tez tibbiy yordam xizmati tashxis sifatida qayd etadigan beshta SNOMED CT kodi uchun o'zbekcha va ruscha nomlarni oldi: nafas yo'llariga aspiratsiya, shok (kollapsni ham o'z ichiga oladi) va poliorgan yetishmovchiligi yangi [to'ldiruvchida](CodeSystem-condition-code-snomed-cs.html), yurak ritmining buzilishi va qon ketishi esa [tez tibbiy yordam chaqiruv sabablari to'ldiruvchisida](CodeSystem-encounter-reason-use-ambulance-sct-cs.html).

[Identifikatorlar](identifiers.html#mis-scoped-identifiers) tibbiy axborot tizimi beradigan va faqat uning ichida yagona bo'lgan raqamlarni tavsiflaydi: har bir axborot tizimi ularni ildiz ostidagi o'z tizimida yuboradi. Yangi [DMED dispanser hisobi yozuvi raqami](NamingSystem-uzb-dispensary-registration-number-dmed.html) (`https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration/dmed`) va [DMED statsionarga yotqizish identifikatori](NamingSystem-uzb-medical-record-number-dmed.html) (`https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number/dmed`) [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html)'da keltirilgan DMED tizimlaridir. [Dispanser hisobi yozuvi raqami](NamingSystem-uzb-dispensary-registration-number.html) endi ildizni tavsiflaydi va yozuv bo'yicha yuborilgan har bir resursga, faqat EpisodeOfCare'ga emas, uning raqamini resursni nomlovchi qo'shimcha bilan olib yurishga ruxsat beradi, masalan Condition uchun `72414-dispensary-diagnosis`, [dispanser kuzatuvi misolida](EpisodeOfCare-example-dispensary-observation-episode.html) ko'rsatilganidek.

[Joylashuv turlari](CodeSystem-location-kinds-cs.html) ga `Warehouse` kodi, [joy turlari](ValueSet-location-types-vs.html) ga esa o'zbekcha va ruscha nomlari bilan SNOMED CT `257727001` (ombor) qo'shildi, shuning uchun [UZ Core Location](StructureDefinition-uz-core-location.html) ombor yoki omborxonaning identifikatori va turini uzata oladi.

[Laboratoriya hisobotlari turlari](CodeSystem-lab-report-types-cs.html) ga sanitariya-epidemiologiya xizmati laboratoriyalarining havo namunalarini tekshirish bayonnomasi `lab-rep-152` hamda havo, mikroiqlim va tuproq namunalarini olish dalolatnomalari `lab-rep-153`, `lab-rep-154` va `lab-rep-155` qo'shildi.

[Qon quyish asorati](ValueSet-blood-transfusion-complication-vs.html) to'plamida DHP noma'lum deb rad etadigan AQSh nashri kodi `435001000124103` (gemolizsiz febril transfuzion reaksiya) SNOMED CT xalqaro nashrining `73301000` (febril transfuzion reaksiya) kodi bilan almashtirildi. `73301000` ni `version` siz yuboring. AQSh kodi uchun alohida to'ldirma olib tashlandi.

[ServiceRequest muolajalari va tekshiruvlari](ValueSet-service-request-code-vs.html) tez tibbiy yordam transportida tashishni buyurish uchun SNOMED CT `715537001` kodini o'z ichiga oladi, uning o'zbekcha va ruscha nomlari [tez tibbiy yordam murojaat turlari to'ldiruvchisida](CodeSystem-encounter-type-ambulance-sct-cs.html) berilgan.

[UZ Core Group](StructureDefinition-uz-core-group.html) `member` ga [chiqarish sababi](StructureDefinition-group-member-exclusion-reason.html) kengaytmasini Must Support sifatida qo'shadi: Group qabul qiladigan tizim sababni saqlashi va uni a'zo bilan birga ko'rsatishi kerak, [xavf guruhi misolidagi](Group-example-cardiovascular-risk-group.html) kabi.

[UZ Core Medication](StructureDefinition-uz-core-medication.html) `code` ni [dori vositalari tasnifi](ValueSet-medication-classification-vs.html) bilan required o'rniga extensible sifatida bog'laydi, shuning uchun INN kodi ham, mos ATC kodi ham bo'lmagan preparat, masalan, quritilgan kalendula gullari, `code.text` da nomi va reyestr identifikatori bilan yuboriladi.

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html) `target` da klinik yozuvlarning UZ Core profillariga, masalan Observation, Condition, Encounter, ServiceRequest, Procedure va AllergyIntolerance ga havola qila oladi, shunda tizim yozuvni qaysi tibbiyot xodimi o'zgartirganini qayd eta oladi, [tez tibbiy yordam chaqiruvida tuzatilgan yurak urish tezligi misolidagi](Provenance-example-ambulance-observation-correction-provenance.html) kabi. Uning `encounter` i endi [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) ga havola qiladi.

#### Buzuvchi o'zgarishlar

Dispanser hisobi yozuvlari endi `https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration` ildiz tizimida yuborilmaydi, u endi [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html)'da tanlab bo'lmaydigan; yuboruvchilar o'z tizimidan foydalanadi, masalan `…/dispensary-registration/dmed`. Qiymat ham o'zgaradi: EpisodeOfCare, yozuvning boshqa resurslari kabi, yozuv raqamini resursni nomlovchi qo'shimcha bilan olib yuradi, shuning uchun faqat tizimni almashtirgan yuboruvchi o'z yozuvlarini topa olmaydi.

| | Avval | Endi |
|---|---|---|
| `system` | `https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration` | `https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration/dmed` |
| EpisodeOfCare `value` | `72414` | `72414-dispensary` |

Boshqa tizimda allaqachon yuborilgan resurslar yuboruvchi ularni yangilamaguncha o'sha tizimni saqlaydi, shuning uchun tizimni almashtiradigan yuboruvchi mavjud resurslarni qayta yubormasdan, joyida yangilashi kerak, aks holda ular takrorlanadi.

CarePlan, ChargeItem, Encounter, EpisodeOfCare, Goal, Group, MedicationDispense, Procedure, Provenance va SupplyRequest resurslaridagi CareTeam havolalari endi milliy profilga mos bo'lishi kerak. Havola qilingan resurslarni profil talablariga moslab yangilang.

| Oldingi havola maqsadi | Yangi havola maqsadi |
|---|---|
| `CareTeam` | [`UZCoreCareTeam`](StructureDefinition-uz-core-careteam.html) |

Shu turdagi istalgan resursga ruxsat berib kelgan Appointment, Communication, Consent, DocumentReference, Group, InventoryItem, MedicationAdministration, MedicationDispense, MedicationRequest, Practitioner, PractitionerRole, QuestionnaireResponse, ResearchStudy, ResearchSubject, ServiceRequest va Substance havolalari endi uning UZ Core profiliga mos bo'lishi kerak. Havola qilingan resurslarni profil talablariga moslab yangilang.

[Patient/$relate](OperationDefinition-patient-relate.html) endi rad etishda HTTP 200 va faqat `error` darajasidagi OperationOutcome ni saqlovchi Bundle o'rniga, FHIR R5 muvaffaqiyatsiz operatsiya uchun talab qilganidek, HTTP 4xx yoki 5xx kodi va OperationOutcome bilan javob beradi. Rad etishni 200 javobdan o'qigan mijozlar OperationOutcome ni xato kodli javobdan o'qishi kerak. Muvaffaqiyatli chaqiruv avvalgidek 200 va o'sha Bundle bilan javob beradi.

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) endi aynan bitta milliy tashrif sinfini va `discharged`, `completed` hamda `discontinued` holatlarida tugash vaqtini talab qiladi. Mavjud tashriflarni ushbu versiya bo'yicha tekshirishdan oldin, mavjud sinfni milliy sinfga moslang va tugash vaqtini manba yozuvidan to'ldiring. Agar u yozib olinmagan bo'lsa, `actualPeriod.end` da `data-absent-reason` kengaytmasini yuboring; bunday tashrif yopilgandan keyin bemor ma'lumotlariga kirish huquqini bermaydi. Bog'liq qo'llanmani ushbu versiyaga o'tkazishdan oldin undagi Encounter misollarini ikkala qoida bo'yicha tekshiring.

| Element | Avvalgi qoida | Yangi qoida |
|---|---|---|
| `class[dhpClass]` | Ixtiyoriy | Aynan bitta milliy sinf |
| `actualPeriod.end` | Barcha holatlar uchun ixtiyoriy | `discharged`, `completed` va `discontinued` uchun qiymat yoki `data-absent-reason` majburiy |

#### Hujjatlashtirish

[Bosh sahifa](index.html) platformaga kimlar ulanishi va ular nimalarni almashishi haqidagi sharh hamda 19 ta komponentni guruhlab, har birini [Komponentlar](components.html) sahifasidagi bo'limiga bog'laydigan panel bilan boshlanadi. Kirish qismida endi tug'ilish va o'lim reyestrlari, ICD-11 va CBPEPW-2020 o'rniga ish jarayonlari qo'llanmalari va qo'llanma foydalanadigan terminologiyalar keltirilgan.

[BiologicallyDerivedProductDispense](StructureDefinition-uz-core-biologicallyderivedproductdispense.html), [ChargeItem](StructureDefinition-uz-core-chargeitem.html), [Device](StructureDefinition-uz-core-device.html), [DeviceRequest](StructureDefinition-uz-core-devicerequest.html), [DeviceUsage](StructureDefinition-uz-core-deviceusage.html), [InventoryReport](StructureDefinition-uz-core-inventoryreport.html) va [Provenance](StructureDefinition-uz-core-provenance.html) sahifalari hamda [Ta'minot va zaxiralar](workflow-supplies.html) jarayoni serverlar ularni hali qo'llab-quvvatlamasligi haqidagi gap o'rniga CapabilityStatement dagi yozuvlariga havola qiladi va ChargeItem va InventoryReport ni qidirishni ko'rsatadi.

### Versiya 0.15.0

#### Qo'shildi

[AuditEvent detali qiymati](CodeSystem-audit-event-detail-value-cs.html) - `AuditEvent.entity.detail` dagi autentifikatsiya usullari va xatosi sabablari uchun yangi kod tizimi, [uning barcha qiymatlari](ValueSet-audit-event-detail-value-vs.html), [autentifikatsiya usullari](ValueSet-audit-event-auth-method-vs.html) va [autentifikatsiya xatosi sabablari](ValueSet-audit-event-auth-failure-reason-vs.html) qiymatlar to'plamlari bilan.

[Buyum xavf sinfi](CodeSystem-device-risk-class-cs.html), [buyum mahsulot turi](CodeSystem-device-product-type-cs.html) va [buyum xususiyati turi](CodeSystem-device-property-type-cs.html) kod tizimlari qo'shildi, ular Farmatsevtika qo'mitasi tibbiy buyumlar reyestridagi 4 ta xavf sinfi, 403 ta mahsulot turi va 48 ta xususiyat turini o'z ichiga oladi. Yangi [qidiruv parametri](SearchParameter-uz-core-device-manufacturer-country.html) buyumlarni ishlab chiqaruvchi mamlakati bo'yicha topadi.

[Dispanser hisobi yozuvi raqami](NamingSystem-uzb-dispensary-registration-number.html) bemorning dispanser kuzatuvi yozuvi uchun yangi NamingSystem, shunda hisobdan chiqarish va keyingi tuzatishlar o'sha EpisodeOfCare'ni yangilaydi, [dispanser kuzatuvi misolida](EpisodeOfCare-example-dispensary-observation-episode.html) ko'rsatilganidek.

[DMED](CodeSystem-dmed-physiotherapy-service-cs.html) (560 ta kod) va [DHP](CodeSystem-dhp-physiotherapy-service-cs.html) (97 ta kod) fizioterapiya xizmatlari kod tizimlari qo'shildi. [ConceptMap](ConceptMap-dmed-physiotherapy-service-to-dhp-cm.html) 553 ta DMED kodini, agar xizmat SNOMED CT yoki [fizioterapiya muolajalari kodlari](CodeSystem-physiotherapy-procedure-cs.html) tarkibida bo'lsa, ular bilan, aks holda DHP kodlari bilan bog'laydi. DHP kodlari [muolaja kodlari](ValueSet-procedure-code-vs.html) va [ServiceRequest muolajalari va tekshiruvlari](ValueSet-service-request-code-vs.html) ga qo'shildi.

[Ish jarayonlari](workflows.html) uchta ssenariy bilan to'ldirildi. [Bemorni ro'yxatga olish va biriktirish](workflow-patient-registration.html): bemorni `Patient/$populate` orqali PINFL bo'yicha topish yoki yaratish, `Organization/$practitioners` va `Practitioner/$specializations` orqali shifokorni tanlash, `Patient/$attach`, `$relate` va `$detach` orqali biriktirish, ota-ona va bolani bog'lash va biriktirishdan chiqarish. [Ta'minot va zaxiralar](workflow-supplies.html): SupplyRequest orqali ta'minot buyumlarini so'rash, SupplyDelivery ni qayd etish, zaxiralarni InventoryItem da hisobga olish va InventoryReport da sanash. [Aholini skriningdan o'tkazish](workflow-screening.html): `$screening-evaluate` orqali skriningga muvofiqlikni tekshirish, skriningni `intent = plan` bo'lgan ServiceRequest sifatida rejalashtirish, unga so'rovnomalar va natijalarni bog'lash hamda ijobiy topilmada keyingi tekshiruvni tayinlash. Umumiy sahifa DHP Integrations IG dagi Qon xizmati, Mehnatga layoqatsizlik varaqasi, Buyurtmalar va skrining jarayonlariga ham havola beradi.

[UZ Core BiologicallyDerivedProduct](StructureDefinition-uz-core-biologically-derived-product.html) uchun [eritrotsitar massa](BiologicallyDerivedProduct-example-packed-red-blood-cells.html), [yuvilgan](BiologicallyDerivedProduct-example-washed-red-cells.html) va [yuvilgan nurlantirilgan](BiologicallyDerivedProduct-example-washed-irradiated-red-cells.html) eritrotsitlar misollari qo'shildi.

[UZ Core Flag](StructureDefinition-uz-core-flag.html) uchun [qon donorligidan vaqtincha chetlatish bekor qilingani misoli](Flag-example-donation-deferral-lifted-flag.html) qo'shildi.

[UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) va [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) uchun [terapevt](Practitioner-example-internist.html) va [uning roli](PractitionerRole-example-internist-role.html) misollari qo'shildi.

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html) uchun chetlatishni kim va qachon bekor qilganini qayd etuvchi [Flag yozuvini o'zgartirish misoli](Provenance-example-flag-amendment-provenance.html) qo'shildi.

#### O'zgartirildi

Audit qiymatlar to'plamlari yangi kodlar bilan to'ldirildi: [AuditEvent turi](ValueSet-audit-event-type-vs.html) ga `110113` (Xavfsizlik ogohlantirishi), [AuditEvent kichik turi](ValueSet-audit-event-subtype-vs.html) ga `110137` (Foydalanuvchining xavfsizlik atributlari o'zgartirildi), [AuditEvent rol turi](ValueSet-audit-participation-role-type-vs.html) ga `110152` (Qabul qiluvchi roli identifikatori) va `110153` (Manba roli identifikatori), [Foydalanish maqsadi](ValueSet-audit-purpose-of-use-vs.html) ga `PATADMIN` (bemor ma'muriyati), [Obyekt roli](ValueSet-object-role-vs.html) ga `11` (Xavfsizlik tizimi foydalanuvchisi) va `13` (Xavfsizlik resursi) qo'shildi.

[DHP CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) BiologicallyDerivedProductDispense, Device, InventoryReport va Provenance resurslarini ularning amallari va qidiruv parametrlari bilan qo'shadi hamda yana 15 ta resurs uchun shartli yaratishni (conditional create) e'lon qiladi, jumladan ActivityDefinition, AdverseEvent, BiologicallyDerivedProduct, CarePlan, Communication, DiagnosticReport, Immunization, PlanDefinition, Slot va Specimen. To'rtta yangi resurs va yana 23 ta mavjud resurs endi `supportedProfile` da o'zining UZ Core profilini ko'rsatadi, Bundle esa endi `delete` ni qo'llab-quvvatlaydi.

[Dispanser kuzatuvi misoli](EpisodeOfCare-example-dispensary-observation-episode.html) endi tashxis sifatida yangi Condition misoliga havola qiladi, `diagnosis.use` = `final` (Final).

[Dori vositasi umumiy hajmining mahalliy birliklari](CodeSystem-medication-total-volume-local-units-cs.html) ruscha nomlar almashtirib yuborgan inglizcha nomlarini qaytarib oldi, [kasalxonadan chiqish natijasi](CodeSystem-encounter-discharge-disposition-home-cs.html) dagi `mserv-0004-00002` (Vafot etdi) kodi ham.

[Elektron retsept va dori vositasini berish](workflow-prescription.html), [Elektron yo'llanmaning hayot sikli](workflow-referral.html) va [Laboratoriya tekshiruvini tayinlashdan natijani olishgacha](workflow-lab.html) jarayonlari joriy profillarga moslashtirildi. Elektron retsept jarayoni dori vositasi qanday ko'rsatilishini (DMED retseptlari uchun faqat INN kodli Medication, berilgan mahsulot uchun Farmatsevtika qo'mitasi reyestri identifikatorlari) ko'rsatadi hamda MedicationAdministration, DMED retseptini bekor qilish sababi, Claim va ClaimResponse orqali qoplash va MedicationKnowledge narx modelini qo'shadi. Yo'llanma va laboratoriya sahifalari R5 dagi `concept` va `reason` elementlaridan foydalanadi, amaldagi to'lov turi kodlari va to'rtala ustuvorlikni sanab o'tadi hamda yo'llanma bekor qilinganda ochiq Task larni bekor qiladi.

[Guruh ko'rinishi](ValueSet-group-kind-vs.html) xavf guruhi va uning to'rtta kichik guruhi bilan to'ldirildi: ekologik, kasbiy, mahsulotlar bilan bog'liq va yuqumli xavf.

[Joy turlari](CodeSystem-location-types-cs.html) 11 ta bo'lim bilan to'ldirildi: qon xizmatining qon tayyorlash va qonni qayta ishlash bo'limlari hamda qon komponentlarini saqlash va berish ekspeditsiyasi, shuningdek kardiologiya, kuyish, neyroxirurgiya, onkogematologiya, chaqaloqlar patologiyasi, kardioreanimatsiya, neyroreanimatsiya va palliativ yordam bo'limlari.

[Laboratoriya manba tizimlari birliklari](CodeSystem-lab-units-cs.html) `fl` va `1` bilan to'ldirildi, [ConceptMap](ConceptMap-lab-units-to-ucum-cm.html) ularni UCUM `fL` (femtolitr) va `1` kodlariga bog'laydi.

[Moliyalashtirish turlari](CodeSystem-coverage-type-cs.html) DMED `insurance_17_decree` uchun PF-17 bo'yicha umumiy `covtp-0001-00015` (PF-17-son Farmon bo'yicha davlat tibbiy sug'urtasi) kodi bilan to'ldirildi: manba aniq jamg'armani ko'rsatmaydi. Alohida jamg'armalarning uchta mavjud kodi saqlandi, ularning ruscha nomlarida farmon endi УП-17 deb yozilgan.

[O'lchov birliklari xaritasi](ConceptMap-unit-of-measurement-cm.html) reyestrning yana 18 birligini UCUM ga o'tkazadi, jumladan yangi [reyestr birligi](CodeSystem-unit-of-measurement-cs.html) `1402` (millimol/litr).

[Qarindoshlik turi](ValueSet-relationship-type-vs.html) `FAMMEMB` (Oila a'zosi) kodi bilan to'ldirildi.

[Qon mahsuloti turlari](ValueSet-blood-product-type-snomed-vs.html) yuvilgan, muzlatilgan va eritilgan eritrotsitlar uchun beshta SNOMED CT kodi bilan to'ldirildi; ularning o'zbekcha va ruscha nomlari [supplement](CodeSystem-blood-product-type-snomed-cs.html) da berilgan.

[UCUM birliklari qo'shimchasi](CodeSystem-ucum-units-supp-cs.html) 35 ta birlik uchun o'zbekcha va ruscha nomlar bilan to'ldirildi.

[UZ Core AdverseEvent](StructureDefinition-uz-core-adverse-event.html) `code` uchun [qon quyish asoratlari kodlari](ValueSet-blood-transfusion-complication-vs.html) ni qo'shimcha bog'lanish sifatida qo'shadi; qon quyish reaksiyalarining beshta misoli qo'shildi.

[UZ Core Device](StructureDefinition-uz-core-device.html) da `type` qiymatlar to'plamiga reyestrdagi mahsulot turlari qo'shildi, `property.type` yangi [buyum xususiyati turi](ValueSet-device-property-type-vs.html) kodlariga bog'landi hamda `manufacturerCountry` (ISO 3166 mamlakati) va `riskClass` (reyestrdagi xavf sinfi) uchun Must Support `property` kesimlari qo'shildi. Ular KT skaner va mis saqlovchi bachadon ichi vositasi misollarida ko'rsatilgan.

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) va [UZ Core Task Referral Approval](StructureDefinition-uz-core-referral-approval-task.html) bir nechta `identifier` ga ruxsat beradi, shunda ularga asoslangan profillar uni `system` bo'yicha slice larga ajrata oladi.

[UZ Core Flag](StructureDefinition-uz-core-flag.html) ga [workflow-statusReason](https://hl7.org/fhir/extensions/StructureDefinition-workflow-statusReason.html) kengaytmasi Must Support sifatida qo'shildi. Qon donorining chetlatishini bekor qiladigan tizim unda shifokorning asosini yuboradi, Flag qabul qiladigan tizim esa uni saqlashi va belgi bilan birga ko'rsatishi kerak.

[UZ Core MedicationKnowledge](StructureDefinition-uz-core-medicationknowledge.html) da `regulatory.schedule` elementi Must Support deb belgilandi va dori vositalari reyestridagi yangi [dori vositasini nazorat qilish rejimi](CodeSystem-medication-regulatory-schedule-cs.html) kodlari uchun kesim qo'shildi: `medication-regulatory-schedule-0001-00001` (Giyohvandlik vositasi) va `medication-regulatory-schedule-0001-00002` (Psixotrop modda), [diazepam misolida](MedicationKnowledge-example-medication-knowledge-psychotropic.html) ko'rsatilganidek.

[UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) da `doseQuantity` UCUM birliklari o'rniga [dori vositasi birligi](ValueSet-medication-total-volume-units-vs.html) qiymatlar to'plamiga bog'landi, shuning uchun `piece` (dona) kabi mahalliy birliklarga ham ruxsat beriladi. Qiymatlar to'plami "Dori vositasi umumiy hajmi birligi" nomidan qayta nomlandi, uning [qo'shimchasi](CodeSystem-medication-total-volume-ucum-units-cs.html) esa yana 31 ta UCUM birligi, masalan `mg/{dose}` (milligramm/doza) uchun o'zbekcha va ruscha nomlarni qo'shadi. `medication` uchun endi FHIR R5 dan meros qolgan SNOMED CT namuna kodlari o'rniga [dori vositalari tasnifi](ValueSet-medication-classification-vs.html) dagi ATC va INN kodlari preferred bog'lanish bilan tavsiya etiladi, UZ Core MedicationDispense va MedicationAdministration ularni allaqachon talab qiladi. SNOMED CT kodlari amalda qoladi.

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html) endi `target` da [MedicationRequest](StructureDefinition-uz-core-medicationrequest.html), [MedicationDispense](StructureDefinition-uz-core-medication-dispense.html), [MedicationAdministration](StructureDefinition-uz-core-medicationadministration.html), [DeviceRequest](StructureDefinition-uz-core-devicerequest.html) va UZ Core Flag ga havolani ham qabul qiladi, [misol](Provenance-example-medication-request-provenance.html) esa shifokorning retseptdagi imzosini qayd etadi. [Faoliyat turlari to'plamiga](ValueSet-provenance-activity-types-vs.html) `amend` (O'zgartirish) kodi qo'shildi. Uning o'zbekcha va ruscha nomlari [ISO 21089 qo'shimchasida](CodeSystem-record-lifecycle-event-cs.html) berilgan.

[UzPharm guruh qadog'i identifikatori](NamingSystem-uz-pharm-box-id.html) endi [UZ Core Medication](StructureDefinition-uz-core-medication.html) da aytilganidek Farmatsevtika qo'mitasi reyestridagi ro'yxatdan o'tgan mahsulot identifikatori sifatida tavsiflanadi, kuzatuv tizimidagi quti identifikatori sifatida emas.

[Yuborish yo'li](ValueSet-route-code-vs.html) 34 ta SNOMED CT yo'li uchun o'zbekcha va ruscha nomlar bilan to'ldirildi.

#### Buzuvchi o'zgarishlar

[UZ Core AuditEvent](StructureDefinition-uz-core-auditevent.html) endi `entity.detail.type` ni [AuditEvent detali turi](ValueSet-audit-event-detail-type-vs.html) dan talab qiladi, ilgari bu faqat namunaviy bog'lanish edi, kodlangan `entity.detail` qiymatlarini esa [AuditEvent detali qiymati](ValueSet-audit-event-detail-value-vs.html) dan, autentifikatsiya usuli yoki xatosi sababi detali turlari uchun esa faqat tegishli kodlardan talab qiladi. Yangi [misol](AuditEvent-example-auditevent-login-failure.html) muvaffaqiyatsiz kirishni ko'rsatadi.

#### Hujjatlashtirish

[So'rovnomalar](forms.html) sahifasi birinchi shakl yuklanib bo'lguncha shakl yoki til tanlanganda endi `../null/...` uchun HTTP 404 xatosini bermaydi.

### Versiya 0.14.0

#### Qo'shildi

[Dispanser hisobidan chiqarish sabablari](ValueSet-dispensary-deregistration-reason-vs.html) o'lim, yashash joyini o'zgartirish, ozodlikdan mahrum qilish va boshqa sabablar uchun mavjud kodlardan foydalanadi. [Mahalliy yakun kodlari](CodeSystem-encounter-discharge-disposition-home-cs.html) ga faqat ikkita kod qo'shildi: sog'ayish yoki barqaror yaxshilanish (`chr-0129-0002`) va dispanser kuzatuvidan bosh tortish (`chr-0129-0003`), [Encounter yakuni](ValueSet-encounter-discharge-disposition-vs.html) ularni qabul qiladi. [DMED hisobdan chiqarish sabablari](CodeSystem-dmed-dispensary-deregistration-reason-cs.html) kod tizimi DMED yuboradigan yetti qiymatni o'z ichiga oladi, [ConceptMap](ConceptMap-dmed-dispensary-deregistration-reason-to-dhp-cm.html) ularni DHP kodlariga moslaydi va `unspecified` ni moslashtirmaydi, [boshqa ConceptMap](ConceptMap-dispensary-deregistration-reason-to-dhp-sct-cm.html) esa ikkita yangi kodni SNOMED CT ga moslaydi.

[Sog'liqni saqlash dasturi](NamingSystem-uzb-health-program.html) identifikatorlari `https://dhp.uz/fhir/core/sid/prg/uz/program` tizimida resurs qaysi milliy sog'liqni saqlash dasturi - skrining, emlash, dispanser kuzatuvi - doirasida yaratilganini bildiradi. Bu barcha milliy dasturlar uchun bitta tizim bo'lib, qiymati Sog'liqni saqlash vazirligi bergan dastur identifikatoridir, shuning uchun yangi dasturga yangi identifikator tizimi kerak emas. [Identifikatorlar](identifiers.html) sahifasida yangi `prg` nom maydoni tavsiflangan, [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html) esa uni o'z ichiga oladi.

[UZ Core Communication](StructureDefinition-uz-core-communication.html) bemorlar, tibbiyot xodimlari yoki tashkilotlarga yetkaziladigan ma'lumotni, masalan bemorlar Bemor portalida ko'radigan jamoat salomatligi ogohlantirishini qayd etadi: milliy ogohlantirishlar reglamenti bo'yicha hududning I-IV darajasi bilan xavfli hudud aholisiga ogohlantirish yoki menejerning tashkilot xodimlari guruhiga ogohlantirishi. Uning `category` si - HL7 [xabar toifasi](ValueSet-communication-category-vs.html) `alert`, o'zbekcha va ruscha nomlari [supplement](CodeSystem-communication-category-cs.html) da, ogohlantirish darajasi esa o'zbek, rus va ingliz tilidagi nomlari bilan yangi mahalliy [Alert level](CodeSystem-alert-level-cs.html) kod tizimidan olinadi.

#### O'zgartirildi

[Composition hujjat turlari](CodeSystem-composition-type-cs.html): `emdoc-0010-0106` endi bemorning tibbiy kartasidan ko'chirma - statsionar yoki ambulator, o'zbekcha nomida bo'lgani kabi; ruscha va inglizcha nomlari endi statsionar haqida gapirmaydi. 027-shakl bu kodni ikkala holatda ham ishlatadi, ularni `Encounter.class` (`AMB` yoki `IMP`) farqlaydi.

[DHP CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) yana 29 ta resurs uchun shartli yaratishni (conditional create) e'lon qiladi, jumladan Patient, Encounter, Observation, Condition, ServiceRequest, Task, Medication, Claim, Coverage, Invoice va to'lov resurslari, InventoryItem, SupplyRequest, SupplyDelivery hamda spetsifikatsiya va terminologiya resurslari. Qidiruv parametrlari qo'shildi: InventoryItem da `code`, `identifier`, `status` va `subject`, MedicationRequest da `combo-date`, PlanDefinition da `subject-reference`, SupplyDelivery da `identifier`, `patient`, `receiver`, `status` va `supplier`, SupplyRequest da esa `category`, `date`, `identifier`, `patient`, `requester`, `status`, `subject` va `supplier`. Undagi resurslar tur bo'yicha saralangan, shuning uchun profil sahifalaridan resursning qidiruv parametrlariga havolalar barqaror qoladi.

[Encounter turi](ValueSet-encounter-type-vs.html) butun qon donorligi uchun SNOMED CT `25179006` kodi bilan to'ldirildi, uning o'zbekcha va ruscha nomlari [supplement](CodeSystem-encounter-type-ambulance-sct-cs.html) da.

[EpisodeOfCare turlari](CodeSystem-episode-of-care-type-cs.html) dispanser kuzatuvi uchun alohida `chr-0130-0001` turi, o'zbekcha, ruscha va inglizcha nomlar bilan to'ldirildi. [Misol](EpisodeOfCare-example-dispensary-observation-episode.html) qo'shildi. Mavjud turlar ValueSet to'plami ushbu kodni avtomatik ravishda o'z ichiga oladi.

[Guruh turi](ValueSet-group-kind-vs.html) tashkilot xodimlari guruhi bilan to'ldirildi.

[Hodisa holati](ValueSet-procedure-event-status-vs.html), avval Procedure hodisasi holati, endi UZ Core Procedure va UZ Core Communication da ishlatiladi.

[Inventarizatsiya birliklari](ValueSet-inventory-unit-vs.html) zaxiralar miqdorini hajm bo'yicha ko'rsatish uchun UCUM litri (`L`) bilan to'ldirildi.

[Komponentlararo resurs arxitekturasi](components.html#komponentlararo-resurs-arxitekturasi) diagrammasiga "Retseptlar", "Ta'minot", "Tez tibbiy yordam" hamda "Qabulga yozish va jadvalni boshqarish" komponentlari qo'shildi, yangi UZ Core profillari esa ular ishlatiladigan joyda ko'rsatiladi. Tugmalar barcha komponentlarni birdaniga ochadi yoki yopadi va diagrammani ko'rinishga moslaydi.

Qo'llanma sahifalari [DHP dasturchilar hujjatlari](https://docs.dhp.uz/uz/) uslubida bezatilgan: Onest va JetBrains Mono shriftlari, DHP yashil ranglari va logotipi, yangilangan sarlavha, menyu, jadvallar, eslatmalar va nusxa olish tugmasi bilan kod bloklari. Sarlavhadagi mavzu menyusi yorug', qorong'i yoki tizimdagidek mavzuni tanlaydi.

[ServiceRequest muolajalari va tekshiruvlari](ValueSet-service-request-code-vs.html) shifoxonaga yo'llash uchun SNOMED CT `310449005` kodini o'z ichiga oladi, uning o'zbekcha va ruscha nomlari [to'ldiruvchisida](CodeSystem-screening-sct-cs.html) berilgan.

[To'lov turi](ValueSet-payment-type-vs.html) davlat tibbiy sug'urtasi (`paytype-0001-0008`) bilan to'ldirildi; nomlari o'zbek, rus va ingliz tillarida berilgan.

[UZ Core AuditEvent](StructureDefinition-uz-core-auditevent.html) `agent.who` endi [UZ Core Device](StructureDefinition-uz-core-device.html) yoki [UZ Core Organization](StructureDefinition-uz-core-organization.html) ga ham havola qilishi mumkin, inson ishtirokisiz hodisalar uchun, masalan, rejalashtirilgan vazifa yoki tizimning kirishi.

[UZ Core Device](StructureDefinition-uz-core-device.html) Farmatsevtika qo'mitasi reyestridagi ro'yxatdan o'tgan modelni, uning [buyum yozuvi identifikatori](NamingSystem-uz-pharm-device-item-id.html) va [buyum identifikatori](NamingSystem-uz-pharm-device-id.html) ni `type` slice'larida, [ro'yxatga olish guvohnomasi raqami](NamingSystem-registration-certificate-id.html) ni esa berilgan va amal qilish muddati tugaydigan sanalari bilan `identifier` slice'ida qabul qiladi. `identifier.use` va `identifier.type` o'zbekcha va ruscha nomli qiymatlar to'plamlariga bog'langan.

[UZ Core DeviceUsage](StructureDefinition-uz-core-deviceusage.html) o'zi bajaradigan [UZ Core DeviceRequest](StructureDefinition-uz-core-devicerequest.html) ga [Asos - buyum so'rovi](StructureDefinition-deviceusage-based-on.html) kengaytmasi orqali havola qiladi, masalan [mis BIV](DeviceUsage-example-deviceusage-iud.html) misolida.

[UZ Core Location](StructureDefinition-uz-core-location.html) endi hududlarni ham qamrab oladi, masalan jamoat salomatligi uchun xavfli hudud deb belgilangan mahalla.

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html) endi tasvirlash metama'lumotlarining kelib chiqishini qayd etish uchun `target` da ImagingStudy ni, `agent.who` da esa UZ Core Organization va Device ni qabul qiladi. Namuna [mammografiya tekshiruvini](ImagingStudy-example-imaging-study.html) yo'llanma, muolaja va PACS Endpoint bilan bog'laydi; PACS va RIS UZ Core Device namunalari sifatida ko'rsatilgan. Ushbu holat uchun faoliyat va ishtirokchi roli qiymatlar to'plamlariga `CREATE` va `enterer` kodlari qo'shildi, `CREATE` ning o'zbekcha va ruscha nomlari uning [qo'shimchasida](CodeSystem-data-operation-cs.html) berilgan.

#### Buzuvchi o'zgarishlar

[DHP CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) endi DocumentReference ni, Claim va ClaimResponse dagi `group` qidiruv parametrini hamda HealthcareService dagi `program` qidiruv parametrini ro'yxatga kiritmaydi, shuning uchun mijozlar ularga tayana olmaydi.

[Ro'yxatga olish guvohnomasi raqami](NamingSystem-registration-certificate-id.html) va [UzPharm guruh qadog'i identifikatori](NamingSystem-uz-pharm-box-id.html) URI'lari `https://uzpharminfo.uz/registrationNumber` va `https://uzpharminfo.uz/boxGroupId` ga o'zgaradi - Farmatsevtika qo'mitasi reyestri yuklagichi allaqachon yuboradiganlari. Eski `registration_number` yoki `box_group_id` URI'li [UZ Core Medication](StructureDefinition-uz-core-medication.html) identifikatori endi o'z slice'iga tushmaydi, identifikator bo'yicha qidiruv yangi URI'lardan foydalanishi kerak.

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html) `agent.onBehalfOf` UZ Core Practitioner, PractitionerRole, Organization yoki Patient ga yoki CareTeam ga havola qilishi kerak. O'z UZ Core profiliga mos kelmaydigan resursga havola endi validatsiyadan o'tmaydi.

#### Hujjatlashtirish

[Bosh sahifa](index.html) endi qo'llanma ishlab chiqilmoqda va production muhitida foydalanishga tayyor emasligini aytmaydi.

[Komponentlar](components.html) sahifasi endi Tez tibbiy yordam hamda Qabulga yozish va jadvalni boshqarish komponentlarini ularning texnik loyihalari asosida tavsiflaydi.

### Versiya 0.13.0

#### Qo'shildi

[Composition hujjat turlari](CodeSystem-composition-type-cs.html): 399-son buyruqning 112-shakli - foliy kislotasi, 25-OH D vitamini va B12 vitaminiga laboratoriya tahlili uchun `emdoc-0010-0471` kodi qo'shildi.

[Dori shakllari](CodeSystem-medication-doseform-cs.html): DMED elektron retsepti va Farmatsevtika qo'mitasi dori vositalari reyestrining kodi bo'lmagan dori shakllari uchun to'qqizta kod o'zbek, rus va ingliz tilidagi nomlari bilan qo'shildi, masalan `CTP101` kataplazma, `KIT101` to'plam va `TEA101` dorivor o'simliklar yig'masi.

[Encounter admit source](ValueSet-encounter-admit-source-vs.html), [Encounter sababi qo'llanilishi](ValueSet-encounter-reason-use-vs.html) va [Encounter discharge disposition](ValueSet-encounter-discharge-disposition-vs.html) ga tez tibbiy yordam chaqiruvi kodlari qo'shildi: 18 ta chaqiruv joyi, 27 ta mahalliy va 33 ta SNOMED CT chaqiruv sababi hamda `emer200` - bemor kasalxonaga yotqizishni rad etdi. [Encounter turi](ValueSet-encounter-type-vs.html) ga tez tibbiy yordamning beshta murojaat turi va SNOMED CT `715537001` - tez yordam mashinasida tashish qo'shildi, ular [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) ning `type` elementida qabul qilinadi. Barcha kodlarning o'zbekcha va ruscha nomlari bor.

Endi har bir profil sahifasida kirish qismi va Tez boshlash bo'limi bor. Yangilari [UZ Core BiologicallyDerivedProduct](StructureDefinition-uz-core-biologically-derived-product.html), [UZ Core Claim](StructureDefinition-uz-core-claim.html), [UZ Core ClaimResponse](StructureDefinition-uz-core-claim-response.html), [UZ Core Composition](StructureDefinition-uz-core-composition.html), [UZ Core DiagnosticReport](StructureDefinition-uz-core-diagnostic-report.html), [UZ Core Group](StructureDefinition-uz-core-group.html), [UZ Core InventoryItem](StructureDefinition-uz-core-inventoryitem.html), [UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html), [UZ Core MedicationDispense](StructureDefinition-uz-core-medication-dispense.html), [UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html), [UZ Core Task Referral Approval](StructureDefinition-uz-core-referral-approval-task.html), [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html), [UZ Core SupplyRequest](StructureDefinition-uz-core-supply-request.html) va [UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html) uchun qo'shildi.

[Fizioterapiya muolajalari kodlari](CodeSystem-physiotherapy-procedure-cs.html) 73 ta muolajani o'z ichiga oladi, ular [fizioterapiya muolajalari xaritasida](ConceptMap-physiotherapy-procedure-to-snomed.html) SNOMED CT ga moslashtirilgan. [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) ularning 23 tasini SNOMED CT kodi bilan, qolgan 50 tasini mahalliy kod bilan buyuradi, bu 50 tasini [muolaja kodlari](ValueSet-procedure-code-vs.html) ham o'z ichiga oladi. ServiceRequest shuningdek [yuborish yo'li](ValueSet-route-code-vs.html) uchun Must Support `orderDetail` va [UZ Core Location](StructureDefinition-uz-core-location.html) yoki [joy turi](ValueSet-service-request-location-vs.html), masalan bemorning yashash joyi, uchun `location` elementlarini qo'shadi, buni [dori elektroforezi buyurtmasi](ServiceRequest-example-electrophoresis-request.html) ko'rsatadi.

[MedicationRequest holati sabablari](ValueSet-medicationrequest-status-reason-vs.html) ga DMED elektron retseptini bekor qilish uchun SNOMED CT `438833006` (dori vositasini qo'llash qarshi ko'rsatilgan) kodi o'zbek va rus tilidagi nomlari bilan qo'shildi.

[O'lchov birliklari kodlari](CodeSystem-unit-of-measurement-cs.html): Farmatsevtika qo'mitasi dori vositalari reyestrining to'qqizta birligi qo'shildi, ular [o'lchov birliklari xaritasida](ConceptMap-unit-of-measurement-cm.html) UCUM bilan bog'langan.

[O'zbekiston tibbiy xizmatlar milliy klassifikatori (TXMK)](CodeSystem-txmk-cs.html) 29 ta guruhdagi 10 699 ta tibbiy xizmatni o'zbek, rus va ingliz tillaridagi nomlari bilan, [xizmat kategoriyalari](ValueSet-txmk-service-categories-vs.html), [xizmat nomlari](ValueSet-txmk-service-names-vs.html) va [nurli diagnostika xizmatlari](ValueSet-txmk-radiology-vs.html) qiymatlar to'plamlari bilan birga o'z ichiga oladi. Muolaja, ActivityDefinition va ServiceRequest kodlari endi nurli diagnostika xizmatlarini ham o'z ichiga oladi, masalan [bosh miya KT buyurtmasi](ServiceRequest-example-servicerequest-txmk-brain-ct.html).

[Qidiruv](search.html) sahifa sarlavhasidan ochiladi va resurslarni sarlavhasi, nomi, URL yoki tavsifi, shuningdek kodlar, atamalar va moslashtirishlar bo'yicha ingliz, rus va o'zbek tillarida topadi, natijalarni resurs turi bo'yicha filtrlash mumkin.

[Qon mahsuloti turlari](ValueSet-blood-product-type-snomed-vs.html) ga SNOMED CT `789265003` (faqat inson albuminidan iborat mahsulot) kodi o'zbek va rus tilidagi nomlari bilan [supplement](CodeSystem-blood-product-type-snomed-cs.html) da qo'shildi.

[UZ Core BiologicallyDerivedProductDispense](StructureDefinition-uz-core-biologicallyderivedproductdispense.html) biologik mahsulotni bemorning klinik jamoasiga berishni qayd etadi: [berish raqami](NamingSystem-uzb-bdp-dispense-number.html), buyurtma, retsipiyent, mahsulot, ijrochilar va topshirish vaqti. Uning HL7 holat, moslik holati, kelib chiqish munosabati va ijrochi funksiyasi kodlarining o'zbekcha va ruscha tarjimalari bor, minimal, berish va qaytarish namunalari uni ko'rsatadi.

[UZ Core CarePlan](StructureDefinition-uz-core-careplan.html) - bemorga ma'lum davr uchun yordam rejasi, masalan hamshiraning patronaj tashriflari, davolash kursi yoki mehnatga layoqatsizlik varaqasi holati. Reja rejalashtirilgan tadbirlar uchun so'rovlarni birlashtiradi va bajarilganlarini qayd etuvchi hodisalarni bog'laydi, buni [yangi tug'ilgan chaqaloq patronaji rejasi](CarePlan-example-newborn-patronage-careplan.html) va [davolovchi massaj kursi](CarePlan-example-massage-careplan.html) namunalari ko'rsatadi.

[UZ Core ChargeItem](StructureDefinition-uz-core-chargeitem.html) haq olinadigan xizmat, mahsulot yoki dorini miqdori va narxi bilan qayd etadi va uni taqdim etgan hodisa bilan bog'laydi, masalan [MedicationDispense](StructureDefinition-uz-core-medication-dispense.html), muolaja yoki laboratoriya tahlili. U yangi [ChargeItem identifikatori](NamingSystem-uzb-charge-item-identifier.html) bilan aniqlanadi, holati va kodining o'zbekcha va ruscha tarjimalari bor.

[UZ Core Device](StructureDefinition-uz-core-device.html) jismoniy tibbiy buyumni, masalan kompyuter tomografi yoki bachadon ichi spiralini tavsiflaydi: SNOMED CT bo'yicha turi, toifasi, ishlab chiqaruvchisi, modeli, seriya va partiya raqamlari, holati hamda u tegishli bo'lgan tashkilot va joy. HL7 buyum kodlari va SNOMED CT kontratseptiv buyum turlarining o'zbekcha va ruscha tarjimalari bor.

[UZ Core DeviceRequest](StructureDefinition-uz-core-devicerequest.html) bemorga buyum buyuradi: [UZ Core Device](StructureDefinition-uz-core-device.html) ga havola yoki turi bo'yicha, miqdori, o'lchami kabi xususiyatlari, buyurtmachi, ijrochi, vaqti va sababi bilan, masalan [mis BIV buyurtmasi](DeviceRequest-example-devicerequest-iud.html) va [nogironlik aravachasi buyurtmasi](DeviceRequest-example-devicerequest-wheelchair.html). CarePlan faoliyatlari unga havola qilishi mumkin.

[UZ Core DeviceUsage](StructureDefinition-uz-core-deviceusage.html) bemor buyumdan, masalan nogironlik aravachasi yoki implantatsiya qilingan portdan foydalanayotgani, foydalangani yoki foydalanishini qayd etadi. Buyum SNOMED CT konsepti yoki [UZ Core Device](StructureDefinition-uz-core-device.html) ga havola sifatida ko'rsatiladi, kim xabar bergani, qachon, foydalanish sharoiti, qanchalik muntazam ishlatilishi va nima uchun ekani bilan.

[UZ Core Flag](StructureDefinition-uz-core-flag.html) bemor haqidagi ogohlantirishni qayd etadi, birinchi navbatda qon donorligiga ruxsat va donorlikdan vaqtincha yoki doimiy tibbiy chetlatish uchun, mahalliy kod tizimida kodlanadi: vaqtincha chetlatish `period.end` da tugaydi, doimiysida u yo'q. Yangi [Flag code](SearchParameter-uz-core-flag-code.html) qidiruv parametri bemorning amaldagi chetlatishlarini topadi.

[UZ Core InventoryReport](StructureDefinition-uz-core-inventoryreport.html) saqlash joyidagi zaxiralarni sanash natijasini uzatadi: sanash turi, har bir pozitsiyaning miqdori va o'lchov birligi, zaxira kirim yoki chiqim qilingani va sababi. Ular yangi [Inventarizatsiya operatsiyasi turi](CodeSystem-inventory-operation-type-cs.html) va [Inventarizatsiya operatsiyasi sababi](CodeSystem-inventory-operation-reason-cs.html) bilan kodlanadi, masalan rejali sanash yoki ko'chirish.

[UZ Core MedicationKnowledge](StructureDefinition-uz-core-medicationknowledge.html) [UZ Core Medication](StructureDefinition-uz-core-medication.html) ning tasdiqlangan narxlarini saqlaydi - cheklangan narx, ulgurji, chakana va [Davlat tibbiy sug'urta jamg'armasi (DTSJ)](https://ig.shif.uz/build/core/uz/index.html) narxi, har biri o'z davri bilan, turi yangi [MedicationKnowledge narx turlari](CodeSystem-medicationknowledge-cost-type-cs.html) kod tizimidan olinadi. [Associated medication](SearchParameter-uz-core-medicationknowledge-associated-medication.html) qidiruv parametri Medication narxlarini, shuningdek ro'yxatdan o'tish raqami yoki GTIN bo'yicha topadi.

[UZ Core SupplyDelivery](StructureDefinition-uz-core-supply-delivery.html) buyumlar jo'natilgan joyni, masalan jo'natuvchi omborni, yangi [Deliver from](StructureDefinition-supplydelivery-deliver-from.html) kengaytmasida qayd etadi, buni [omborlar o'rtasidagi ko'chirish misoli](SupplyDelivery-example-warehouse-transfer-supply-delivery.html) ko'rsatadi. Profil sahifasida kirish qismi va Tez boshlash bo'limi bor.

[UZ Core SupplyRequest](StructureDefinition-uz-core-supply-request.html) ga HL7 Orders and Observations inkubatoridan oldindan qo'llangan [guruh identifikatori](StructureDefinition-supplyrequest-group-identifier.html) kengaytmasi qo'shildi, yetkazib beruvchi birga yuborilgan so'rovlarni bitta buyurtma sifatida ko'rib chiqishi uchun. [Guruh identifikatori qidiruv parametri](SearchParameter-uz-core-supplyrequest-group-identifier.html) guruhdagi barcha so'rovlarni topadi.

#### O'zgartirildi

[Allergen kodlari](ValueSet-allergen-codes-vs.html) endi [dorilarning XPN nomlarini](CodeSystem-inn-medication-name-cs.html) ham o'z ichiga oladi, shuning uchun dori allergiyasini ta'sir qiluvchi modda bo'yicha ko'rsatish mumkin, [analgetikka allergiya namunasi](AllergyIntolerance-example-analgesic-allergy.html) endi paratsetamol uchun shunday qiladi.

[Allergen moddalar kod tizimi](CodeSystem-allergy-reaction-substance-cs.html) har bir komponent allergenni `parent` orqali o'z yaxlit ekstraktiga bog'laydi, shuning uchun is-a filtrlari komponentlarni ularning ekstrakti ostida topadi.

[FHIR turlari supplementi](CodeSystem-fhir-types-cs.html) endi har bir resurs turiga tarjima qilingan ta'rif o'rniga o'zbekcha va ruscha nom beradi, masalan `Patient` uchun "Bemor" va "Пациент", ular `preferredForLanguage` bilan belgilangan.

Har bir tildagi resursning JSON nusxasi endi boshqa tillarni paketdagidek `translation` kengaytmalarida saqlaydi; avval ular olib tashlangan edi.

ICCC-3 va WHO ICHI kodlari uzatilganda kod tizimi versiyasini ko'rsatish talab qilinadi, chunki ularning tasnif iyerarxiyalari versiyaga bog'liq.

IG Publisher 3.0.1 tekshiruvlari aniqlagan ConceptMap tuzatishlari: [DMED lavozimlari xaritasida](ConceptMap-dmed-position-to-dhp-position-cm.html) 24 ta lavozim, jumladan shifokor kodlaridagi ikkita hamshira lavozimi ko'chirildi. [Laboratoriya kodlari xaritasi](ConceptMap-lab-pan-codes-to-loinc.html) siydik mikroskopiyasi, trombokrit, zaxm va spermatozoidlar kodlarini tuzatadi, qo'lda sanaladigan leykotsitar formula, ECHT va Ureaplasma IgG esa endi ekvivalent emas. [Allergen moddalar xaritasi](ConceptMap-substance-to-snomed.html) funduk va gretsiya yong'og'i komponentlarini oziq-ovqatning o'ziga moslashtiradi va ari kodlarini tuzatadi.

Kod tizimlari va qiymatlar to'plamlarining sarlavhalari va tavsiflari endi [modellashtirish qo'llanmasidagi](https://github.com/uzinfocom-org/digital-health-ig/blob/main/modelling-guidelines.md) nomlash shabloniga mos keladi: supplement `[Concept] translations`, qiymatlar to'plami esa `[Concept]` deb nomlanadi. Kanonik URL, identifikatorlar va kodlar o'zgarmadi.

[Laboratoriya usullari xaritasi](ConceptMap-lab-methods-to-loinc.html) mass-spektrometriyani LOINC qismi o'rniga SNOMED CT `1306402001` bilan moslaydi va qo'shni qator kodiga ishora qilgan sekvensiyalash va tezkor immunoanaliz qatorlarini tuzatadi.

[MedicationRequest holatlari tarjimalari](CodeSystem-medicationrequest-status-cs.html) endi `ended` ni ruschada «Окончено» deb ataydi, avvalgi «Завершено» `completed` bilan bir xil edi.

Namunalar endi HL7 kodlarining display qiymatini HL7 display qiymatidan farq qilgan yoki o'zbek yoki rus tilida yozilgan joylarda belgilamaydi, masalan Organization identifikator turi va Patient oilaviy holati. [Tibbiy karta raqami](NamingSystem-patient-id-uzb-health-card.html) va [pensiya raqami](NamingSystem-patient-id-uzb-pension-number.html) nomlash tizimlari endi HL7 display qiymatlaridan foydalanadi.

[O'lchov birliklari kodlari](CodeSystem-unit-of-measurement-cs.html) `360` ni LE (lipazemik birlik) deb qayta nomlaydi, `570` nomini dozaga millilitr deb tuzatadi va 11 ta aniq birlikni `parent` orqali umumiy birligiga bog'laydi.

[O'lchov birliklari xaritasi](ConceptMap-unit-of-measurement-cm.html) UCUM kodi bo'lmagan 30 ta birlik uchun UCUM kodlarini qo'shadi, masalan `[iU]`, `mg/{dose}` va `[CFU]`, `270` ni `[arb'U]/mL` o'rniga `U/mL` bilan bog'laydi va `275` ni `[CCID_50]` dan kengroq qiladi.

Patient, Practitioner va RelatedPerson namunalari hamda [identifikator tizimlari](identifiers.html) sahifasi endi haqiqiy shaxsga tegishli bo'la olmaydigan o'ylab topilgan JShShIR lardan, mutaxassis sertifikati namunalari esa o'ylab topilgan raqam va sanalardan foydalanadi.

[Procedure namunasi](Procedure-example-procedure.html) endi boshqa bemorning tashrifi va holati o'rniga xuddi shu bemorning [ambulator fizioterapiya tashrifi](Encounter-example-physiotherapy-encounter.html) va [o'ng oyoq panjasidagi og'riq](Condition-example-foot-pain.html) holatiga havola qiladi.

[Resurslar qanday bog'langan](workflows.html#resurslar-qanday-boglangan) endi CarePlan, Flag va AllergyIntolerance ni ham qamrab oladi, `encounter` ni ixtiyoriy deb ko'rsatadi va hujjat Bundle ini Provenance imzolashini aytadi.

[UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html) TXMK xizmat kategoriyasi va xizmati uchun Must Support bo'laklarini oldi. Avval faqat onkologiyaga oid bo'lgan [xizmat kategoriyalari](ValueSet-service-categories-vs.html) endi laboratoriya kategoriyalarini ham o'z ichiga oladi.

[UZ Core Medication](StructureDefinition-uz-core-medication.html) endi `identifier` ni talab qilmaydi: unda tizim va qiymatli identifikator yoki kod bo'lishi kerak (`uzcore-med-1`), shuning uchun XPN bo'yicha tayinlangan dorini faqat XPN yoki ATC kodi bilan yuborish mumkin, masalan [XPN dori namunasi](Medication-example-inn-medication.html).

[UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) endi `statusReason` ni required o'rniga extensible bog'laydi.

[UZ Core Organization](StructureDefinition-uz-core-organization.html) va [UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) endi identifikator turining display qiymatini qat'iy belgilamaydi, u HL7 ga mos kelmasdi va profilga mos har bir namunada terminologiya ogohlantirishini keltirib chiqarardi: bo'laklar faqat tizim va `XX` yoki `HC` kodini belgilaydi.

[UZ Core Patient](StructureDefinition-uz-core-patient.html) endi bir nechta tug'ilganlik haqidagi guvohnomani qabul qiladi va uning `use` qiymatini qat'iy belgilamaydi, shuning uchun almashtirilgan guvohnomani `use = old` bilan amaldagisi (`use = official`) yonida yuborish mumkin.

[UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) endi `qualification.code.text` dagi mutaxassis sertifikati matnining tarjimalariga ruxsat beradi.

[UZ Core Procedure](StructureDefinition-uz-core-procedure.html) `complication` ni Must Support qiladi va `code` SNOMED CT `25179006` (butun qon olish) bo'lganda [qon donorligi asoratlari kodlarini](ValueSet-procedure-complication-vs.html), masalan hushdan ketishni, tavsiya qiladi, buni [qon donorligi namunasi](Procedure-example-blood-donation-procedure.html) ko'rsatadi. `code` SNOMED CT `116859006` (qon mahsulotini quyish) bo'lganda esa [qon quyish asoratlari kodlarini](ValueSet-blood-transfusion-complication-vs.html), masalan febril yoki gemolitik reaksiyani, tavsiya qiladi.

UZ Core profillaridagi havolalar endi UZ Core profillariga yo'naltirilgan: barcha Device havolalari [UZ Core Device](StructureDefinition-uz-core-device.html) ga, Observation, Immunization va Procedure dagi `basedOn` [UZ Core CarePlan](StructureDefinition-uz-core-careplan.html) ga, `Procedure.complication` esa [UZ Core Condition](StructureDefinition-uz-core-condition.html) ga.

[Zaxira holati](CodeSystem-inventoryitem-inventory-status-cs.html) endi `in-fractionation` ni ruschada «В фракционировании» o'rniga «На фракционировании» deb ataydi.

#### Buzuvchi o'zgarishlar

So'rov resurs turlari va ishtirokchi resurs turi supplementlari, `https://terminology.dhp.uz/fhir/core/CodeSystem/request-resource-types-cs` va `https://terminology.dhp.uz/fhir/core/CodeSystem/participant-resource-type-cs`, olib tashlandi: ular [FHIR turlari supplementi](CodeSystem-fhir-types-cs.html) ni takrorlardi, endi [So'rov resurs turlari](ValueSet-request-resource-types-vs.html) va [Resurs turlari](ValueSet-resource-type-vs.html) undan foydalanadi. Ularning o'rniga `https://terminology.dhp.uz/fhir/core/CodeSystem/fhir-types-cs` ni yuklang.

[UZ Core Medication](StructureDefinition-uz-core-medication.html) ning `uzpharmBoxGroupID` identifikator bo'lagi endi qadoq darajasidagi kuzatuv identifikatorini emas, ro'yxatdan o'tgan mahsulotning Farmatsevtika qo'mitasi reyestri identifikatorini saqlaydi. U yerga qadoq identifikatorlarini yozgan yuboruvchilar buni to'xtatishi kerak.

### Versiya 0.12.0

#### Qo'shildi

Bemorga dori kiritilishi, masalan, bo'limda berilgan doza uchun [UZ Core MedicationAdministration](StructureDefinition-uz-core-medicationadministration.html) qo'shildi. U bajarilayotgan MedicationRequest ga havola qiladi va dozani kim va qanday kiritganini qayd etadi. Moliyalashtirish manbai kengaytmasi dori tender, gumanitar yordam yoki boshqa milliy manba hisobidan sotib olinganini ko'rsatadi; u bemorning qamroviga mos kelmasligi mumkin.

Qon komponenti, dori yoki tibbiy buyum kabi narsalar zaxirasi uchun [UZ Core InventoryItem](StructureDefinition-uz-core-inventoryitem.html) qo'shildi. Har bir pozitsiya karantin, tekshiruvlarni kutish yoki mavjud kabi milliy zaxira holatini tashiydi va saqlanayotgan mahsulotga havola qiladi, har bir jismoniy birlikning seriya raqami, yaroqlilik muddati va saqlash joyi bilan.

Nursing maqsadlari uchun [aholini ro'yxatga olish va dorilarni uyga yetkazib berish](CodeSystem-nursing-visit-purpose-cs.html) milliy kodlari qo'shildi.

Nursing yo'llanmalari SNOMED CT `439708006` Home visit toifasi bilan belgilanadi, [ServiceRequest xizmatlari to'plami](ValueSet-service-request-code-vs.html) esa 3, 15 va 30-kunlardagi yangi tug'ilgan chaqaloq patronaji uchun `440068009` va 3 oydan 60 oygacha bo'lgan bolalarning profilaktik tashriflari uchun `410620009` ni o'z ichiga oladi. Uy tashrifi Encounter i `Encounter.class` = `HH` bilan `mserv-0001-00009` «Patronaj» tashrif turidan foydalanadi.

[Patient/$attach](OperationDefinition-patient-attach.html) bitta chaqiruvda bemorni poliklinikaga, oilaviy shifokorga yoki ikkalasiga biriktiradi va ularni asosiy ma'lumotlar reyestri bo'yicha tekshiradi. Tur darajasida u bemorni JShShIR bo'yicha topadi yoki yaratadi, shuning uchun `$populate` + `$attach` juftligini almashtiradi.

[Patient/$relate](OperationDefinition-patient-relate.html) Adliya vazirligining bolalar reyestri bo'yicha tasdiqlangan ota-ona va bola munosabatini qayd etadi. U bolani JShShIR bo'yicha topadi yoki yaratadi va ota-ona uchun RelatedPerson yaratadi.

[Patient/$detach](OperationDefinition-patient-detach.html) `$attach` ning teskarisi: bitta chaqiruvda poliklinika va oilaviy shifokorga biriktirishni hamda biriktirish sanasini olib tashlaydi, `reason` majburiy.

[UZ Core Medication](StructureDefinition-uz-core-medication.html) boshqa profillardagi kabi kirish qismi va Quick Start ga ega bo'ldi. U yangi dorini ro'yxatdan o'tkazishdan oldin mavjudini reyestr identifikatori yoki XPN yoki ATC kodi bo'yicha qanday topishni ko'rsatadi.

#### O'zgartirildi

[UZ Core AllergyIntolerance](StructureDefinition-uz-core-allergy-intolerance.html) `reaction` standart `openEHR-administration` kengaytmasi orqali reaksiyaga sabab bo'lgan MedicationAdministration ga havola qilishi mumkin. Analgetikka allergiya misoli teri toshmasini paratsetamol dozasi bilan bog'laydi.

[ServiceRequest toifalari](ValueSet-service-request-categories-vs.html) da SNOMED CT `20135006` endi "Screening and home visits" o'rniga rasmiy "Screening procedure" nomiga ega, o'zbekcha va ruscha tarjimalari esa patronajni eslatmaydi: uyga tashriflar uchun alohida `439708006` "Home visit" toifasi bor.

[UZ Core Patient](StructureDefinition-uz-core-patient.html) va [UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) `name.text`, `family`, `given` va `suffix` elementlarida `translation` kengaytmasini e'lon qiladi: ism o'zbek tilida yoziladi, uning ruscha va qoraqalpoqcha shakllari esa ikkinchi ism sifatida emas, o'sha `HumanName` ichida uzatiladi. [Nodira](Patient-example-nodira.html) va [practitioner](Practitioner-example-practitioner.html) misollarida ruscha shakllar bor, ikkala profil sahifasi ham bu usulni tavsiflaydi.

[Harakat kodlari to'ldiruvchisi](CodeSystem-action-code-cs.html) [hududiy skrining PlanDefinition misolida](PlanDefinition-example-uz-core-regional-screening-plan-definition.html) ishlatiladigan `order-service` uchun o'zbekcha va ruscha nomlarni beradi.

#### Buzuvchi o'zgarishlar

[Mutaxassis sertifikati](NamingSystem-uzb-specialist-certificate.html) identifikator tizimi hujjatlar nomlar fazosidan tibbiyot xodimlari nomlar fazosiga ko'chirildi, chunki sertifikat hujjatni emas, balki mutaxassisning malakasini identifikatsiya qiladi: `https://dhp.uz/fhir/core/sid/doc/uz/specialist-certificate` o'rniga endi `https://dhp.uz/fhir/core/sid/pro/uz/specialist-certificate`. `Practitioner.qualification.identifier` yuboruvchilar yangi tizimga o'tadi; qiymat formati (seriya va raqam ajratuvchisiz, masalan `CA123456`) o'zgarmaydi.

### Versiya 0.11.1

#### Qo'shildi

[Skrining va patronaj dasturlari turlari](ValueSet-screening-program-type-vs.html) skrining dasturi identifikatorining qiymatlarini sanab o'tadi: sakkizta SNOMED CT skrining tushunchasi va milliy [skrining va patronaj kodlari](CodeSystem-screening-code-cs.html). Unga 0.11.0 da olib tashlangan `mserv-0007-00007` va `mserv-0007-00009` DMED ko'krak bezi va bachadon bo'yni saratoni skrining dasturlari sifatida qaytarildi, shunda ular HPV tizimining `268547008` va `171149006` skrining dasturlaridan ajralib turadi. Skrining xizmatining o'zi avvalgidek SNOMED CT da kodlanadi.

[Tashxis turlari](CodeSystem-diagnosis-type-cs.html) `gencl-0001-00013` "Qo'shma kasallik tashxisi" kodi bilan to'ldirildi (o'zbek va rus tilidagi nomlari bilan), shunda skrining tizimlari o'z shakllaridagi barcha tashxis turlarini yubora oladi.

[Tana sohalari qo'shimchasi](CodeSystem-body-site-cs.html) 4 ta o'rniga 1001 ta SNOMED CT tana tuzilmasiga o'zbekcha va ruscha nomlar beradi, yangi [laboratoriya usullari qo'shimchasi](CodeSystem-lab-methods-sct-cs.html) esa 1865 ta SNOMED CT usuliga.

#### O'zgartirildi

Takrorlanuvchi kodlangan elementlardagi qiymatlar to'plamlari endi butun elementga emas, ochiq slays orqali qo'llaniladi, shuning uchun milliy kodlar yonida boshqa tizimlardagi kodlarni ham ko'rsatish mumkin; elementning o'zi milliy to'plamni afzal (preferred) bog'lanish sifatida saqlab qoladi. Bu AllergyIntolerance `reaction.manifestation`; AuditEvent `agent.role`, `agent.authorization` va `entity.securityLabel`; Composition `category`; Consent `regulatoryBasis` va `provision.action`; DiagnosticReport `category`; Encounter `class`; EpisodeOfCare `reason.value` va `diagnosis.condition`; Immunization `protocolApplied.targetDisease`; ImmunizationRecommendation `recommendation.vaccineCode`; Observation `category`; ObservationDefinition `permittedUnit`; Procedure `bodySite`; RelatedPerson `relationship`; hamda ServiceRequest `reason` ga tegishli. [UZ Core Observation](StructureDefinition-uz-core-observation.html) da `interpretation` asosiy FHIR dagi kabi required o'rniga extensible bog'langan. Mavjud resurslar yaroqliligicha qoladi.

O'zi almashtiradigan asosiy FHIR to'plamining faqat bir qismini saqlagan to'rtta qiymatlar to'plami endi uni to'liq o'z ichiga oladi. [Tashrif holati](ValueSet-encounter-status-vs.html) `on-hold`, `discharged` va `discontinued` ni qo'shadi; ActivityDefinition `kind` da ishlatiladigan [so'rov resurslari turlari](ValueSet-request-resource-types-vs.html) faqat ImmunizationRecommendation va MedicationRequest o'rniga barcha 17 ta so'rov resursi turini sanab o'tadi; [rozilikdagi foydalanish maqsadlari](ValueSet-consent-purpose-of-use-vs.html) faqat `RECORDMGT` o'rniga barcha foydalanish maqsadlarini o'z ichiga oladi, Consent `provision.purpose` esa unga asosiy FHIR dagi kabi required o'rniga extensible bog'langan; [holat ishtirokchilari rollari](ValueSet-condition-participation-role-vs.html) esa `transmitter` ni qo'shadi. Yangi tashrif holatlari va resurs turlari o'zbekcha va ruscha nomlarga ega.

[UZ Core Observation](StructureDefinition-uz-core-observation.html) da `bodySite` asosiy FHIR tana sohalari to'plami o'rniga uni o'z ichiga olgan [tana sohalari](ValueSet-body-site-vs.html), ya'ni barcha SNOMED CT tana tuzilmalari bilan bog'langan. `method` ga bog'langan [laboratoriya usullari](ValueSet-lab-method-vs.html) milliy kodlarga asosiy FHIR kuzatuv usullaridagi SNOMED CT texnikalari, harakatlari va baholash protseduralarini qo'shadi. Mavjud resurslar yaroqliligicha qoladi.

#### Hujjatlashtirish

[UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html) skriningga taklif shablonini tavsiflaydi: `kind` - `ServiceRequest`, `intent` - `plan`, `profile` esa UZ Core ServiceRequest ni ko'rsatadi. Skrining misollari va ilovalar uchun shartnoma integratsiyalar qo'llanmasida.

### Versiya 0.11.0

#### Qo'shildi

[Qon resurslarini boshqarish](components.html#blood-management) komponentida qon birligi yoki qon komponenti uchun [UZ Core BiologicallyDerivedProduct](StructureDefinition-uz-core-biologically-derived-product.html) qo'shildi. Birlik qon xizmati bergan [birlik raqamini](NamingSystem-uzb-blood-unit-number.html), `biologicalSourceEvent` da esa u olingan [donatsiya raqamini](NamingSystem-uzb-blood-donation-number.html) tashiydi; shu donatsiyadan qayta ishlab olingan har bir komponent bu raqamni saqlab qoladi. Qayta ishlangan yoki birlashtirilgan komponent `parent` da manba birliklariga havola qiladi, `property` bo'laklari esa ABO qon guruhi, RhD rezus turi, hajm va gematokritni qayd etadi. U bilan birga [qon mahsuloti turi](ValueSet-blood-product-type-snomed-vs.html), [qon guruhi](ValueSet-blood-group-vs.html) va [RhD turi](ValueSet-blood-rh-vs.html) uchun SNOMED CT to'plamlari hamda [mahsulot toifasi](ValueSet-product-category-vs.html) va [mahsulot holati](ValueSet-product-status-vs.html) to'plamlari qo'shildi, barchasi o'zbekcha va ruscha nomlar bilan.

Ta'minot so'rovi, masalan, kasalxonaning qon xizmatidan qon komponentlarini so'rashi uchun [UZ Core SupplyRequest](StructureDefinition-uz-core-supply-request.html) qo'shildi. U kasalxonaning [so'rov raqami](NamingSystem-uzb-supply-request-number.html) va [ta'minot shartnomasi raqami](NamingSystem-uzb-supply-contract-number.html)ni identifikator sifatida, `category` da esa milliy [so'rov turi](ValueSet-request-type-vs.html)ni tashiydi: zaxira, shaxsiy (bemor uchun) yoki muassasalar o'rtasida. `item` qon mahsuloti turlariga (extensible) bog'langan, `parameter` bo'laklari komponentlar mos kelishi kerak bo'lgan qon guruhi va RhD turini uzatadi, `deliverFor` esa shaxsiy so'rov mo'ljallangan bemorni ko'rsatadi. [Holat](ValueSet-supply-request-status-vs.html) to'plami o'zbekcha va ruscha nomlarga ega.

SupplyRequest bo'yicha yetkazib berish, masalan, qon xizmatining kasalxonaga qon komponentini berishi uchun [UZ Core SupplyDelivery](StructureDefinition-uz-core-supply-delivery.html) qo'shildi. U yetkazib beruvchining [yetkazib berish raqami](NamingSystem-uzb-supply-delivery-number.html)ni, yetkazib beruvchi, qabul qiluvchi va manzilni hamda yetkazilgan narsani qayd etadi, u UZ Core BiologicallyDerivedProduct ga havola qilishi mumkin. [Holat](ValueSet-supply-delivery-status-vs.html) va [tur](ValueSet-supply-delivery-type-vs.html) to'plamlari o'zbekcha va ruscha nomlarga ega.

[Skrining va patronaj uchun SNOMED CT to'ldiruvchisi](CodeSystem-screening-sct-cs.html) endi skrining va patronaj xizmatlarini [ServiceRequest muolajalari va tekshiruvlari](ValueSet-service-request-code-vs.html) to'plamida kodlaydigan 15 ta SNOMED CT konseptiga o'zbekcha va ruscha nomlar beradi; to'plam ularni nomma-nom sanab o'tadi.

[ServiceRequest toifalari](ValueSet-service-request-categories-vs.html) SNOMED CT `310422005` "Prevention/screening invitation" kodini o'z ichiga oladi, uning o'zbekcha va ruscha nomlari [toifalar to'ldiruvchisida](CodeSystem-sr-sct-category-cs.html). Skrining dasturining taklifnomasi yoki rejali ServiceRequest resursi uni `category` da olib yuradi, shuning uchun `code` da alohida taklifnoma kodi kerak emas.

#### O'zgartirildi

[UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) profilida `supportingInfo` faqat boshqa ServiceRequest emas, balki istalgan resursga havola qila oladi. `category` endi bo'laklarga ajratilgan: ko'pi bilan bitta kategoriya [ServiceRequestCategoriesVS](ValueSet-service-request-categories-vs.html) to'plamidan majburiy (required) bog'lanish bilan olinadi, uning yonida esa istalgan kod tizimidagi boshqa kategoriyalar ko'rsatilishi mumkin.

[UZ Core Observation](StructureDefinition-uz-core-observation.html) endi bir nechta `basedOn` qiymatiga ruxsat beradi (0..1 o'rniga 0..*): kuzatuv o'zi bajaradigan buyurtmaga ham, shu buyurtma tegishli bo'lgan rejaga ham havola qila oladi. Masalan, skrining natijasi yo'llanmaga va skrining dasturining rejali ServiceRequest resursiga havola qiladi. Mavjud kuzatuvlar yaroqli bo'lib qoladi.

[UZ Core AdverseEvent](StructureDefinition-uz-core-adverse-event.html) dagi `suspectEntity.instance` endi istalgan BiologicallyDerivedProduct emas, balki [UZ Core BiologicallyDerivedProduct](StructureDefinition-uz-core-biologically-derived-product.html) ga havola qiladi.

#### Buzuvchi o'zgarishlar

20 ta [skrining va uyga tashrif kodlari](CodeSystem-screening-code-cs.html)dan 16 tasi SNOMED CT foydasiga olib tashlandi. [ServiceRequest muolajalari va tekshiruvlari](ValueSet-service-request-code-vs.html) to'plami bu SNOMED CT konseptlarini muolajalar filtri orqali avvaldan qabul qilar edi. To'rtta kod qoladi, chunki ular uchun mos SNOMED CT konsepti yo'q: `mserv-0007-00003` (serebrovaskulyar kasalliklar so'rovnomasi), `mserv-0007-00011` (emlashga chaqiruv), `mserv-0007-00012` (emlashdan keyingi patronaj) va `mserv-0007-00017` (reproduktiv yoshdagi ayollar patronaji). Olib tashlangan kodni yuboruvchilar uning SNOMED CT konseptiga o'tadi:

| Olib tashlangan kod | Xizmat | SNOMED CT |
|---|---|---|
| `mserv-0007-00001` | Yurak ishemik kasalligining testoldi ehtimolini baholash so'rovnomasi | `171223006` Ischemic heart disease screening |
| `mserv-0007-00002` | Fertillik bo'yicha so'rovnoma | `408961002` Fertility care assessment |
| `mserv-0007-00004` | Gelmintoz kasalliklari so'rovnomasi | `171147008` Screening for intestinal helminthiasis |
| `mserv-0007-00005` | Yurak-qon tomir kasalliklari xavfi so'rovnomasi | `300007000` Screening for cardiovascular system disease |
| `mserv-0007-00006` | Qandli diabet so'rovnomasi | `171183004` Diabetes mellitus screening |
| `mserv-0007-00007` | Ko'krak bezi saratoni so'rovnomasi | `268547008` Screening for malignant neoplasm of breast |
| `mserv-0007-00008` | Onkogematologik kasalliklar so'rovnomasi | `762445000` Screening for hematological disorder |
| `mserv-0007-00009` | Bachadon bo'yni saratoni skriningi | `171149006` Screening for malignant neoplasm of cervix |
| `mserv-0007-00010` | Surunkali kasalliklar | `170549007` Chronic disease monitoring |
| `mserv-0007-00013` | Uy sharoitidagi statsionar xizmat | `60689008` Home care of patient |
| `mserv-0007-00014` | Profilaktik tibbiy ko'rik | `103740001` Periodic physical examination |
| `mserv-0007-00015` | Homilador ayollar (12-31 hafta) | `424525001` Antenatal care |
| `mserv-0007-00016` | Tug'ruqdan keyingi patronaj (3-15-30 kun) | `133906008` Postpartum care |
| `mserv-0007-00018` | Bolalar (3-15-30 kun) | `408987002` Newborn care assessment |
| `mserv-0007-00019` | Bolalar (3-60 oy) | `409027005` Infant care assessment |
| `mserv-0007-00020` | Ko'krak bezi saratoni skriningi | `268547008` Screening for malignant neoplasm of breast |

Ko'krak bezi saratoni so'rovnomasi va skriningi kodlari ikkalasi ham `268547008` ga mos keladi. Eski nomlardagi hafta, kun va oy oraliqlari SNOMED CT konseptlariga kirmaydi.

#### Hujjatlashtirish

[Identifikatorlar](identifiers.html) sahifasiga mahsulot identifikatorlari, masalan, qon birliklari raqamlari uchun `prd` nom maydoni qo'shildi. U tashqi reestr o'z tizimini e'lon qilmagan raqamlar uchun ishlatiladi.

[FHIR asoslari](fhir-basics.html) sahifasi endi ilovalar faqat mahalliy kodlar bilan almashishi kerakligini aytmaydi. DHP mos keladigan joyda ICD-10, SNOMED CT yoki LOINC kabi xalqaro standart kodidan foydalanadi va mahalliy kodni faqat hech bir standart qamramaydigan tushuncha uchun belgilaydi; ConceptMap lar bu mahalliy kodlarni xalqaro terminologiyalarga moslashtiradi.

Yangi [Tarjimalar haqida ma'lumot](translationinfo.html) sahifasi rus va o'zbek versiyalari muharrirlar ko'rib chiqayotgan mashina tarjimalari ekanini, farq bo'lsa ingliz matni ustun turishini va tarjimadagi muammo haqida qanday xabar berishni tushuntiradi.

### Versiya 0.10.0

#### Qo'shildi

[ICHI](CodeSystem-who-ichi.html) to'liq qo'shildi - JSST ning Sog'liqni saqlash aralashuvlari xalqaro klassifikatsiyasi, 2026-09-17 jadvalidan 21 747 konsept - JSST ning o'z kanonik URI si `http://id.who.int/icd/release/11/ichi` ostida, [ICHI Codes](ValueSet-ichi-vs.html) ro'yxati bilan birga.

Bu konseptlarning 677 tasi `inactive` va `status` `retired` deb belgilangan. Bular DMED hanuz saqlab turgan, JSST esa olib tashlagan kodlar; DMED da allaqachon mavjud yozuvlar validatsiyadan o'tishi uchun qoldirilgan. `ichi-vs` ularni o'z ichiga olmaydi: yangi yozuvlar uchun ulardan foydalanmaslik kerak.

[UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) endi jadval qayerda amal qilishini ko'rsatadi: `jurisdiction` use context kesimi yangi [Uzbekistan Jurisdictions](ValueSet-jurisdiction-vs.html) ro'yxatiga required bog'langan. Milliy jadval `UZ` mamlakat kodi bilan bitta yozuv tashiydi, hududiy jadval esa har bir viloyat uchun bittadan yozuv tashiydi va viloyat kodlari `Address.state` dagi kodlar bilan bir xil, shuning uchun bemorning viloyatini unga tegishli jadvallar bilan solishtirish mumkin.

Sog'liqni saqlash vazirligining so'roviga ko'ra [immunizatsiya holati sabablari](ValueSet-immunization-status-reason-vs.html) ro'yxati 4 koddan 8 kodga o'sdi: `PHILISOP` (dunyoqarash sababli e'tiroz), `RELIG` (diniy e'tiqod sababli e'tiroz), `VACEFF` (vaksina samaradorligi shubhali) va `VACSAF` (vaksina xavfsizligidan xavotir) qo'shildi, shunda amalga oshmagan emlash sababini bemorning e'tirozidan aniqroq ko'rsatishi mumkin. Ularning o'zbek va rus designation lari [act reason supplement](CodeSystem-actreason-cs.html) ichida.

Kattalar uchun geriatriya uchun `organizational-specialization-cs#176.0`, "Vaqf" xayriya jamg'armasi uchun `coverage-type-cs#covtp-0001-00014`, poliklinikadan yo'llanma uchun `admit-source-local-cs#mserv-0006-00007` va gematologik kasalliklarga chalingan shaxslar uchun `benefits-cs#regis0004.00024` qo'shildi - oxirgisi Prezident farmoni UP-88 bo'yicha davlat hisobidan yuqori texnologiyali ixtisoslashtirilgan yordam olish huquqi - bular 066-shaklni jonli DMED tizimi bilan solishtirilganda topilgan bo'shliqlar. [Murojaat ustuvorligi](ValueSet-encounter-priority-vs.html) ro'yxati endi `UR` (shoshilinch) va `EL` (rejali) kodlarini ham, [Provenance Participation Role Type](ValueSet-provenance-participation-role-type-vs.html) ro'yxati esa `attester` kodini o'z ichiga oladi.

#### O'zgartirildi

[Muolaja kodlari](ValueSet-procedure-code-vs.html) endi SNOMED CT bilan bir qatorda ICHI ni ham o'z ichiga oladi, chunki DMED operatsiyani faqat ICHI da kodlaydi, shuning uchun `Procedure.code` protsedura hisobotga qanday kod bilan tushishini ham, uning klinik ma'nosini ham tashishi mumkin - protsedura qayd etilib, hisobotga ham kiritilganda ikkalasi bitta elementda ikki coding sifatida. Bog'lanish endi required emas, balki extensible, shunda qo'llanma `Procedure.code` ni JSST olib tashlagan kodlarni ham o'z ichiga olgan milliy to'plamgacha toraytira oladi.

ICHI ning kanonik URI si `beta` ni yo'qotadi: [ICHI NamingSystem](NamingSystem-who-ichi.html) `http://id.who.int/icd/release/11/beta/ichi` dan `http://id.who.int/icd/release/11/ichi` ga ko'chdi. NamingSystem `beta` li URI ni 0.9.0 va 0.9.2 da nashr etgan, shuning uchun ICHI tizimi URI sini o'sha yerdan olgan hamma narsa ko'chirilishi kerak.

0.9.0 dan beri nashr etilgan SNOMED CT dan ICHI ga namuna ConceptMap o'chirildi. JSST ICHI ni CC BY-ND 3.0 IGO litsenziyasi ostida taqdim etadi va ICHI ni boshqa terminologiya bilan solishtirish uchun JSST bilan alohida yozma kelishuv talab qiladi; u bo'lmaguncha qo'llanma bunday xaritani nashr eta olmaydi.

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html)dagi `target` endi `Bundle`ni ham qabul qiladi, chunki butun FHIR hujjatini imzolash (066-shakl qiladigan ishi kabi) uchun ilgari to'g'ri maqsad turi mavjud emas edi.

#### Hujjatlashtirish

[UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) sahifasida "Milliy yoki hududiy" bo'limi paydo bo'ldi: unda `jurisdiction` use context ning ikki shakli ko'rsatilgan.

[UZ Core Procedure](StructureDefinition-uz-core-procedure.html) sahifasi endi `code` qabul qiladigan ikki kod tizimini nomlaydi va protsedura qayd etilib, hisobotga ham kiritilganda SNOMED CT va ICHI ni ikki coding sifatida uzatishni aytadi.

### Versiya 0.9.2

#### O'zgartirildi

Paket endi nashr yig'ilishi sifatida yig'iladi. 0.2.0 dan beri uning `package.json` fayli `notForPublication` belgisi va `file://` URL manzilini o'z ichiga olardi, shuning uchun [packages2.fhir.org](https://packages2.fhir.org/packages/uz.dhp.core) 0.6.0 dan boshlab barcha versiyalarni rad etardi, UZ Core ga bog'liq qo'llanmalar esa uning artefaktlariga `file://` yo'llari orqali havola qilardi. Endi paket `https://dhp.uz/fhir/core` ni e'lon qiladi. Tarkib 0.9.1 ga nisbatan o'zgarmagan.

### Versiya 0.9.1

#### O'zgartirildi

[ICD-O-3.2](CodeSystem-icd-o-3.html) versiyasini `3.2` deb e'lon qilardi; endi u validatorlar kutadigan nashr identifikatori `3.2.0` ni e'lon qiladi. Versiyani qat'iy ko'rsatadigan kodlashlarni `http://terminology.hl7.org/CodeSystem/icd-o-3|3.2` dan `|3.2.0` ga o'tkazish kerak.

### Versiya 0.9.0

#### Qo'shildi

Bemorga dori vositalarini tayinlash uchun [UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) profili qo'shildi; u bemor nomidan dori vositasini olishga vakolatli qarindosh (RelatedPerson) yoki patronaj hamshirasini (PractitionerRole) ko'rsatuvchi [ishonchli shaxs kengaytmasi](StructureDefinition-trustee.html) ga ega. U bilan birga [holat](ValueSet-medicationrequest-status-vs.html), [holat sababi](ValueSet-medicationrequest-status-reason-vs.html), [niyat](ValueSet-medicationrequest-intent-vs.html) va [kategoriya](ValueSet-medicationrequest-admin-location-vs.html) terminologiyasi - kategoriyaga milliy [reimbursatsiya buyurtmasi](CodeSystem-medication-request-order-type-cs.html) kodi qo'shilgan - hamda qabul qilish tartibi uchun [hafta kunlari](ValueSet-days-of-week-vs.html), [hodisa vaqti](ValueSet-event-timing-vs.html) va [qabul qilish tartibi qisqartmalari](ValueSet-timing-abbreviation-vs.html) terminologiyasi qo'shildi; ularning barchasi o'zbekcha va ruscha belgilanishlarga ega.

[ICD-O-3.2](CodeSystem-icd-o-3.html) to'liq holda qo'shildi - o'zbekcha va ruscha belgilanishlar bilan 330 ta topografiya va 1143 ta morfologiya kodi - HL7 Terminology kanonik URL manzili `http://terminology.hl7.org/CodeSystem/icd-o-3` ostida, [topografiya](ValueSet-icd-o-3-topography-vs.html) va [morfologiya](ValueSet-icd-o-3-morphology-vs.html) qiymatlar to'plamlari bilan.

181 ta mahalliy birlik kodi va ularning o'zbekcha, ruscha va inglizcha nomlari bilan [o'lchov birliklari CodeSystem i](CodeSystem-unit-of-measurement-cs.html), uning [ValueSet i](ValueSet-unit-of-measurement-vs.html) va ulardan 65 tasini UCUM ga moslashtiruvchi [ConceptMap](ConceptMap-unit-of-measurement-cm.html) qo'shildi.

[UZ Core AuditEvent](StructureDefinition-uz-core-auditevent.html) dagi `entity.detail` endi Must Support hisoblanadi, `detail.type` esa autentifikatsiya, mijoz, qidiruv, resurs versiyalari va sinxronizatsiyani qamrab oluvchi 13 ta yangi [audit hodisasi tafsiloti turlari](ValueSet-audit-event-detail-type-vs.html) kodiga (example) bog'langan.

[Tashrif turlari CodeSystem](CodeSystem-encounter-type-cs.html) i 7 tadan 8 ta kodgacha o'sdi: skrining uchun tashrifni bildiruvchi `mserv-0001-00008` qo'shildi, u [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) dagi `type` ning `nationalType` slaysi orqali mavjud.

#### O'zgartirildi

[ICCC-3 kod tizimi](CodeSystem-iccc-3-cs.html) `https://terminology.dhp.uz/fhir/core/CodeSystem/iccc-3-cs` dan HL7 Terminology kanonik URL manzili `http://terminology.hl7.org/CodeSystem/iccc-3` ga ko'chirildi, chunki tasnif DHP ga emas, IARC ga tegishli. [Qiymatlar to'plami](ValueSet-iccc-3-vs.html) o'z URL manzilini saqlab qoladi.

[UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) dagi `passportLocal` va `passportInternational` identifikator slayslari endi 0..1 emas, balki 0..* kardinallikka ega, xuddi [UZ Core Patient](StructureDefinition-uz-core-patient.html) dagidek.

[UZ Core MedicationDispense](StructureDefinition-uz-core-medication-dispense.html) dagi `authorizingPrescription` endi istalgan MedicationRequest ga emas, balki [UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) ga ishora qiladi.

[UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) dagi [qarindoshlik turlari ValueSet i](ValueSet-relationship-type-vs.html) endi `FTH` (ota) va `GUARD` (vasiy) kodlarini o'z ichiga oladi, ularning o'zbekcha va ruscha belgilanishlari esa [RoleCodeCS](CodeSystem-role-code-cs.html) ga qo'shildi.

[Yuborish yo'llari ValueSet i](ValueSet-route-code-vs.html) endi SNOMED CT qamrab olmagan yo'llar uchun 8 ta mahalliy [yuborish yo'li kodi](CodeSystem-route-codes-cs.html) ni o'z ichiga oladi, masalan implantatsiya, ionoforez va teri skarifikatsiyasi. ValueSet UZ Core MedicationRequest dagi `dosageInstruction.route` ga (extensible) va [UZ Core Immunization](StructureDefinition-uz-core-immunization.html) dagi `route` ga (example) bog'langan.

[DMED lavozimlarining SNOMED CT supplement i](CodeSystem-dmed-position-sct-cs.html) endi ruscha belgilanishlar bilan bir qatorda 0.8.0 dagi inglizcha belgilanishlar o'rniga o'zbekcha belgilanishlarni olib yuradi.

[DHP CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) endi platforma operatsiyalarini e'lon qiladi - [Person/$populate](OperationDefinition-person-populate.html), [Patient/$populate](OperationDefinition-patient-populate.html), [Organization/$practitioners](OperationDefinition-organization-practitioners.html), [Practitioner/$organizations](OperationDefinition-practitioner-organizations.html) va [Practitioner/$specializations](OperationDefinition-practitioner-specializations.html) - har birini o'z OperationDefinition iga havola bilan. U endi Bundle va Flag ni ham sanab o'tadi hamda kanonik URL, nom, sarlavha va versiyaga ega.

[UZ Core Claim](StructureDefinition-uz-core-claim.html) dagi `prescription` endi istalgan MedicationRequest ga emas, balki [UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) ga ishora qiladi, 0.8.0 da e'lon qilinganidek.

#### Buzuvchi o'zgarishlar

UZ Core VaccinationActivityDefinition profili [UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html) deb qayta nomlandi, chunki u endi faqat emlash bilan cheklanmaydi. Bu buzuvchi o'zgarish: kanonik URL `https://dhp.uz/fhir/core/StructureDefinition/uz-core-vaccination-activity-definition` dan `https://dhp.uz/fhir/core/StructureDefinition/uz-core-activitydefinition` ga o'zgaradi va nusxalar `meta.profile` ni yangilashi kerak.

`code` endi `33879002` (faol immunizatsiya) sifatida belgilanmagan, balki [muolaja kodlari](ValueSet-procedure-code-vs.html) ga (extensible) bog'langan. `product[x]` ning [vaksina kodlari](ValueSet-vaccine-code-vs.html) ga bog'lanishi endi extensible, `code` `33879002` bo'lganda esa qo'shimcha required bog'lanish amal qiladi, shuning uchun emlash hamon shu ValueSet dagi vaksinani ko'rsatadi.

Yurak-qon tomir kasalliklari xavfi skriningi so'rovnomasi CvdRiskCategoryCS va CvdTobaccoUseCS kod tizimlari bilan birga olib tashlandi. So'rovnoma va xavf toifalari endi integratsiya IG sida `https://dhp.uz/fhir/integrations/Questionnaire/CVDRiskScreeningQuestionnaire` va `https://terminology.dhp.uz/fhir/integrations/CodeSystem/cvd-risk-category-cs` sifatida joylashgan, u yerda tamaki iste'moli SNOMED CT bilan kodlanadi, shuning uchun eski core kanonik URL manzillariga havolalarni almashtirish kerak.

0.8.0 da qo'shilgan `https://terminology.dhp.uz/fhir/core/CodeSystem/dmed-role-class-cs` DMED rol sinflari supplement i o'chirildi, shuning uchun [lavozim va kasblar ValueSet i](ValueSet-position-and-profession-vs.html) dagi `PAT` kodi endi o'zbekcha va ruscha belgilanishlarga ega emas.

#### Hujjatlashtirish

[Komponentlar](components.html) sahifasi endi Qon resurslarini boshqarish, Hamshiralik ishi va Ta'minot komponentlarini tavsiflaydi. [Yo'llanmalar](components.html#referrals) bo'limi endi yo'llanma tasniflanadigan yettita o'lchamni hamda yo'llanmaning ServiceRequest i uning davlat sug'urtasi bo'yicha kelishilishini boshqaruvchi Task resurslari bilan qanday bog'lanishini yoritadi.

Ish jarayoni sahifasiga ega komponentlar endi unga havola beradi, har bir ish jarayoni sahifasi esa komponentga qaytadan havola qiladi. Retseptlar bo'limi Texnik loyihasi yozilguncha [Elektron retsept va dori vositasini berish](workflow-prescription.html) jarayoniga ishora qiladi.

Komponentlar sahifasi endi interaktiv [komponentlararo resurs arxitekturasi](components.html#komponentlararo-resurs-arxitekturasi) diagrammasi bilan yakunlanadi; u o'n bitta komponentning har biri qaysi FHIR resurslari bilan ishlashini va ulardan qaysilari boshqa komponentga o'tishini ko'rsatadi. Diagramma qaysi resurslar ushbu qo'llanmada belgilanganini, ★ bilan esa komponentning o'zi qaysilari uchun javobgar ekanini ko'rsatadi. Resursga sichqonchani olib borganda yoki tab bilan o'tganda u saqlanadigan platforma xizmati ko'rsatiladi, komponent kartasini bosish esa uning resurslar ro'yxatini ochadi.

[Elektron yo'llanmaning hayot sikli](workflow-referral.html) sahifasida endi ServiceRequest va Task profillari nashr etilmagan deb aytilmaydi. Ikkalasi ham [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) va [UZ Core Task Referral Approval](StructureDefinition-uz-core-referral-approval-task.html) sifatida nashr etilgan va hali eksperimental deb belgilangan.

[Laboratoriya tekshiruvini tayinlashdan natijani olishgacha](workflow-lab.html) jarayonining havolalari va misoli endi 0.8.0 da qayta nomlangan `uz-core-servicerequest-laboratory` o'rniga [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) ga ishora qiladi.

[UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) endi tizim ota-onaga bola nomidan ish ko'rishga ruxsat bera olishi uchun ota-onani bolaga qanday bog'lashni ko'rsatadi va yangi [example-mother-of-a-child](RelatedPerson-example-mother-of-a-child.html) misolini keltiradi. Profil sahifasi bolalarni PINFL orqali topishni, bolaning yoshini `Patient.birthDate` dan o'qishni va nima uchun munosabatning o'zi kirish huquqini bermasligini tushuntiradi.

### Versiya 0.8.0

#### Qo'shildi

Tibbiy hujjatlar va raqamli shakllar uchun asos sifatida [UZ Core Composition](StructureDefinition-uz-core-composition.html) profili qo'shildi - [hujjat turi](ValueSet-composition-type-vs.html) (470 ta milliy hujjat, jurnal va blank kodi), [kategoriya](ValueSet-composition-category-vs.html), [holat](ValueSet-composition-status-vs.html) va [tasdiqlash usuli](ValueSet-composition-att-mode-vs.html) terminologiyasi bilan, har bir bo'lim uchun esa [matn holati](ValueSet-composition-narrative-status-vs.html), [tartiblash](ValueSet-composition-list-order-vs.html) va [bo'lim bo'sh qolish sababi](ValueSet-composition-list-empty-reason-vs.html) terminologiyasi bilan.

Platforma taqdim etadigan operatsiyalar endi OperationDefinition sifatida nashr etilgan, shunda ishlab chiquvchilar ularning parametrlarini, xatoliklardagi xatti-harakatini va idempotentligini platforma hujjatlariga murojaat qilmasdan ko'ra oladi. [Person/$populate](OperationDefinition-person-populate.html) va [Patient/$populate](OperationDefinition-patient-populate.html) shaxsni tasdiqlovchi hujjat - PINFL (`NI`), pasport yoki ID-karta (`PPN`), tug'ilganlik haqidagi guvohnoma (`BCT`) - asosida Person yoki Patient yaratadi va uni davlat reyestrlaridagi ma'lumotlar bilan to'ldiradi; agar shu PINFL uchun resurs allaqachon mavjud bo'lsa, dublikat o'rniga mavjud resurs qaytariladi. [Organization/$practitioners](OperationDefinition-organization-practitioners.html), [Practitioner/$organizations](OperationDefinition-practitioner-organizations.html) va [Practitioner/$specializations](OperationDefinition-practitioner-specializations.html) tibbiyot xodimlari va ular ishlaydigan tashkilotlar o'rtasidagi bog'lanishlarni ochib beradi.

[UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) ga [holatlar tarixi kengaytmasi](StructureDefinition-plan-definition-status-history.html) qo'shildi: u ta'rif o'tgan har bir holatni, uning amal qilgan davrini, o'zgarish sababini va o'zgarishni kim kiritganini qayd etadi.

[UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html) dagi `characteristic` endi `paymentType` slaysi bilan slayslanadi va u [to'lov turi](ValueSet-payment-type-vs.html) ga (required) bog'langan, shunda xizmat qanday moliyalashtirish shartlarida ko'rsatilishini bildira oladi. `category.coding` dagi `labCategory` slaysi endi qayta nomlangan laboratoriya ValueSet iga emas, [xizmat kategoriyalari](ValueSet-service-categories-vs.html) ga bog'langan (quyiga qarang).

Bolalar onkologik kasalliklarining xalqaro tasnifi, 3-nashri ([ICCC-3](CodeSystem-iccc-3-cs.html)) o'zining 140 ta diagnostik guruhi, kichik guruhi va bo'limi bilan qo'shildi, shuningdek ularni tanlaydigan [ValueSet](ValueSet-iccc-3-vs.html) - reyestr hisobotida bolalar onkologik kasalliklarini morfologiya bo'yicha tasniflash uchun. U integratsiya IG sida ishlatish uchun mo'ljallangan.

[Tashxis turlari CodeSystem](CodeSystem-diagnosis-type-cs.html) i 12 tadan 22 ta kodgacha o'sdi: `cancer-0003-0001` dan `cancer-0003-0010` gacha bo'lgan kodlar onkologik tashxis qaysi hujjat asosida hisobga olinganini bildiradi - kasallik tarixi (ambulator kartasi) yoki undan ko'chirma, onkologiya, gematologiya yoki boshqa tibbiyot muassasasining kasallik tarixi yoxud xabarnomasi, o'lim haqidagi guvohnoma, FHDYO organi. Ular [tashxis turi ValueSet i](ValueSet-diagnosis-type-vs.html) ga tushadi; u [UZ Core Condition](StructureDefinition-uz-core-condition.html) dagi [tashxis turi kengaytmasi](StructureDefinition-diagnosis-type.html) ga (required) bog'langan.

[Chiqarish holati CodeSystem](CodeSystem-encounter-discharge-disposition-home-cs.html) i 6 tadan 9 ta kodgacha o'sdi: `cancer-0001-0001` dan `cancer-0001-0003` gacha bo'lgan kodlar onkologik dispanser kuzatuvi qanday yakunlanganini qayd etadi - bemor tirik, tashxis tasdiqlanmadi yoki kuzatuv muddati tugagani sababli hisobdan chiqarilgan. Ular [chiqarish holati ValueSet i](ValueSet-encounter-discharge-disposition-vs.html) ga tushadi; u [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) dagi `admission.dischargeDisposition` ga (required) bog'langan.

Chaqaloq kuzatuvi qayd etilgan hayot kunining lokal kodlari bilan [kuzatuv kuni CodeSystem](CodeSystem-observation-day-cs.html) i qo'shildi - 097-shakldagi ichma-ich joylashgan Composition bo'limlarini farqlash uchun.

#### O'zgartirildi

[UZ Core Patient](StructureDefinition-uz-core-patient.html) dagi `passportLocal` va `passportInternational` identifikator slayslari endi 0..1 emas, balki 0..* kardinallikka ega, shuning uchun bemorda ularning har biridan bittadan ko'p bo'lishi mumkin - masalan, amaldagi ID-karta bilan birga almashtirilgan qog'oz pasport, [identifikatorlar](identifiers.html) sahifasida tasvirlanganidek.

[UZ Core Claim](StructureDefinition-uz-core-claim.html) dagi `prescription` endi Must Support hisoblanadi - hisob-kitob qilinayotgan qoplama retsepti uchun. U MedicationRequest ga ishora qiladi va bu profil nashr etilgandan so'ng UZ Core MedicationRequest gacha toraytiriladi.

[UZ Core ClaimResponse](StructureDefinition-uz-core-claim-response.html) ning sarlavhasi va tavsifi endi resurs nomini ajratmaydi - "UZ Core Claim Response" o'rniga "UZ Core ClaimResponse". Uning kanonik URL i o'zgarmadi.

[UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) dagi `code` ga (required) bog'langan [lavozim va kasblar ValueSet i](ValueSet-position-and-profession-vs.html) endi v3 RoleClass kod tizimini to'liq, v3 RoleCode ning to'rtta kodini (`TPA`, `PAYOR`, `ORG` va `VALIDATOR`) va SNOMED CT ning nomma-nom sanab o'tilgan o'nta tushunchasini ham qabul qiladi, shunda DMEDPositionToDHPPositionCM ning har bir maqsadi bog'lanish bo'yicha yaroqli bo'ladi. Ular uchun o'zbekcha va ruscha belgilanishlarni yangi [DMED lavozimlarining SNOMED CT supplement i](CodeSystem-dmed-position-sct-cs.html) va DMED rol sinflari supplement i olib yuradi. Natijada [DMEDRoleCS](CodeSystem-dmed-role-cs.html) 5 tadan 43 ta kodga, [RoleCodeCS](CodeSystem-role-code-cs.html) esa 2 tadan 6 taga o'sdi.

[To'lov turlari CodeSystem](CodeSystem-payment-type-cs.html) idagi `paytype-0001-0004` kodining nomlanishi "Davlat tomonidan moliyalashtiriladigan" dan "Davlat tarifi" ga o'zgardi. Kodning o'zi o'zgarmadi, shuning uchun uni saqlaydigan tizimlar o'z yorliqlari hamon mos kelishini tekshirishi lozim. Qolgan to'rttasi tavsiflamaydigan to'lov shakllari uchun beshinchi kod `paytype-0001-0005` ("Boshqalar") qo'shildi.

[So'rov ustuvorligi](CodeSystem-request-priority-cs.html) va [so'rov niyati](CodeSystem-request-intent-cs.html) supplement laridagi `routine` va `order` belgilanishlari bittadan atamagacha qisqartirildi - "Обычный (плановый)" o'rniga "Обычный", "Назначение / Приказ" o'rniga "Назначение" - `urgent`, `asap` va `stat` esa o'zbekcha va ruscha belgilanishlarga ega bo'ldi.

#### Buzuvchi o'zgarishlar

UZ Core ServiceRequest Laboratory profili [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) deb qayta nomlandi va laboratoriya buyurtmalaridan har qanday so'raladigan xizmatga - muolajalar, diagnostik tekshiruvlar, konsultatsiyalar, skrining va statsionarga yotqizishga - umumlashtirildi. Bu buzuvchi o'zgarish: kanonik URL `https://dhp.uz/fhir/core/StructureDefinition/uz-core-servicerequest-laboratory` dan `https://dhp.uz/fhir/core/StructureDefinition/uz-core-servicerequest` ga o'zgaradi va nusxalar `meta.profile` ni yangilashi kerak. `priority` endi Must Support hisoblanadi va [so'rov ustuvorligi](ValueSet-request-priority-vs.html) ga (required) bog'langan. Shu bilan birga `category` va `code` bog'lanishlari ham o'zgardi - quyiga qarang.

LabServiceCategoriesVS [ServiceRequestCategoriesVS](ValueSet-service-request-categories-vs.html) deb qayta nomlandi va har qanday turdagi xizmat so'rovlarini qamrab olishga kengaytirildi: nurli, diagnostik, jarrohlik, fizioterapevtik, davolash va ambulator muolajalar, konsultatsiya, statsionarga yotqizish, reabilitatsiya, telemeditsina, skrining va donorlik uchun SNOMED CT kategoriyalari qo'shildi, [supplement](CodeSystem-sr-sct-category-cs.html) esa ularning o'zbekcha va ruscha belgilanishlarini olib yuradi. Bu buzuvchi o'zgarish: kanonik URL `https://dhp.uz/fhir/core/ValueSet/lab-service-categories-vs` dan `https://terminology.dhp.uz/fhir/core/ValueSet/service-request-categories-vs` ga o'zgaradi.

ServiceRequestLabCodesVS [ServiceRequestCodesVS](ValueSet-service-request-code-vs.html) bilan almashtirildi; u avvaldan olib yurgan LOINC buyurtma kodlari, milliy laboratoriya panel kodlari va SNOMED CT muolajalariga yangi [skrining va patronaj kodlarini](CodeSystem-screening-code-cs.html) qo'shadi - skrining so'rovnomalari va dasturlari uchun 20 ta kod, ular orasida yurak-qon tomir kasalliklari xavfi, qandli diabet, ko'krak bezi saratoni va bachadon bo'yni saratoni, shuningdek uy sharoitidagi patronaj xizmatlari. Bu buzuvchi o'zgarish: kanonik URL `https://terminology.dhp.uz/fhir/core/ValueSet/service-request-labresearch-code-vs` dan `https://terminology.dhp.uz/fhir/core/ValueSet/service-request-code-vs` ga o'zgaradi.

UZ Core Immunization PlanDefinition profili [UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) deb qayta nomlandi, chunki u endi emlash jadvallari bilan bir qatorda toʻliq qon donatsiyasi va skrining jadvallarini ham qamrab oladi. Bu buzuvchi oʻzgarish: kanonik URL `https://dhp.uz/fhir/core/StructureDefinition/uz-core-immunization-plan-definition` dan `https://dhp.uz/fhir/core/StructureDefinition/uz-core-plan-definition` ga oʻzgaradi va nusxalar `meta.profile` ni yangilashi kerak.

Profil endi jadval turini bildiruvchi `focus` foydalanish kontekstini olib yuradi - `33879002` (faol immunizatsiya), `25179006` (toʻliq qon dozasini yigʻish) yoki `360156006` (skrining) - va cheklov ulardan aniq bittasini talab qiladi, shuning uchun kerakli turdagi jadval `GET [base]/PlanDefinition?context-type-value=focus$http://snomed.info/sct|33879002` soʻrovi bilan topiladi. Jadval kategoriyasi konteksti uchun [emlash kalendari turi](ValueSet-immunization-schedule-type-vs.html) bogʻlanishi endi extensible emas, balki required, bu slayslashni tekshirish imkonini beradi.

[UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) da `code` endi majburiy (1..1).

[UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) dagi milliy identifikator slaysi endi `system` ni `https://dhp.uz/fhir/core/sid/pro/uz/argos` o'rniga PINFL tizimi `https://dhp.uz/fhir/core/sid/pid/uz/ni` sifatida belgilaydi. Bu slays allaqachon olib yurgan `NI` identifikator turiga va shu identifikator uchun [UZ Core Patient](StructureDefinition-uz-core-patient.html) hamda [UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) da ishlatiladigan tizimga mos keladi.

[Qoplama turi CodeSystem](CodeSystem-coverage-type-cs.html) idagi barcha 13 ta kod mnemonik kodlardan boshqa milliy kod tizimlarida ishlatiladigan `covtp-0001-000NN` shabloniga o'tkazildi: `dtsj-treated-case` endi `covtp-0001-00001`, `moh-budget` - `covtp-0001-00008`, `self-pay` - `covtp-0001-00009` va hokazo, kodlar sanab o'tilgan tartibda. Nomlanishlar va ma'nolar o'zgarmadi. Bu buzuvchi o'zgarish: oldingi versiyada saqlangan qoplama turi kodlari qayta moslashtirilishi kerak.

DMEDPositionToSnomedCM ConceptMap i o'chirildi. Uning moslashtirishlari endi [DMEDPositionToDHPPositionCM](ConceptMap-dmed-position-to-dhp-position-cm.html) ichidagi guruhlardir; u bitta ConceptMap da DMED rol va kasb kodlarini milliy lavozimlarga, SNOMED CT ga, v3 RoleCode va v3 RoleClass ga moslashtiradi. `https://terminology.dhp.uz/fhir/core/ConceptMap/dmed-position-to-snomed-cm` ga murojaat qiluvchi ishlab chiquvchilar `https://terminology.dhp.uz/fhir/core/ConceptMap/dmed-position-to-dhp-position-cm` dan foydalanishi kerak.

#### Hujjatlashtirish

«Shakllar» sahifasi endi [So'rovnomalar](forms.html) deb ataladi - u O'zbekistonda qo'llaniladigan tibbiy shakllar bilan chalkashtirilmasligi uchun. Sahifa manzili o'zgarmadi.

[Ushbu qo'llanmani qanday o'qish kerak](how-to-read.html) sahifasi endi bog'langan ValueSet dagi hech bir kod ma'lumotlarga to'g'ri kelmaganda nima qilish kerakligini har bir bog'lanish kuchi uchun tushuntiradi va JSON misollarini keltiradi: extensible bog'lanish avval milliy ro'yxatdagi kod bilan, so'ngra SNOMED CT kodi bilan qanoatlantiriladi, dastlabki ifoda esa `text` da saqlanadi.

### Versiya 0.7.0

#### Qo'shildi

Sug'urta hisob-fakturalari, oldindan avtorizatsiya va oldindan aniqlash uchun, shuningdek ularga qaytariladigan qaror va to'lov javoblari uchun [UZ Core Claim](StructureDefinition-uz-core-claim.html) va [UZ Core ClaimResponse](StructureDefinition-uz-core-claim-response.html) profillari qo'shildi. Ularni [hisob-faktura turi](ValueSet-claim-type-vs.html), [hisob-faktura maqsadi](ValueSet-claim-use-vs.html) va [moliyaviy boshqaruv holati](ValueSet-fm-status-vs.html) terminologiyasi, shuningdek [javob toifasi](ValueSet-claim-response-category-vs.html), [qaror](ValueSet-claim-response-decision-vs.html) va [natija](ValueSet-claim-response-outcome-vs.html) kodlari qo'llab-quvvatlaydi. [Bekor qilish sababi kengaytmasi](StructureDefinition-claim-response-cancellation-reason.html) javob nima uchun bekor qilinganini qayd etadi - masalan, oldindan avtorizatsiya muddati hisob-faktura yakunlanguncha tugaganda.

Davlat tibbiy sug'urtasi bo'yicha yo'llanma va gospitalizatsiyani tasdiqlash jarayonining bosqichlarini kuzatish uchun [UZ Core Task Referral Approval](StructureDefinition-uz-core-referral-approval-task.html) profili qo'shildi (Vazirlar Mahkamasining 04.11.2025 yildagi 694-son qaroriga 1-ilova), u [vazifa kodlari](ValueSet-task-codes-vs.html), [holat](ValueSet-task-status-vs.html), [maqsad](ValueSet-task-intent-vs.html) va [biznes holati](ValueSet-task-business-status-vs.html) terminologiyasiga ega. Ogohlantirish darajasidagi cheklov so'ralgan muddati o'tgan, ammo kechikkan deb belgilanmagan tugallanmagan vazifalarni aniqlaydi - SLA nazorati uchun.

Skrining, emlash va donorlik maqsadli guruhlari hamda ularning natijaviy kogortalari kabi belgilangan ob'ektlar to'plamlari uchun [UZ Core Group](StructureDefinition-uz-core-group.html) profili qo'shildi, u [guruh turi](ValueSet-group-type-vs.html), [guruh ko'rinishi](ValueSet-group-kind-vs.html), [a'zolik asosi](ValueSet-group-membership-basis-vs.html) va [xususiyat turi](ValueSet-group-characteristic-kind-vs.html) terminologiyasiga ega.

Yurak-qon tomir kasalliklari xavfi skriningi so'rovnomasi qo'shildi - bu YQTK xavfini erta aniqlash shakli bo'lib, javoblar asosida SDC FHIRPath ifodalari yordamida ballni va xavf toifasini hisoblab beradi. Ushbu ifodalar hal qilinishi uchun qo'llanma endi `hl7.fhir.uv.sdc` ga bog'liq.

[Holat og'irligi](CodeSystem-condition-severity-cs.html), [muolaja natijasi](CodeSystem-procedure-outcome-cs.html), [reaksiya turi](CodeSystem-reaction-type-cs.html), [maqsad tavsifi](CodeSystem-goal-description-cs.html), [maqsad boshlanish hodisasi](CodeSystem-goal-start-event-cs.html) va [ijtimoiy-iqtisodiy kuzatuv kodlari](CodeSystem-socioeconomic-observation-codes-cs.html) uchun o'zbekcha va ruscha atamalarni saqlovchi SNOMED CT supplement'lari qo'shildi.

Birlik nomlarining o'zbekcha va ruscha tarjimalari bilan [UCUM birliklari supplement'i](CodeSystem-ucum-units-supp-cs.html) qo'shildi va [UCUM birliklari ValueSet'i](ValueSet-ucum-units-supp-vs.html) sifatida taqdim etildi. [UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html) dagi `permittedUnit` endi umumiy UCUM birliklari ValueSet'iga emas, balki unga bog'langan (extensible), `permittedDataType` esa endi yangi [laboratoriya kuzatuvi qiymat turlari](ValueSet-permitted-data-type-vs.html) ValueSet'iga bog'langan (required).

Manba laboratoriya tizimlari ishlatadigan birlik satrlarini saqlovchi [laboratoriya manba tizimlari birliklari CodeSystem'i](CodeSystem-lab-units-cs.html), uning [ValueSet'i](ValueSet-lab-units-vs.html) va ularni UCUM ga [o'giruvchi ConceptMap](ConceptMap-lab-units-to-ucum-cm.html) qo'shildi, shunda mahalliy birlik satrlari bilan keladigan natijalarni normallashtirish mumkin bo'ladi.

Milliy va SNOMED CT yuborish yo'li kodlariga moslashtirilgan [yuborish yo'llari](ConceptMap-dmed-administration-route-to-dhp-sct-cm.html) uchun DMED terminologiya ko'priklari qo'shildi, shuningdek [o'lchov birliklari](ConceptMap-dmed-measure-unit-to-dhp-cm.html) va [vaksina kodlari](ConceptMap-dmed-vaccine-to-cvx-cm.html) moslashtirishlari kengaytirildi; [DMED o'lchov birliklari CodeSystem'iga](CodeSystem-dmed-measure-unit-cs.html) yangi birliklar qo'shildi.

#### O'zgartirildi

SNOMED CT asosidagi ValueSet'lar endi maqsadni ierarxiya yaxshiroq ifodalaydigan joylarda alohida kodlarni sanash o'rniga ierarxiyani tanlaydi: [tana qismi](ValueSet-body-site-vs.html) - har qanday anatomik tuzilma, [muolaja kodi](ValueSet-procedure-code-vs.html) - har qanday muolaja, [maqsadli kasallik](ValueSet-target-disease-vs.html) - har qanday kasallik, [yuborish yo'li kodi](ValueSet-route-code-vs.html) - har qanday yuborish yo'li, [holat og'irligi](ValueSet-condition-severity-vs.html) - har qanday og'irlik darajasi, [nojo'ya hodisa natijasi](ValueSet-adverse-event-outcome-vs.html) - har qanday nojo'ya reaksiya, [maqsad tavsifi](ValueSet-goal-description-vs.html), [reaksiya turi](ValueSet-reaction-type-vs.html) va [tavsiya sababi](ValueSet-recommendation-reason-vs.html) esa - har qanday klinik topilma. Bu 0.6.0 ga nisbatan qabul qilinadigan qiymatlar doirasini kengaytiradi. [Muolaja natijasi](ValueSet-procedure-outcome-vs.html), [ijtimoiy-iqtisodiy kuzatuv kodlari](ValueSet-socioeconomic-observation-codes-vs.html), [maqsad boshlanish hodisasi](ValueSet-goal-start-event-vs.html) va [harakat ishtirokchisi roli](ValueSet-action-participant-role-vs.html) o'zining aniq kodlar ro'yxatini saqlab qoladi, chunki ularning tushunchalari tanlash uchun yetarlicha tor umumiy ajdodga ega emas.

[Laboratoriya panellari CodeSystem'i](CodeSystem-lab-pan-cs.html) endi `kind` va `parent` xossalarini e'lon qiladi, shuning uchun kuzatuv kodlari ValueSet'ini kengaytirayotgan mijoz panellarni ular tarkibidagi analitlardan ajrata oladi. Panel kodlaridagi til atamalari ham tuzatildi.

[UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html) dagi `component.code` foydalanuvchi interfeysi jarayoni uchun qo'shimcha bog'lanishga ega bo'ldi: foydalanuvchi bemor portalida o'zining laboratoriya ta'rifini yaratganda, analit kodi LOINC dan tanlanishi shart. Milliy laboratoriya panellari kodlari oldindan belgilangan laboratoriya katalogi uchun ajratilgan holicha qoladi.

[UZ Core Observation](StructureDefinition-uz-core-observation.html) dagi `method` endi bog'lanish kuchini extensible sifatida aniq ko'rsatadi.

[UZ Core Condition](StructureDefinition-uz-core-condition.html) dagi `participant.actor` endi [UZ Core Organization](StructureDefinition-uz-core-organization.html) ga havola qila oladi.

[UZ Core Location](StructureDefinition-uz-core-location.html) da soliq identifikatori slaysi olib tashlandi va `name` yana ixtiyoriy (0..1) bo'ldi - 0.6.0 da kiritilgan talab bekor qilindi.

#### Buzuvchi o'zgarishlar

Tashkilot turlari ConceptMap'lari MIS2 prefiksidan SSV prefiksiga o'zgartirildi, chunki ular SSV ValueSet'laridan moslashtiradi: [SSVLevelTypeToSubordinationGroupCM](ConceptMap-ssv-level-type-to-subordination-group-cm.html), [SSVMedicalTypeToOrganizationalStructureCM](ConceptMap-ssv-medical-type-to-organizational-structure-cm.html) va [SSVServiceTypeToOrganizationalServiceGroupCM](ConceptMap-ssv-service-type-to-organizational-service-group-cm.html). Takrorlangan `mis2-*` ConceptMap'lar olib tashlandi; dasturchilar `ssv-*` kanonik URL'laridan foydalanishlari kerak. Nomenklatura guruhlari moslashtirishlari SSVMedicalTypeToOrganizationalStructureCM dan yangi [SSVMedicalTypeToNomenclatureGroupCM](ConceptMap-ssv-medical-type-to-nomenclature-group-cm.html) ga ajratildi, shunda har bir ConceptMap bitta manba va maqsad doirasini e'lon qiladi.

[UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) endi kalendar turini ko'rsatuvchi ikkinchi `useContext` ni talab qiladi, u yangi [emlash kalendari turi](ValueSet-immunization-schedule-type-vs.html) ValueSet'iga bog'langan (extensible). `action.definition[x]` bo'yicha tur slayslash olib tashlandi, chunki u tufayli validator `definitionCanonical` ni rad etardi, va misollar endi `definitionCanonical` dan foydalanadi.

UZ Core ActivityDefinition profili UZ Core VaccinationActivityDefinition deb nomlandi va uning kanonik URL'i `.../uz-core-activity-definition` dan `.../uz-core-vaccination-activity-definition` ga o'zgardi. Eski kanonik URL'ga havola qiluvchi dasturchilar uni yangilashlari kerak.

#### Hujjatlashtirish

[Shakllar](forms.html) sahifasi qo'shildi - unda ushbu qo'llanma nashr etadigan har qanday so'rovnomani o'zbek, rus yoki ingliz tilida ishchi shakl sifatida to'ldirib, amalga oshirishdan oldin matn, javob variantlari, o'tish mantig'i va hisoblanadigan natijalarni tekshirish mumkin. Sahifa shaklni namunaviy javoblar bilan to'ldira oladi va hosil bo'lgan QuestionnaireResponse JSON'iga havola beradi.

Modellashtirish bo'yicha qo'llanma endi terminologiya versiyalari SemVer formatida (`MAJOR.MINOR.PATCH`) bo'lishini talab qiladi, chunki DHP terminologiya platformasi boshqa formatlarni tanimaydi, va SemVer bo'lmagan relizlar identifikatorlarini, masalan SNOMED CT dagi `2026-01` ni, qanday kodlashni tavsiflaydi.

### Versiya 0.6.0

#### Qo'shildi

Laboratoriya va diagnostika hisobotlari uchun [UZ Core DiagnosticReport](StructureDefinition-uz-core-diagnostic-report.html) profili qo'shildi, [xizmat toifasi](ValueSet-diagnostic-report-service-category-vs.html), [holat](ValueSet-diagnostic-report-status-vs.html) va [hisobot turlari](ValueSet-lab-report-types-vs.html) uchun tegishli terminologiya bilan birga.

Muolajalar, diagnostik tekshiruvlar yoki tekshiruvlar panelini buyurtma qilish uchun [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) profili qo'shildi, jumladan [to'lov turi](ValueSet-payment-type-vs.html) va [so'rov holati](ValueSet-service-request-status-vs.html) terminologiyasi bilan.

Klinik namunalar uchun [UZ Core Specimen](StructureDefinition-uz-core-specimen.html) profili qo'shildi, [yig'ish usuli](ValueSet-specimen-collection-method-vs.html), [namuna turi](ValueSet-specimen-types-vs.html), [rol](ValueSet-specimen-role-vs.html) va [holat](ValueSet-specimen-status-vs.html) terminologiyasi bilan birga. U ServiceRequest va DiagnosticReport profillaridan havola qilinadi.

Tizimlar laboratoriya tahlillari ta'riflarini - ruxsat etilgan o'lchov birliklari, o'lchash usullari va jinsga xos referens diapazonlarini - Bemor portali va integratsiyalashayotgan tizimlar uchun e'lon qila olishi maqsadida [UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html) profili qo'shildi.

Emlashlarni qayd etish uchun [UZ Core Immunization](StructureDefinition-uz-core-immunization.html) profili qo'shildi, [maqsadli kasallik](ValueSet-target-disease-vs.html), [yuborish joyi](ValueSet-immunization-site-vs.html), [yo'l](ValueSet-route-code-vs.html) va [moliyalashtirish manbasi](ValueSet-funding-source-vs.html) terminologiyasi bilan birga, shuningdek [milliy DMED vaktsina kodlarini CVX ga](ConceptMap-dmed-vaccine-to-cvx-cm.html) tarjima qiluvchi ConceptMap bilan.

Emlash bashoratlari uchun [UZ Core ImmunizationRecommendation](StructureDefinition-uz-core-immunization-recommendation.html) profili qo'shildi, [bashorat holati](ValueSet-recommendation-forecast-status-vs.html), [sana mezoni](ValueSet-recommendation-date-criterion-vs.html) va [sabab](ValueSet-recommendation-reason-vs.html) terminologiyasi bilan.

Milliy emlash jadvallari uchun [UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) profili qo'shildi.

Muayyan bemordan mustaqil ravishda qayta foydalaniladigan klinik faoliyatlarni (protseduralar, tahlillar, dori protokollari) belgilash uchun [UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html) profili qo'shildi.

Nojo'ya hodisalar haqida xabar berish uchun [UZ Core AdverseEvent](StructureDefinition-uz-core-adverse-event.html) profili qo'shildi, [haqiqiylik](ValueSet-adverse-event-actuality-vs.html), [jiddiylik](ValueSet-adverse-event-seriousness-vs.html), [natija](ValueSet-adverse-event-outcome-vs.html) va [holat](ValueSet-adverse-event-status-vs.html) terminologiyasi bilan.

O'zbekistonga xos dori identifikatorlari (markirovka ID, ro'yxatdan o'tkazish guvohnomasi, GTIN, quti agregatsiya ID, milliy mahsulot va xizmatlar tasnifi kodi) va ATC asosidagi [tasnif](ValueSet-medication-classification-vs.html) hamda [dori shakli](ValueSet-medication-doseform-vs.html) terminologiyasi bilan [UZ Core Medication](StructureDefinition-uz-core-medication.html) profili qo'shildi.

[UZ Core Procedure](StructureDefinition-uz-core-procedure.html) profili qo'shildi, [protsedura holati](ValueSet-procedure-event-status-vs.html), SNOMED CT asosidagi [protsedura kodlari](ValueSet-procedure-code-vs.html) va [natija](ValueSet-procedure-outcome-vs.html) terminologiyasi bilan birga, shuningdek qoplama hisobotlari uchun namuna sifatida SNOMED CT dan ICHI ga ConceptMap bilan.

[Laboratoriya usuli kodlari](CodeSystem-lab-methods-cs.html) qo'shildi, laboratoriya [panel va analit kodlari](ConceptMap-lab-pan-codes-to-loinc.html) ni LOINC ga va [usul kodlari](ConceptMap-lab-methods-to-loinc.html) ni SNOMED CT ga moslashtiruvchi ConceptMaplar bilan. Usul kodlari [laboratoriya usullari qiymatlar to'plami](ValueSet-lab-method-vs.html) sifatida taqdim etilgan va [UZ Core Observation](StructureDefinition-uz-core-observation.html) profilining `method` elementiga bog'langan.

Laboratoriya xizmatlarida natija kutilayotgan vaqtni ko'rsatish uchun [UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html) ga [natija kutish vaqti kengaytmasi](StructureDefinition-turnaround-time.html) qo'shildi. Ushbu profildagi toifa va tur bog'lanishlari ham required dan extensible ga yumshatildi, shu sababli dasturchilar lokal kodlar qo'sha olishlari mumkin.

Milliy DMED tizimidan ma'lumotlarni qabul qilish uchun DMED terminologik ko'priklari qo'shildi: [mamlakat kodlari](ConceptMap-dmed-country-to-dhp-country-cm.html) ISO 3166 ga, [o'lchov birliklari](ConceptMap-dmed-measure-unit-to-dhp-cm.html) UCUM ga moslashtirildi, DMED kasblari esa ham SNOMED CT ga, ham [DHP lavozimlari](ConceptMap-dmed-position-to-dhp-position-cm.html) ga moslashtirildi.

[UZ Core Organization](StructureDefinition-uz-core-organization.html) ga Davlat sog'liqni saqlash sug'urtasi jamg'armasi (DTSJ) va Sog'liqni saqlash vazirligi (Minzdrav) identifikator slayslari qo'shildi. DTSJ tomonidan tayinlangan provayder kodlari `PRN` (provayder raqami) sifatida tiplangan. Yangi [to'lovchini identifikatsiya qilish](payor-identification.html) sahifasi to'lovchilar va ular bilan shartnoma tuzgan provayderlar qanday identifikatsiya qilinishini tushuntiradi.

#### O'zgartirildi

Bir nechta profillardagi havola maqsadlari endi mavjud bo'lgan joylarda UZ Core profillariga ishora qiladi - masalan, [UZ Core Observation](StructureDefinition-uz-core-observation.html) dagi `specimen` UZ Core Specimen ga va `partOf` UZ Core Procedure/Immunization ga, [UZ Core Immunization](StructureDefinition-uz-core-immunization.html) dagi `administeredProduct` UZ Core Medication ga, hamda [UZ Core AdverseEvent](StructureDefinition-uz-core-adverse-event.html) dagi `suspectEntity` UZ Core Medication ga. Havola qilingan resurslar endi tegishli UZ Core profiliga mos kelishi shart.

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) dagi `reason` va [UZ Core Observation](StructureDefinition-uz-core-observation.html) dagi `basedOn` endi ImmunizationRecommendation ga havola qilishi mumkin.

[OrganizationalSpecializationCS](CodeSystem-organizational-specialization-cs.html) dagi inglizcha ko'rsatuv nomlari tuzatildi (izchil katta-kichik harflar; "Children" "Pediatric" ga o'zgartirildi). Kodlar o'zgarmagan.

[UZ Core Patient](StructureDefinition-uz-core-patient.html) dagi `gender` endi ruscha va o'zbekcha tarjimalari bilan yangi [ma'muriy jins ValueSet](ValueSet-administrative-gender-vs.html) ga (required) bog'langan.

[UZ Core Patient](StructureDefinition-uz-core-patient.html) dagi `managingOrganization` endi Must Support hisoblanadi va [UZ Core Organization](StructureDefinition-uz-core-organization.html) ga havola qilishi kerak.

[UZ Core Patient](StructureDefinition-uz-core-patient.html) va [UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) da lokal pasport identifikatori endi `use` ni `official` ga qat'iy belgilamaydi: joriy ID karta uchun `official`, bir xil tizimni ulashadigan eskirgan qog'oz pasport uchun esa `old` dan foydalaning. [Identifikatorlar](identifiers.html) sahifasiga qarang.

#### Buzuvchi o'zgarishlar

[UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) dagi `code` endi [lavozim va kasb ValueSet](ValueSet-position-and-profession-vs.html) ga (required) bog'langan (ilgari - shifokor roli qiymatlar to'plami); `specialty` esa avvalgidek [kasb ixtisosligi ValueSet](ValueSet-profession-specialization-vs.html) ga (required) bog'langan. Dasturchilar shifokor rollarini ushbu qiymatlar to'plamlaridagi kodlar bilan to'ldirishlari shart.

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) va [UZ Core EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html) dagi `type`, hamda [UZ Core Provenance](StructureDefinition-uz-core-provenance.html) dagi `signature.type` endi slayslarga bo'lingan, shu sababli milliy kod talab qilinadi, qo'shimcha kodlashlar esa ruxsat etilgan bo'lib qoladi.

Identifikator-domeni va EpisodeOfCare qiymatlar to'plamlarining (shuningdek chet el pasporti va haydovchilik guvohnomasi qiymatlar to'plamlarining) kanonik URL manzillari `https://dhp.uz/fhir/core/ValueSet/...` dan `https://terminology.dhp.uz/fhir/core/ValueSet/...` ga ko'chirildi. Ushbu kanonik manzillarga to'g'ridan-to'g'ri havola qiluvchi dasturchilar ularni yangilashlari shart.

[UZ Core Patient](StructureDefinition-uz-core-patient.html) dagi [fuqarolik qiymatlar to'plami](ValueSet-nationality-vs.html) asosidagi [fuqarolik CodeSystem'i](CodeSystem-nationality-cs.html) yangilangan dmp.uz fuqarolik ro'yxati asosida qayta qurildi: u 306 tadan 512 taga oshdi, nomlar katta harflarga standartlashtirildi, ruscha va inglizcha tarjimalar qo'shildi, kodlar esa qayta tayinlandi - bitta kod endi boshqa millatni anglatishi mumkin (masalan, `#1` "Ruslar" dan "ADIGEY" ga o'zgardi). Bu buzuvchi o'zgarish: oldingi versiyada saqlangan fuqarolik kodlari qayta moslashtirilishi kerak.

Ko'p tilli tarjima kengaytmasi (o'zbekcha asosiy qiymat hamda ruscha va qoraqalpoqcha tarjimalar) [UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html) dagi `name` ga hamda [UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html), [UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html), [UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) va [UZ Core Questionnaire](StructureDefinition-uz-core-questionnaire.html) dagi `title` ga qo'shildi. `name` endi [UZ Core Organization](StructureDefinition-uz-core-organization.html) va [UZ Core Location](StructureDefinition-uz-core-location.html) da majburiy.

#### Hujjatlashtirish

Joriy etish bo'yicha ko'rsatma sahifalari - [ushbu qo'llanmani qanday o'qish kerak](how-to-read.html), [umumiy ko'rsatmalar](general-guidance.html) va [Must Support](must-support.html) - hamda [laboratoriya](workflow-lab.html), [emlash](workflow-immunization.html), [yo'naltirish](workflow-referral.html), [bemor yo'li](workflow-patient-journey.html) va [retsept](workflow-prescription.html) jarayonlari uchun to'liq [ish jarayoni ko'rsatmalari](workflows.html) qo'shildi. Endi har bir profilda matnli kirish va izohlar bo'limlari ham mavjud.

Buyruq qatori validatori va validator.fhir.org yordamida [resurslarni UZ Core ga nisbatan tekshirish bo'yicha ko'rsatmalar](api-access.html#validation) qo'shildi.

[API kirishi](api-access.html) ko'rsatmalari yangilandi: hozircha playgroundda faqat ICD-10 va HL7 kod tizimlari validatsiyadan o'tadi, frontend mijozlar uchun PKCE majburiy, va autentifikatsiya tafsilotlari endi tashqi SSO hujjatlariga havola qiladi.

Services sahifasi [Components](components.html) ga o'zgartirildi va komponent tavsiflari hamda ruscha va o'zbekcha tarjimalar bilan kengaytirildi.

### Versiya 0.5.0

#### Qo'shildi

[UZ Core AllergyIntolerance](StructureDefinition-uz-core-allergy-intolerance.html) profili tegishli CodeSystem va ValueSet ([AllergenCodesVS](ValueSet-allergen-codes-vs.html), [ReactionSubstanceVS](ValueSet-allergy-reaction-substance-vs.html), [ReactionManifestationVS](ValueSet-allergy-reaction-manifestation-vs.html), [AllergyCategoryVS](ValueSet-allergy-category-vs.html), [AllergyTypeVS](ValueSet-allergy-type-vs.html), [AllergyClinicalStatusVS](ValueSet-allergy-clinical-status-vs.html), [AllergyVerificationStatusVS](ValueSet-allergy-verification-status-vs.html), [AllergyReactionSeverityVS](ValueSet-allergy-reaction-severity-vs.html)) hamda lokal allergen va reaksiya ko‘rinishi kodlarini SNOMED CT ga tarjima qiluvchi ConceptMap bilan qo‘shildi.

O'zbekistonda ishlatiladigan panellar va analitlar uchun [laboratoriya kuzatuv kodlari](CodeSystem-lab-pan-cs.html) qo'shildi.

[UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html) da `category.coding` va `type.coding` endi slayslarga bo‘linib, [LabServiceCategoriesVS](ValueSet-service-request-categories-vs.html) ga bog‘langan yangi `labCategory` slaysini qo‘llab-quvvatlaydi (kodlar [LabCategoriesCS](CodeSystem-lab-categories-cs.html) dan). Laboratoriya xizmatlari mavjud `dhpCategory` slaysiga qo‘shimcha ravishda `labCategory` slaysini ham to‘ldirishi kerak.

[UZ Core Patient](StructureDefinition-uz-core-patient.html) da [MahallaVS](ValueSet-mahalla-vs.html) (`address.city` uchun ishlatiladi) yangi [Mahalla COATO](CodeSystem-mahalla-coato-cs.html) kod tizimidagi kodlar bilan kengaytirildi va mavjud MahallaCS kodlariga qo‘shimcha ravishda 2 600 dan ortiq COATO asosidagi mahalla identifikatorlarini taqdim etadi.

[UZ Core Socioeconomic Observation](StructureDefinition-uz-core-socioeconomic-observation.html) dagi **BenefitCS** kod tizimi yangi kodlar bilan kengaytirildi (masalan, `#regis0004.00020`, `#regis0004.00021`, `#regis0004.00022`, `#regis0004.00023`).

[UZ Core Socioeconomic Observation](StructureDefinition-uz-core-socioeconomic-observation.html) dagi **EducationCS** kod tizimiga yangi kodlar qo‘shildi (masalan, `#regis0005.00011` "Ma’lumoti yo‘q", `#regis0005.00012` "Ixtisoslik").

[UZ Core Socioeconomic Observation](StructureDefinition-uz-core-socioeconomic-observation.html) dagi **SocialStatusCS** kod tizimi kengaytirildi (masalan, `#regis0010.00010` "O‘quvchi", `#regis0010.00011` "Imtiyoz toifasi mavjud").

[DisabilityCS](CodeSystem-disability-cs.html) kod tizimiga yangi termin qo‘shildi (`#regis0011.00005` "Nogironlik belgilanmagan").

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) uchun yangi [AdmitSourceLocalCS](CodeSystem-admit-source-local-cs.html) kod tizimi yaratildi va unga yangi kodlar qo‘shildi (masalan, `#mserv-0006-00001` "Yo‘llanmasiz", `#mserv-0006-00002` "Dispanser", `#mserv-0006-00003` "Tuman psixiatriyasi", `#mserv-0006-00004` "Tez tibbiy yordam", `#mserv-0006-00005` "Sud ajrimi asosida", `#mserv-0006-00006` "Ekspertizaga").

Qo‘shimcha ravishda, [AdmitSourceHomeCS](CodeSystem-admit-source-home-cs.html) dagi kodlarni o‘z ichiga oluvchi yangi [AdmissionOriginVS](ValueSet-admission-origin-vs.html) qiymatlar to‘plami yaratildi.

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) uchun [EncounterPriorityCS](CodeSystem-encounter-priority-cs.html) HL7 `v3-ActPriority` asosidagi yetishmayotgan kodlar bilan to‘ldirildi (masalan, `#A`, `#CR`, `#EL`, `#R`, `#RR`, `#S`, `#T`, `#UD`, `#UR`), shuningdek lokal ustuvorlik kodlari (masalan, `#transferred`, `#mandatory-treatment`, `#involuntary-hospitalization`) bilan yangi [EncounterPriorityLocalCS](CodeSystem-encounter-local-priority-cs.html) kod tizimi yaratildi.

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) uchun qayta yotqizish holatlari uchun yangi [ReAdmissionLocalCS](CodeSystem-re-admission-local-cs.html) kod tizimi yaratildi (masalan, `#first-time`, `#repeat-current-year`).

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) uchun [EncounterDischargeDispositionHomeCS](CodeSystem-encounter-discharge-disposition-home-cs.html) kod tizimi kengaytirildi (masalan, `#mserv-0004-00004` "Chiqarildi", `#mserv-0004-00002` "Vafot etdi", `#mserv-0004-00005` "IIV muassasasiga o‘tkazildi", `#mserv-0004-00006` "Muruvvat uyiga o‘tkazildi").

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) uchun bemor holatini ifodalovchi yangi [EncounterLocalSubjectStatusCS](CodeSystem-encounter-local-subject-status-cs.html) kod tizimi yaratildi (masalan, `#loc-cs-001` "Tuzaldi", `#loc-cs-002` "Ijobiy o‘zgarish bilan", `#loc-cs-003` "O‘zgarishsiz", `#loc-cs-004` "Og‘irlashdi").

Coverage uchun UZCoreda Profile mavjud bo'lmasa ham, ssv formlardan biriga zarurligi sababli yangi **CoverageTypeCS** kod tizimi yaratildi va unga DTSJ va ijtimoiy jamg‘armalar orqali moliyalashtirish turlari qo‘shildi (masalan, `#dtsj-treated-case`, `#dtsj-privileged-category`, `#saxovat-komak-fund`, `#womens-notebook-fund`, `#youth-notebook-fund`).

[Hujjat identifikatori nomlar maydoni](identifiers.html#document-identifiers) (doc) identifikator tizimlariga qo'shildi.

[UZ Core Organization](StructureDefinition-uz-core-organization.html) ga [OrganizationGroupingCS](CodeSystem-organization-grouping-uz-cs.html) asosida muassasalarni batafsil guruhlash uchun `type.coding[organizationGrouping]` bo'limi qo'shildi (masalan, `#104` "Ixtisoslashgan shifoxonalar", `#210` "Oilaviy poliklinika"). Dasturchilar ushbu yangi bo'limni to'ldirishlari kerak.

[OrganizationalSubordinationGroupCS](CodeSystem-organizational-subordination-group-cs.html) ga I_6 "Xorijiy sarmoyadorlar ishtirokidagi muassasalar" kodi qo'shildi. Dasturchilar tegishli tashkilotlar uchun `type.coding[subordinationGroup]` da ushbu kodni ishlatishlari kerak.

[OrganizationalStructureCS](CodeSystem-organizational-structure-cs.html) ambulatoriya muassasalari (masalan, `#200` poliklinikalar), ta'lim muassasalari (`#300`), qon quyish markazlari (`#400`), sanitariya-epidemiologiya xizmatlari (`#500`) va boshqalar uchun yangi kodlar bilan kengaytirildi. Ba'zi mavjud tarjimalar tuzatildi (masalan, `#116` "Medical center center" dan "Medical center" ga tuzatildi). Dasturchilar o'z muassasalari uchun aniqroq kod mavjudligini tekshirishlari kerak.

[UZ Core Organization](StructureDefinition-uz-core-organization.html) ga tashkilot xizmat ko'rsatadigan ma'muriy hududni ko'rsatish uchun [xizmat hududi kengaytmasi](StructureDefinition-coverage-area.html) qo'shildi, [StateVS](ValueSet-state-vs.html) ga bog'langan. SSV hudud kodlarini StateCS ga [SSVAdministrativeTerritoryToRegionsCM](ConceptMap-ssv-administrative-territory-to-regions-cm.html) yordamida o'zgartirish mumkin.

MIS2 JSON formatidagi tashkilotni ConceptMap yordamida UZ Core Organization resursiga o'girishni ko'rsatuvchi [misol](Organization-xonobod-medical-association.html) qo'shildi.

MIS2 kodlarini UZ Core terminologiyasiga tarjima qilish uchun ConceptMap qo'shildi: [SSVMedicalTypeToOrganizationalStructureCM](ConceptMap-ssv-medical-type-to-organizational-structure-cm.html) `type.coding[organizationalStructure]` uchun, [SSVLevelTypeToSubordinationGroupCM](ConceptMap-ssv-level-type-to-subordination-group-cm.html) `type.coding[subordinationGroup]` uchun va [SSVServiceTypeToOrganizationalServiceGroupCM](ConceptMap-ssv-service-type-to-organizational-service-group-cm.html) `type.coding[organizationalServiceGroup]` uchun. MIS2 dan tarjima qilayotgan dasturchilar tegishli bo'limlarni to'ldirish uchun ushbu xaritalardan foydalanishlari kerak.

#### O'zgartirildi

[UZ Core Observation](StructureDefinition-uz-core-observation.html) da [ObservationCodesVS](ValueSet-observation-codes-vs.html) bog‘lanishi required dan **preferred** ga o‘zgartirildi va endi LOINC va lokal kodlar bilan bir qatorda SNOMED CT kodlarini ham o‘z ichiga oladi. Dasturchilar mos joylarda SNOMED CT kodlaridan foydalanishlari mumkin.

[UZ Core Organization](StructureDefinition-uz-core-organization.html) dagi `type.coding[organizationalServiceGroup]` va `type.coding[specialization]` kardinallik darajasi 0..1 dan 0..\* ga kengaytirildi. Endi bitta tashkilot uchun bir nechta xizmat guruhi va ixtisoslik kodlarini ko'rsatish mumkin.

#### Buzuvchi o'zgarishlar

`UZCoreClinicalCondition` olib tashlandi va [UZ Core Condition](StructureDefinition-uz-core-condition.html) bilan birlashtirildi. Dasturchilar `uz-core-clinical-condition` ga bo‘lgan havolalarni `uz-core-condition` ga yangilashlari kerak. `Condition.code` uchun endi ICD-10 va SNOMED CT kodlarini birlashtiruvchi yangi [ConditionCodeVS](ValueSet-condition-code-vs.html) qiymatlar to‘plami (preferred bog‘lanish) ishlatiladi.

[Bemor qoniqishi so‘rovnomasi](Questionnaire-PatientSatisfactionQuestionnaire.html) da `answerOption` kodlari Questionnaire’ning o‘z URL’idan alohida [PatientSatisfactionCS](CodeSystem-patient-satisfaction-cs.html) kod tizimiga ko‘chirildi. Ushbu so‘rovnoma uchun QuestionnaireResponse javoblarini to‘ldiruvchi dasturchilar Coding `system` qiymatini `https://dhp.uz/fhir/core/Questionnaire/PatientSatisfactionQuestionnaire` dan `https://terminology.dhp.uz/fhir/core/CodeSystem/patient-satisfaction-cs` ga o‘zgartirishlari kerak. Kodlarning o‘zi o‘zgarmagan.

[UZ Core Organization](StructureDefinition-uz-core-organization.html) dagi `type.coding[organizationType]` bo'limi endi HL7 xalqaro `organization-type` kodlar tizimi o'rniga OrganizationTypeUZCS dan foydalanadi. Masalan, `$organization-type-cs#prov` ni `organization-types-uz-cs` dagi tegishli kodga almashtirish kerak (masalan, `#I` "Boshqaruv boyicha taqsimlanishi"). To'g'ridan-to'g'ri moslik yo'q - har bir tashkilotni yangi tizimda (I-V kodlar) qayta tasniflash kerak.

#### Hujjatlashtirish

[UZ Core Patient](StructureDefinition-uz-core-patient.html) da [identifikatorlar hujjati](identifiers.html) milliy identifikator **JSHSHIR** (Jismoniy shaxsning shaxsiy identifikatsiya raqami) ekanligini aniqlashtirish uchun yangilandi, shuningdek `medicalRecordTemp` va `unknownPatient` identifikatorlaridan foydalanish o‘rtasidagi farq aniqlashtirildi.

Dasturchilar uchun namuna sifatida [tranzaksion bandl misoli](Bundle-example-transaction-bundle.html) va [erkin matnli malaka bilan PractitionerRole misoli](PractitionerRole-example-practitionerrole-freetext.html) qo‘shildi.

### Versiya 0.4.0

[UZ Core Goal](StructureDefinition-uz-core-goal.html) profili tegishli kod tizimlari va qiymatlar to'plamlari bilan qo'shildi.

[UZ Core Questionnaire](StructureDefinition-uz-core-questionnaire.html) va [QuestionnaireResponse](StructureDefinition-uz-core-questionnaire-response.html) profillari tarjima qilingan javob variantlari uchun ko'p tillilik qo'llab-quvvatlashi bilan qo'shildi.

[Pensiya guvohnomasi identifikator turi](NamingSystem-patient-id-uzb-pension-number.html) (Номер пенсионного удостоверения) [Patient](StructureDefinition-uz-core-patient.html) resursida NamingSystem qo'llab-quvvatlashi bilan qo'shildi.

[Modellashtirish ko'rsatmalari](https://github.com/uzinfocom-org/digital-health-ig/blob/main/modelling-guidelines.md)da bog'lash kuchi (binding strength) talablari aniqlashtirildi.

DHP Connectathon 1 dan olingan fikr-mulohazalar qo'llandi.

Profil havolalari imkon qadar asosiy FHIR resurslari o'rniga UZ Core profillaridan foydalanish uchun tuzatildi.

[Bemor](StructureDefinition-uz-core-patient.html) fuqaroligi endi maxsus MVD kodlari o'rniga ISO 3166-1 alpha-2 kodlaridan foydalanadi.

[OrganizationalSpecialization](CodeSystem-organizational-specialization-cs.html) kod izchilligi tuzatildi (101 → 101.0).

[OrganizationalSubordinationGroup](CodeSystem-organizational-subordination-group-cs.html) dagi I_3 uchun ruscha tarjima tuzatildi.

[NomenclatureGroup](CodeSystem-nomenclature-group-cs.html), [OrganizationalStructure](CodeSystem-organizational-structure-cs.html) va [OrganizationalServiceGroup](CodeSystem-organizational-service-group-cs.html) uchun tavsiflar ularning maqsadi va ierarxiyasini tushuntirish uchun aniqlashtirildi.

Bemor boshqaruvchi tashkilotga biriktirilgan vaqtni kuzatish uchun [boshqaruvchi tashkilot biriktirish kengaytmasi](StructureDefinition-managing-organization-attachment.html) qo'shildi.

MVD mamlakat kodlarini ISO 3166-1 alpha-2 kodlariga tarjima qilish uchun [ConceptMap](ConceptMap-countries-mvd-to-iso3166-alpha2-cm.html) qo'shildi.

Mamlakat kodi qo'llab-quvvatlashi bilan chet el pasport raqamlari va haydovchilik guvohnomalari uchun aniq bo'limlar (slices) qo'shildi.

[EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html) tavsifi yangilandi.

PINFL aniqligi va alpha-2 mamlakat kodlariga o'tishni o'z ichiga olgan [identifikator hujjatlari](identifiers.html) yaxshilandi.

[Hayotiy ko'rsatkichlar bo'limi](vital-signs.html) ko'rsatmalar va misollar bilan qo'shildi.

MultilingualName qoidalar to'plamida qoraqalpoq tili (kaa) qo'llab-quvvatlashi qo'shildi, bu [Organization](StructureDefinition-uz-core-organization.html) va [Location](StructureDefinition-uz-core-location.html) profillarida ko'p tilli nomlar uchun ishlatiladi.

Intellektual mulk egasi Sog'liqni saqlash vazirligiga yangilandi.

UZ Core Clinical Condition klinik (ICD-10) va ICD-10 ga asoslanmagan holatlarni farqlash uchun qo'shildi.

Bemor nogironlik holati [Patient](StructureDefinition-uz-core-patient.html) resursidan (FHIR standart kengaytmasidan foydalangan holda) [Condition](StructureDefinition-uz-core-condition.html) resursiga ko'chirildi.

NamingSystem identifikatorlaridan pastki chiziqlar olib tashlandi.

DHP qo'llab-quvvatlaydigan resurslar, profillar, operatsiyalar va qidiruv parametrlarini tavsiflovchi [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) qo'shildi.

IG ga IP bayonotlari, globals jadvali va dependency jadvali qo'shildi.

NamingSystem larning kanonik URL manzillari endi `https://terminology.dhp.uz` bilan boshlanadi.

[Observation Interpretation](CodeSystem-observation-interpretation-cs.html) kod tizimi to'ldiruvchisi nomi tuzatildi.

UI lokalizatsiyasi uchun o'zbek tilida yaratilgan CodeSystemlar va THO to'ldiruvchilari bilan ko'p tillilik terminologiya strategiyasi qo'shildi.

ConceptMaplar va ularning tegishli strategiyasidan foydalanish hujjatlashtirildi.

Bo'lim nomlari (slice names) eng yaxshi amaliyot nomlash konvensiyasi - lowerCamelCase ga mos ravishda yangilandi.

[Patient](StructureDefinition-uz-core-patient.html), [Practitioner](StructureDefinition-uz-core-practitioner.html) va [RelatedPerson](StructureDefinition-uz-core-relatedperson.html) resurslarida xalqaro manzillarni qo'llab-quvvatlash qo'shildi.

O'zbekcha tarjimalar qo'shildi.

### Versiya 0.3.0

[Encounter](StructureDefinition-uz-core-encounter.html), [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html) va [Observation](StructureDefinition-uz-core-observation.html) uchun UZ Core profillari qo'shildi.

Kanonik URL manzillari conformance resurslari uchun `https://dhp.uz/fhir/core`, terminologiya resurslari uchun esa `https://terminology.dhp.uz/fhir/core` tarzida o'zgartirildi, bu esa kelajakdagi IG'lar uchun `https://dhp.uz/fhir/<ig>` namunaviy shaklini qo'llash imkonini beradi.

Ruscha tarjimalar qo'shildi.

### Versiya 0.2.0

Bu IG'ning birinchi, ishlab chiqish jarayonidagi versiyasi bo'lib, barcha resurslarning kanonik URL manzillarini yakuniy variantlariga yangilaydi.

#### Asosiy o'zgarishlar
AuditEvent, Consent, Condition, HealthcareService, Location, Organization, Patient, Practitioner, PractitionerRole, RelatedPerson, Provenance va Socioeconomic Observation uchun UZ Core profillari qo'shildi.

Profil, terminologiya resurslari va IG'ning kanonik URL manzillari vaqtinchalik `medcore.uz` domenidan rasmiy `dhp.uz` domeniga o'zgartirildi.
