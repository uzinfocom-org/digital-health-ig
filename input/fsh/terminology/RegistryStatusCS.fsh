CodeSystem: RegistryStatusCS
Id: registry-status-cs
Title: "Registry status"
Description: "Whether a patient is currently registered in a registry, was registered and has been deregistered, or has never been registered."
* insert OriginalCodeSystemDraft(registry-status-cs)

* #registered "Ro'yxatda turadi"
  * ^definition = "The patient has at least one active registration episode in the registry."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Состоит на учёте"
  * ^designation[+].language = #en
  * ^designation[=].value = "Registered"

* #deregistered "Ro'yxatdan chiqarilgan"
  * ^definition = "The patient has no active registration episode, and at least one finished episode, in the registry."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Снят с учёта"
  * ^designation[+].language = #en
  * ^designation[=].value = "Deregistered"

* #never-registered "Ro'yxatda turmagan"
  * ^definition = "The patient has no active or finished registration episode in the registry, or the identifier is not known."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Не состоял на учёте"
  * ^designation[+].language = #en
  * ^designation[=].value = "Never registered"
