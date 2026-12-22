### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](api-access.html#security). `[base]` is the [FHIR server base URL](api-access.html#endpoints); `|` separates a code system from its code and must be URL-encoded as `%7C`.

**Read by server id**

```
GET [base]/Task/[id]
```

**Search evidence requests**

```
GET [base]/Task?code=https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs%7Cevidence-request
GET [base]/Task?code=https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs%7Cevidence-request&status=requested
GET [base]/Task?code=https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs%7Cevidence-request&authored-on=ge2026-12-01
```

The first search returns the list in the "Evidence requests" section of the PHR administration panel.

**Create**

```
POST [base]/Task
{
  "resourceType": "Task",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-evidence-request-task"]
  },
  "status": "requested",
  "intent": "order",
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
      "code": "evidence-request"
    }]
  },
  "description": "[subject and description]",
  "authoredOn": "2026-12-09",
  "requester": { "reference": "PractitionerRole/example-practitionerrole" },
  "input": [{
    "type": {
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
        "code": "evidence-basis"
      }]
    },
    "valueReference": { "reference": "Condition/[id]" }
  }]
}
```

**Update** (to mark the request as completed or to cancel it): send the complete resource with `PUT [base]/Task/[id]` - set `status` to `completed`, set `lastModified` to the completion date and add a `note`, or set `status` to `cancelled` or `entered-in-error`, add a `statusReason` and set `lastModified` to the cancellation date - and add an `If-Match` header carrying the version you read, so a concurrent change is not overwritten.

See the [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html#Task1-70) for the full list of supported search parameters.

### Related

- [UZ Core Condition](StructureDefinition-uz-core-condition.html) &middot; [UZ Core Observation](StructureDefinition-uz-core-observation.html)
- [How to read this guide](how-to-read.html) &middot; [Must Support](must-support.html) &middot; [General guidance](general-guidance.html)
