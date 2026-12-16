### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](api-access.html#security). `[base]` is the [FHIR server base URL](api-access.html#endpoints); `|` separates an identifier system from its value and must be URL-encoded as `%7C`. The interactions below describe the planned CareTeam API in DHP.

**Read a care team by server id**

```
GET [base]/CareTeam/[id]
```

**Find care teams**

```
GET [base]/CareTeam?patient=[id]&status=active
GET [base]/CareTeam?patient=[id]&participant=Practitioner/[id],PractitionerRole/[id],Organization/[id]&status=active
```

The second search finds the active teams in which the requester takes part: list every reference that can stand for the requester, then check the dates on the results against the [participation rule](#participation).

**Create a new care team**

```
POST [base]/CareTeam
{
  "resourceType": "CareTeam",
  "meta": { "profile": [ "https://dhp.uz/fhir/core/StructureDefinition/uz-core-careteam" ] },
  ...
}
```

**Update an existing care team**

```
PUT [base]/CareTeam/[id]
If-Match: W/"3"   # the ETag from your last read; 412 if it changed since
{
  "resourceType": "CareTeam",
  "id": "[id]",
  "meta": { "profile": [ "https://dhp.uz/fhir/core/StructureDefinition/uz-core-careteam" ] },
  ...
}
```

CareTeam is not yet listed in the [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html); the searches above use standard FHIR R5 search parameters.

### Related

- [Restricted access](restricted-access.html#treatment-relationship) &middot; [UZ Core EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html)
- [Workflows](workflows.html)
- [How to read this guide](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [General guidance](general-guidance.html)
