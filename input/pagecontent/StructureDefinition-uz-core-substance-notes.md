### Quick Start

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](api-access.html#security). `[base]` is the [FHIR server base URL](api-access.html#endpoints); `|` separates a code system from its value and must be URL-encoded as `%7C`.

**Read a substance by server id, and its earlier versions**

```
GET [base]/Substance/[id]
GET [base]/Substance/[id]/_history
```

**Search**

```
GET [base]/Substance?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample%7C247-1
GET [base]/Substance?code=http://snomed.info/sct%7C226863004
GET [base]/Substance?category=food&status=active
```

**Record a sample**

```
POST [base]/Substance
{
  "resourceType": "Substance",
  "meta": { "profile": [ "https://dhp.uz/fhir/core/StructureDefinition/uz-core-substance" ] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample", "value": "..." } ],
  "instance": true,
  "status": "active",
  "code": { "concept": { "coding": [ { "system": "http://snomed.info/sct", "code": "..." } ], "text": "..." } },
  ...
}
```

**Update an existing substance** (e.g. set `status` to `entered-in-error` when the sampling act is deleted)

```
PUT [base]/Substance/[id]
If-Match: W/"3"   # the ETag from your last read; 412 if it changed since
{
  "resourceType": "Substance",
  "id": "[id]",
  "meta": { "profile": [ "https://dhp.uz/fhir/core/StructureDefinition/uz-core-substance" ] },
  "instance": true,
  "status": "entered-in-error",
  ...
}
```

Substance is not yet listed in the [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html); the searches above use standard FHIR R5 search parameters.

### Related

- [UZ Core Specimen](StructureDefinition-uz-core-specimen.html) &middot; [UZ Core Organization](StructureDefinition-uz-core-organization.html)
- [Workflows](workflows.html)
- [How to read this guide](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [General guidance](general-guidance.html)
