### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](api-access.html#security). `[base]` is the [FHIR server base URL](api-access.html#endpoints); `|` separates a code system from its code and must be URL-encoded as `%7C`.

**Read by server id**

```
GET [base]/Appointment/[id]
```

**Search for appointments**

```
GET [base]/Appointment?identifier=https://dhp.uz/fhir/core/sid/doc/uz/appointment%7Cdmed-6004649
GET [base]/Appointment?patient=Patient/[id]&status=booked&date=ge2026-11-02
GET [base]/Appointment?practitioner=PractitionerRole/[id]&date=ge2026-11-02&date=lt2026-11-03
GET [base]/Appointment?slot=Slot/[id]
```

The second query finds a patient's upcoming booked appointments; the third lists one practitioner's appointments for a day.

**Create**

```
POST [base]/Appointment
{
  "resourceType": "Appointment",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-appointment"]
  },
  "status": "booked",
  "start": "2026-11-02T09:30:00+05:00",
  "end": "2026-11-02T10:00:00+05:00",
  "slot": [{ "reference": "Slot/[id]" }],
  "subject": { "reference": "Patient/[id]" },
  "participant": [{
    "actor": { "reference": "Patient/[id]" },
    "status": "accepted"
  }]
}
```

**Update** (for example, to cancel an appointment): send the complete resource with `PUT [base]/Appointment/[id]`, set `status` to `cancelled` with a `cancellationReason` and `cancellationDate`, and add an `If-Match` header carrying the version you read.

See the [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html#Appointment1-4) for the full list of supported search parameters.

### Related

- [UZ Core Slot](StructureDefinition-uz-core-slot.html) &middot; [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) &middot; [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html)
- [Patient journey workflow](workflow-patient-journey.html) &middot; [Must Support](must-support.html) &middot; [General guidance](general-guidance.html)
