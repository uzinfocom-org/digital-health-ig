CodeSystem: GroupMemberExclusionReasonCS
Id: group-member-exclusion-reason-cs
Title: "Group member exclusion reason"
Description: "Local classifier of reasons why a member was taken out of a group, for example why a manager excluded a patient from a temporary risk group"
* insert OriginalCodeSystemDraft(group-member-exclusion-reason-cs)

* #not-eligible "Guruh mezonlariga mos kelmaydi" "Bemorning tashxisi, hududi yoki tashkiloti guruh mezonlariga mos kelmaydi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Не соответствует критериям группы"
  * ^designation[+].language = #en
  * ^designation[=].value = "Does not meet the group criteria"
* #entered-in-error "Xato bilan qo'shilgan" "A'zo guruhga xato bilan qo'shilgan, masalan noto'g'ri JShShIR yoki takroriy yozuv"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Добавлен ошибочно"
  * ^designation[+].language = #en
  * ^designation[=].value = "Entered in error"
* #other "Boshqa" "Boshqa sabab, matnda ko'rsatiladi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Другое"
  * ^designation[+].language = #en
  * ^designation[=].value = "Other"
