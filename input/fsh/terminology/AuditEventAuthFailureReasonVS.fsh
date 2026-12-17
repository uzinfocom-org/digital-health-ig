ValueSet: AuditEventAuthFailureReasonVS
Id: audit-event-auth-failure-reason-vs
Title: "AuditEvent authentication failure reason"
Description: "AuditEvent authentication failure reasons"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/audit-event-auth-failure-reason-vs"
* ^experimental = true
* ^language = #uz
* AuditEventDetailValueCS#invalid-token
* AuditEventDetailValueCS#invalid-credentials
* AuditEventDetailValueCS#account-locked
* AuditEventDetailValueCS#account-disabled
* AuditEventDetailValueCS#session-expired
* AuditEventDetailValueCS#insufficient-permissions
* AuditEventDetailValueCS#mfa-failed
