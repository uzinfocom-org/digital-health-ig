### Quick Start {#quick-start}

Requests require a JWT access token. See [Security and authentication](api-access.html#security) and [FHIR server base URLs](api-access.html#endpoints) for `[base]`. The interactions below describe the planned CareTeam API in DHP.

**Read a team by its server ID**

```http
GET [base]/CareTeam/[id]
```

**Find active teams for a patient and member**

```http
GET [base]/CareTeam?patient=[id]&participant=[id]&status=active
```

Use a typed member reference such as `PractitionerRole/[role-id]` for `participant`. Apply the [participation rule](#participation) to the results to check dates and requester matches.

**Create a care team**

```http
POST [base]/CareTeam
Content-Type: application/fhir+json
```

Send a [CareTeam JSON example](#building-the-json) adapted to your patient and participants.

**Update a care team**

```http
PUT [base]/CareTeam/[id]
Content-Type: application/fhir+json
If-Match: W/"3"
```

Send the complete updated CareTeam, including its `id`. Use the ETag from the last read in `If-Match`. If the version changed, FHIR returns `412 Precondition Failed`. Read the latest version and reapply your change.

CareTeam is not yet listed in the [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html). The searches above use standard FHIR R5 search parameters.

### Related

- [Restricted access](restricted-access.html#treatment-relationship)
- [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html)
