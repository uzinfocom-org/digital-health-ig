UZ Core DocumentReference references a document and carries its content, such as the versioned text of the consent to participate in a voluntary research group. A manager enters the consent text in the PHR administration panel, and the system assigns it a version. A patient reads the text in the Patient Portal before joining the group, and the patient's [UZ Core Consent](StructureDefinition-uz-core-consent.html) points to the version that was read.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each UZ Core DocumentReference Must Have

Every DocumentReference must carry a `status` and at least one `content` with its `attachment` (mandatory in base FHIR R5).

#### Each UZ Core DocumentReference Must Support

- the `version` of the document (for a consent text, the version the system assigns);
- the `status` (current / superseded / entered-in-error);
- the document in `content.attachment` - its format (`contentType`), `language`, the content in `data` and the `title`.

### Building the JSON, step by step

The examples below go from a minimal document reference to a versioned consent text. Each example names this profile in `meta.profile`.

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

#### A versioned consent text

The consent text carries its `version` and the text itself in `attachment.data`, encoded in base64. This text reads «Men tadqiqotda ishtirok etishga roziman.». The text is in Uzbek, so both the resource and the attachment set `language` to `uz`:

```json
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "language": "uz",
  "version": "1",
  "status": "current",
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

The complete FSH example is the [research consent text](DocumentReference-example-consent-text-document.html).

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
