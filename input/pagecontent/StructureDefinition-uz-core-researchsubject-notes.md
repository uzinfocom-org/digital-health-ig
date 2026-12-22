### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](api-access.html#security). `[base]` is the [FHIR server base URL](api-access.html#endpoints); `|` separates a code system from its code and must be URL-encoded as `%7C`.

**Read by server id**

```
GET [base]/ResearchSubject/[id]
```

**Search participations**

```
GET [base]/ResearchSubject?subject=Patient/[id]
GET [base]/ResearchSubject?study=ResearchStudy/[id]
```

The first query lists the research groups a patient participates in, as the Patient Portal shows them; the second lists the participants of a study.

**Create**

```
POST [base]/ResearchSubject
{
  "resourceType": "ResearchSubject",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchsubject"]
  },
  "status": "active",
  "progress": [{
    "type": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state-type",
        "code": "Enrollment"
      }]
    },
    "subjectState": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state",
        "code": "on-study"
      }]
    }
  }],
  "period": { "start": "2026-12-09" },
  "study": { "reference": "ResearchStudy/[id]" },
  "subject": { "reference": "Patient/[id]" },
  "consent": [{ "reference": "Consent/[id]" }]
}
```

**Update** (for example, when the patient leaves the group): send the complete resource with `PUT [base]/ResearchSubject/[id]`, give the `on-study` entry in `progress` an `endDate`, add a new `progress` entry with `subjectState` `off-study`, set `period.end` to the date of leaving, and add an `If-Match` header carrying the version you read, so a concurrent change is not overwritten.

ResearchSubject is not yet listed in the [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html); the searches above use standard FHIR R5 search parameters.

### Related

- [UZ Core Patient](StructureDefinition-uz-core-patient.html) &middot; [UZ Core Consent](StructureDefinition-uz-core-consent.html)
- [How to read this guide](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [General guidance](general-guidance.html)
