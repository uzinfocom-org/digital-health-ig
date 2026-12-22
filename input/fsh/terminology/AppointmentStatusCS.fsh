CodeSystem: AppointmentStatusCS
Id: appointment-status-cs
Title: "Appointment status translations"
Description: "Appointment status supplement with translations in Uzbek and Russian"
* insert SupplementCodeSystem(appointment-status-cs, $appointment-status, 5.0.0)

* #booked
  * ^designation[0].language = #uz
  * ^designation[=].value = "Tasdiqlangan"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Подтверждена"
* #fulfilled
  * ^designation[0].language = #uz
  * ^designation[=].value = "Yakunlangan"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Завершена"
* #cancelled
  * ^designation[0].language = #uz
  * ^designation[=].value = "Bekor qilingan"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Отменена"
* #noshow
  * ^designation[0].language = #uz
  * ^designation[=].value = "Bemor kelmagan"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Неявка"
* #entered-in-error
  * ^designation[0].language = #uz
  * ^designation[=].value = "Xato bilan kiritilgan"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Введено ошибочно"
* #waitlist
  * ^designation[0].language = #uz
  * ^designation[=].value = "Kutish ro'yxatida"
  * ^designation[+].language = #ru
  * ^designation[=].value = "В листе ожидания"
* #proposed
  * ^designation[0].language = #uz
  * ^designation[=].value = "Taklif qilingan"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Предложена"
* #pending
  * ^designation[0].language = #uz
  * ^designation[=].value = "Tasdiqlanish kutilmoqda"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Ожидает подтверждения"
* #arrived
  * ^designation[0].language = #uz
  * ^designation[=].value = "Bemor keldi"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Пациент прибыл"
* #checked-in
  * ^designation[0].language = #uz
  * ^designation[=].value = "Ro'yxatdan o'tgan"
  * ^designation[+].language = #ru
  * ^designation[=].value = "Зарегистрирована"
