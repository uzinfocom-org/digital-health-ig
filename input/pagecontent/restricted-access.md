This page describes the planned first-phase behaviour of DHP access control and records the results verified on Playground. Check with the platform team before relying on the planned behaviour in an integration.

### Finding a patient before care starts {#patient-search}

An authorised client can search for a patient before a treatment relationship exists. Search by an identifier with its system, or by family name, given name and date of birth. Gender can narrow the demographic search. Phone, address and searches through related resources can find only patients with whom the requester already has a treatment relationship. [Patient identifier systems](identifiers.html)

| Matches | What the client can see |
|---|---|
| None | No `Patient` entries. See [No matches on Playground](#patient-search-no-matches). |
| 1 to 10 | Each match contains the patient's names (`Patient.name`), date of birth (`Patient.birthDate`), administrative gender (`Patient.gender`) and identifiers (`Patient.identifier`). `Patient.meta.security` carries the `SUBSETTED` label. |
| More than 10 | An `OperationOutcome` asks the client to refine the search criteria. The response contains no `Patient` records. |

When a treatment relationship exists, the applicable access policy determines whether the client can read the full patient record. The threshold and the exact FHIR responses for positive searches are pending confirmation by the platform team.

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
| Closed consent hides another clinic's record | A generic `OperationOutcome` says that some data is hidden. It contains no resource type or identifier for the hidden record. |

Under the proposed rules, a sensitive record remains undisclosed when closed consent also applies to it. The location and issue code of the `OperationOutcome` and the handling of `Bundle.total` are pending confirmation by the platform team.

### Purpose of use {#purpose-of-use}

Purpose of use describes why a client requests access. DHP access policies evaluate `purpose_of_use` from the access token together with the applicable authorisation context. A purpose does not by itself grant access to a resource or operation. The following first-phase examples are proposed uses. [DHP purpose of use](ValueSet-dhp-purpose-of-use-vs.html) · [API authentication](api-access.html#security)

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
| `CAREMGT` | A care management team coordinates ongoing care for chronic conditions. |
| `HOPERAT` | A healthcare organisation supports operations such as blood donation services or facility accreditation. |

The code `ERTREAT` has the specific HL7 meaning of emergency department treatment. If the platform needs a purpose covering emergency treatment more broadly, the scope and use of `ETREAT` need confirmation. [HL7 ActReason](https://terminology.hl7.org/CodeSystem-v3-ActReason.html)
