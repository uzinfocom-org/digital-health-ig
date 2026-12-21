UZ Core DocumentReference references a document of any kind and carries its content inline or points to where it can be downloaded, such as a patient's discharge summary in PDF or the text of a consent that patients agree to. [UZ Core Provenance](StructureDefinition-uz-core-provenance.html) can record who signed a document, and [UZ Core DiagnosticReport](StructureDefinition-uz-core-diagnostic-report.html) can link images through `media`.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each UZ Core DocumentReference Must Have

Every DocumentReference must carry a `status` and at least one `content` with its `attachment` (mandatory in base FHIR R5).

#### Each UZ Core DocumentReference Must Support

- the `version` of the document (for a consent text, the version the system assigns);
- the `status` (current / superseded / entered-in-error);
- the previous version a new version replaces, in `relatesTo` with the code `replaces` and the `target`;
- the kind of document in `type`, such as a LOINC document type (discharge summary, consent document);
- who or what the document is about in `subject` (usually the patient);
- when the document reference was created (`date`) and who wrote the document (`author`);
- the document in `content.attachment` - its format (`contentType`), `language`, the content inline in `data` or a link in `url`, and the `title`.

### Building the JSON, step by step

The examples below go from a minimal document reference to a patient's document and a versioned consent text. Each example names this profile in `meta.profile`.

#### A minimal document reference

The smallest valid DocumentReference carries its `status` and an `attachment`:

```json
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "status": "current",
  "content": [{
    "attachment": { "contentType": "text/plain", "title": "Hujjat" }
  }]
}
```

#### A patient's document

A discharge summary names its kind in `type` with a LOINC code, the patient in `subject`, the hospital stay it summarises in `context` and the doctor who treated the patient in `author`. The PDF stays in a document store, and `attachment.url` points to it:

```json
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "language": "uz",
  "status": "current",
  "type": {
    "coding": [{ "system": "http://loinc.org", "code": "18842-5", "display": "Discharge Summary" }]
  },
  "subject": { "reference": "Patient/example-salim" },
  "context": [{ "reference": "Encounter/example-salim-inpatient-encounter" }],
  "date": "2026-12-12T15:30:00+05:00",
  "author": [{ "reference": "PractitionerRole/example-hospital-internist-role" }],
  "content": [{
    "attachment": {
      "contentType": "application/pdf",
      "language": "uz",
      "url": "https://example.uz/documents/discharge-summary-salim.pdf",
      "title": "Kasalxonadan chiqarish epikrizi"
    }
  }]
}
```

#### A versioned consent text

A consent text, such as the consent to join a voluntary research group, is not about one patient, so it has no `subject`. A manager enters the text in the PHR administration panel and the system assigns it a `version`. A patient reads the text in the Patient Portal and taps "agree", and the patient's [UZ Core Consent](StructureDefinition-uz-core-consent.html) points to that version in `policyText`. There is no separate signed form, so the Consent does not use `sourceReference`. The DocumentReference carries the text itself in `attachment.data`, encoded in base64. This text reads "Men tadqiqotda ishtirok etishga roziman.". The text is in Uzbek, so both the resource and the attachment set `language` to `uz`:

```json
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "language": "uz",
  "version": "1.0.0",
  "status": "current",
  "type": {
    "coding": [{ "system": "http://loinc.org", "code": "59284-0", "display": "Consent Document" }]
  },
  "date": "2026-12-09T10:00:00+05:00",
  "content": [{
    "attachment": {
      "contentType": "text/plain",
      "language": "uz",
      "data": "TWVuIHRhZHFpcW90ZGEgaXNodGlyb2sgZXRpc2hnYSByb3ppbWFuLg==",
      "title": "Ishtirok etishga rozilik matni"
    }
  }]
}
```

#### A new version of the consent text

When the manager changes the text, the system creates a new DocumentReference with the next `version` instead of updating the old one, so each patient's Consent keeps pointing to the text that patient read. The new version names the one it replaces in `relatesTo` with the code `replaces`, and the old version's `status` becomes `superseded`. This text reads "Men tadqiqotda ixtiyoriy ishtirok etishga roziman.":

```json
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "language": "uz",
  "version": "1.1.0",
  "status": "current",
  "type": {
    "coding": [{ "system": "http://loinc.org", "code": "59284-0", "display": "Consent Document" }]
  },
  "relatesTo": [{
    "code": {
      "coding": [{ "system": "http://hl7.org/fhir/document-relationship-type", "code": "replaces" }]
    },
    "target": { "reference": "DocumentReference/example-consent-text-document" }
  }],
  "date": "2026-12-20T10:00:00+05:00",
  "content": [{
    "attachment": {
      "contentType": "text/plain",
      "language": "uz",
      "data": "TWVuIHRhZHFpcW90ZGEgaXh0aXlvcml5IGlzaHRpcm9rIGV0aXNoZ2Egcm96aW1hbi4=",
      "title": "Ishtirok etishga rozilik matni"
    }
  }]
}
```

The complete examples are the [discharge summary](DocumentReference-example-discharge-summary-document.html), the research consent text in [version 1.0.0](DocumentReference-example-consent-text-document.html) and [version 1.1.0](DocumentReference-example-consent-text-document-v2.html), and the [Consent](Consent-example-research-consent-text-agreed.html) that points to version 1.0.0 in `policyText`.

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
