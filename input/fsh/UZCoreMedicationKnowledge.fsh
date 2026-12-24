Profile: UZCoreMedicationKnowledge
Parent: MedicationKnowledge
Id: uz-core-medicationknowledge
Title: "UZ Core MedicationKnowledge"
Description: "Uzbekistan Core MedicationKnowledge profile, used to represent reference information about a medicinal product in DHP, including its status and approved prices such as the price ceiling, wholesale, retail and SHIF prices"

* ^status = #active
* ^experimental = true
* ^date = "2026-10-30"
* ^publisher = "Uzinfocom"

* identifier MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains medicationKnowledge 0..1 MS
* identifier[medicationKnowledge].system 1..1 MS
* identifier[medicationKnowledge].system = $medication-knowledge-number
* identifier[medicationKnowledge].value 1..1 MS
* identifier[medicationKnowledge] ^short = "Identifier of the medication reference entry, assigned by DHP"

* status MS
* status from MedicationKnowledgeStatusVS (required)
* status ^short = "active | inactive | entered-in-error: whether the product is available for prescribing, reimbursement and price checks"

* associatedMedication 1..1 MS
* associatedMedication only Reference(UZCoreMedication)
* associatedMedication ^short = "Medicinal product to which this reference information applies"

* author MS
* author only Reference(UZCoreOrganization)
* author ^short = "Organization responsible for publishing, approving or maintaining this record in DHP (e.g. SHIF for reimbursement or price ceiling)"

* regulatory MS
* regulatory ^short = "Regulatory information about the medicinal product, such as whether it is supplied on prescription and its narcotic or psychotropic control status"
* regulatory.regulatoryAuthority only Reference(UZCoreOrganization)
* regulatory.schedule MS
* regulatory.schedule ^short = "Schedule of the medicinal product, such as prescription-only, narcotic or psychotropic"
* regulatory.schedule ^slicing.discriminator.type = #value
* regulatory.schedule ^slicing.discriminator.path = "coding.system"
* regulatory.schedule ^slicing.rules = #open
* regulatory.schedule ^slicing.description = "Legal status of supply and narcotic and psychotropic control schedules from the medicinal product registry; schedules from other systems are allowed alongside them"
* regulatory.schedule ^slicing.ordered = false
* regulatory.schedule contains legalStatusOfSupply 0..1 MS and controlSchedule 0..* MS
* regulatory.schedule[legalStatusOfSupply] from LegalStatusOfSupplyVS (required)
* regulatory.schedule[legalStatusOfSupply].coding.system = $legal-status-of-supply
* regulatory.schedule[legalStatusOfSupply] ^short = "Whether the medicinal product is supplied on prescription or without one, as in the medicinal product registry"
* regulatory.schedule[controlSchedule] from MedicationRegulatoryScheduleVS (required)
* regulatory.schedule[controlSchedule].coding.system = Canonical(MedicationRegulatoryScheduleCS)
* regulatory.schedule[controlSchedule] ^short = "Narcotic or psychotropic control schedule from the medicinal product registry; a product can have both"
* relatedMedicationKnowledge.reference only Reference(UZCoreMedicationKnowledge)

* cost MS
* cost ^short = "Price information of the medicinal product (e.g. price ceiling, wholesale, retail, SHIF price)"
* cost.effectiveDate 1..1 MS
* cost.effectiveDate ^short = "Period during which the price applies: start date and, optionally, end date"
* cost.type MS
* cost.type from MedicationKnowledgeCostTypeVS (extensible)
* cost.type ^short = "Type of price set for the medicinal product"
* cost.source ^short = "Organization or system that provided the price (e.g. DTSJ)"
* cost.cost[x] MS
* cost.cost[x] only Money
* cost.cost[x] ^short = "Monetary value of the price with its currency"

Instance: example-medication-knowledge-price-ceiling
InstanceOf: UZCoreMedicationKnowledge
Title: "Example UZ Core MedicationKnowledge - Price Ceiling"
Description: "Example medication knowledge record with the price ceiling set by the State Health Insurance Fund."
Usage: #example

* language = #uz
* identifier[medicationKnowledge].value = "MK-2026-000123"

* status = $medicationknowledge-status#active

* author = Reference(Organization/example-organization-shif)

* associatedMedication = Reference(Medication/example-medication)

* cost[0].effectiveDate.start = "2026-10-01"
* cost[0].type = medicationknowledge-cost-type-cs#price-type-0001-00001 "Cheklangan narx"
* cost[0].source = "DTSJ"
* cost[0].costMoney.value = 4500.00
* cost[0].costMoney.currency = urn:iso:std:iso:4217#UZS

Instance: example-medication-knowledge-psychotropic
InstanceOf: UZCoreMedicationKnowledge
Title: "Example UZ Core MedicationKnowledge - Psychotropic Control"
Description: "Example medication knowledge record for diazepam, which the Pharmaceutical Committee registry lists as psychotropic."
Usage: #example

* language = #uz
* identifier[medicationKnowledge].value = "MK-2026-000124"

* status = $medicationknowledge-status#active

* associatedMedication = Reference(Medication/example-medication-diazepam)

* regulatory[0].regulatoryAuthority = Reference(Organization/example-organization-pharmaceutical-committee)
* regulatory[0].schedule[legalStatusOfSupply] = $legal-status-of-supply#100000072084
* regulatory[0].schedule[controlSchedule] = medication-regulatory-schedule-cs#medication-regulatory-schedule-0001-00002 "Psixotrop modda"

Instance: example-organization-pharmaceutical-committee
InstanceOf: UZCoreOrganization
Title: "Example UZ Core Organization - Pharmaceutical Committee"
Description: "Example of the Pharmaceutical Committee as the regulatory authority that keeps the medicinal product registry"
Usage: #example
* language = #uz
* active = true
* name = "Farmatsevtika qo'mitasi"

Instance: example-organization-shif
InstanceOf: UZCoreOrganization
Title: "Example UZ Core Organization - State Health Insurance Fund"
Description: "Example of the State Health Insurance Fund as the organization that publishes medication prices"
Usage: #example
* language = #uz
* active = true
* name = "Davlat tibbiy sug'urta jamg'armasi"
