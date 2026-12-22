DHP limits the patient data a client can see until the requester has a [treatment relationship](#treatment-relationship) with the patient. The platform also hides [sensitive records and records the patient's consent denies access to](#hidden-records). This page describes how treatment relationships, patient search, hidden records and purpose of use work in the first phase.

The requester is the user the access token identifies, a practitioner acting in a [`PractitionerRole`](StructureDefinition-uz-core-practitioner-role.html) at an organization, while the client is the system that sends the request. A machine-to-machine client has no requester, so its access comes from its [purpose of use](#purpose-of-use).

The behaviour described here is planned and is not live yet. DHP will deploy it to the test environments only after the whole change has been verified, because the rules change for all systems at once.

### Treatment relationship {#treatment-relationship}

Beyond the [patient search](#patient-search) results, a requester sees a patient's data only through a treatment relationship, even when the patient has restricted nothing. Any of the following establishes a treatment relationship.

- An [`Encounter`](StructureDefinition-uz-core-encounter.html) whose status allows access (see the table below) and that lists the practitioner from the access token in `Encounter.participant`. An open `Encounter` (`in-progress` or `on-hold`) also establishes a relationship for practitioners whose organization matches `Encounter.serviceProvider` and whose role allows access.
- A booked [`Appointment`](StructureDefinition-uz-core-appointment.html) that lists that practitioner in `Appointment.participant`. It gives read access in the 1 to 2 days before the appointment, so the practitioner can prepare for the visit. The exact period will be confirmed.
- An open [`EpisodeOfCare`](StructureDefinition-uz-core-episodeofcare.html) that lists that practitioner as `EpisodeOfCare.careManager`.
- Active participation in the patient's [UZ Core CareTeam](StructureDefinition-uz-core-careteam.html#participation), according to the participation rule for the team, the membership dates and the requester.
- The patient's attachment to the requester's organization, where `Patient.managingOrganization` references the organization of the requester's `PractitionerRole`.
- The patient's attachment to that practitioner, where `Patient.generalPractitioner` references them. It gives read and write access even when `Patient.managingOrganization` is empty. Clients record both kinds of attachment with [`Patient/$attach`](OperationDefinition-patient-attach.html).

A referral alone does not create a treatment relationship. Access to sensitive records also depends on the requester's role. See [Clinical records hidden by policy](#hidden-records). The table shows which actions the encounter itself allows at each status.

| `Encounter.status` | Access |
|---|---|
| `planned` | None |
| `in-progress`, `on-hold` | Read and write |
| `discharged`, `completed`, `discontinued` | Read within the access window after the encounter ends, write for 2 days after it ends |
| `cancelled`, `entered-in-error`, `unknown` | None |

The access window starts at the encounter's end date and depends on `Encounter.class`: one month for ambulatory, inpatient and home visits, one week for emergency and day hospital encounters, and 3 days for virtual encounters. For an `EpisodeOfCare` the window is one month. An encounter without an end date has no access window.

A `planned` encounter gives no access, whatever its planned start date. An encounter starts to give access when it moves to `in-progress`. Clients can still create `planned` encounters, and book future visits with [`Appointment`](StructureDefinition-uz-core-appointment.html).

DHP rejects a write of an `Observation`, `Condition` or `Procedure` that does not reference an `Encounter` in its `encounter` element. The platform can configure this list of resource types.

### Finding a patient before care starts {#patient-search}

The searches available before a [treatment relationship](#treatment-relationship) exists are `identifier` with its system, or `family`, `given` and `birthdate` together, optionally with `gender`. All other [`Patient`](StructureDefinition-uz-core-patient.html) searches exclude patients with whom the requester has no treatment relationship. See [Patient identifier systems](identifiers.html).

The table shows the responses with a limit of 10 matches. The platform can configure this limit.

| Matches | What the client can see |
|---|---|
| None | No `Patient` entries. See [Searches with no matches](#patient-search-no-matches). |
| 1 to 10 | Each match contains the patient's names (`Patient.name`), date of birth (`Patient.birthDate`), administrative gender (`Patient.gender`) and identifiers (`Patient.identifier`). `Patient.meta.security` carries the `SUBSETTED` label. |
| More than 10 | `HTTP 200` with a `searchset` Bundle containing one `OperationOutcome` entry and no `Patient` entries. The outcome entry has `search.mode` set to `outcome`, `issue.severity` set to `warning` and `issue.code` set to `too-costly`. Refine the search criteria. |

When a treatment relationship exists, the applicable access policy determines whether the client can read the full patient record.

#### Searches with no matches {#patient-search-no-matches}

A search with no matches returns `HTTP 200` and a `searchset` bundle with one `OperationOutcome` entry, whose `search.mode` is `outcome`. The bundle has no `Patient` entries and no `Bundle.total`. A search by identifier returns the same structure.

```
GET [base]/Patient?family=Karimov&given=Aziz&birthdate=1985-04-12
Authorization: Bearer <access-token>
Accept: application/fhir+json
```

Response excerpt showing the search outcome.

```json
{
  "resourceType": "Bundle",
  "type": "searchset",
  "entry": [
    {
      "resource": {
        "resourceType": "OperationOutcome",
        "issue": [{ "severity": "information", "code": "not-found" }]
      },
      "search": { "mode": "outcome" }
    }
  ]
}
```

### Clinical records hidden by policy {#hidden-records}

A record is sensitive when it belongs to one of the six sensitive data categories: reproductive health, genetics, HIV, narcology, psychiatry and sexually transmitted infections. The platform marks these records automatically on receipt. A doctor with a [treatment relationship](#treatment-relationship) can read the patient's sensitive records, including records from another clinic, subject to the patient's access restrictions. Nurses and tabibs (folk healers) do not see sensitive records, even with a treatment relationship. A separate patient consent for sensitive records is not part of the first phase and may be added later.

The patient's consent denies access when the patient has recorded a [UZ Core Consent](StructureDefinition-uz-core-consent.html) with `decision` set to `deny`.

The first-phase defaults below are subject to confirmation by the Ministry of Health.

| Why the record is hidden | What the client can see |
|---|---|
| The requester lacks access to a sensitive record | The response omits the record. No placeholder discloses its existence. |
| The patient's consent denies access to another clinic's record | The response leaves out the record and adds one generic `OperationOutcome` entry saying that some data is hidden. The `OperationOutcome` gives no type or identifier of the hidden record. |

Under the proposed rules, a sensitive record is excluded without a placeholder even when the patient's consent also denies access to it. The issue code of the `OperationOutcome` and the handling of `Bundle.total` are pending confirmation by the platform team.

### Purpose of use {#purpose-of-use}

Purpose of use describes why a client requests access. In the planned machine-to-machine flow, the platform configures the purpose on the OAuth client in SSO. The access token issued through `client_credentials` will carry it in the `purpose_of_use` claim. In the first phase a purpose of use grants one of two access levels, read or read and write. It grants no administrative access and no access to sensitive records. Existing clients keep their current rights until the platform assigns their purposes of use. Once the policy applies to a client, DHP returns no patient data to that client without a configured purpose of use. DHP evaluates the purpose together with the applicable authorisation context. Request a purpose of use when setting up the client. See [API authentication](api-access.html#security).

The [DHP purpose of use ValueSet](ValueSet-dhp-purpose-of-use-vs.html) lists the proposed purposes for the first phase.

| HL7 code | Example use in Uzbekistan |
|---|---|
| `TREAT` | A healthcare professional provides treatment within an established treatment relationship. |
| `COC` | A care coordinator coordinates a referral, including automated referrals. |
| `PATADMIN` | Registration staff query or update patient demographics. |
| `HPAYMT` | An insurance fund processes claims and reimbursement. |
| `GOV` | A government body processes a legally mandated request. |
| `PATRQT` | A patient requests their own records in the patient portal. |
| `HPRGRP` | A health programme or disease registry fulfils reporting requirements. |
| `CAREMGT` | A healthcare organisation analyses the quality and cost of care for chronic conditions. |
| `HOPERAT` | A healthcare organisation supports operations such as blood donation services or facility accreditation. |

[Audit events](StructureDefinition-uz-core-auditevent.html) will record the purpose of use as issued in the access token. The platform will extend the [audit purpose of use ValueSet](ValueSet-audit-purpose-of-use-vs.html) with the client purposes once they are confirmed. See [HL7 ActReason](https://terminology.hl7.org/en/CodeSystem-v3-ActReason.html).
