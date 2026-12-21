UZ Core CareTeam records who participates in a patient's care and when. Other profiles reference the team, for example [CarePlan](StructureDefinition-uz-core-careplan.html), [Encounter](StructureDefinition-uz-core-encounter.html) and [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html). The patient is identified by `subject`.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](must-support.html)). Not all of them are required. Populate each Must Support element when you have the data and process it on receipt. The [formal views](#profile) give the exact cardinalities, types and terminology bindings.

#### Each UZ Core CareTeam Must Have

Every team has a `status` and a [patient](StructureDefinition-uz-core-patient.html) in `subject`. Each participant has a `member` reference and a `coveragePeriod` with a value in `start`. An extension explaining a missing date does not satisfy this requirement.

#### Each UZ Core CareTeam Must Support

- team status (`proposed`, `active`, `suspended`, `inactive`, `entered-in-error`)
- the patient in `subject` and the team's overall `period`
- participant references and their `coveragePeriod`, with an end date when known

### Participation on a given date {#participation}

Membership is active on a given date when the team status is `active` and that date falls within `participant.coveragePeriod` and within `CareTeam.period` when the team period is present. Both specified boundaries of a [FHIR Period](https://hl7.org/fhir/R5/datatypes-definitions.html#Period) are inclusive. With no participant `end`, membership runs from `start` while the team is active and within its applicable dates.

Under the planned DHP policy, active membership establishes a [treatment relationship](restricted-access.html#treatment-relationship) when the requester matches the `member` reference as follows.

- `Practitioner` matches that practitioner.
- `PractitionerRole` matches when the requester is the practitioner named in the role and is acting at the organization named in that role. A role without an `organization` provides no basis for access.
- `Organization` matches practitioners acting for that organization with a role that permits access.

`Patient`, `RelatedPerson` and nested `CareTeam` references can record other participants in care. DHP uses the three matches above to establish a treatment relationship through CareTeam. The applicable access policy determines which records and operations are available.

### Building the JSON, step by step {#building-the-json}

#### Record a proposed team

```json
{
  "resourceType": "CareTeam",
  "language": "uz",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-careteam"]
  },
  "status": "proposed",
  "subject": { "reference": "Patient/example-salim" }
}
```

A proposed team can be recorded before members are assigned. Use a `Patient` reference in `subject`.

#### Add a practitioner in their organization

```json
{
  "resourceType": "CareTeam",
  "language": "uz",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-careteam"]
  },
  "status": "active",
  "subject": { "reference": "Patient/example-salim" },
  "participant": [
    {
      "member": { "reference": "PractitionerRole/example-practitionerrole-freetext" },
      "coveragePeriod": { "start": "2026-11-20" }
    }
  ]
}
```

This active team has a member referenced by `PractitionerRole`. DHP uses the organization on that role. The member's period is open-ended.

#### Set the team period and record other members

```json
{
  "resourceType": "CareTeam",
  "language": "uz",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-careteam"]
  },
  "status": "active",
  "subject": { "reference": "Patient/example-salim" },
  "period": { "start": "2026-10-01", "end": "2026-12-31" },
  "participant": [
    {
      "member": { "reference": "PractitionerRole/example-practitionerrole-freetext" },
      "coveragePeriod": { "start": "2026-11-20" }
    },
    {
      "member": { "reference": "Practitioner/example-internist" },
      "coveragePeriod": { "start": "2026-10-01", "end": "2026-11-15" }
    },
    {
      "member": { "reference": "Organization/xonobod-medical-association" },
      "coveragePeriod": { "start": "2026-11-01", "end": "2026-12-31" }
    }
  ]
}
```

On 1 December 2026, the practitioner role and the organization are active members. The internist's participation ended on 15 November. On 1 January 2027, the whole team's period has ended even though its recorded status is still `active`.

See the [full patient care team example](CareTeam-example-careteam-membership.html) and [Quick Start](#quick-start).
