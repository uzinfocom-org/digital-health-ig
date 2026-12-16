UZ Core ResearchStudy describes a research study that patients can take part in, such as a voluntary research group. A manager creates the group in the PHR administration panel: the name, a short description of who the study is for and what participation gives, the versioned text of the consent to participate and the study questionnaire. Active studies that are recruiting are shown to patients in the Patient Portal. A patient who gives consent and answers the questionnaire becomes a participant, recorded as a ResearchSubject; the questionnaire is a [UZ Core Questionnaire](StructureDefinition-uz-core-questionnaire.html) and the consent text is a DocumentReference.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each UZ Core ResearchStudy Must Have

Every ResearchStudy must carry a `status` (mandatory in base FHIR R5).

#### Each UZ Core ResearchStudy Must Support

- the `title` of the study that patients see;
- the `status` of the study (active studies are shown to patients);
- the recruitment state in `progressStatus.state`: `recruiting` while patients can join, `closed-to-accrual` when the study no longer accepts patients;
- the `description` - who the study is for and what participation gives;
- the artifacts the study uses in `relatedArtifact`, such as the study questionnaire by its canonical URL and version and the consent text by a reference, each marked with a `classifier`.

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

A manager gives the group a `title` and a `description`, sets the recruitment state `recruiting` in `progressStatus.state` and links the questionnaire and the consent text in `relatedArtifact`. The questionnaire is a canonical resource, so it goes in `resource` as `url|version`; the consent text is a DocumentReference, so it goes in `resourceReference`. Both have the type `depends-on`: a patient cannot join without the consent text and the questionnaire. A `classifier` from [research study artifact](CodeSystem-research-study-artifact-cs.html) says which is which, `questionnaire` or `consent-text`, so a client does not have to read each artifact to tell them apart. The text is in Uzbek, so the resource sets `language` to `uz`:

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
    }
  }],
  "description": "Tadqiqot 40 yoshdan oshgan bemorlar uchun. Ishtirokchilar bepul tekshiruvdan o'tadi.",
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
    "resourceReference": { "reference": "DocumentReference/example-research-consent-text" }
  }]
}
```

The complete examples are the [voluntary research group](ResearchStudy-example-voluntary-research-study.html), its [questionnaire](Questionnaire-example-research-questionnaire.html) and its [consent text](DocumentReference-example-research-consent-text.html).

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
