Profile: UZCoreSubstance
Parent: Substance
Id: uz-core-substance
Title: "UZ Core Substance"
Description: "Uzbekistan Core Substance profile, used to record a substance or a specific unit or batch of a product, such as a sample of a food product taken by a sanitary-epidemiological laboratory, with its manufacturer and manufacturing date"
* ^status = #active
* ^experimental = true
* ^date = "2026-12-07"
* ^publisher = "Uzinfocom"

* identifier MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Identifiers of the substance or product unit in source systems"
* identifier ^slicing.ordered = false
* identifier contains sanitarySample 0..1 MS
* identifier[sanitarySample]
  * ^short = "Sample number from the sample's QR code: sampling act ID and the sample's sequence number in the act, such as 247-1; unique nationwide"
  * system 1..1 MS
  * system = $sanitary-sample-number
  * value 1..1 MS

* extension contains $medication-manufacturingBatch named manufacturingBatch 0..1 MS
* extension[manufacturingBatch] ^short = "Manufacturer and manufacturing date of the product batch"
* extension[manufacturingBatch].extension[assignedManufacturer] MS
* extension[manufacturingBatch].extension[assignedManufacturer] ^short = "Manufacturer of the product; its name may be sent in valueReference.display alone"
* extension[manufacturingBatch].extension[assignedManufacturer].valueReference only Reference(UZCoreOrganization)
* extension[manufacturingBatch].extension[manufacturingDate] MS
* extension[manufacturingBatch].extension[manufacturingDate] ^short = "Date the product was manufactured"

* instance MS
* instance ^short = "true: a specific unit or batch of a product, such as a food sample; false: a kind of substance"

* status MS
* status from SubstanceStatusVS (required)
* status ^short = "active | inactive | entered-in-error"

* category MS
* category ^slicing.discriminator.type = #value
* category ^slicing.discriminator.path = "$this"
* category ^slicing.rules = #open
* category ^slicing.description = "General substance categories from the HL7 value set; categories from other systems are allowed alongside them"
* category ^slicing.ordered = false
* category contains substanceCategory 0..* MS
* category[substanceCategory] from SubstanceCategoryVS (required)
* category[substanceCategory] ^short = "General category of the substance, such as food for a food sample"

* code MS
* code.concept MS
* code.concept ^short = "The substance or product, by its name from the source system in text"
* code.concept.text 1..1 MS
* code.concept.text ^short = "Name of the substance or product used in the source system"

Instance: example-substance-food-sample
InstanceOf: UZCoreSubstance
Title: "Example UZ Core Substance - Food Sample"
Description: "A yogurt sample taken by a sanitary-epidemiological laboratory, with its manufacturer and manufacturing date"
Usage: #example
* language = #uz
* identifier[sanitarySample]
  * system = $sanitary-sample-number
  * value = "247-1"
* extension[manufacturingBatch]
  * extension[assignedManufacturer].valueReference.display = "\"Musaffo sut\" MChJ"
  * extension[manufacturingDate].valueDateTime = "2026-11-20"
* instance = true
* status = #active
* category[substanceCategory] = $substance-category#food
* code.concept.text = "Qatiq"
