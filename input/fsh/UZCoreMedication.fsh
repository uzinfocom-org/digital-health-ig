Profile: UZCoreMedication
Parent: Medication
Id: uz-core-medication
Title: "UZ Core Medication"
Description: "Uzbekistan Core Medication profile, used for representing medications in Uzbekistan."
* ^experimental = true
* ^status = #active
* ^date = "2025-09-25"
* obeys uzcore-med-1

* identifier MS
* identifier.use from IdentifierUseVS (required)
* identifier.type from IdentifierTypeVS (required)
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Identifiers for medication (national registry, GTIN)"
* identifier ^slicing.ordered = false
* identifier contains uzpharmBoxGroupID 0..1 MS and
    globalTradeItemID 0..1 MS and 
    markingID 0..1 MS and 
    productServiceID 0..1 MS and
    registrationCertificateID 0..1 MS

* identifier[uzpharmBoxGroupID]
  * ^short = "Pharmaceutical Committee registry identifier of the registered product (trade name, dosage form, strength and pack)"
  * system 0..1 MS
  * system = $uzpharmBoxGroupID
  * use = #official
  * value 0..1 MS

* identifier[globalTradeItemID]
  * ^short = "Globally standardized trade identifier (GTIN) used for medicinal products"
  * system 0..1 MS
  * system = $globalTradeItemID
  * use = #official
  * value 0..1 MS

* identifier[markingID]
  * ^short = "Uzbekistan's national marking identifier (Asl Belgisi)"
  * system 0..1 MS
  * system = $markingID
  * use = #official
  * value 0..1 MS

* identifier[registrationCertificateID]
  * ^short = "Official registration certificate identifier for medicines"
  * system 0..1 MS
  * system = $registrationCertificateID
  * use = #official
  * value 0..1 MS

* identifier[productServiceID]
  * ^short = "National product and service classification code"
  * system 0..1 MS
  * system = $productServiceID
  * use = #official
  * value 0..1 MS
/*
* identifier[uzpharmInfo]
  * system 1..1 MS
  * system = $uzpharm-agency
  * use = #official
  * value 1..1 MS
  */
* code MS
* code from MedicationClassificationVS (extensible)
* status MS
* status from MedicationStatusVS (required)
* marketingAuthorizationHolder MS
* marketingAuthorizationHolder only Reference(UZCoreOrganization)
* extension contains $medication-manufacturer named manufacturer 0..1 MS
* extension[manufacturer] ^short = "Manufacturer of the medicinal product, when it is not the marketing authorization holder; its name may be sent in valueReference.display alone"
* extension[manufacturer].valueReference only Reference(UZCoreOrganization)
* extension contains MedicationManufacturerCountry named manufacturerCountry 0..1 MS
* extension[manufacturerCountry] ^short = "Country of the manufacturer of the medicinal product"
* doseForm MS
* doseForm from MedicationDoseFormVS (extensible)
* totalVolume MS
* totalVolume only Quantity
* totalVolume.code from MedicationTotalVolumeUnitsVS (preferred)
* totalVolume.comparator from QuantityComparatorVS (required)

* ingredient MS
* ingredient.item only CodeableReference (UZCoreMedication)
* ingredient.item from MedicationClassificationVS (example)

* ingredient.strength[x] MS
* ingredient.strengthRatio MS
* ingredient.strengthRatio.numerator.code from MedicationTotalVolumeUnitsVS (preferred)
* ingredient.strengthRatio.denominator.code from MedicationTotalVolumeUnitsVS (preferred)
* ingredient.strengthRatio.numerator.comparator from QuantityComparatorVS (required)

* batch MS
  * ^short = "Detailed information about the packaged medication"
* batch.lotNumber ^short = "Identifier assigned to the batch (AIK)"
* batch.expirationDate ^short = "The date when the batch expires"

Instance: example-medication
InstanceOf: UZCoreMedication
Title: "Example UZ Core Medication - Paracetamol"
Description: "Example instance of paracetamol tablets registered in Uzbekistan"
Usage: #example
* language = #en
* identifier[registrationCertificateID]
  * system = $registrationCertificateID
  * use = #official
  * value = "UZ/MED/2024/00123"
* code = inn-medication-name-cs#005325 "paracetamol"
* status = $medication-status#active
* doseForm = medication-doseform-cs#TAB101 "tablets"
* totalVolume
  * value = 500
  * unit = "mg"
  * system = $ucum
  * code = #mg
* batch
  * lotNumber = "LOT20241201"
  * expirationDate = "2027-12-01"

Instance: example-medication-diazepam
InstanceOf: UZCoreMedication
Title: "Example UZ Core Medication - Diazepam"
Description: "Example instance of diazepam tablets registered in Uzbekistan, a psychotropic medicinal product"
Usage: #example
* language = #en
* identifier[registrationCertificateID]
  * system = $registrationCertificateID
  * use = #official
  * value = "UZ/MED/2024/00456"
* code = inn-medication-name-cs#002142 "diazepam"
* status = $medication-status#active
* extension[manufacturer].valueReference.display = "Example Pharmaceutical Manufacturer LLC"
* extension[manufacturerCountry].valueCodeableConcept = $iso-3166#IN "India"
* doseForm = medication-doseform-cs#TAB101 "tablets"
* totalVolume
  * value = 5
  * unit = "mg"
  * system = $ucum
  * code = #mg

Instance: example-neomycin-atc-medication
InstanceOf: UZCoreMedication
Title: "Example UZ Core Medication - Neomycin"
Description: "Example instance of Neomycin drops registered in Uzbekistan"
Usage: #example
* language = #en
* identifier[globalTradeItemID]
  * system = $globalTradeItemID
  * use = #official
  * value = "PH2025"
* identifier[productServiceID]
  * system = $productServiceID
  * use = #official
  * value = "PS2212"
* code = $medical-product-classification#A01AB08 "Neomycin"
* status = $medication-status#active
* doseForm = medication-doseform-cs#DRO101 "drops"
* totalVolume
  * value = 50
  * unit = "mL"
  * system = $ucum
  * code = #mL
* batch
  * lotNumber = "LOT20251215"
  * expirationDate = "2028-12-28"

Instance: example-naloxegol-atc-medication
InstanceOf: UZCoreMedication
Title: "Example UZ Core Medication - Naloxegol"
Description: "Example instance of Naloxegol tablets registered in Uzbekistan"
Usage: #example
* language = #en
* identifier[uzpharmBoxGroupID]
  * system = $uzpharmBoxGroupID
  * use = #official
  * value = "UZ-PHARM-BOX-000245"
* identifier[productServiceID]
  * system = $productServiceID
  * use = #official
  * value = "BOX-GRP-245"
* code = $medical-product-classification#A06AH03 "naloxegol"
* status = $medication-status#active
* doseForm = medication-doseform-cs#TAB101 "tablets"
* totalVolume
  * value = 25
  * unit = "mg"
  * system = $ucum
  * code = #mg
* batch
  * lotNumber = "LOT20261215"
  * expirationDate = "2028-12-28"

Instance: example-inn-medication
InstanceOf: UZCoreMedication
Title: "Example UZ Core Medication - Amoxicillin prescribed by INN"
Description: "Example of a medicine prescribed by its international non-proprietary name (INN): it has no registry product yet, so it carries no identifier"
Usage: #example
* language = #en
* code = inn-medication-name-cs#000439 "amoxicillin"
* status = #active
* doseForm = medication-doseform-cs#TAB101 "tablets"
* ingredient
  * item.concept = inn-medication-name-cs#000439 "amoxicillin"
  * isActive = true
  * strengthRatio
    * numerator
      * value = 500
      * unit = "mg"
      * system = $ucum
      * code = #mg
    * denominator
      * value = 1
      * unit = "piece"
      * system = $medication-total-volume-local-units
      * code = #piece

Invariant: uzcore-med-1
Description: "A Medication SHALL have an identifier with a system and a value, or a code from a code system; a name in code.text alone is not enough. A product from the national registry carries its registry identifiers; a medicine prescribed by its international non-proprietary name (INN) carries only the INN or ATC code."
Expression: "identifier.where(system.exists() and value.exists()).exists() or code.coding.exists()"
Severity: #error
