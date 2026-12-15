### Quick Start {#quick-start}

Requests require a JWT access token. See [Security and authentication](api-access.html#security) for authentication and [FHIR server base URLs](api-access.html#endpoints) for `[base]`.

**Read a team by its server ID**

```http
GET [base]/CareTeam/[id]
```

**Find active care teams for a patient**

```http
GET [base]/CareTeam?patient=[id]&status=active
```

Use [the participation rule](#participation) on the returned team to check a member's dates.

CareTeam is not yet listed in the [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html). These examples use standard FHIR R5 interactions and search parameters.
