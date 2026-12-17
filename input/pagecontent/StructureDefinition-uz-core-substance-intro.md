UZ Core Substance records a substance, or a specific unit or batch of a product: for example a sample of a food product that a sanitary-epidemiological laboratory takes for testing, with the manufacturer and the date it was made. It says what the substance or product is, which category it falls into, and, for a product batch, who made it and when. A [Specimen](StructureDefinition-uz-core-specimen.html) taken from it points to it in `subject`; an [AdverseEvent](StructureDefinition-uz-core-adverse-event.html) can name it as a suspected cause, and a [SupplyDelivery](StructureDefinition-uz-core-supply-delivery.html) as the item delivered.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](must-support.html)). Not all of them are required, but your system must populate each Must Support element when it has the data, and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types and terminology bindings.

#### Each UZ Core Substance Must Have

The base Substance resource requires `instance`, whether the resource describes a specific unit or batch of a product or a kind of substance, and `code`, what the substance or product is. When the substance is given in `code.concept`, its name must be in `text`, and a sample number must carry its `system`.

#### Each UZ Core Substance Must Support

- the sample number assigned by the source system, always sent with its `system` (see [identifier slices](#identifier-slices));
- the manufacturer of the product and its manufacturing date (`manufacturingBatch` extension);
- whether it is a specific unit or batch (`instance`: true) or a kind of substance (false);
- the `status` of the record (active / inactive / entered-in-error);
- the general `category` of the substance, such as food, chemical or drug;
- the substance or product itself (`code.concept`): its name in the source system, in `text`.

### Building the JSON, step by step

The examples below go from the smallest instance the server will accept to a food sample sent by the laboratory information system of the sanitary-epidemiological service. Each one validates against this profile. The complete reference instance is the [yogurt sample](Substance-example-substance-food-sample.html).

#### The smallest Substance you should send

`instance` and `code` are mandatory. Every UZ Core resource also names its profile in `meta.profile`, which tells the server which rules to validate against. This much passes validation:

```json
{
  "resourceType": "Substance",
  "meta": { "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-substance"] },
  "instance": true,
  "code": { "concept": { "text": "Qatiq" } }
}
```

`code` is a CodeableReference. The platform uses no code system for substances, so send the name the source system uses in `code.concept.text`, which is mandatory, and no `coding`.

#### A food sample from a sanitary-epidemiological laboratory

A laboratory takes a sample of yogurt (qatiq) from a shop and records its sample number, the manufacturer and the manufacturing date shown on the package:

```json
{
  "resourceType": "Substance",
  "meta": { "profile": ["https://dhp.uz/fhir/core/StructureDefinition/uz-core-substance"] },
  "identifier": [
    { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample", "value": "247-1" }
  ],
  "extension": [
    {
      "url": "http://hl7.org/fhir/StructureDefinition/medication-manufacturingBatch",
      "extension": [
        { "url": "assignedManufacturer", "valueReference": { "display": "\"Musaffo sut\" MChJ" } },
        { "url": "manufacturingDate", "valueDateTime": "2026-11-20" }
      ]
    }
  ],
  "instance": true,
  "status": "active",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/substance-category", "code": "food" } ] }
  ],
  "code": { "concept": { "text": "Qatiq" } }
}
```

The manufacturer and manufacturing date go in the HL7 [manufacturingBatch](https://hl7.org/fhir/extensions/StructureDefinition-medication-manufacturingBatch.html) extension. When the source system has only the manufacturer's name, send it in `valueReference.display` and create no Organization; when the manufacturer is known as an organization, reference its [UZ Core Organization](StructureDefinition-uz-core-organization.html). `status` and `category` use HL7 codes, whose Uzbek and Russian displays come from DHP supplements, so you can leave `display` out. The weight or volume of the sample is recorded in the Specimen's `collection.quantity`, not in `quantity` here, and the Specimen's `type` is a specimen type such as `EFOD` (Environmental, Food) from HL7 v2 table 0487, not the substance code.

#### The sample number {#identifier-slices}

`identifier` is sliced by its `system` URI, so the system must match exactly:

| Identifier | `system` | Issued by |
|---|---|---|
| [Sanitary sample number](NamingSystem-uzb-sanitary-sample-number.html) | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample` | The laboratory information system of the sanitary-epidemiological service |

The sample number is the value of the sample's QR code in the LIS: the ID of the sampling act, a hyphen and the sample's sequence number within the act, so `247-1` is the first sample of act 247. All sanitary-epidemiological laboratories in the country work in one LIS, which numbers sampling acts in a single sequence, so the sample number is unique nationwide, not only within one laboratory. Do not send the sequence number (Dalolatnoma tartib raqami) that the laboratory gives the act when it receives it: that number is recorded on the Specimen, in `accessionIdentifier`.

Sending a Substance again with the same sample number updates the existing resource instead of creating a new one. When the laboratory deletes the sampling act, set `status` to `entered-in-error`.

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
