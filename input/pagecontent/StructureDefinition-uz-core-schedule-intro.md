UZ Core Schedule represents the availability of practitioners, rooms, devices or services over a planning horizon, such as the schedule of a general practitioner's office offered for online booking. The schedule says whose time it is - its `actor`, for example a [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html), a room as a [UZ Core Location](StructureDefinition-uz-core-location.html), a [UZ Core Device](StructureDefinition-uz-core-device.html) or a [UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html). The schedule itself holds no times: each period that can be booked, or is busy or blocked, is a [UZ Core Slot](StructureDefinition-uz-core-slot.html) that points to the schedule through `Slot.schedule`.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each UZ Core Schedule Must Have

Every Schedule must carry at least one `actor` (mandatory in base FHIR R5) - whose availability it holds.

#### Each UZ Core Schedule Must Support

- the business `identifier` of the schedule, always with its `system`;
- `active` - whether the schedule is in use (false when it is no longer used);
- the broad category of the services offered in `serviceCategory` (for example, consultation, diagnostics or laboratory);
- the medical `specialty` needed for the services (for example, general medical practice or cardiology);
- the `name` of the schedule shown to users, in Uzbek, with Russian and Karakalpak forms in the `translation` extension;
- the `actor` - a patient, practitioner, practitioner role, care team, related person, device, healthcare service or room (Location);
- the `planningHorizon` - the period the schedule gives availability for;
- a free-text `comment`, in Uzbek, with Russian and Karakalpak forms in the `translation` extension.

### Building the JSON, step by step

The examples below go from a minimal schedule to the schedule of a general practitioner's office. Each example names this profile in `meta.profile`.

#### A minimal schedule

The smallest valid Schedule names its `actor`, here a practitioner role:

```json
{
  "resourceType": "Schedule",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-schedule"]
  },
  "actor": [{ "reference": "PractitionerRole/example-general-practitioner-role" }]
}
```

#### The schedule of a general practitioner's office

A schedule sent from a medical information system carries its `identifier` (see [below](#identifier-slices)). A schedule offered for booking tells a patient what can be booked in it: the `serviceCategory` from the TXMK service categories and the `specialty` from the profession specializations code system. It can hold more than one `actor` - here the practitioner role and the room. `planningHorizon` gives the period the schedule covers - a single day, or several weeks ahead when the practitioner's working hours are open for booking that far, here one working day; the bookable periods within it are Slots. The displays of the local codes and the `name` and `comment` are in Uzbek, so the resource sets `language` to `uz`, and the `translation` extension carries the Russian `name` and `comment`:

```json
{
  "resourceType": "Schedule",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-schedule"]
  },
  "language": "uz",
  "identifier": [
    { "system": "https://dhp.uz/fhir/core/sid/doc/uz/schedule", "value": "dmed-doctor-38059-20261102" }
  ],
  "active": true,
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
  "name": "Umumiy amaliyot kabineti jadvali",
  "_name": {
    "extension": [{
      "url": "http://hl7.org/fhir/StructureDefinition/translation",
      "extension": [
        { "url": "lang", "valueCode": "ru" },
        { "url": "content", "valueString": "Расписание кабинета общей практики" }
      ]
    }]
  },
  "actor": [
    { "reference": "PractitionerRole/example-general-practitioner-role" },
    { "reference": "Location/example-gp-office-room" }
  ],
  "planningHorizon": {
    "start": "2026-11-02T08:00:00+05:00",
    "end": "2026-11-02T18:00:00+05:00"
  },
  "comment": "Oldindan yozilish bo'yicha qabul",
  "_comment": {
    "extension": [{
      "url": "http://hl7.org/fhir/StructureDefinition/translation",
      "extension": [
        { "url": "lang", "valueCode": "ru" },
        { "url": "content", "valueString": "Приём по предварительной записи" }
      ]
    }]
  }
}
```

#### The schedule identifier {#identifier-slices}

`identifier` is sliced by its `system` URI, so the system must match exactly:

| Identifier | `system` | Issued by |
|---|---|---|
| [Schedule identifier](NamingSystem-uzb-schedule-identifier.html) | `https://dhp.uz/fhir/core/sid/doc/uz/schedule` | The converter that sends a medical information system's schedules to DHP |

The converter builds the identifier from the source system's name, the ID of the practitioner in that system and the day the schedule covers, so `dmed-doctor-38059-20261102` is the schedule of DMED doctor 38059 for 2 November 2026: DMED sends one schedule per practitioner per day. The source system's name at the start keeps the identifiers of different systems apart, so an identifier is unique nationwide.

The complete example is the [general practitioner's office schedule](Schedule-example-gp-schedule.html).

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
