UZ Core ResearchSubject records the participation of a patient in a research study, such as a voluntary research group that a patient joins in the Patient Portal. The patient opens the group, gives consent to participate and answers the study questionnaire. If no answer excludes participation, the patient joins the group; otherwise the participation records that the patient is ineligible. The participant is usually a [UZ Core Patient](StructureDefinition-uz-core-patient.html), the consent is a [UZ Core Consent](StructureDefinition-uz-core-consent.html), and the study is a ResearchStudy. When the patient leaves the group, the same participation records the date of leaving.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each UZ Core ResearchSubject Must Have

Every ResearchSubject must carry a `status`, the `study` and the `subject` (all three are mandatory in base FHIR R5).

#### Each UZ Core ResearchSubject Must Support

- the `status` of the participation record (active while it is in use);
- the state of the participation in `progress.subjectState` (on-study / ineligible / off-study);
- the `period` of participation - the date the patient joined and the date the patient left;
- the `study` the patient participates in, a [UZ Core ResearchStudy](StructureDefinition-uz-core-researchstudy.html);
- the `subject` - usually the patient;
- the `consent` of the patient to participate.

### Building the JSON, step by step

The examples below go from a minimal participation to a patient who joins a voluntary research group and a patient who leaves it. Each example names this profile in `meta.profile`.

#### A minimal participation

The smallest valid ResearchSubject carries its `status`, the `study` and the `subject`:

```json
{
  "resourceType": "ResearchSubject",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchsubject"]
  },
  "status": "active",
  "study": { "reference": "ResearchStudy/example-voluntary-research-study" },
  "subject": { "reference": "Patient/example-salim" }
}
```

#### A patient joins a voluntary research group

The patient gives consent and answers the questionnaire, and no answer excludes participation. The participation records the state `on-study` in `progress`, the date of joining in `period.start` and the consent. `status` stays `active`: it is the status of the record, and the course of participation is in `progress.subjectState`. If an answer excludes participation, `progress.subjectState` is `ineligible`, `period` is not filled, the answers are kept and the consent becomes inactive:

```json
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
    },
    "startDate": "2026-12-09"
  }],
  "period": { "start": "2026-12-09" },
  "study": { "reference": "ResearchStudy/example-voluntary-research-study" },
  "subject": { "reference": "Patient/example-salim" },
  "consent": [{ "reference": "Consent/example-research-consent" }]
}
```

#### A patient leaves the group

When the patient leaves, the same ResearchSubject is updated: the `on-study` entry in `progress` gets an `endDate`, a new `progress` entry records `off-study`, and `period.end` keeps the date of leaving. The consent becomes inactive in its own Consent resource:

```json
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
    },
    "startDate": "2026-12-09",
    "endDate": "2026-12-15"
  }, {
    "type": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state-type",
        "code": "Enrollment"
      }]
    },
    "subjectState": {
      "coding": [{
        "system": "http://terminology.hl7.org/CodeSystem/research-subject-state",
        "code": "off-study"
      }]
    },
    "startDate": "2026-12-15"
  }],
  "period": { "start": "2026-12-09", "end": "2026-12-15" },
  "study": { "reference": "ResearchStudy/example-voluntary-research-study" },
  "subject": { "reference": "Patient/example-salim" },
  "consent": [{ "reference": "Consent/example-research-consent-inactive" }]
}
```

The complete examples are the [joined](ResearchSubject-example-research-subject-on-study.html), [ineligible](ResearchSubject-example-research-subject-ineligible.html) and [off-study](ResearchSubject-example-research-subject-off-study.html) participations, and the research participation consents [given](Consent-example-research-consent.html), [after leaving](Consent-example-research-consent-inactive.html) and [of the ineligible patient](Consent-example-research-consent-ineligible.html).

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
