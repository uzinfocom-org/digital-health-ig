UZ Core Medication describes a medicinal product as it is registered and distributed in Uzbekistan - what the product is (an ATC or INN code), its dose form, strength and total volume, its ingredients, the organization that holds the marketing authorization, and the batch it came from. It is the catalogue entry that other resources point to: [MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) when a medicine is prescribed, [MedicationDispense](StructureDefinition-uz-core-medication-dispense.html) when it is handed over, MedicationAdministration when it is given, [Immunization](StructureDefinition-uz-core-immunization.html) for the administered vaccine product, and [AdverseEvent](StructureDefinition-uz-core-adverse-event.html) for a suspected cause. Products are identified by the national registry and track-and-trace systems (registration certificate, GTIN, Asl Belgisi marking, ICPS code, box group), so you should [search for an existing Medication](#finding) by identifier or code before creating a new one.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each UZ Core Medication Must Have

Each UZ Core Medication has at least an identifier with its `system` and `value`, or a code in `code.coding` (invariant `uzcore-med-1`), so a name in `code.text` alone is not enough - the base Medication resource has no mandatory elements of its own. A product from the national registry carries its registry identifiers. A medicine prescribed by its international non-proprietary name (INN), as DMED e-prescriptions are, has no registry product yet and carries only the INN or ATC code; the pharmacy names the product when it dispenses it. The identifier is sliced by `system`, and within each slice the `system` URI is fixed, so it is the URI that says which national identifier you are sending.

#### Each UZ Core Medication Must Support



- the identifier slices - registration certificate number, GTIN, Asl Belgisi marking ID, ICPS product/service code, and UzPharm box group ID (see [the table below](#identifier-slices));
- the code - the ATC or INN concept for the medicine;
- the status (active / inactive / entered-in-error);
- the marketingAuthorizationHolder - a reference to the [Organization](StructureDefinition-uz-core-organization.html) that holds the registration;
- the manufacturer (`medication-manufacturer` extension) - a reference to the [Organization](StructureDefinition-uz-core-organization.html) that makes the product, when it is not the holder of the registration;
- the manufacturer country (`medication-manufacturer-country` extension) - an ISO 3166 country code;
- the doseForm, coded from the national list of dose forms;
- the totalVolume - the amount of the medicine in the product, as a UCUM quantity;
- the ingredients - each one a concept (ATC / INN) or a reference to another Medication, with its strength as a ratio;
- the batch - the lot number (AIK) and the expiry date.

### Finding an existing Medication {#finding}

Medications are shared catalogue entries, not per-patient records, so look one up before you register it. Every identifier slice and the code are searchable (`|` separates system from value and is URL-encoded as `%7C`):

```
# by national identifier - the reliable match
GET [base]/Medication?identifier=https://uzpharminfo.uz/registrationNumber|UZ/MED/2024/00123
GET [base]/Medication?identifier=https://mobile-api.aslbelgisi.uz/gtin|04780123456789
GET [base]/Medication?identifier=https://mobile-api.aslbelgisi.uz/marking|010478012345678921AbC9xQ

# by code - every product for a substance (INN) or an ATC class
GET [base]/Medication?code=https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs|005325
GET [base]/Medication?code=http://www.whocc.no/atc|A06AH03

# by batch, status, dose form, or authorization holder
GET [base]/Medication?lot-number=LOT20241201
GET [base]/Medication?status=active&form=https://terminology.dhp.uz/fhir/core/CodeSystem/medication-doseform-cs|TAB101
GET [base]/Medication?marketingauthorizationholder=Organization/[id]
```

An identifier search without a system (`?identifier=UZ/MED/2024/00123`) matches the value in any slice; give the system when you know which registry the value came from. A code search matches any coding in `code`, so a product coded with both an INN and an ATC code is found by either. The [Quick Start](#quick-start) at the bottom of the page lists the remaining search parameters.

### Building the JSON, step by step

The examples below go from the smallest instance the server will accept to a fully described registered product. Copy one and adapt it - every value shown validates against this profile. The complete reference instances are linked at the bottom of the page ([paracetamol tablets](Medication-example-medication.html), [neomycin drops](Medication-example-neomycin-atc-medication.html), [naloxegol tablets](Medication-example-naloxegol-atc-medication.html), [amoxicillin prescribed by INN](Medication-example-inn-medication.html)).

#### The smallest Medication you should send

Every UZ Core resource must name the profile it claims to conform to in `meta.profile` - that is how the server knows which rules to validate against. A medicine prescribed by INN has no registry product yet, so its `code` and a `status` are all it needs. This much already passes validation:

```json
{
  "resourceType": "Medication",
  "meta": { "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-medication"] },
  "language": "en",
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
        "code": "005325",
        "display": "paracetamol"
      }
    ]
  },
  "status": "active"
}
```

A registered product also carries at least one `identifier`, with both its `system` and `value`:

```json
{
  "resourceType": "Medication",
  "meta": { "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-medication"] },
  "language": "en",
  "identifier": [
    {
      "use": "official",
      "system": "https://uzpharminfo.uz/registrationNumber",
      "value": "UZ/MED/2024/00123"
    }
  ],
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
        "code": "005325",
        "display": "paracetamol"
      }
    ]
  },
  "status": "active"
}
```

What makes that identifier the registration certificate number is its `system` URI - the one ending in `registrationNumber`. `use` is fixed to `official` in every slice. `code` is bound `extensible` to the [medication classification value set](ValueSet-medication-classification-vs.html): an INN code names the substance, an ATC code (`http://www.whocc.no/atc`) places the product in the WHO classification, and you may send both as separate codings. When neither an INN nor an ATC code fits, not even a broader ATC group, send the product name in `code.text` together with its registry identifier. `status` is `active` / `inactive` / `entered-in-error`.

#### A registered product

In practice you describe the product the way the registry does: its `doseForm`, the `totalVolume` of one unit (here the amount of active substance in a tablet, as a UCUM quantity), the `batch` it belongs to, and the `marketingAuthorizationHolder` - a plain `Reference` to the [Organization](StructureDefinition-uz-core-organization.html) that holds the registration. Add the GTIN alongside the registration certificate when the pack is barcoded:

```json
{
  "resourceType": "Medication",
  "meta": { "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-medication"] },
  "language": "en",
  "identifier": [
    {
      "use": "official",
      "system": "https://uzpharminfo.uz/registrationNumber",
      "value": "UZ/MED/2024/00123"
    },
    {
      "use": "official",
      "system": "https://mobile-api.aslbelgisi.uz/gtin",
      "value": "04780123456789"
    }
  ],
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
        "code": "005325",
        "display": "paracetamol"
      },
      {
        "system": "http://www.whocc.no/atc",
        "code": "N02BE01",
        "display": "paracetamol"
      }
    ]
  },
  "status": "active",
  "marketingAuthorizationHolder": { "reference": "Organization/example-organization" },
  "doseForm": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-doseform-cs",
        "code": "TAB101",
        "display": "tablets"
      }
    ]
  },
  "totalVolume": { "value": 500, "unit": "mg", "system": "http://unitsofmeasure.org", "code": "mg" },
  "batch": {
    "lotNumber": "LOT20241201",
    "expirationDate": "2027-12-01"
  }
}
```

`doseForm` is an `extensible` binding to the national dose form code system - its displays are Uzbek, with English and Russian designations, so the `display` you send must match the resource `language`. `totalVolume` is a `Quantity`; always send the machine-readable `system` and `code`, not just the human `unit` (see [Units and quantities](general-guidance.html#units-and-quantities)). `batch.lotNumber` is the AIK batch identifier, and `batch.expirationDate` is a plain date.

#### The identifier slices {#identifier-slices}

A product may carry up to five identifiers; populate only the ones you have. Each is selected by its `system` URI, so it must match exactly, and `use` is always `official`:

| Identifier | `system` | Issued by |
|---|---|---|
| [Registration certificate number](NamingSystem-registration-certificate-id.html) | `https://uzpharminfo.uz/registrationNumber` | Ministry of Health, on registering the medicine |
| [GTIN](NamingSystem-global-trade-item-id.html) | `https://mobile-api.aslbelgisi.uz/gtin` | GS1, the global trade item number on the pack |
| [Asl Belgisi marking ID](NamingSystem-uz-marking-id.html) | `https://mobile-api.aslbelgisi.uz/marking` | The national track-and-trace system, per serialized pack |
| [ICPS product/service code](NamingSystem-product-service-id.html) | `https://uzpharminfo.uz/icps` | The national product and service classification |
| [UzPharm box group ID](NamingSystem-uz-pharm-box-id.html) | `https://uzpharminfo.uz/boxGroupId` | Pharmaceutical Committee registry, for the registered product (trade name, dosage form, strength and pack) |

The registration certificate, GTIN, ICPS code and box group ID describe the *product* and are the same on every pack; the marking ID describes a *physical pack* and differs per unit. When you only need the catalogue entry, send the product-level identifiers.

#### Adding the ingredients

When the composition matters - a combination product, or a dispense that must match strength - list each `ingredient`. The `item` is a `CodeableReference`: give the substance as a `concept` coded with INN or ATC, or point at another Medication through its nested `reference`. The strength is a `strengthRatio` of amount per unit of the dose form:

```json
{
  "resourceType": "Medication",
  "meta": { "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-medication"] },
  "language": "en",
  "identifier": [
    {
      "use": "official",
      "system": "https://uzpharminfo.uz/registrationNumber",
      "value": "UZ/MED/2024/00123"
    }
  ],
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
        "code": "005325",
        "display": "paracetamol"
      }
    ]
  },
  "status": "active",
  "doseForm": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-doseform-cs",
        "code": "TAB101",
        "display": "tablets"
      }
    ]
  },
  "ingredient": [
    {
      "item": {
        "concept": {
          "coding": [
            {
              "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
              "code": "005325",
              "display": "paracetamol"
            }
          ]
        }
      },
      "isActive": true,
      "strengthRatio": {
        "numerator": { "value": 500, "unit": "mg", "system": "http://unitsofmeasure.org", "code": "mg" },
        "denominator": {
          "value": 1,
          "unit": "piece",
          "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
          "code": "piece"
        }
      }
    }
  ]
}
```

`ingredient.item` is a `CodeableReference` - its concept sits under `concept`, and a reference to another [Medication](StructureDefinition-uz-core-medication.html) would sit one level deeper (`{ "reference": { "reference": "Medication/id" } }`). See [References and CodeableReferences](how-to-read.html#references-and-codeablereferences) for the distinction. The numerator and denominator units come from the [medication units value set](ValueSet-medication-total-volume-units-vs.html) - UCUM for mass and volume, and the local units code system for countable units such as a `piece` (one tablet, capsule or ampoule).

For example API calls and the search-before-register flow, see the [Quick Start](#quick-start) at the bottom of this page.
