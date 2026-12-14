UZ Core Flag records a prospective warning or notification about a [UZ Core Patient](StructureDefinition-uz-core-patient.html) that users of the Digital Health Platform should be aware of when dealing with that patient. The flag code currently covers blood donation eligibility: whether the patient may donate blood or is under a temporary or permanent medical deferral. A flag can be linked to the [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) in which it was raised and to its author.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each UZ Core Flag Must Have

Every Flag must carry a `status`, a `code` saying what the flag is about, and a `subject` (the patient) - all three are mandatory in base FHIR R5.

#### Each UZ Core Flag Must Support

- a business `identifier` with its `system`, when the source system assigns one;
- the `status` of the flag (active / inactive / entered-in-error) - it describes the flag itself, not what the flag records, so a medical deferral that still applies is an `active` flag;
- the `code` - what the flag is about (eligible for blood donation / temporary or permanent medical deferral);
- the `subject` - the patient the flag is about;
- the `statusReason` extension - why the flag has its current status, such as the justification for lifting a deferral.

The `category` (administrative, clinical and so on), the `period` the flag applies to, the [Encounter](StructureDefinition-uz-core-encounter.html) in which it was raised and its `author` ([Practitioner](StructureDefinition-uz-core-practitioner.html), [PractitionerRole](StructureDefinition-uz-core-practitioner-role.html), [Organization](StructureDefinition-uz-core-organization.html), [Device](StructureDefinition-uz-core-device.html), [Patient](StructureDefinition-uz-core-patient.html) or [RelatedPerson](StructureDefinition-uz-core-relatedperson.html)) are optional; send them when known.

### Building the JSON, step by step

The examples below go from a minimal blood donation decision to one patient's earlier eligibility flag and the medical deferral that replaced it, and then to lifting a deferral early. Each example names this profile in `meta.profile`.

#### The smallest Flag you should send

A minimal Flag needs its status, the blood donation eligibility decision and the patient. The decision code comes from the local blood donor eligibility code system, so its display is in Uzbek and the resource sets `language` to `uz`:

```json
{
  "resourceType": "Flag",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-flag"]
  },
  "language": "uz",
  "status": "active",
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/blood-donor-eligibility-cs",
      "code": "blood-donation-eligible",
      "display": "Qon donorligiga ruxsat berilgan"
    }]
  },
  "subject": { "reference": "Patient/example-nodira" }
}
```

#### An earlier eligibility decision

Add the HL7 flag category, the period and the author. HL7 category codes keep their original system. This flag is `inactive`: it stopped applying when the deferral below was recorded, and `period.end` holds that time. An active flag leaves `period.end` empty, unless it is a temporary deferral:

```json
{
  "resourceType": "Flag",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-flag"]
  },
  "language": "uz",
  "status": "inactive",
  "category": [{
    "coding": [{
      "system": "http://terminology.hl7.org/CodeSystem/flag-category",
      "code": "admin"
    }]
  }],
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/blood-donor-eligibility-cs",
      "code": "blood-donation-eligible",
      "display": "Qon donorligiga ruxsat berilgan"
    }]
  },
  "subject": { "reference": "Patient/example-salim" },
  "period": {
    "start": "2026-10-12T10:00:00+05:00",
    "end": "2026-11-09T09:00:00+05:00"
  },
  "author": { "reference": "Practitioner/example-practitioner" }
}
```

#### A medical deferral

A medical deferral is temporary or permanent. A temporary deferral uses `blood-donation-deferred-temporary` and sets `period.end` to when it ends; the flag stays `active` until then, so read `period.end` together with `status` to tell whether it still applies. A permanent deferral uses `blood-donation-deferred-permanent` and has no `period.end` while it applies. To lift either one early, set `status` to `inactive` and `period.end` to the time it was lifted:

```json
{
  "resourceType": "Flag",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-flag"]
  },
  "language": "uz",
  "status": "active",
  "category": [{
    "coding": [{
      "system": "http://terminology.hl7.org/CodeSystem/flag-category",
      "code": "clinical"
    }]
  }],
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/blood-donor-eligibility-cs",
      "code": "blood-donation-deferred-temporary",
      "display": "Tibbiy sabablarga ko'ra qon donorligidan vaqtincha chetlatilgan"
    }]
  },
  "subject": { "reference": "Patient/example-salim" },
  "period": {
    "start": "2026-11-09T09:00:00+05:00",
    "end": "2027-05-09T09:00:00+05:00"
  },
  "author": { "reference": "Practitioner/example-practitioner" }
}
```

#### Lifting a deferral early

The flag keeps its `author`, the practitioner who recorded the deferral, and has no element for who lifted it. Put the justification the practitioner entered in the [workflow-statusReason](https://hl7.org/fhir/extensions/StructureDefinition-workflow-statusReason.html) extension as `valueCodeableConcept.text`, and record who lifted the deferral and when in a [UZ Core Provenance](StructureDefinition-uz-core-provenance.html) whose `target` is the flag, with `activity` = `amend` and that practitioner's PractitionerRole in `agent.who`, as in the [lifted deferral Provenance](Provenance-example-flag-amendment-provenance.html).

This temporary deferral was lifted before its planned end, so its `period.end` is the time it was lifted:

```json
{
  "resourceType": "Flag",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-flag"]
  },
  "language": "uz",
  "extension": [{
    "url": "http://hl7.org/fhir/StructureDefinition/workflow-statusReason",
    "valueCodeableConcept": {
      "text": "Takroriy tekshiruvda gemoglobin darajasi me'yorga qaytdi, donorlikka qarshi ko'rsatma yo'q."
    }
  }],
  "status": "inactive",
  "category": [{
    "coding": [{
      "system": "http://terminology.hl7.org/CodeSystem/flag-category",
      "code": "clinical"
    }]
  }],
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/blood-donor-eligibility-cs",
      "code": "blood-donation-deferred-temporary",
      "display": "Tibbiy sabablarga ko'ra qon donorligidan vaqtincha chetlatilgan"
    }]
  },
  "subject": { "reference": "Patient/example-nodira" },
  "period": {
    "start": "2026-11-02T10:00:00+05:00",
    "end": "2026-12-10T11:30:00+05:00"
  },
  "author": { "reference": "Practitioner/example-practitioner" }
}
```

The complete FSH examples are the [minimal flag](Flag-example-donation-minimal-flag.html), the [eligible donor flag](Flag-example-donation-eligible-flag.html), the [temporary medical deferral flag](Flag-example-donation-deferred-flag.html) and the [lifted medical deferral flag](Flag-example-donation-deferral-lifted-flag.html).

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
