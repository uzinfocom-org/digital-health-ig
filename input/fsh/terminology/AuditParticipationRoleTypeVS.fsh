ValueSet: AuditParticipationRoleTypeVS
Id: audit-participation-role-type-vs
Title: "AuditEvent role type"
Description: "AuditEvent role types"
* ^experimental = true
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/audit-participation-role-type-vs"
* ^language = #uz
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(DicomDCMCS)
* ^extension[+].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(ExtraSecurityRoleTypeCS)

* include $extra-security-role-type#humanuser
* include $dicom-dcm#110150
* include $dicom-dcm#110152
* include $dicom-dcm#110153
