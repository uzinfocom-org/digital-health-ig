ValueSet: AuditEventAuthMethodVS
Id: audit-event-auth-method-vs
Title: "AuditEvent authentication method"
Description: "AuditEvent authentication methods"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/audit-event-auth-method-vs"
* ^experimental = true
* ^language = #uz
* AuditEventDetailValueCS#username-password
* AuditEventDetailValueCS#sso
* AuditEventDetailValueCS#certificate
* AuditEventDetailValueCS#mfa
* AuditEventDetailValueCS#api-key
