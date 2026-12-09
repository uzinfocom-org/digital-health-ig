### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](api-access.html#security). `[base]` is the [FHIR server base URL](api-access.html#endpoints); `|` separates a code system from its code and must be URL-encoded as `%7C`.

**Read by server id**

```
GET [base]/ResearchStudy/[id]
```

**Search studies**

```
GET [base]/ResearchStudy?status=active
GET [base]/ResearchStudy?identifier=[system]%7C[value]
```

The first query lists the studies the Patient Portal shows to patients.

**Create**

```
POST [base]/ResearchStudy
{
  "resourceType": "ResearchStudy",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchstudy"]
  },
  "language": "uz",
  "title": "[study name]",
  "status": "active",
  "description": "[who the study is for and what participation gives]",
  "relatedArtifact": [{
    "type": "depends-on",
    "resource": "[questionnaire url]|[version]"
  }, {
    "type": "depends-on",
    "resourceReference": { "reference": "DocumentReference/[id]" }
  }]
}
```

**Update** (for example, to correct the description): send the complete resource with `PUT [base]/ResearchStudy/[id]` and add an `If-Match` header carrying the version you read, so a concurrent change is not overwritten.

ResearchStudy is not yet listed in the [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html); the searches above use standard FHIR R5 search parameters.

### Related

- [UZ Core Questionnaire](StructureDefinition-uz-core-questionnaire.html)
- [How to read this guide](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [General guidance](general-guidance.html)
