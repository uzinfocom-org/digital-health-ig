CodeSystem: AuditEventDetailValueCS
Id: audit-event-detail-value-cs
Title: "AuditEvent detail value"
Description: "Coded values of AuditEvent entity details in Uzbekistan (authentication method and authentication failure reason)"
* insert OriginalCodeSystemDraft(audit-event-detail-value-cs)

* #username-password "Login va parol"
  * ^definition = "Authentication via username and password credentials"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Логин и пароль"
  * ^designation[+].language = #en
  * ^designation[=].value = "Username and Password"

* #sso "Yagona kirish (SSO)"
  * ^definition = "Authentication via SSO provider"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Единый вход (SSO)"
  * ^designation[+].language = #en
  * ^designation[=].value = "Single Sign-On"

* #certificate "Mijoz sertifikati"
  * ^definition = "Authentication via client certificate"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Сертификат клиента"
  * ^designation[+].language = #en
  * ^designation[=].value = "Client Certificate"

* #mfa "Ko'p faktorli autentifikatsiya"
  * ^definition = "An additional authentication factor verified on top of a primary method such as a password, recorded as a second auth-method detail next to the primary one"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Многофакторная аутентификация"
  * ^designation[+].language = #en
  * ^designation[=].value = "Multi-Factor Authentication"

* #api-key "API kaliti"
  * ^definition = "Authentication via API key"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Ключ API"
  * ^designation[+].language = #en
  * ^designation[=].value = "API Key"

* #invalid-token "Token yaroqsiz yoki muddati o'tgan"
  * ^definition = "The provided token was invalid or expired"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Недействительный или просроченный токен"
  * ^designation[+].language = #en
  * ^designation[=].value = "Invalid or Expired Token"

* #invalid-credentials "Noto'g'ri hisob ma'lumotlari"
  * ^definition = "The provided credentials were incorrect"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Неверные учётные данные"
  * ^designation[+].language = #en
  * ^designation[=].value = "Invalid Credentials"

* #account-locked "Hisob bloklangan"
  * ^definition = "The account has been locked"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Учётная запись заблокирована"
  * ^designation[+].language = #en
  * ^designation[=].value = "Account Locked"

* #account-disabled "Hisob o'chirilgan"
  * ^definition = "The account has been disabled"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Учётная запись отключена"
  * ^designation[+].language = #en
  * ^designation[=].value = "Account Disabled"

* #session-expired "Seans muddati tugagan"
  * ^definition = "The session has expired"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Сеанс истёк"
  * ^designation[+].language = #en
  * ^designation[=].value = "Session Expired"

* #insufficient-permissions "Ruxsatlar yetarli emas"
  * ^definition = "User lacks required permissions"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Недостаточно прав"
  * ^designation[+].language = #en
  * ^designation[=].value = "Insufficient Permissions"

* #mfa-failed "Ko'p faktorli tasdiqlash muvaffaqiyatsiz"
  * ^definition = "Multi-factor authentication verification failed"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Ошибка многофакторной проверки"
  * ^designation[+].language = #en
  * ^designation[=].value = "MFA Verification Failed"
