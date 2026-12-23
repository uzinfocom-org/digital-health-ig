// This file contains definitions of our internally-defined naming systems

Instance: uzb-hrm-argos
InstanceOf: NamingSystem
Description: "Healthcare provider identifiers assigned by the Uzbekistan Human Resource Management (HRM) system"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-hrm-argos"
* name = "UzbekistanHrmArgosSystem"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Agency for the Development of Public Service of Uzbekistan"
* date = "2025-11-06"
* type = $identifier-type#NPI "National provider identifier"
* description = "Naming system for healthcare provider identifiers assigned by the Uzbekistan Human Resource Management (HRM) system"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying healthcare providers, facilities, and resources within the Uzbekistan healthcare system"
* uniqueId[0].type = #uri
* uniqueId[=].value = $organization-argos-id-system
* uniqueId[=].preferred = true
* uniqueId[=].comment = "This is the canonical URI for the Uzbekistan HRM Argos system"

Instance: uzb-moh-id
InstanceOf: NamingSystem
Description: "Organization identifiers assigned by the Ministry of Health (MOH) of Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-moh-id"
* name = "UzbekistanMohOrganizationSystem"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-06-08"
* type = $identifier-type#XX "Organization identifier"
* description = "Naming system for healthcare organization identifiers assigned by the Ministry of Health of the Republic of Uzbekistan"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used to uniquely identify healthcare organizations managed or registered by the Ministry of Health of the Republic of Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = $organization-moh-id-system
* uniqueId[=].preferred = true
* uniqueId[=].comment = "This is the canonical URI for the Uzbekistan Ministry of Health organization identifier system"
Instance: uzb-dhp-id
InstanceOf: NamingSystem
Description: "Organization identifiers assigned by the Digital Health Platform (DHP) of Uzbekistan"
Usage: #definition

* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-dhp-id"
* name = "UzbekistanDhpOrganizationSystem"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Digital Health Platform of the Republic of Uzbekistan"
* date = "2026-06-08"
* description = "Naming system for healthcare organization identifiers assigned by the Digital Health Platform of the Republic of Uzbekistan"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used to uniquely identify healthcare organizations registered in the Digital Health Platform of the Republic of Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = $organization-dhp-id-system
* uniqueId[=].preferred = true
* uniqueId[=].comment = "This is the canonical URI for the Uzbekistan Digital Health Platform organization identifier system"

Instance: uzb-shif
InstanceOf: NamingSystem
Description: "Organization identifiers assigned by the State Health Insurance Fund (SHIF) of Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-shif"
* name = "UzbekistanShifSystem"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "State Health Insurance Fund of the Republic of Uzbekistan"
* date = "2026-05-19"
* type = $identifier-type#PRN "Provider number"
* description = "Naming system for organization identifiers assigned by the State Health Insurance Fund (SHIF) of the Republic of Uzbekistan to healthcare organizations that have entered into contracts with the Fund."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying healthcare organizations that have contracts with the State Health Insurance Fund of Uzbekistan."
* uniqueId[0].type = #uri
* uniqueId[=].value = $organization-shif-id-system
* uniqueId[=].preferred = true
* uniqueId[=].comment = "This is the canonical URI for the Uzbekistan SHIF organization identifier system"

Instance: uzb-hrm-argos-practitioner
InstanceOf: NamingSystem
Description: "Healthcare professional identifiers assigned by the Uzbekistan Human Resource Management (HRM) system"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-hrm-argos-practitioner"
* name = "UzbekistanHrmArgosPractitionerSystem"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Agency for the Development of Public Service of Uzbekistan"
* date = "2025-11-12"
* type = $identifier-type#NI "National unique individual identifier"
* description = "Naming system for healthcare professional identifiers assigned by the Uzbekistan Human Resource Management (HRM) system"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying healthcare professionals within the Uzbekistan healthcare system"
* uniqueId[0].type = #uri
* uniqueId[=].value = $practitioner-argos-id-system
* uniqueId[=].preferred = true
* uniqueId[=].comment = "This is the canonical URI for the Uzbekistan HRM Argos practitioner system"

Instance: uzb-soliq
InstanceOf: NamingSystem
Description: "Tax identification numbers and other identifiers assigned by the Uzbekistan Tax Authority (Soliq)"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-soliq"
* name = "UzbekistanSoliqSystem"
* status = #active
* kind = #identifier
* date = "2025-11-06"
* publisher = "Uzinfocom"
* responsible = "State Tax Committee of the Republic of Uzbekistan"
* type = $identifier-type#TAX "Tax ID number"
* description = "Naming system for tax identification numbers and other identifiers assigned by the Uzbekistan Tax Authority (Soliq)"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying individuals, organizations, and entities for tax purposes within Uzbekistan."
* uniqueId[0].type = #uri
* uniqueId[=].value = $organization-tax-id-system
* uniqueId[=].preferred = true
* uniqueId[=].comment = "This is the canonical URI for the Uzbekistan Tax Authority (Soliq) system"

Instance: patient-id-uzb-passport-local
InstanceOf: NamingSystem
Description: "Local (internal) passport identifiers assigned by the Uzbekistan Personalization Agency"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/patient-id-uzb-passport-local"
* name = "UzbekistanPassportLocalSystem"
* status = #active
* kind = #identifier
* date = "2025-11-06"
* publisher = "Uzinfocom"
* responsible = "Personalization Agency under the Ministry of Justice of the Republic of Uzbekistan"
* type = $identifier-type#PPN "Passport number"
* description = "Naming system for local (internal) passport identifiers assigned by the Personalization Agency under the Ministry of Justice of the Republic of Uzbekistan. See https://gov.uz/ru/advice/NaN/document/1628 for legal justification."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying individuals through their local passport numbers within the Uzbekistan identification system. Local passports are used for domestic identification."
* uniqueId[0].type = #uri
* uniqueId[=].value = $passport-local
* uniqueId[=].preferred = true

Instance: patient-id-uzb-passport-international
InstanceOf: NamingSystem
Description: "International passport identifiers assigned by the Uzbekistan Personalization Agency"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/patient-id-uzb-passport-international"
* name = "UzbekistanPassportInternationalSystem"
* status = #active
* kind = #identifier
* date = "2025-11-06"
* publisher = "Uzinfocom"
* responsible = "Personalization Agency under the Ministry of Justice of the Republic of Uzbekistan"
* type = $identifier-type#PPN "Passport number"
* description = "Naming system for international passport identifiers assigned by the Personalization Agency under the Ministry of Justice of the Republic of Uzbekistan. See https://gov.uz/ru/advice/NaN/document/1628 for legal justification."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying individuals through their international passport numbers within the Uzbekistan identification system. International passports are used for travel abroad."
* uniqueId[0].type = #uri
* uniqueId[=].value = $passport-international
* uniqueId[=].preferred = true

Instance: patient-id-uzb-passport-diplomatic
InstanceOf: NamingSystem
Description: "Diplomatic passport identifiers assigned by the Uzbekistan Ministry of Foreign Affairs"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/patient-id-uzb-passport-diplomatic"
* name = "UzbekistanPassportDiplomaticSystem"
* status = #active
* kind = #identifier
* date = "2025-11-06"
* publisher = "Uzinfocom"
* responsible = "Ministry of Foreign Affairs of the Republic of Uzbekistan"
* type = $identifier-type#PPN "Passport number"
* description = "Naming system for diplomatic passport identifiers assigned by the Ministry of Foreign Affairs of the Republic of Uzbekistan. Diplomatic passports are issued to government officials and diplomats for official travel."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying individuals through their diplomatic passport numbers within the Uzbekistan identification system. Diplomatic passports are issued to diplomats and government officials for official international travel."
* uniqueId[0].type = #uri
* uniqueId[=].value = $diplomaticpassport
* uniqueId[=].preferred = true

Instance: patient-id-uzb-national-id
InstanceOf: NamingSystem
Description: "National unique identifiers (PINFL) assigned by the Uzbekistan Personalization Agency"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/patient-id-uzb-national-id"
* name = "UzbekistanNationalUniqueIdSystem"
* status = #active
* kind = #identifier
* date = "2025-11-06"
* publisher = "Uzinfocom"
* responsible = "Personalization Agency under the Ministry of Justice of the Republic of Uzbekistan"
* type = $identifier-type#NI "National unique individual identifier"
* description = "Naming system for national unique identifiers (PINFL - Personal Identification Number for Foreign and Local citizens) assigned by the Personalization Agency under the Ministry of Justice of the Republic of Uzbekistan. See https://legal-force.uz/pinfl and https://lex.uz/docs/444922#444943 for more information."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for uniquely identifying individuals (citizens and residents) within the Uzbekistan national identification system."
* uniqueId[0].type = #uri
* uniqueId[=].value = $nationaluniqueID
* uniqueId[=].preferred = true

Instance: patient-id-uzb-birth-certificate
InstanceOf: NamingSystem
Description: "Birth certificate identifiers assigned by the Uzbekistan Personalization Agency"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/patient-id-uzb-birth-certificate"
* name = "UzbekistanBirthCertificateSystem"
* status = #active
* kind = #identifier
* date = "2025-11-06"
* publisher = "Uzinfocom"
* responsible = "Personalization Agency under the Ministry of Justice of the Republic of Uzbekistan"
* type = $identifier-type#BCT "Birth Certificate"
* description = "Naming system for birth certificate identifiers assigned by the Personalization Agency under the Ministry of Justice of the Republic of Uzbekistan. See https://gov.uz/ru/advice/58/document/1444 for legal justification."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying individuals through their birth certificate numbers within the Uzbekistan civil registration system."
* uniqueId[0].type = #uri
* uniqueId[=].value = $birthcertificate
* uniqueId[=].preferred = true

Instance: patient-id-uzb-drivers-license
InstanceOf: NamingSystem
Description: "Driver's license identifiers assigned by the Uzbekistan Ministry of Internal Affairs"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/patient-id-uzb-drivers-license"
* name = "UzbekistanDriversLicenseSystem"
* status = #active
* kind = #identifier
* date = "2025-11-06"
* publisher = "Uzinfocom"
* responsible = "Ministry of Internal Affairs of the Republic of Uzbekistan"
* type = $identifier-type#DL "Driver's license number"
* description = "Naming system for driver's license identifiers assigned by the Ministry of Internal Affairs of the Republic of Uzbekistan. See https://lex.uz/docs/3127705 for legal justification."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying individuals through their driver's license numbers within the Uzbekistan transportation system."
* uniqueId[0].type = #uri
* uniqueId[=].value = $driverslicense
* uniqueId[=].preferred = true

Instance: patient-id-uzb-health-card
InstanceOf: NamingSystem
Description: "Health card number identifiers assigned by the Uzbekistan Ministry of Health"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/patient-id-uzb-health-card"
* name = "UzbekistanHealthCardNumberSystem"
* status = #active
* kind = #identifier
* date = "2025-11-06"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* type = $identifier-type#HC "Health Card Number"
* description = "Naming system for health card number identifiers assigned by the Ministry of Health of the Republic of Uzbekistan. See https://yuz.uz/ru/news/elektronne-meditsinskie-kart-prosto-sovremenno-i-kachestvennofor legal justification."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying individuals through their health card numbers within the Uzbekistan healthcare system."
* uniqueId[0].type = #uri
* uniqueId[=].value = $healthcard
* uniqueId[=].preferred = true

Instance: patient-id-uzb-military-id
InstanceOf: NamingSystem
Description: "Military ID number identifiers assigned by the Uzbekistan Ministry of Defense"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/patient-id-uzb-military-id"
* name = "UzbekistanMilitaryIdNumberSystem"
* status = #active
* kind = #identifier
* date = "2025-11-06"
* publisher = "Uzinfocom"
* responsible = "Ministry of Defense of the Republic of Uzbekistan"
* type = $identifier-type#MI "Military ID number"
* description = "Naming system for military ID number identifiers assigned by the Ministry of Defense of the Republic of Uzbekistan. See https://www.lex.uz/acts/249045 for legal justification."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying military personnel through their military ID numbers within the Uzbekistan defense system."
* uniqueId[0].type = #uri
* uniqueId[=].value = $militaryID
* uniqueId[=].preferred = true

Instance: patient-id-uzb-penitentiary-number
InstanceOf: NamingSystem
Description: "Penitentiary institution number identifiers assigned by the Uzbekistan correctional system"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/patient-id-uzb-penitentiary-number"
* name = "UzbekistanPenitentiaryInstitutionNumberSystem"
* status = #active
* kind = #identifier
* date = "2025-11-06"
* publisher = "Uzinfocom"
* responsible = "TBD - Responsible authority to be determined"
* type = $identifier-type#PCN "Penitentiary/correctional institution Number"
* description = "Naming system for penitentiary/correctional institution number identifiers assigned within the Uzbekistan correctional system. Responsible authority and legal justification to be determined."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying individuals within the Uzbekistan penitentiary/correctional institution system."
* uniqueId[0].type = #uri
* uniqueId[=].value = $penitentiaryinstitution
* uniqueId[=].preferred = true

Instance: patient-id-uzb-unknown-patient
InstanceOf: NamingSystem
Description: "Identifiers for unidentified patients when receiving organization is unknown (fallback)"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/patient-id-uzb-unknown-patient"
* name = "UzbekistanUnknownPatientCodeSystem"
* status = #active
* kind = #identifier
* date = "2025-11-06"
* publisher = "Uzinfocom"
* responsible = "Healthcare providers in Uzbekistan"
* type = $identifier-type#MR "Medical record number"
* description = "Naming system for identifiers assigned to unidentified patients (e.g., unconscious patients who cannot provide identification) when the receiving healthcare organization is unknown or its tax ID (Soliq) is not available. This is a fallback; the preferred approach is to use organization-specific temporary medical record numbers (https://dhp.uz/fhir/core/sid/pid/uz/prn/{soliq-id}/mrt) when the organization is known."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for temporarily identifying unidentified patients (e.g., unconscious patients) when the receiving healthcare organization is unknown or its tax ID is not available. Prefer using the organization-scoped temporary medical record number system when the organization is known (e.g., https://dhp.uz/fhir/core/sid/pid/uz/prn/200935935/mrt for an organization with tax ID 200935935)."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/pid/uz/mrt"
* uniqueId[=].preferred = true

Instance: patient-id-uzb-provider-assigned
InstanceOf: NamingSystem
Description: "Provider-assigned patient identifiers issued by healthcare organizations for unidentified patients"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/patient-id-uzb-provider-assigned"
* name = "UzbekistanProviderAssignedIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2025-11-13"
* publisher = "Uzinfocom"
* responsible = "Healthcare providers in Uzbekistan"
* type = $identifier-type#PRN "Provider number"
* description = "Naming system for patient identifiers assigned by individual healthcare organizations for unidentified patients. The system URI includes the organization's tax ID (Soliq) to scope identifiers to the issuing organization. Format: https://dhp.uz/fhir/core/sid/pid/uz/prn/{soliq-id}"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying patients with organization-specific identifiers. Each organization uses their tax ID to create a unique identifier namespace."
* uniqueId[0].type = #uri
* uniqueId[=].value = $provider-number
* uniqueId[=].preferred = false
* uniqueId[=].comment = "This is the base URI pattern. In practice, append the organization's tax ID: https://dhp.uz/fhir/core/sid/pid/uz/prn/{soliq-id}"

Instance: patient-id-uzb-temp-medical-record
InstanceOf: NamingSystem
Description: "Temporary medical record numbers for unidentified patients (preferred approach)"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/patient-id-uzb-temp-medical-record"
* name = "UzbekistanTempMedicalRecordSystem"
* status = #active
* kind = #identifier
* date = "2025-11-13"
* publisher = "Uzinfocom"
* responsible = "Healthcare providers in Uzbekistan"
* type = $identifier-type#MRT "Temporary Medical Record Number"
* description = "Naming system for temporary medical record numbers assigned to unidentified patients (e.g., unconscious patients who cannot provide identification) by healthcare organizations. This is the preferred approach when the receiving organization is known. The system URI includes the organization's tax ID (Soliq) to scope identifiers to the issuing organization. Format: https://dhp.uz/fhir/core/sid/pid/uz/prn/{soliq-id}/mrt"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for temporarily identifying unidentified patients (e.g., unconscious patients) with organization-specific medical record numbers when the receiving organization is known. This is preferred over the unknown patient identifier system as it provides traceability to the issuing organization."
* uniqueId[0].type = #uri
* uniqueId[=].value = $temp-medical-record-pattern
* uniqueId[=].preferred = true
* uniqueId[=].comment = "This is the URI pattern placeholder (000000000 represents the organization's tax ID). In practice, replace 000000000 with the actual organization's tax ID: https://dhp.uz/fhir/core/sid/pid/uz/prn/{soliq-id}/mrt"

Instance: location-unit
InstanceOf: NamingSystem
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/location-unit"
* name = "UzDhpLocationUnitSystem"
* status = #active
* kind = #identifier
* date = "2025-11-06"
* publisher = "Uzinfocom"
* responsible = "Uzinfocom"
* type = $identifier-type#FI "Facility ID"
* description = "Naming system for unique identifiers assigned to location units such as branches, wards, beds, and warehouses within healthcare facilities in the Uzbekistan Digital Health Platform"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying specific units within healthcare locations, such as branches, departments, wards, beds, and warehouses."
* uniqueId.type = #uri
* uniqueId.value = $location-unit
* uniqueId.preferred = true
* uniqueId.comment = "This is the canonical URI for the Uzbekistan DHP Location Unit identifier system"

Instance: episodeofcare-identifier
InstanceOf: NamingSystem
Usage: #definition
Description: "Identifier system used for EpisodeOfCare resources within the Uzbekistan DHP context."
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/episodeofcare-identifier"
* name = "UzDhpEpisodeOfCareIdentifier"
* status = #active
* kind = #identifier
* date = "2025-11-06"
* publisher = "Uzinfocom"
* type = http://terminology.hl7.org/CodeSystem/v2-0203#VN "Visit number"
* uniqueId[0].type = #uri
* uniqueId[0].value = "http://dhp.uz/ids/episode-of-care"
* uniqueId[0].preferred = true

Instance: uz-pharm-box-id
InstanceOf: NamingSystem
Description: "NamingSystem for the Pharmaceutical Committee registry identifier of a registered medicinal product."
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uz-pharm-box-id"
* name = "UzbekistanPharmBoxGroupID"
* status = #active
* kind = #identifier
* date = "2025-10-06"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan."
* description = "Pharmaceutical Committee medicine registry identifier (box_group_id) of a registered product: its trade name, dosage form, strength and pack."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Use as Identifier.system in Medication.identifier for the box_group_id of a Pharmaceutical Committee registry record: it names the registered product, not one pack or carton."
* uniqueId[0].type = #uri
* uniqueId[=].value = $uzpharmBoxGroupID
* uniqueId[=].preferred = true
* uniqueId[=].comment = "Canonical URI to populate Identifier.system when recording a registry box_group_id."

Instance: uz-pharm-device-item-id
InstanceOf: NamingSystem
Description: "NamingSystem for the Pharmaceutical Committee registry identifier of a registered medical device variant."
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uz-pharm-device-item-id"
* name = "UzbekistanPharmDeviceItemID"
* status = #active
* kind = #codesystem
* date = "2026-11-23"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan."
* description = "Pharmaceutical Committee medical device registry identifier (device_item_id) of a registered device variant in a registration certificate."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Use as Coding.system in Device.type for the device_item_id of a Pharmaceutical Committee registry record: it names the registered model, not one unit."
* uniqueId[0].type = #uri
* uniqueId[=].value = $uzpharmDeviceItemID
* uniqueId[=].preferred = true
* uniqueId[=].comment = "Canonical URI to populate Coding.system when recording a registry device_item_id."

Instance: uz-pharm-device-id
InstanceOf: NamingSystem
Description: "NamingSystem for the Pharmaceutical Committee registry identifier of a registered medical device."
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uz-pharm-device-id"
* name = "UzbekistanPharmDeviceID"
* status = #active
* kind = #codesystem
* date = "2026-11-23"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan."
* description = "Pharmaceutical Committee medical device registry identifier (device_id) of a registered device; shared by all its variants."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Use as Coding.system in Device.type for the device_id of a Pharmaceutical Committee registry record: it names the registered model, not one unit."
* uniqueId[0].type = #uri
* uniqueId[=].value = $uzpharmDeviceID
* uniqueId[=].preferred = true
* uniqueId[=].comment = "Canonical URI to populate Coding.system when recording a registry device_id."

Instance: global-trade-item-id
InstanceOf: NamingSystem
Description: "NamingSystem for globally standardized trade identifiers (GTIN) used for medicinal products."
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/global-trade-item-id"
* name = "GlobalTradeItemID"
* status = #active
* kind = #identifier
* date = "2025-10-09"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan."
* description = "Identifies the Global Trade Item Number (GTIN) assigned to medicinal products distributed in Uzbekistan, ensuring global interoperability in product identification."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Use as Identifier.system when recording a GTIN for any medicine or medical device in FHIR resources such as Medication, Device, or MedicationRequest."
* uniqueId[0].type = #uri
* uniqueId[=].value = $globalTradeItemID 
* uniqueId[=].preferred = true
* uniqueId[=].comment = "Canonical URI to be used as Identifier.system for GTIN codes in product records."

Instance: uz-marking-id
InstanceOf: NamingSystem
Description: "NamingSystem for Uzbekistan's national marking identifiers (Asl Belgisi)."
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uz-marking-id"
* name = "AslBelgisiMarkingID"
* status = #active
* kind = #identifier
* date = "2025-10-09"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan."
* description = "Identifies the national marking (Asl Belgisi) code assigned to serialized pharmaceutical packages within Uzbekistan's track-and-trace system."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Use as Identifier.system when referencing the Asl Belgisi marking ID in medication packaging, transport, and verification records."
* uniqueId[0].type = #uri
* uniqueId[=].value = $markingID
* uniqueId[=].preferred = true
* uniqueId[=].comment = "Canonical URI to populate Identifier.system when recording an Asl Belgisi marking identifier."

Instance: registration-certificate-id
InstanceOf: NamingSystem
Description: "NamingSystem for official registration certificate identifiers for medicines and medical devices."
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/registration-certificate-id"
* name = "RegistrationCertificateID"
* status = #active
* kind = #identifier
* date = "2025-10-09"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan."
* description = "Represents the registration certificate number assigned by the Ministry of Health of the Republic of Uzbekistan to authorize the marketing of medicinal products and medical devices."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Use as Identifier.system when capturing or validating the registration certificate number of a medicine or medical device in regulatory and inventory systems."
* uniqueId[0].type = #uri
* uniqueId[=].value = $registrationCertificateID
* uniqueId[=].preferred = true
* uniqueId[=].comment = "Canonical URI to be used as Identifier.system for registration certificate identifiers."

Instance: product-service-id
InstanceOf: NamingSystem
Description: "NamingSystem for national product and service classification codes."
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/product-service-id"
* name = "ProductServiceID"
* status = #active
* kind = #identifier
* date = "2025-10-09"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan."
* description = "Represents the Product and Service Identification Code (ICPS) used to categorize medicines, healthcare products, and services within Uzbekistan's health information systems."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Use as Identifier.system when referencing ICPS-based codes in product catalogs, invoices, or billing-related FHIR resources."
* uniqueId[0].type = #uri
* uniqueId[=].value = $productServiceID
* uniqueId[=].preferred = true
* uniqueId[=].comment = "Canonical URI to populate Identifier.system for ICPS product and service codes."
/*
Instance: uz-pharm-id
InstanceOf: NamingSystem
Description: "NamingSystem for identifiers issued by the Uzbekistan Pharmaceutical Agency."
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uz-pharm-id"
* name = "Pharmaceutical agency drug id"
* status = #active
* kind = #identifier
* date = "2025-10-09"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan."
* description = "Represents the official drug identifier (Pharm ID) assigned by the Pharmaceutical Agency of Uzbekistan for national medicine registry management and data exchange."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Use as Identifier.system when recording or exchanging official Pharmaceutical Agency drug identifiers in FHIR resources like Medication or MedicationKnowledge."
* uniqueId[0].type = #uri
* uniqueId[=].value = $uzpharm-agency
* uniqueId[=].preferred = true
* uniqueId[=].comment = "Canonical URI to be used as Identifier.system for Pharmaceutical Agency drug identifiers."
*/
Instance: who-ichi
InstanceOf: NamingSystem
Description: "WHO International Classification of Health Interventions (ICHI)"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/who-ichi"
* name = "WhoIchiCodeSystem"
* status = #active
* kind = #codesystem
* date = "2026-01-30"
* publisher = "World Health Organization"
* responsible = "World Health Organization"
* description = "WHO International Classification of Health Interventions (ICHI) is a common tool for reporting and analyzing health interventions for clinical and statistical purposes."
* jurisdiction = http://unstats.un.org/unsd/methods/m49/m49.htm#001 "World"
* usage = "Used to classify health interventions for statistical reporting and clinical documentation."
* uniqueId[0].type = #uri
* uniqueId[=].value = "http://id.who.int/icd/release/11/ichi"
* uniqueId[=].preferred = true
* uniqueId[=].comment = "Canonical URI for ICHI. ICHI is a linearization of the ICD-11 Foundation Component, so it shares the icd/release/11 namespace with ICD-11 MMS and ICF."

Instance: ssv-organization-type-level
InstanceOf: NamingSystem
Description: "SSV classification of healthcare facility administrative levels (republican, regional, urban, district, etc.)"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/ssv-organization-type-level"
* name = "SSVOrganizationTypeLevel"
* status = #active
* kind = #codesystem
* date = "2026-03-24"
* publisher = "Uzinfocom"
* responsible = "State Statistics Committee of the Republic of Uzbekistan"
* description = "Classification of healthcare facilities by administrative level, maintained by the State Statistics Committee (SSV) of the Republic of Uzbekistan."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for classifying healthcare organizations by their administrative subordination level within the Uzbekistan healthcare system."
* uniqueId[0].type = #uri
* uniqueId[=].value = $ssv-organization-type-level
* uniqueId[=].preferred = true

Instance: ssv-organization-type-medical
InstanceOf: NamingSystem
Description: "SSV classification of healthcare facility medical types (hospital, polyclinic, dispensary, etc.)"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/ssv-organization-type-medical"
* name = "SSVOrganizationTypeMedical"
* status = #active
* kind = #codesystem
* date = "2026-03-24"
* publisher = "Uzinfocom"
* responsible = "State Statistics Committee of the Republic of Uzbekistan"
* description = "Classification of healthcare facilities by medical type, maintained by the State Statistics Committee (SSV) of the Republic of Uzbekistan."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for classifying healthcare organizations by their medical facility type within the Uzbekistan healthcare system."
* uniqueId[0].type = #uri
* uniqueId[=].value = $ssv-organization-type-medical
* uniqueId[=].preferred = true

Instance: ssv-organization-type-service
InstanceOf: NamingSystem
Description: "SSV classification of healthcare facility service types (outpatient, inpatient, emergency, etc.)"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/ssv-organization-type-service"
* name = "SSVOrganizationTypeService"
* status = #active
* kind = #codesystem
* date = "2026-03-24"
* publisher = "Uzinfocom"
* responsible = "State Statistics Committee of the Republic of Uzbekistan"
* description = "Classification of healthcare facilities by service delivery type, maintained by the State Statistics Committee (SSV) of the Republic of Uzbekistan."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for classifying healthcare organizations by their service delivery capabilities within the Uzbekistan healthcare system."
* uniqueId[0].type = #uri
* uniqueId[=].value = $ssv-organization-type-service
* uniqueId[=].preferred = true

Instance: patient-id-uzb-pension-number
InstanceOf: NamingSystem
Description: "The pension number identifier is used to determine whether a patient is registered in the pension system and to identify the type of pension received."
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/patient-id-uzb-pension-number"
* name = "UzbekistanPensionNumberSystem"
* status = #active
* kind = #identifier
* date = "2026-01-08"
* publisher = "Uzinfocom"
* responsible = "Ministry of Finance of the Republic of Uzbekistan (Pension Fund)"
* type = $identifier-type#PEN "Pension Number"
* description = "Naming system defining the pension number identifier issued by the Ministry of Finance of the Republic of Uzbekistan (Pension Fund), as referenced by the national identifier system and integrated with the e-government platform (iskm.egov.uz/minfin/services/pension/pinnp). The pension number associated with different pension types, including old-age pension, disability pension, survivor's pension, and other pension categories." 
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used to record and exchange a patient's pension number for administrative and eligibility purposes, including verification of pensioner status and applicable social or healthcare benefits. This identifier is not intended to replace national personal identifiers (such as JShShIR) and should be used only when pension-related identification is required."
* uniqueId[0].type = #uri
* uniqueId[=].value = $pension-number
* uniqueId[=].preferred = true

Instance: diagnostic-report-id
InstanceOf: NamingSystem
Description: "Identifier used to uniquely identify a diagnostic report within the Uzbekistan digital health system."
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/diagnostic-report-id"
* name = "UzbekistanDiagnosticReportIdSystem"
* status = #active
* kind = #identifier
* date = "2026-02-06"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* description = "Naming system defining the identifier assigned to diagnostic reports within Uzbekistan’s national health information exchange. This identifier ensures uniqueness of laboratory and clinical diagnostic reports and supports interoperability across healthcare providers, laboratories, and national registries."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used to record and exchange unique identifiers for diagnostic reports across healthcare systems, including laboratory results and imaging reports. This identifier supports traceability, result validation, and integration with national eHealth services."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://terminology.dhp.uz/fhir/core/NamingSystem/diagnostic-report-id"
* uniqueId[=].preferred = true

Instance: immunization-identifier
InstanceOf: NamingSystem
Usage: #definition
Title: "Immunization Identifier"
Description: "Identifier system for immunization records in Uzbekistan."
* name = "ImmunizationIdentifier"
* status = #active
* kind = #identifier
* date = "2026-04-29"
* publisher = "Uzinfocom"
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://terminology.dhp.uz/fhir/core/NamingSystem/immunization-identifier"
* uniqueId[0].preferred = true

Instance: uzb-mis-dmed
InstanceOf: NamingSystem
Description: "Clinical record identifiers issued by the Uzbekistan Medical Information System (MIS)"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-mis-dmed"
* name = "UzbekistanMedicalInformationSystem"
* status = #active
* kind = #identifier
* date = "2026-05-11"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* type = $identifier-type#FILL "Filler Identifier"
* description = "Naming system for clinical record identifiers (e.g., procedure, encounter, observation IDs) issued by the Uzbekistan Medical Information System (MIS) at https://mis.dmed.uz."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifying clinical records assigned by the Uzbekistan Medical Information System."
* uniqueId[0].type = #uri
* uniqueId[=].value = $mis-dmed-uz
* uniqueId[=].preferred = true

Instance: uzb-blood-unit-number
InstanceOf: NamingSystem
Description: "Local blood product unit identifiers issued by blood services in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-blood-unit-number"
* name = "UzbekistanBloodProductUnitNumber"
* status = #active
* kind = #identifier
* date = "2026-10-08"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* description = "Naming system for local identifiers of individual blood product units. The collecting blood service assigns the original unit number when collection is registered. The processing blood service assigns a distinct unit number to each derived component or aliquot. These identifiers support labeling, inventory management and product traceability; they are not ISBT 128 Donation Identification Numbers."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in BiologicallyDerivedProduct.identifier.system. Values must be unique across participating blood services within this namespace, using coordinated allocation or an issuer-qualified value. Record the issuing service in identifier.assigner. Preserve the unit number throughout the product lifecycle; derived components receive their own unit numbers."
* uniqueId[0].type = #uri
* uniqueId[=].value = $blood-unit-number
* uniqueId[=].preferred = true

Instance: uzb-blood-donation-number
InstanceOf: NamingSystem
Description: "Local blood donation event identifiers issued by collecting blood services in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-blood-donation-number"
* name = "UzbekistanBloodDonationNumber"
* status = #active
* kind = #identifier
* date = "2026-10-08"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* description = "Naming system for local blood donation event identifiers assigned by the collecting blood service when collection is registered. The donation number supports donor-to-product and product-to-donor traceability and is retained on all products derived from that single donation. This local numbering scheme does not assert ISBT 128 compliance."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in BiologicallyDerivedProduct.biologicalSourceEvent.system. Values must be unique across participating blood services within this namespace, using coordinated allocation or an issuer-qualified value. Record the collecting service in biologicalSourceEvent.assigner. Derived components retain the original donation number. Do not use a donor identifier. This namespace does not cover pooling events."
* uniqueId[0].type = #uri
* uniqueId[=].value = $blood-donation-number
* uniqueId[=].preferred = true

Instance: uzb-supply-request-number
InstanceOf: NamingSystem
Description: "Supply request numbers assigned by requesting hospitals in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-supply-request-number"
* name = "UzbekistanSupplyRequestIdentifier"
* status = #active
* kind = #identifier
* date = "2026-09-30"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* type = $identifier-type#PLAC "Placer Identifier"
* description = "Naming system for supply request numbers assigned by the requesting hospital's information system when ordering blood components from the blood service."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in SupplyRequest.identifier.system to identify and track the hospital's supply request and correlate it with the blood service's response and delivery. Values must be unique across requesting hospitals within this namespace, using coordinated allocation or an issuer-qualified value. Record the requesting hospital in identifier.assigner."
* uniqueId[0].type = #uri
* uniqueId[=].value = $supply-request-number
* uniqueId[=].preferred = true

Instance: uzb-supply-contract-number
InstanceOf: NamingSystem
Description: "Supply agreement numbers between hospitals and blood services in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-supply-contract-number"
* name = "UzbekistanSupplyContractIdentifier"
* status = #active
* kind = #identifier
* date = "2026-09-30"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* description = "Naming system for numbers identifying supply agreements between the requesting hospital and the blood service, as recorded in the source system's Contract module."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in SupplyRequest.identifier.system to link a supply request to the agreement under which the blood service supplies blood components to the hospital. Values must be unique across agreements within this namespace, using coordinated allocation or an issuer-qualified value. Record the party that issued the agreement number in identifier.assigner."
* uniqueId[0].type = #uri
* uniqueId[=].value = $supply-contract-number
* uniqueId[=].preferred = true

Instance: uzb-supply-group-number
InstanceOf: NamingSystem
Description: "Group numbers linking supply requests placed together by requesting hospitals in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-supply-group-number"
* name = "UzbekistanSupplyGroupIdentifier"
* status = #active
* kind = #identifier
* date = "2026-09-30"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* type = $identifier-type#PGN "Placer Group Number"
* description = "Naming system for group numbers that the requesting hospital's information system assigns to supply requests placed together, such as red blood cells and fresh frozen plasma ordered for the same patient and operation."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Links supply requests that the supplier should handle as one order. All requests in a group share the same number, so it does not identify a single request: to find, update or reference one request, use its supply request number. Group numbers must not repeat across hospitals. Record the hospital that assigned the number in the assigner of the group identifier."
* uniqueId[0].type = #uri
* uniqueId[=].value = $supply-group-number
* uniqueId[=].preferred = true

Instance: uzb-supply-delivery-number
InstanceOf: NamingSystem
Description: "Supply delivery numbers assigned by suppliers such as blood services in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-supply-delivery-number"
* name = "UzbekistanSupplyDeliveryIdentifier"
* status = #active
* kind = #identifier
* date = "2026-09-30"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* type = $identifier-type#FILL "Filler Identifier"
* description = "Naming system for supply delivery numbers assigned by the supplier's information system when it issues supplies, such as the blood service issuing blood components to a hospital."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in SupplyDelivery.identifier.system to identify and track a delivery and correlate it with the supply request it fulfils. Values must be unique across suppliers within this namespace, using coordinated allocation or an issuer-qualified value. Record the supplier in identifier.assigner."
* uniqueId[0].type = #uri
* uniqueId[=].value = $supply-delivery-number
* uniqueId[=].preferred = true

Instance: uzb-bdp-dispense-number
InstanceOf: NamingSystem
Description: "Dispense numbers assigned to the issue of biologically derived products, such as blood components, in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-bdp-dispense-number"
* name = "UzbekistanBiologicallyDerivedProductDispenseIdentifier"
* status = #active
* kind = #identifier
* date = "2026-11-11"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* type = $identifier-type#FILL "Filler Identifier"
* description = "Naming system for dispense numbers assigned by the issuing information system, such as a blood bank, when it issues a biologically derived product for a patient."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in BiologicallyDerivedProductDispense.identifier.system to identify and track the issue of a product for a patient. Values must be unique across issuing organizations within this namespace, using coordinated allocation or an issuer-qualified value. Record the issuing organization in identifier.assigner."
* uniqueId[0].type = #uri
* uniqueId[=].value = $bdp-dispense-number
* uniqueId[=].preferred = true

Instance: uzb-specialist-certificate
InstanceOf: NamingSystem
Description: "Specialist certificate numbers of healthcare professionals issued by the Ministry of Health of Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-specialist-certificate"
* name = "UzbekistanSpecialistCertificateSystem"
* status = #active
* kind = #identifier
* date = "2026-10-08"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* description = "Naming system for specialist certificates that the Ministry of Health of the Republic of Uzbekistan issues to healthcare professionals. The identifier value is the certificate series followed by its number, without separators (e.g. CA123456)."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Practitioner.qualification.identifier to identify the specialist certificate of a healthcare professional."
* uniqueId[0].type = #uri
* uniqueId[=].value = $specialist-certificate
* uniqueId[=].preferred = true

Instance: uzb-inventory-item-number
InstanceOf: NamingSystem
Description: "Inventory item identifiers assigned by inventory-managing organizations in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-inventory-item-number"
* name = "UzbekistanInventoryItemIdentifier"
* status = #active
* kind = #identifier
* date = "2026-10-20"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* description = "Naming system for inventory item identifiers assigned by the managing organization's information system to inventory records for products such as medications, devices, nutrition products and blood products."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in InventoryItem.identifier.system to identify and track an inventory item record. Values must be unique across participating organizations within this namespace, using coordinated allocation or an issuer-qualified value. Record the organization that assigned the identifier in identifier.assigner. Identifiers of individual physical instances are recorded in InventoryItem.instance.identifier."
* uniqueId[0].type = #uri
* uniqueId[=].value = $inventory-item-number
* uniqueId[=].preferred = true

Instance: uzb-medication-knowledge-number
InstanceOf: NamingSystem
Description: "Medication reference entry identifiers assigned by the Digital Health Platform (DHP) of Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-medication-knowledge-number"
* name = "UzbekistanMedicationKnowledgeIdentifier"
* status = #active
* kind = #identifier
* date = "2026-10-30"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* description = "Naming system for identifiers that DHP assigns to medication reference entries (MedicationKnowledge), used to match the same entry across systems."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in MedicationKnowledge.identifier.system for the identifier DHP assigns to a medication reference entry. Identifiers that other systems assign to the entry are sent as further identifiers with their own system URI."
* uniqueId[0].type = #uri
* uniqueId[=].value = $medication-knowledge-number
* uniqueId[=].preferred = true

Instance: uzb-appointment-identifier
InstanceOf: NamingSystem
Description: "Appointment identifiers assigned when medical information systems send appointments to DHP"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-appointment-identifier"
* name = "UzbekistanAppointmentIdentifier"
* status = #active
* kind = #identifier
* date = "2026-12-17"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* description = "Naming system for the identifiers of the appointments that medical information systems send to DHP. The converter that sends a source system's appointments to DHP assigns the identifier: the source system's name and the ID of the appointment in that system, so dmed-6004649 is DMED appointment 6004649. Each appointment is booked on its own, so the identifier names one appointment, not a series. The source system's name at the start keeps the identifiers of different systems apart, so an identifier is unique nationwide."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Appointment.identifier."
* uniqueId[0].type = #uri
* uniqueId[=].value = $appointment-identifier
* uniqueId[=].preferred = true

Instance: uzb-charge-item-identifier
InstanceOf: NamingSystem
Description: "ChargeItem identifiers used in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-charge-item-identifier"
* name = "UzbekistanChargeItemIdentifier"
* status = #active
* kind = #identifier
* date = "2026-11-06"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* type = $identifier-type#PLAC "Placer Identifier"
* description = "Naming system for ChargeItem identifiers assigned by healthcare information systems in Uzbekistan."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in ChargeItem.identifier to uniquely identify a charge item recorded by a healthcare information system, such as the charge for a dispensed medication or a provided service."
* uniqueId[0].type = #uri
* uniqueId[=].value = $charge-item-identifier
* uniqueId[=].preferred = true

Instance: uzb-dispensary-registration-number
InstanceOf: NamingSystem
Description: "Dispensary registration record numbers assigned by medical information systems in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-dispensary-registration-number"
* name = "UzbekistanDispensaryRegistrationNumber"
* status = #active
* kind = #identifier
* date = "2026-12-02"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* type = $identifier-type#FILL "Filler Identifier"
* description = "Naming system for the numbers of dispensary registration records: the record a medical information system keeps while a patient is under dispensary observation for one condition, from registration to deregistration. A record number is unique only within the information system that assigned it, so this URI is the root of one system per information system, such as https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration/dmed for DMED. Identifiers are sent in the system of the information system that keeps the record, not in this root."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Each resource sent for a record, such as the EpisodeOfCare of the period of observation, the Condition under observation, the Encounters of registration and deregistration and a DeviceUsage, carries the record number with a suffix naming the resource, such as 72414-dispensary for the EpisodeOfCare and 72414-dispensary-diagnosis for the Condition, so that each value names one resource. A later deregistration, its cancellation or a corrected date then updates the same resources instead of creating new ones. An information system that starts sending dispensary registration records gets its own system under this root before it sends them."
* uniqueId[0].type = #uri
* uniqueId[=].value = $dispensary-registration-number
* uniqueId[=].preferred = true

Instance: uzb-dispensary-registration-number-dmed
InstanceOf: NamingSystem
Description: "Dispensary registration record numbers assigned by DMED"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-dispensary-registration-number-dmed"
* name = "UzbekistanDispensaryRegistrationNumberDmed"
* status = #active
* kind = #identifier
* date = "2026-12-23"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* type = $identifier-type#FILL "Filler Identifier"
* description = "Naming system for the numbers of the dispensary registration records that DMED keeps. The value is the ID of the record in DMED, such as 72414, with a suffix naming the resource. It is one of the per-system naming systems under the [dispensary registration number](NamingSystem-uzb-dispensary-registration-number.html) root."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Each resource sent for a DMED record carries the record ID with a suffix naming the resource: 72414-dispensary for the EpisodeOfCare, 72414-dispensary-diagnosis for the Condition, 72414-dispensary-register for the Encounter of registration, 72414-dispensary-deregister-20261201-1 for an Encounter of deregistration and 72414-device for a DeviceUsage."
* uniqueId[0].type = #uri
* uniqueId[=].value = $dispensary-registration-number-dmed
* uniqueId[=].preferred = true

Instance: uzb-medical-record-number-dmed
InstanceOf: NamingSystem
Description: "Inpatient stay identifiers assigned by DMED"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-medical-record-number-dmed"
* name = "UzbekistanMedicalRecordNumberDmed"
* status = #active
* kind = #identifier
* date = "2026-12-23"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* type = $identifier-type#VN "Visit number"
* description = "Naming system for the inpatient stays that DMED records. The value is the ID of the hospitalization in DMED, such as 20761, which DMED assigns once per stay. The number printed on the inpatient card is not used: it is entered by hand and can be shared by different stays, even in one organization. Inpatient stay identifiers are unique only within the information system that assigned them, so each information system that sends inpatient stays has its own system under https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Encounter.identifier of the inpatient stay, and in the identifier of a ServiceRequest for the hospitalization, so that all documents about one stay, such as an inpatient record and its discharge summary, refer to the same stay."
* uniqueId[0].type = #uri
* uniqueId[=].value = $medical-record-number-dmed
* uniqueId[=].preferred = true

Instance: uzb-health-program
InstanceOf: NamingSystem
Description: "National health program a resource was created under"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-health-program"
* name = "UzbekistanHealthProgram"
* status = #active
* kind = #identifier
* date = "2026-11-25"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* description = "Naming system for the national health program - screening, vaccination, dispensary follow-up and so on - under which a resource was created. One system serves every national program; programs run by private providers are not in it. The value is a program id that the Ministry of Health assigns, unique and never reused. It identifies the program and is not a code: values already in use that match a SNOMED CT concept or a ScreeningCodeCS code are ids only, and the program's PlanDefinition describes what it covers. The values of national screening programs are listed in ScreeningProgramTypeVS."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used on the PlanDefinition and ActivityDefinition of a program and on the clinical and workflow resources created under it, repeated when a resource belongs to several programs. Programs that screen for the same condition but are run by different systems are different programs with different values. Not used on Patient, Practitioner, PractitionerRole or Organization. Every resource in a program carries the same value, so it does not replace the resource's own business identifier."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/prg/uz/program"
* uniqueId[=].preferred = true

Instance: uzb-sanitary-sample-number
InstanceOf: NamingSystem
Description: "Sample numbers assigned by sanitary-epidemiological laboratories in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-sanitary-sample-number"
* name = "UzbekistanSanitarySampleNumber"
* status = #active
* kind = #identifier
* date = "2026-12-07"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* description = "Naming system for the sample numbers that the laboratory information system (LIS) of the sanitary-epidemiological service assigns to the samples listed in a sampling act, such as a sample of a food product. The number is the value of the sample's QR code: the ID of the sampling act, a hyphen and the sample's sequence number within the act, so 247-1 is the first sample of act 247. All sanitary-epidemiological laboratories in the country work in one LIS, which numbers sampling acts in a single sequence, so a sample number is unique nationwide and not only within one laboratory. It is not the sequence number (Dalolatnoma tartib raqami) that a laboratory gives the act when it receives it."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Substance.identifier for the sampled product. Sending a Substance again with the same number updates the existing resource instead of creating a new one."
* uniqueId[0].type = #uri
* uniqueId[=].value = $sanitary-sample-number
* uniqueId[=].preferred = true

Instance: uzb-schedule-identifier
InstanceOf: NamingSystem
Description: "Schedule identifiers assigned when medical information systems send schedules to DHP"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/core/NamingSystem/uzb-schedule-identifier"
* name = "UzbekistanScheduleIdentifier"
* status = #active
* kind = #identifier
* date = "2026-12-17"
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* description = "Naming system for the identifiers of the schedules that medical information systems send to DHP. The converter that sends a source system's schedules to DHP assigns the identifier: the source system's name, the ID of the practitioner in that system and the day the schedule covers, so dmed-doctor-38059-20261102 is the schedule of DMED doctor 38059 for 2 November 2026. DMED sends one schedule per practitioner per day. The source system's name at the start keeps the identifiers of different systems apart, so an identifier is unique nationwide."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Schedule.identifier."
* uniqueId[0].type = #uri
* uniqueId[=].value = $schedule-identifier
* uniqueId[=].preferred = true
