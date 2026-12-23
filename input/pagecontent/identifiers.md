This guide explains how to use identifier systems within the Uzbekistan Digital Health Platform for identifying patients, healthcare professionals, and organizations.

### Overview

The UZ Core implementation uses a hierarchical identifier domain system. All identifiers follow the structure:

```
https://dhp.uz/fhir/core/sid/{namespace}/{country}/{type}[/subtype]
```

Where:
- `namespace`: `pid` (personal), `pro` (professional), `org` (organization), `doc` (document), `prd` (product), or `prg` (program)
- `country`: ISO 3166-1 two-letter country code (e.g., `uz` for Uzbekistan)
- `type`: Identifier type (e.g., `ppn` for passport, `ni` for national ID)
- `subtype`: Optional further classification (e.g., `local`, `intl` for passport types)

For a complete list of all supported identifier systems across all countries, see the [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html).

### Patient identifiers

#### National ID (PINFL)

The national unique identifier (PINFL - Personal Identification Number for Foreign and Local citizens) is the primary identifier for Uzbek citizens and residents.

**System URI**: `https://dhp.uz/fhir/core/sid/pid/uz/ni`

```json
{
  "resourceType": "Patient",
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/ni",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "NI",
            "display": "National unique individual identifier"
          }
        ]
      },
      "use": "official",
      "value": "12345678912345"
    }
  ]
}
```

#### Passport - local (internal)

Local passports are used for domestic identification within Uzbekistan.

**System URI**: `https://dhp.uz/fhir/core/sid/pid/uz/ppn/local`

The same local-passport system covers both the modern ID card and the older book-form passport it replaces - they carry the same kind of internal passport number, so there is no separate system URI for the ID card. Distinguish them with `use`:

- `use = official` - the credential currently in force, typically the ID card. Use this in normal day-to-day records.
- `use = old` - a superseded paper passport number, kept for historical or matching purposes after the holder moved to an ID card.

```json
{
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/ppn/local",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "PPN",
            "display": "Passport number"
          }
        ]
      },
      "use": "official",
      "value": "AC1234567"
    }
  ]
}
```

#### Identifiers for unidentified patients

When a patient cannot be immediately identified (e.g., an unconscious patient who cannot provide identification), the platform provides two identifier types. Always prefer the organization-scoped temporary medical record number when possible.

| Scenario | Identifier to use |
|----------|-------------------|
| Unidentified patient admitted to a known healthcare organization | `medicalRecordTemp` (preferred) |
| Unidentified patient, organization unknown or tax ID unavailable | `unknownPatient` (fallback) |

##### Temporary medical record number (preferred)

Use this identifier when an unidentified patient is admitted to a healthcare organization and the organization's tax ID (Soliq) is known. This is the preferred approach because it provides traceability to the issuing organization.

**System URI pattern**: `https://dhp.uz/fhir/core/sid/pid/uz/prn/{soliq-id}/mrt`

Example (using organization with tax ID `200935935`):

```json
{
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/prn/200935935/mrt",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "MRT",
            "display": "Temporary Medical Record Number"
          }
        ]
      },
      "use": "temp",
      "value": "550e8400-e29b-41d4-a716-446655440000"
    }
  ]
}
```

##### Unknown patient identifier (fallback)

Use this identifier only when an unidentified patient's receiving organization is unknown or the organization's tax ID is not available. Prefer using the organization-scoped temporary medical record number whenever possible.

**System URI**: `https://dhp.uz/fhir/core/sid/pid/uz/mrt`

```json
{
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/mrt",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "MR",
            "display": "Medical record number"
          }
        ]
      },
      "use": "temp",
      "value": "550e8400-e29b-41d4-a716-446655440001"
    }
  ]
}
```

#### Foreign passports and driver's licenses

The platform supports identification of foreign nationals using their passport numbers and driver's licenses. The system URI follows the same pattern using the ISO 3166-1 two-letter country code:

**System URI pattern**: `https://dhp.uz/fhir/core/sid/pid/{country-code}/ppn` for passports, `https://dhp.uz/fhir/core/sid/pid/{country-code}/dl` for driver's licenses

Example for an Estonian passport:

```json
{
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/ee/ppn",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "PPN",
            "display": "Passport number"
          }
        ]
      },
      "use": "official",
      "value": "K1234567"
    }
  ]
}
```

For a complete list of all supported patient identifier systems, including all supported countries for foreign passports and driver's licenses, see the [PatientIdentifierDomainVS](ValueSet-patient-identifier-domain-vs.html) value set.

### Practitioner identifiers

#### Healthcare professional ID (HRM Argos)

Healthcare professionals are identified using the Human Resource Management (HRM) Argos system.

**System URI**: `https://dhp.uz/fhir/core/sid/pro/uz/argos`

```json
{
  "resourceType": "Practitioner",
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/pro/uz/argos",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "NI",
            "display": "National unique individual identifier"
          }
        ]
      },
      "use": "official",
      "value": "9876543210"
    }
  ],
  "active": true,
  "name": [{"use": "official", "family": "Karimov", "given": ["Ahmed"]}]
}
```

#### Specialist certificate

A specialist certificate issued by the Ministry of Health identifies a qualification of the healthcare professional, so it is recorded in `Practitioner.qualification.identifier` rather than in `Practitioner.identifier`. The value is the series followed by the number, without separators. See [Specialist certificates](StructureDefinition-uz-core-practitioner.html#specialist-certificates) for the full mapping.

**System URI**: `https://dhp.uz/fhir/core/sid/pro/uz/specialist-certificate`

```json
{
  "resourceType": "Practitioner",
  "qualification": [
    {
      "identifier": [
        {
          "system": "https://dhp.uz/fhir/core/sid/pro/uz/specialist-certificate",
          "value": "CA123456"
        }
      ],
      "code": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0360",
            "code": "CER",
            "display": "Certificate"
          }
        ],
        "text": "Psixiatriya, oliy toifa, shifokor"
      },
      "period": {
        "start": "2025-03-10",
        "end": "2030-03-10"
      }
    }
  ]
}
```

For a complete list of all supported practitioner identifier systems, see the [PractitionerIdentifierDomainVS](ValueSet-practitioner-identifier-domain-vs.html) value set.

### Organization identifiers

#### Tax ID (Soliq)

Organizations are identified by their tax identification number assigned by the State Tax Committee.

**System URI**: `https://dhp.uz/fhir/core/sid/org/uz/soliq`

```json
{
  "resourceType": "Organization",
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/org/uz/soliq",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "TAX",
            "display": "Tax ID number"
          }
        ]
      },
      "use": "official",
      "value": "200935935"
    }
  ]
}
```

#### State Health Insurance Fund (SHIF)

Healthcare organizations under contract with the State Health Insurance Fund (SHIF) of Uzbekistan are identified by their SHIF code. The code follows the pattern `^[A-Z]{3}[0-9]{6}$` — 3 uppercase Latin letters followed by 6 digits (e.g., `OAA000024`).

The SHIF code is a provider number (HL7 v2-0203 `PRN`) assigned by the Fund (the assigning authority) to each contracted organization within the Fund's identifier namespace. It identifies the contracted provider, not the Fund itself: the Fund, as a payor, is identified by its tax identifier (Soliq). This follows the general model for insurer-assigned provider identifiers in Uzbekistan, where each payor assigns provider numbers within its own namespace.

**System URI**: `https://dhp.uz/fhir/core/sid/org/uz/shif`

```json
{
  "resourceType": "Organization",
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/org/uz/shif",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "PRN",
            "display": "Provider number"
          }
        ]
      },
      "use": "official",
      "value": "OAA000024"
    }
  ]
}
```

For a complete list of all supported organization identifier systems, see the [OrganizationIdentifierDomainVS](ValueSet-organization-identifier-domain-vs.html) value set.

### Document identifiers

Documents are identified using the `doc` namespace. This allows tracking of clinical documents, reports, and other healthcare documentation.

**System URI pattern**: `https://dhp.uz/fhir/core/sid/doc/{country}/{type}[/subtype]`

#### Numbers assigned by a medical information system {#mis-scoped-identifiers}

Some numbers are assigned by the medical information system that keeps the record, such as the ID of a hospitalization or of a dispensary registration record. Such a number is unique only within that system: two systems can give the same number to different records. These systems therefore have a root URI with one system per information system under it, in the subtype segment. Identifiers are sent in the system of the information system that assigned the number, never in the root.

| Root | DMED system | Identifies |
|---|---|---|
| `https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number` | [`…/medical-record-number/dmed`](NamingSystem-uzb-medical-record-number-dmed.html) | an inpatient stay |
| `https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration` | [`…/dispensary-registration/dmed`](NamingSystem-uzb-dispensary-registration-number-dmed.html) | a dispensary registration record and the resources sent for it |

A dispensary registration record is sent as several resources, and each carries the record number with a suffix naming the resource, such as `72414-dispensary` for the EpisodeOfCare and `72414-dispensary-diagnosis` for the Condition under observation:

```json
{
  "resourceType": "Condition",
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration/dmed",
      "value": "72414-dispensary-diagnosis"
    }
  ]
}
```

An information system that starts sending such numbers gets its own system, added to UZ Core with its NamingSystem before it sends data.

### Product identifiers

Products are identified using the `prd` namespace. It is for numbers whose namespace the platform defines itself, such as the unit numbers that blood services assign to blood products. When an external registry publishes its own system URI for a product number, use that URI instead: medication identifiers, for example, use the systems of Asl Belgisi and the uzpharminfo.uz registry.

**System URI pattern**: `https://dhp.uz/fhir/core/sid/prd/{country}/{type}[/subtype]`

### Program identifiers

The `prg` namespace records which national health program a resource was created under - a screening program, a vaccination campaign, dispensary follow-up of a chronic condition, and so on. There is one [system](NamingSystem-uzb-health-program.html) for every program: the program is the identifier value, so a new program needs a new value, not a new identifier system.

**System URI**: `https://dhp.uz/fhir/core/sid/prg/uz/program`

The value identifies the program and is not a code: what the program covers is described on its PlanDefinition. The Ministry of Health assigns a value to every national program, so values are unique and never reused. Programs run by private providers are not in this system. Values already in use stay valid even where they match a SNOMED CT concept or a [ScreeningCodeCS](CodeSystem-screening-code-cs.html) code - for example `171183004` (diabetes mellitus screening), `300007000` (cardiovascular system disease screening) or `mserv-0007-00007` (DMED breast cancer screening program) - but don't read the value as that code. [Screening and home visit program types](ValueSet-screening-program-type-vs.html) lists the values of the national screening programs.

- Put it on the PlanDefinition and ActivityDefinition of the program and on the clinical and workflow resources recorded under it: Observation, DiagnosticReport, ServiceRequest, Condition, Procedure, Immunization, Consent, Specimen, Composition, Questionnaire and QuestionnaireResponse.
- Leave it off Patient, Practitioner, PractitionerRole and Organization, which are shared across programs. A patient's participation in a program is recorded by the resources created under it.
- Repeat the identifier when a resource belongs to more than one program.
- Programs that screen for the same condition but are run by different systems are different programs with different values: the DMED breast cancer screening program is `mserv-0007-00007`, while the HPV screening system's is `268547008`.
- It does not replace the resource's own business identifier. Unlike other identifiers, every resource in a program carries the same value, so it neither identifies a single resource nor says which system produced it.

```json
{
  "resourceType": "Observation",
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/prg/uz/program",
      "value": "171183004"
    }
  ]
}
```

### Complete example: patient with multiple identifiers

A patient may have multiple identifiers. Here's a complete example showing proper usage:

```json
{
  "resourceType": "Patient",
  "language": "uz",
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/ni",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "NI",
            "display": "National unique individual identifier"
          }
        ]
      },
      "use": "official",
      "value": "12345678912345"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/ppn/local",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "PPN",
            "display": "Passport number"
          }
        ]
      },
      "use": "official",
      "value": "AC1234567"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/hc",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "HC",
            "display": "Health card number"
          }
        ]
      },
      "use": "official",
      "value": "01234567890123"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/prn/200935935/mrt",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "MRT",
            "display": "Temporary Medical Record Number"
          }
        ]
      },
      "use": "temp",
      "value": "550e8400-e29b-41d4-a716-446655440000"
    }
  ],
  "active": true,
  "name": [
    {
      "use": "usual",
      "family": "Usmanov",
      "given": ["Salim"],
      "suffix": ["Saliyevich"]
    }
  ],
  "gender": "male",
  "birthDate": "1994-01-27"
}
```

### Implementation guidelines

Not all concepts in the IdentifierDomainCS CodeSystem are selectable. Parent/grouping concepts have the `notSelectable` property set to `true`. Only leaf concepts (actual identifier systems) can be used:

**Selectable** (use these in FHIR resources):
- `https://dhp.uz/fhir/core/sid/pid/uz/ni`
- `https://dhp.uz/fhir/core/sid/pid/uz/ppn/local`
- `https://dhp.uz/fhir/core/sid/pro/uz/argos`
- `https://dhp.uz/fhir/core/sid/pro/uz/specialist-certificate`

**Not selectable** (parent groupings only):
- `https://dhp.uz/fhir/core/sid/pid` (root)
- `https://dhp.uz/fhir/core/sid/pid/uz` (country root)
- `https://dhp.uz/fhir/core/sid/pid/uz/ppn` (passport root)


#### Searching

To search for resources by identifier, use the standard FHIR search parameters:

```
# | is used to separate system and value, needs to be URL-encoded as %7C

GET [base]/Patient?identifier=https://dhp.uz/fhir/core/sid/pid/uz/ni|12345678912345
GET [base]/Practitioner?identifier=https://dhp.uz/fhir/core/sid/pro/uz/argos|9876543210
GET [base]/Organization?identifier=https://dhp.uz/fhir/core/sid/org/uz/soliq|200935935
GET [base]/Observation?identifier=https://dhp.uz/fhir/core/sid/prg/uz/program|171183004
```

### Related resources

- [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html)
- [UZCorePatient Profile](StructureDefinition-uz-core-patient.html)
- [UZCorePractitioner Profile](StructureDefinition-uz-core-practitioner.html)
- [UZCoreOrganization Profile](StructureDefinition-uz-core-organization.html)
- [NamingSystems](artifacts.html)
