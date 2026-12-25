// This file contains the search parameters defined by the Digital Health Platform

Instance: uz-core-medicationknowledge-associated-medication
InstanceOf: SearchParameter
Description: "Search for medication reference entries by the medication they are about"
Usage: #definition
* url = "https://dhp.uz/fhir/core/SearchParameter/uz-core-medicationknowledge-associated-medication"
* name = "UZMedicationKnowledgeAssociatedMedication"
* title = "MedicationKnowledge associated medication"
* status = #active
* experimental = true
* date = "2026-11-09"
* publisher = "Uzinfocom"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* description = "Search for MedicationKnowledge entries by the Medication they are about (`associatedMedication`), for example to find the approved prices of a dispensed product. Base FHIR R5 has no search parameter on this element. Chain on `identifier` to search by a product identifier such as the GTIN without reading the Medication first."
* code = #associated-medication
* base = #MedicationKnowledge
* type = #reference
* expression = "MedicationKnowledge.associatedMedication"
* processingMode = #normal
* target = #Medication
* multipleOr = true
* chain = "identifier"

Instance: uz-core-flag-code
InstanceOf: SearchParameter
Description: "Search for flags by what they are about"
Usage: #definition
* url = "https://dhp.uz/fhir/core/SearchParameter/uz-core-flag-code"
* name = "UZFlagCode"
* title = "Flag code"
* status = #active
* experimental = true
* date = "2026-11-10"
* publisher = "Uzinfocom"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* description = "Search for Flag resources by what they are about (`code`), for example to find a patient's active medical deferrals from blood donation. Base FHIR R5 has no search parameter on this element."
* code = #code
* base = #Flag
* type = #token
* expression = "Flag.code"
* processingMode = #normal
* multipleOr = true

Instance: uz-core-supplyrequest-group-identifier
InstanceOf: SearchParameter
Description: "Search for supply requests by the group number they share"
Usage: #definition
* url = "https://dhp.uz/fhir/core/SearchParameter/uz-core-supplyrequest-group-identifier"
* name = "UZSupplyRequestGroupIdentifier"
* title = "SupplyRequest group identifier"
* status = #active
* experimental = true
* date = "2026-11-17"
* publisher = "Uzinfocom"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* description = "Search for SupplyRequest resources by the [group identifier](StructureDefinition-supplyrequest-group-identifier.html) shared by requests placed together, for example to find all blood components a hospital ordered for one operation. Base FHIR R5 has no group identifier on SupplyRequest; the code matches the `group-identifier` search parameter of the other request resources."
* code = #group-identifier
* base = #SupplyRequest
* type = #token
* expression = "SupplyRequest.extension('https://dhp.uz/fhir/core/StructureDefinition/supplyrequest-group-identifier').value.ofType(Identifier)"
* processingMode = #normal
* multipleOr = true

Instance: uz-core-device-manufacturer-country
InstanceOf: SearchParameter
Description: "Search for devices by the country of their manufacturer"
Usage: #definition
* url = "https://dhp.uz/fhir/core/SearchParameter/uz-core-device-manufacturer-country"
* name = "UZDeviceManufacturerCountry"
* title = "Device manufacturer country"
* status = #active
* experimental = true
* date = "2026-11-24"
* publisher = "Uzinfocom"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* description = "Search for Device resources by the country of the manufacturer (`property` with type `manufacturer-country`). Base FHIR R5 has no search parameter for device properties."
* code = #manufacturer-country
* base = #Device
* type = #token
* expression = "Device.property.where(type.coding.where(system = 'https://terminology.dhp.uz/fhir/core/CodeSystem/device-property-type-cs' and code = 'manufacturer-country').exists()).value.ofType(CodeableConcept)"
* processingMode = #normal
* multipleOr = true

Instance: uz-core-researchstudy-progress-state
InstanceOf: SearchParameter
Description: "Search for research studies by their recruitment state"
Usage: #definition
* url = "https://dhp.uz/fhir/core/SearchParameter/uz-core-researchstudy-progress-state"
* name = "UZResearchStudyProgressState"
* title = "ResearchStudy progress state"
* status = #active
* experimental = true
* date = "2026-12-10"
* publisher = "Uzinfocom"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* description = "Search for ResearchStudy resources by their current recruitment state: the `progressStatus.state` of the entry with `actual` = true and no `period.end`, for example `recruiting` to find the voluntary research groups patients can still join in the Patient Portal. Earlier states kept in the progressStatus timeline are not matched. Base FHIR R5 searches this element only in composite parameters, such as `progress-status-state-actual`, that pair it with a date or the actual flag."
* code = #progress-state
* base = #ResearchStudy
* type = #token
* expression = "ResearchStudy.progressStatus.where(actual = true and period.end.empty()).state"
* processingMode = #normal
* multipleOr = true

Instance: uz-core-inventoryreport-item-category
InstanceOf: SearchParameter
Description: "Search for inventory reports by inventory item category"
Usage: #definition
* url = "https://dhp.uz/fhir/core/SearchParameter/uz-core-inventoryreport-item-category"
* name = "UZInventoryReportItemCategory"
* title = "InventoryReport item category"
* status = #active
* experimental = true
* date = "2026-12-25"
* publisher = "Uzinfocom"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* description = "Search for InventoryReport entries by the category of an inventory item (`inventoryListing.item.category`)."
* code = #item-category
* base = #InventoryReport
* type = #token
* expression = "InventoryReport.inventoryListing.item.category"
* processingMode = #normal
* multipleOr = true

Instance: uz-core-inventoryreport-location
InstanceOf: SearchParameter
Description: "Search for inventory reports by inventory location"
Usage: #definition
* url = "https://dhp.uz/fhir/core/SearchParameter/uz-core-inventoryreport-location"
* name = "UZInventoryReportLocation"
* title = "InventoryReport location"
* status = #active
* experimental = true
* date = "2026-12-25"
* publisher = "Uzinfocom"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* description = "Search for InventoryReport entries by the location of the inventory (`inventoryListing.location`). Chain on `organization` to search by the organization managing the location."
* code = #location
* base = #InventoryReport
* type = #reference
* expression = "InventoryReport.inventoryListing.location"
* processingMode = #normal
* target = #Location
* multipleOr = true
* chain = "organization"
