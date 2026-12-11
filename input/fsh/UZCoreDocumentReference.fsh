Profile: UZCoreDocumentReference
Parent: DocumentReference
Id: uz-core-documentreference
Title: "UZ Core DocumentReference"
Description: "Uzbekistan Core DocumentReference profile, used to reference a document and its content, such as the versioned text of the consent to participate in a voluntary research group that a patient reads in the Patient Portal"
* ^experimental = true
* ^status = #active

* version MS
* version ^short = "Version of the document, such as the version the system assigns to a consent text"

* status MS
* status from DocumentReferenceStatusVS (required)
* status ^short = "Status of the document reference, such as current for a document in use"

* content MS
* content ^short = "Content of the document"
* content.attachment MS
* content.attachment ^short = "The document itself"
* content.attachment.contentType MS
* content.attachment.contentType ^short = "Format of the document, such as text/plain for a consent text"
* content.attachment.language MS
* content.attachment.language ^short = "Language of the document"
* content.attachment.data MS
* content.attachment.data ^short = "Content of the document in base64, such as the text of a consent"
* content.attachment.title MS
* content.attachment.title ^short = "Title of the document"

Instance: example-consent-text-document
InstanceOf: UZCoreDocumentReference
Usage: #example
Title: "Example UZ Core DocumentReference - Research Consent Text"
Description: "Versioned text of the consent to participate in a voluntary research group, which a manager enters in the PHR administration panel and a patient reads in the Patient Portal before joining."
* language = #uz
* version = "1.0.0"
* status = #current
* content[0].attachment.contentType = #text/plain
* content[0].attachment.language = #uz
* content[0].attachment.data = "TWVuIHRhZHFpcW90ZGEgaXNodGlyb2sgZXRpc2hnYSByb3ppbWFuLg=="
* content[0].attachment.title = "Ishtirok etishga rozilik matni"
