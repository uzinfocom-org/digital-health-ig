UZ Core CareTeam records who participates in a patient's care and when. A [CarePlan](StructureDefinition-uz-core-careplan.html), [Encounter](StructureDefinition-uz-core-encounter.html) or [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html) can reference the team. The patient is identified by `subject`.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](must-support.html)). Not all of them are required, but your system must populate each Must Support element when it has the data, and process it on receipt. The [formal views](#profile) give the exact cardinalities, types and terminology bindings.

#### Each UZ Core CareTeam Must Have

Every team has a `status` and a [patient](StructureDefinition-uz-core-patient.html) as its `subject`. Each listed participant has a `member` reference to a [Practitioner](StructureDefinition-uz-core-practitioner.html), [PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) or [Organization](StructureDefinition-uz-core-organization.html) and a `coveragePeriod` with a `start`.

#### Each UZ Core CareTeam Must Support

Systems support the team status, patient, participants, their member references and their periods of participation. Include `coveragePeriod.end` when the end is known.

### Participation on a given date {#participation}

Use `participant.coveragePeriod` for a member's participation and `CareTeam.period` for the team as a whole. A listed member is active on a given date when the team status is `active` and the date falls within the member's `coveragePeriod`. Both boundaries of a [FHIR Period](https://hl7.org/fhir/R5/datatypes-definitions.html#Period) are inclusive. With no `end`, participation continues from `start` while the team is active. DHP access policies govern access to patient records separately.

### Example {#careteam-example}

The [patient care team example](CareTeam-example-careteam-membership.html) is active on 1 December 2026. Its practitioner role participates from 20 November with no end date and its organization participates from 1 November to 31 December. The other practitioner's participation ended on 15 November.

See [Quick Start](#quick-start) for reading and searching for care teams.
