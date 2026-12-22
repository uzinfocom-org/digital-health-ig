CodeSystem: AppointmentCancellationReasonCS
Id: appointment-cancellation-reason-cs
Title: "Appointment cancellation reason translations"
Description: "Appointment cancellation reason supplement with translations in Uzbek and Russian"
* insert SupplementCodeSystemDraft(appointment-cancellation-reason-cs, $appointment-cancellation-reason, 2.1.1)

* #pat
  * ^designation[0].language = #ru
  * ^designation[=].value = "По обстоятельствам пациента"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Bemor bilan bog'liq sabab"

* #pat-crs
  * ^designation[0].language = #ru
  * ^designation[=].value = "Отмена через систему напоминаний"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Eslatma tizimi orqali bekor qilish"

* #pat-cpp
  * ^designation[0].language = #ru
  * ^designation[=].value = "Отмена через портал пациента"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Bemor portali orqali bekor qilish"

* #pat-dec
  * ^designation[0].language = #ru
  * ^designation[=].value = "Пациент умер"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Bemor vafot etgan"

* #pat-fb
  * ^designation[0].language = #ru
  * ^designation[=].value = "Самочувствие улучшилось"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Ahvoli yaxshilangan"

* #pat-lt
  * ^designation[0].language = #ru
  * ^designation[=].value = "Нет транспорта"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Transport yo'q"

* #pat-mt
  * ^designation[0].language = #ru
  * ^designation[=].value = "Прекращено страховое или иное покрытие"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Sug'urta yoki boshqa to'lov qoplamasi tugagan"

* #pat-mv
  * ^designation[0].language = #ru
  * ^designation[=].value = "Смена места жительства"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Yashash joyi o'zgargan"

* #pat-preg
  * ^designation[0].language = #ru
  * ^designation[=].value = "Беременность"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Homiladorlik"

* #pat-swl
  * ^designation[0].language = #ru
  * ^designation[=].value = "Запись из листа ожидания"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Kutish ro'yxatidan yozilgan"

* #pat-ucp
  * ^designation[0].language = #ru
  * ^designation[=].value = "Недовольство или смена специалиста"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Norozilik yoki mutaxassisni almashtirish"

* #prov
  * ^designation[0].language = #ru
  * ^designation[=].value = "По обстоятельствам исполнителя"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Xizmat ko'rsatuvchi bilan bog'liq sabab"

* #prov-pers
  * ^designation[0].language = #ru
  * ^designation[=].value = "Личные обстоятельства исполнителя"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Xizmat ko'rsatuvchining shaxsiy sabablari"

* #prov-dch
  * ^designation[0].language = #ru
  * ^designation[=].value = "Выписка по решению исполнителя"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Xizmat ko'rsatuvchi qaroriga ko'ra chiqarish"

* #prov-edu
  * ^designation[0].language = #ru
  * ^designation[=].value = "Обучение или совещание"
  * ^designation[+].language = #uz
  * ^designation[=].value = "O'qish yoki yig'ilish"

* #prov-hosp
  * ^designation[0].language = #ru
  * ^designation[=].value = "Госпитализация исполнителя"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Xizmat ko'rsatuvchi kasalxonaga yotqizilgan"

* #prov-labs
  * ^designation[0].language = #ru
  * ^designation[=].value = "Лабораторные показатели вне допустимых значений"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Laboratoriya ko'rsatkichlari ruxsat etilgan oraliqdan tashqarida"

* #prov-mri
  * ^designation[0].language = #ru
  * ^designation[=].value = "По результатам скрининга МРТ проводить нельзя"
  * ^designation[+].language = #uz
  * ^designation[=].value = "MRT tekshiruvi shakliga ko'ra davom ettirish mumkin emas"

* #prov-onc
  * ^designation[0].language = #ru
  * ^designation[=].value = "Изменён план онкологического лечения"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Onkologik davolash rejasi o'zgargan"

* #maint
  * ^designation[0].language = #ru
  * ^designation[=].value = "Обслуживание или ремонт оборудования"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Uskunaga xizmat ko'rsatish yoki ta'mirlash"

* #meds-inc
  * ^designation[0].language = #ru
  * ^designation[=].value = "Подготовка или медикация не завершены"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Tayyorgarlik yoki dori bilan tayyorlash tugallanmagan"

* #other
  * ^designation[0].language = #ru
  * ^designation[=].value = "Другая причина"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Boshqa sabab"

* #oth-cms
  * ^designation[0].language = #ru
  * ^designation[=].value = "Услуга не одобрена из-за лимита терапии CMS"
  * ^designation[+].language = #uz
  * ^designation[=].value = "CMS terapiya limiti tufayli xizmat tasdiqlanmagan"

* #oth-err
  * ^designation[0].language = #ru
  * ^designation[=].value = "Ошибка"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Xato"

* #oth-fin
  * ^designation[0].language = #ru
  * ^designation[=].value = "Финансовая причина"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Moliyaviy sabab"

* #oth-iv
  * ^designation[0].language = #ru
  * ^designation[=].value = "Проблема внутривенного доступа или инфильтрация"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Vena ichiga kirish muammosi yoki infiltratsiya"

* #oth-int
  * ^designation[0].language = #ru
  * ^designation[=].value = "Нет переводчика"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Tarjimon mavjud emas"

* #oth-mu
  * ^designation[0].language = #ru
  * ^designation[=].value = "Нет подготовки, препаратов или результатов"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Tayyorgarlik, dori yoki natijalar mavjud emas"

* #oth-room
  * ^designation[0].language = #ru
  * ^designation[=].value = "Обслуживание помещения или ресурса"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Xona yoki resursga texnik xizmat"

* #oth-oerr
  * ^designation[0].language = #ru
  * ^designation[=].value = "Ошибка назначения в расписании"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Jadvaldagi buyurtma xatosi"

* #oth-swie
  * ^designation[0].language = #ru
  * ^designation[=].value = "Ошибка незарегистрированного визита без записи"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Qayd etilmagan yozilishsiz tashrif xatosi"

* #oth-weath
  * ^designation[0].language = #ru
  * ^designation[=].value = "Погодные условия"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Ob-havo sharoiti"
