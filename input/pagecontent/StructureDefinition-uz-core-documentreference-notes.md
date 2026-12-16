### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](api-access.html#security). `[base]` is the [FHIR server base URL](api-access.html#endpoints); `|` separates a code system from its code and must be URL-encoded as `%7C`.

**Read by server id**

```
GET [base]/DocumentReference/[id]
```

The Patient Portal reads the consent text this way before a patient joins a voluntary research group.

**Search documents**

```
GET [base]/DocumentReference?identifier=[system]%7C[value]
GET [base]/DocumentReference?status=current
```

**Create**

```
POST [base]/DocumentReference
{
  "resourceType": "DocumentReference",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-documentreference"]
  },
  "language": "uz",
  "version": "1.0.0",
  "status": "current",
  "content": [{
    "attachment": {
      "contentType": "text/plain",
      "language": "uz",
      "data": "[text in base64]",
      "title": "[title]"
    }
  }]
}
```

**Update** (for example, to mark a document created by mistake): send the complete resource with `PUT [base]/DocumentReference/[id]`, set `status` to `entered-in-error`, and add an `If-Match` header carrying the version you read, so a concurrent change is not overwritten.

DocumentReference is not yet listed in the [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html); the searches above use standard FHIR R5 search parameters.

### Related

- [UZ Core Consent](StructureDefinition-uz-core-consent.html)
- [How to read this guide](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [General guidance](general-guidance.html)
