UZ Core Task Evidence Request records a request to collect evidence. A Ministry of Health employee selects patient cases ([UZ Core Condition](StructureDefinition-uz-core-condition.html)) or specimen test results ([UZ Core Observation](StructureDefinition-uz-core-observation.html)) in the PHR administration panel, enters the subject and description of the request, and saves it with the status `requested`. The selected cases and results are attached to the request as its basis. Later the employee marks the request as completed, optionally with a comment, or cancels it. No notifications are sent, and execution (assignments, deadlines, performers) is not tracked.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each UZ Core Task Evidence Request Must Have

Every request has a `status`, an `intent` that is always `order` (both mandatory in base FHIR R5), a `code` that is always `evidence-request`, a `description` with the subject and description of the request, and at least one `input` - a patient case or a specimen test result that the request is based on.

#### Each UZ Core Task Evidence Request Must Support

- the Ministry of Health employee who created the request (`requester`);
- the `statusReason` when the request is cancelled;
- the date the request was created (`authoredOn`);
- the date the request was completed or cancelled (`lastModified`);
- a `note` with a comment when the request is marked as completed.

### Statuses

| Status | When |
|---|---|
| `requested` | the request is created |
| `completed` | the employee marks the request as completed |
| `cancelled` | the request is no longer needed |
| `entered-in-error` | the request was created by mistake (wrong basis, duplicate) |

A request starts as `requested` and moves to one of the three final statuses. Records are not deleted; the status changes instead:

<div>{% include evidence-request-task-states.svg %}</div><br clear="all"/>

### Building the JSON, step by step

The examples below go from a new request to a completed one. Each example names this profile in `meta.profile`.

#### A new request

A new request carries the status `requested`, the fixed `intent` and `code`, the `description` and at least one `input`:

```json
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

#### A completed request

The request is based on a patient case and a test result. When the employee marks it as completed, the status becomes `completed`, the completion date goes into `lastModified` and the comment goes into `note`. The text is in Uzbek, so the resource sets `language` to `uz`:

```json
{
  "resourceType": "Task",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-evidence-request-task"]
  },
  "language": "uz",
  "status": "completed",
  "intent": "order",
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
      "code": "evidence-request",
      "display": "Dalil yig'ish so'rovi"
    }]
  },
  "description": "Ko'rsatilgan holatlar va tahlil natijalari bo'yicha qo'shimcha ma'lumot yig'ish kerak",
  "authoredOn": "2026-12-09",
  "requester": { "reference": "PractitionerRole/example-practitionerrole" },
  "lastModified": "2026-12-15",
  "input": [{
    "type": {
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
        "code": "evidence-basis"
      }]
    },
    "valueReference": { "reference": "Condition/example-headache" }
  }, {
    "type": {
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
        "code": "evidence-basis"
      }]
    },
    "valueReference": { "reference": "Observation/cbc-panel-example" }
  }],
  "note": [{ "text": "Dalillar yig'ildi" }]
}
```

#### A cancelled request

To cancel, the status becomes `cancelled` (or `entered-in-error`), the reason goes into `statusReason` and the cancellation date goes into `lastModified`. The text is in Uzbek, so the resource sets `language` to `uz`:

```json
{
  "resourceType": "Task",
  "meta": {
    "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-evidence-request-task"]
  },
  "language": "uz",
  "status": "cancelled",
  "statusReason": { "concept": { "text": "So'rov endi kerak emas" } },
  "intent": "order",
  "code": {
    "coding": [{
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
      "code": "evidence-request",
      "display": "Dalil yig'ish so'rovi"
    }]
  },
  "description": "Ko'rsatilgan holatlar va tahlil natijalari bo'yicha qo'shimcha ma'lumot yig'ish kerak",
  "authoredOn": "2026-12-09",
  "requester": { "reference": "PractitionerRole/example-practitionerrole" },
  "lastModified": "2026-12-10",
  "input": [{
    "type": {
      "coding": [{
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
        "code": "evidence-basis"
      }]
    },
    "valueReference": { "reference": "Condition/example-headache" }
  }]
}
```

The complete example is the [evidence request](Task-example-evidence-request.html).

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
