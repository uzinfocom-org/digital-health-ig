### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](api-access.html#security). `[base]` is the [FHIR server base URL](api-access.html#endpoints); `|` separates a code system from its code and must be URL-encoded as `%7C`.

**Read by server id**

```
GET [base]/DocumentReference/[id]
```

The Patient Portal reads the consent text this way before a patient joins a voluntary research group.

**Search documents**

```
GET [base]/DocumentReference?patient=Patient/[id]
GET [base]/DocumentReference?patient=Patient/[id]&type=http://loinc.org%7C18842-5
GET [base]/DocumentReference?type=http://loinc.org%7C59284-0&status=current
```

The second search finds a patient's discharge summaries, and the third finds the consent texts in use.

**Create**

```
POST [base]/DocumentReference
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
  "subject": { "reference": "Patient/[id]" },
  "date": "[dateTime]",
  "author": [{ "reference": "PractitionerRole/[id]" }],
  "content": [{
    "attachment": {
      "contentType": "application/pdf",
      "language": "uz",
      "url": "[url of the document]",
      "title": "[title]"
    }
  }]
}
```

**Update** (for example, to mark a document created by mistake): send the complete resource with `PUT [base]/DocumentReference/[id]`, set `status` to `entered-in-error`, and add an `If-Match` header carrying the version you read, so a concurrent change is not overwritten.

DocumentReference is not yet listed in the [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html); the searches above use standard FHIR R5 search parameters.

### Related

- [UZ Core Consent](StructureDefinition-uz-core-consent.html)
- [UZ Core DiagnosticReport](StructureDefinition-uz-core-diagnostic-report.html)
- [UZ Core Provenance](StructureDefinition-uz-core-provenance.html)
- [How to read this guide](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [General guidance](general-guidance.html)
