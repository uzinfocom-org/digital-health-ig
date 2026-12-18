UZ Core ResearchStudy describes a research study that patients can take part in, such as a voluntary research group. A manager creates the group in the PHR administration panel: the name, a short description of who the study is for and what participation gives, the versioned text of the consent to participate and the study questionnaire. Active studies that are recruiting are shown to patients in the Patient Portal. A patient who gives consent and answers the questionnaire becomes a participant, recorded as a ResearchSubject; the questionnaire is a [UZ Core Questionnaire](StructureDefinition-uz-core-questionnaire.html) and the consent text is a DocumentReference.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each UZ Core ResearchStudy Must Have

Every ResearchStudy must carry a `status` (mandatory in base FHIR R5).

#### Each UZ Core ResearchStudy Must Support

- the `title` of the study that patients see, with Russian and Karakalpak translations in the `translation` extension;
- the `status` of the study (active studies are shown to patients);
- the recruitment state as a timeline in `progressStatus`: each entry has a `state`, `actual` = `true` and a `period`; the current state is the entry with `actual` = `true` and no `period.end` (see [Recruitment state](#recruitment-state));
- the short description patients see in `descriptionSummary` - who the study is for and what participation gives, with translations in the `translation` extension; `description` is optional and holds a full description, such as a study abstract;
- the artifacts the study uses in `relatedArtifact`, such as the study questionnaire by its canonical URL and version and the consent text by a reference, each marked with a `classifier`.

### Recruitment state {#recruitment-state}

The PHR administration panel sets two recruitment states. When a manager creates a study, it gets `status` = `active` and one `progressStatus` entry with `state` = `recruiting`, `actual` = `true` and `period.start`. When the manager closes recruitment, the panel sets `period.end` on the `recruiting` entry and adds a `closed-to-accrual` entry with `actual` = `true` and `period.start`; the Patient Portal then stops offering the study to new patients. `status` stays `active`. The PHR does not use the `active` or `enrolling-by-invitation` recruitment states or the `retired` status: every study is shown to all patients in the Patient Portal, so there are no invitation-only groups, and a manager can neither end nor delete a study, nor reopen recruitment once it is closed. `closed-to-accrual` is therefore the last state of a study. The [progress-state](SearchParameter-uz-core-researchstudy-progress-state.html) search parameter matches only the current entry, so a closed study is not found by `progress-state=recruiting`; see the [closed study example](ResearchStudy-example-closed-research-study.html).

### Consent text wording

Each wording of the consent text is its own DocumentReference with `type` LOINC `59284-0` "Consent Document", and it is never edited. When the manager changes the wording, a new DocumentReference is created with `relatesTo.code` = `replaces` pointing to the old one; the old one gets `status` = `superseded`, and both share the same `identifier` in the system `https://dhp.uz/fhir/core/sid/doc/uz/research-consent-text` ([research consent text identifier](NamingSystem-uzb-research-consent-text-number.html)), so a search by that identifier returns every wording. The study's `relatedArtifact` points to the current wording; patients who agreed to an earlier wording keep a reference to it. When a patient joins, the Patient Portal records the agreement as a [UZ Core Consent](StructureDefinition-uz-core-consent.html) whose `policyText` points to the exact wording the patient read, and the patient's ResearchSubject points to that Consent in `consent`. When the patient leaves the study or an answer rules the patient out, the Consent becomes `inactive`. See the [first wording](DocumentReference-example-research-consent-text.html) and the [current wording](DocumentReference-example-research-consent-text-v2.html).

### Building the JSON, step by step

The examples below go from a minimal study to a voluntary research group with its questionnaire and consent text. Each example names this profile in `meta.profile`.

#### A minimal study

The smallest valid ResearchStudy carries its `status`:

```json
{
  "resourceType": "ResearchStudy",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchstudy"]
  },
  "status": "active"
}
```

#### A voluntary research group

A manager gives the group a `title` and a short `descriptionSummary`, sets the recruitment state `recruiting` in `progressStatus` with `actual` = `true` and the start date and links the questionnaire and the consent text in `relatedArtifact`. The questionnaire is a canonical resource, so it goes in `resource` as `url|version`; the consent text is a DocumentReference, so it goes in `resourceReference`. Both have the type `depends-on`: a patient cannot join without the consent text and the questionnaire. A `classifier` from [research study artifact](CodeSystem-research-study-artifact-cs.html) says which is which, `questionnaire` or `consent-text`, so a client does not have to read each artifact to tell them apart. The text is in Uzbek, so the resource sets `language` to `uz`:

```json
{
  "resourceType": "ResearchStudy",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-researchstudy"]
  },
  "language": "uz",
  "title": "Yurak-qon tomir kasalliklari tadqiqoti",
  "status": "active",
  "progressStatus": [{
    "state": {
      "coding": [{
        "system": "http://hl7.org/fhir/research-study-status",
        "code": "recruiting"
      }]
    },
    "actual": true,
    "period": { "start": "2026-12-01" }
  }],
  "descriptionSummary": "Tadqiqot 40 yoshdan oshgan bemorlar uchun. Ishtirokchilar bepul tekshiruvdan o'tadi.",
  "relatedArtifact": [{
    "type": "depends-on",
    "classifier": [{
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/research-study-artifact-cs",
        "code": "questionnaire"
      }]
    }],
    "display": "Tadqiqot so'rovnomasi",
    "resource": "https://dhp.uz/fhir/core/Questionnaire/example-research-questionnaire|1.0.0"
  }, {
    "type": "depends-on",
    "classifier": [{
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/research-study-artifact-cs",
        "code": "consent-text"
      }]
    }],
    "display": "Ishtirok etishga rozilik matni",
    "resourceReference": { "reference": "DocumentReference/example-research-consent-text-v2" }
  }]
}
```

The complete examples are the [voluntary research group](ResearchStudy-example-voluntary-research-study.html), its [questionnaire](Questionnaire-example-research-questionnaire.html), the [current](DocumentReference-example-research-consent-text-v2.html) and [first](DocumentReference-example-research-consent-text.html) wording of its consent text, and a [study with recruitment closed](ResearchStudy-example-closed-research-study.html).

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
