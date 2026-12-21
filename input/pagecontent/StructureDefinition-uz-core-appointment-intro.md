UZ Core Appointment represents a planned interaction between a patient and healthcare participants, such as an outpatient consultation booked with a general practitioner. An appointment can take one or more [UZ Core Slot](StructureDefinition-uz-core-slot.html)s through `slot`, and the [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) that records the visit once it happens points back to it through `Encounter.appointment`.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each UZ Core Appointment Must Have

An Appointment must have a `status` and at least one `participant`, each participant with its own `status`; these requirements come from the base resource.

#### Each UZ Core Appointment Must Support

- the appointment identifier (source system and appointment ID in it) and status (proposed / pending / booked / arrived / fulfilled / cancelled / noshow / entered-in-error / checked-in / waitlist);
- the reason for cancelling and when the appointment was cancelled;
- the class, service category, specialty and appointment type;
- the reason for the appointment, its priority and description;
- the appointment it replaces, its start and end times, and duration;
- the slots it takes and when it was created;
- the patient or group and the participants, with their roles, periods and actors.

Each appointment is booked on its own: booking systems in Uzbekistan do not create recurring series, so a course of visits is a set of separate appointments.

### Building the JSON, step by step

The examples below go from a minimal appointment to a booked consultation and a cancelled one. Each example names this profile in `meta.profile`.

#### A minimal appointment

The smallest valid Appointment has a `status` and one `participant` with its own `status`. A booked appointment also says when it takes place: `start` and `end` are `instant`s, so they always carry seconds and a time zone offset, `+05:00` in Uzbekistan:

```json
{
  "resourceType": "Appointment",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-appointment"]
  },
  "status": "booked",
  "start": "2026-11-02T09:00:00+05:00",
  "end": "2026-11-02T09:30:00+05:00",
  "subject": { "reference": "Patient/example-patient" },
  "participant": [{
    "actor": { "reference": "Patient/example-patient" },
    "status": "accepted"
  }]
}
```

#### A booked consultation

A booked appointment carries its [appointment identifier](NamingSystem-uzb-appointment-identifier.html) (see [below](#identifier-slices)) - the source system's name and the appointment's ID in it, such as `dmed-6004649` - and says what kind of visit it is: the `class` from the encounter classes, the `serviceCategory` from the TXMK service categories, the `specialty` from the profession specializations and the HL7 v2 `appointmentType`. `slot` points to the [UZ Core Slot](StructureDefinition-uz-core-slot.html) it takes in the practitioner's schedule, and the practitioner takes part through their PractitionerRole. `reason` is a `CodeableReference`: it can carry a code, a reference to the patient's condition, or both. The displays of the local codes are in Uzbek, so the resource sets `language` to `uz`:

```json
{
  "resourceType": "Appointment",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-appointment"]
  },
  "language": "uz",
  "identifier": [{ "system": "https://dhp.uz/fhir/core/sid/doc/uz/appointment", "value": "dmed-6004649" }],
  "status": "booked",
  "class": [{
    "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/v3-ActCode", "code": "AMB" }]
  }],
  "serviceCategory": [{
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/txmk-cs",
      "code": "A01",
      "display": "Shifokor qabullari va konsultatsiyalari"
    }]
  }],
  "specialty": [{
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/profession-specialization-cs",
      "code": "394814009",
      "display": "Umumiy amaliyot"
    }]
  }],
  "appointmentType": {
    "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/v2-0276", "code": "FOLLOWUP" }]
  },
  "reason": [{
    "reference": { "reference": "Condition/example-headache" }
  }],
  "start": "2026-11-02T09:30:00+05:00",
  "end": "2026-11-02T10:00:00+05:00",
  "minutesDuration": 30,
  "slot": [{ "reference": "Slot/example-slot-busy" }],
  "subject": { "reference": "Patient/example-patient" },
  "participant": [
    {
      "actor": { "reference": "Patient/example-patient" },
      "status": "accepted"
    },
    {
      "type": [{
        "coding": [{ "system": "http://terminology.hl7.org/CodeSystem/v3-ParticipationType", "code": "ATND" }]
      }],
      "actor": { "reference": "PractitionerRole/example-general-practitioner-role" },
      "status": "accepted"
    }
  ]
}
```

#### A cancelled appointment

When an appointment is cancelled, its `status` becomes `cancelled`, `cancellationDate` says when, and `cancellationReason` says why, using the national appointment cancellation reasons:

```json
{
  "resourceType": "Appointment",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-appointment"]
  },
  "status": "cancelled",
  "cancellationReason": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/appointment-cancellation-reason-cs",
      "code": "apcan-0001-00002"
    }]
  },
  "start": "2026-11-02T09:00:00+05:00",
  "end": "2026-11-02T09:30:00+05:00",
  "cancellationDate": "2026-11-01T09:00:00+05:00",
  "subject": { "reference": "Patient/example-patient" },
  "participant": [{
    "actor": { "reference": "Patient/example-patient" },
    "status": "accepted"
  }]
}
```

#### The appointment identifier {#identifier-slices}

`identifier` is sliced by its `system` URI, so the system must match exactly:

| Identifier | `system` | Issued by |
|---|---|---|
| [Appointment identifier](NamingSystem-uzb-appointment-identifier.html) | `https://dhp.uz/fhir/core/sid/doc/uz/appointment` | The converter that sends a medical information system's appointments to DHP |

The complete examples are the [booked appointment](Appointment-example-appointment.html) and the [cancelled appointment](Appointment-example-appointment-cancelled.html).

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
