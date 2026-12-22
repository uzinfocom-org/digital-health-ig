Profile: UZCoreDocumentReference
Parent: DocumentReference
Id: uz-core-documentreference
Title: "UZ Core DocumentReference"
Description: "Uzbekistan Core DocumentReference profile, used to reference a document of any kind and carry or point to its content, such as a patient's discharge summary in PDF or the versioned text of a consent that patients agree to"
* ^experimental = true
* ^status = #active

* version MS
* version ^short = "Version of the document, such as the version the system assigns to a consent text"

* status MS
* status from DocumentReferenceStatusVS (required)
* status ^short = "Status of the document reference, such as current for a document in use"

* type MS
* type ^short = "Kind of document, such as a LOINC document type"

* subject MS
* subject only Reference(UZCorePatient or UZCorePractitioner or UZCoreGroup or UZCoreDevice or UZCoreOrganization or UZCoreLocation)
* subject ^short = "Who or what the document is about, such as the patient"

* context only Reference(UZCoreEncounter or UZCoreEpisodeOfCare or UZCoreAppointment)

* relatesTo MS
* relatesTo ^short = "Other document this one relates to, such as the previous version it replaces"
* relatesTo.code MS
* relatesTo.code ^short = "How the documents relate, such as replaces for a new version"
* relatesTo.target MS
* relatesTo.target only Reference(UZCoreDocumentReference)
* relatesTo.target ^short = "The related document, such as the previous version"

* date MS
* date ^short = "When this document reference was created"

* author MS
* author only Reference(UZCorePractitioner or UZCorePractitionerRole or UZCoreOrganization or UZCoreDevice or UZCorePatient or UZCoreRelatedPerson or CareTeam)
* author ^short = "Who wrote the document"

* content MS
* content ^short = "Content of the document"
* content.attachment MS
* content.attachment ^short = "The document itself, inline in data or at a url"
* content.attachment.contentType MS
* content.attachment.contentType ^short = "Format of the document, such as application/pdf or text/plain"
* content.attachment.language MS
* content.attachment.language ^short = "Language of the document"
* content.attachment.data MS
* content.attachment.data ^short = "Content of the document in base64, such as the text of a consent"
* content.attachment.url MS
* content.attachment.url ^short = "Where the document can be downloaded, such as a PDF in a document store"
* content.attachment.title MS
* content.attachment.title ^short = "Title of the document"

Instance: example-consent-text-document
InstanceOf: UZCoreDocumentReference
Usage: #example
Title: "Example UZ Core DocumentReference - Research Consent Text"
Description: "Version 1.0.0 of the text of the consent to participate in a voluntary research group, which a manager enters in the PHR administration panel and a patient reads in the Patient Portal before joining. Version 1.1.0 has replaced it, so its status is superseded."
* language = #uz
* version = "1.0.0"
* status = #superseded
* type = $loinc#59284-0 "Consent Document"
* date = "2026-12-09T10:00:00+05:00"
* content[0].attachment.contentType = #text/plain
* content[0].attachment.language = #uz
* content[0].attachment.data = "TWVuIHRhZHFpcW90ZGEgaXNodGlyb2sgZXRpc2hnYSByb3ppbWFuLg=="
* content[0].attachment.title = "Ishtirok etishga rozilik matni"

Instance: example-consent-text-document-v2
InstanceOf: UZCoreDocumentReference
Usage: #example
Title: "Example UZ Core DocumentReference - Research Consent Text, New Version"
Description: "Version 1.1.0 of the text of the consent to participate in a voluntary research group, which replaces version 1.0.0. Patients who agreed to version 1.0.0 keep their Consent pointing to that version."
* language = #uz
* version = "1.1.0"
* status = #current
* type = $loinc#59284-0 "Consent Document"
* relatesTo[0].code = $document-relationship-type#replaces
* relatesTo[0].target = Reference(DocumentReference/example-consent-text-document)
* date = "2026-12-20T10:00:00+05:00"
* content[0].attachment.contentType = #text/plain
* content[0].attachment.language = #uz
* content[0].attachment.data = "TWVuIHRhZHFpcW90ZGEgaXh0aXlvcml5IGlzaHRpcm9rIGV0aXNoZ2Egcm96aW1hbi4="
* content[0].attachment.title = "Ishtirok etishga rozilik matni"

Instance: example-discharge-summary-document
InstanceOf: UZCoreDocumentReference
Usage: #example
Title: "Example UZ Core DocumentReference - Discharge Summary"
Description: "Salim's discharge summary in PDF, written by the internist who treated him during his hospital stay and kept in a document store."
* language = #uz
* status = #current
* type = $loinc#18842-5 "Discharge Summary"
* subject = Reference(Patient/example-salim)
* context = Reference(Encounter/example-salim-inpatient-encounter)
* date = "2026-12-12T15:30:00+05:00"
* author = Reference(PractitionerRole/example-hospital-internist-role)
* content[0].attachment.contentType = #application/pdf
* content[0].attachment.language = #uz
* content[0].attachment.url = "https://example.uz/documents/discharge-summary-salim.pdf"
* content[0].attachment.title = "Kasalxonadan chiqarish epikrizi"
