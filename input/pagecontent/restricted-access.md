This page describes the planned first-phase behaviour of DHP access control and records the results verified on Playground. Check with the platform team before relying on the planned behaviour in an integration.

### Finding a patient before care starts {#patient-search}

The searches available before a treatment relationship exists are `identifier` with its system, or `family`, `given` and `birthdate` together, optionally with `gender`. All other `Patient` searches exclude patients with whom the requester has no treatment relationship. [Patient identifier systems](identifiers.html)

The match limit is configurable and defaults to 10.

| Matches | What the client can see |
|---|---|
| None | No `Patient` entries. See [No matches on Playground](#patient-search-no-matches). |
| 1 up to the limit | Each match contains the patient's names (`Patient.name`), date of birth (`Patient.birthDate`), administrative gender (`Patient.gender`) and identifiers (`Patient.identifier`). `Patient.meta.security` carries the `SUBSETTED` label. |
| Above the limit | An `OperationOutcome` asks the client to refine the search criteria. The response contains no `Patient` records. |

When a treatment relationship exists, the applicable access policy determines whether the client can read the full patient record. The HTTP status and `OperationOutcome.issue.code` above the limit are pending confirmation by the platform team.

#### No matches on Playground {#patient-search-no-matches}

On 12 December 2026, an authenticated search using synthetic demographics returned `HTTP 200`. A search by a synthetic identifier also returned the same response structure. The search bundle contained one `OperationOutcome` entry, zero `Patient` entries and no `Bundle.total`.

```http
GET [base]/Patient?family=DhpSynthetic3569b978e5c99b8b473a&given=DhpSynthetic3569b978e5c99b8b473a&birthdate=2000-01-01
Authorization: Bearer <access-token>
Accept: application/fhir+json
Prefer: handling=strict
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
        "issue": [{ "severity": "error", "code": "not-found" }]
      },
      "search": { "mode": "outcome" }
    }
  ]
}
```

### Clinical records hidden by policy {#hidden-records}

The first-phase defaults below are subject to confirmation by the Ministry of Health. The platform can configure the two behaviours independently.

| Why the record is hidden | What the client can see |
|---|---|
| The requester lacks access to a sensitive record | The response omits the record. No placeholder discloses its existence. |
| Closed consent hides another clinic's record | A generic `OperationOutcome` entry says that some data is hidden. The entry has no `Bundle.entry.fullUrl` and contains no type or identifier for the hidden resource. |

Under the proposed rules, a sensitive record is excluded without a placeholder even when closed consent also applies to it. The issue code of the `OperationOutcome` and the handling of `Bundle.total` are pending confirmation by the platform team.

### Purpose of use {#purpose-of-use}

Purpose of use describes why a client requests access. The platform configures it on the OAuth client in SSO. The access token issued through `client_credentials` carries it in the `purpose_of_use` claim. A machine-to-machine client without a configured purpose of use receives no patient data. DHP evaluates the purpose together with the applicable authorisation context. Request a purpose of use when setting up the client. [API authentication](api-access.html#security)

The [DHP purpose of use ValueSet](ValueSet-dhp-purpose-of-use-vs.html) lists the proposed purposes for the first phase.

| HL7 code | Example use in Uzbekistan |
|---|---|
| `TREAT` | A healthcare professional provides treatment within an established treatment relationship. |
| `COC` | A care coordinator coordinates a referral, including automated referrals. |
| `ERTREAT` | A healthcare professional provides emergency department treatment. |
| `PATADMIN` | Registration staff query or update patient demographics. |
| `HPAYMT` | An insurance fund processes claims and reimbursement. |
| `GOV` | A government body processes a legally mandated request. |
| `PATRQT` | A patient requests their own records in the patient portal. |
| `HPRGRP` | A health programme or disease registry fulfils reporting requirements. |
| `CAREMGT` | A healthcare organisation analyses the quality and cost of care for chronic conditions. |
| `HOPERAT` | A healthcare organisation supports operations such as blood donation services or facility accreditation. |

The [audit purpose of use ValueSet](ValueSet-audit-purpose-of-use-vs.html) is required for the `dhpAuthorization` slice of `AuditEvent.agent.authorization`. It includes `ETREAT` for emergency treatment and currently excludes `COC`, `ERTREAT`, `HPAYMT` and `CAREMGT`. The platform team still needs to confirm how it records the proposed client purposes in audit events and whether the first phase uses `ERTREAT` for emergency department treatment or the broader `ETREAT`. [HL7 ActReason](https://terminology.hl7.org/en/CodeSystem-v3-ActReason.html)
