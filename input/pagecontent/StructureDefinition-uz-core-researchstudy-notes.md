### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](api-access.html#security). `[base]` is the [FHIR server base URL](api-access.html#endpoints); `|` separates a code system from its code and must be URL-encoded as `%7C`.

**Read by server id**

```
GET [base]/ResearchStudy/[id]
```

**Search studies**

```
GET [base]/ResearchStudy?status=active&progress-state=http://hl7.org/fhir/research-study-status%7Crecruiting
GET [base]/ResearchStudy?identifier=[system]%7C[value]
```

The first query lists the studies the Patient Portal shows to patients: active and recruiting. It uses the UZ Core search parameter [progress-state](SearchParameter-uz-core-researchstudy-progress-state.html), because base FHIR R5 searches `progressStatus.state` only in composite parameters, such as `progress-status-state-actual`. The parameter matches only the current recruitment state (the entry with `actual` = `true` and no `period.end`), so studies that recruited earlier and are now closed are not returned.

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
  "progressStatus": [{
    "state": {
      "coding": [{
        "system": "http://hl7.org/fhir/research-study-status",
        "code": "recruiting"
      }]
    },
    "actual": true,
    "period": { "start": "[date recruitment opened]" }
  }],
  "descriptionSummary": "[who the study is for and what participation gives]",
  "relatedArtifact": [{
    "type": "depends-on",
    "classifier": [{
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/research-study-artifact-cs",
        "code": "questionnaire"
      }]
    }],
    "resource": "[questionnaire url]|[version]"
  }, {
    "type": "depends-on",
    "classifier": [{
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/research-study-artifact-cs",
        "code": "consent-text"
      }]
    }],
    "resourceReference": { "reference": "DocumentReference/[id]" }
  }]
}
```

**Update** (for example, to correct the description): send the complete resource with `PUT [base]/ResearchStudy/[id]` and add an `If-Match` header carrying the version you read, so a concurrent change is not overwritten.

**Close recruitment**: read the study, set `period.end` on the current `recruiting` entry of `progressStatus`, add a `closed-to-accrual` entry with `actual` = `true` and `period.start`, and send the complete resource with `PUT` and `If-Match` as above.

ResearchStudy is not yet listed in the [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html); the searches above use standard FHIR R5 search parameters and the UZ Core search parameter `progress-state`.

### Related

- [UZ Core Questionnaire](StructureDefinition-uz-core-questionnaire.html)
- [How to read this guide](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [General guidance](general-guidance.html)
