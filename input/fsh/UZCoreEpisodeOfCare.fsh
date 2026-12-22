Profile: UZCoreEpisodeOfCare
Parent: EpisodeOfCare
Id: uz-core-episodeofcare
Title: "UZ Core EpisodeOfCare"
Description: "Uzbekistan Core profile for EpisodeOfCare, representing a patient's period of long-term care such as pregnancy care or chronic disease management."
* ^experimental = true
* ^status = #active
//rules
* identifier MS
  * ^short = "Identifier for this Episode of Care"
* status MS
  * ^short = "Current status of the Episode of Care"
* status from EpisodeOfCareStatusVS (required)
* statusHistory MS
  * ^short = "List of past status codes"
* statusHistory.status MS
  * ^short = "Past status of the Episode of Care"
* statusHistory.status from EpisodeOfCareStatusVS
* statusHistory.period MS
  * ^short = "Duration of the EpisodeOfCare in the specified status"
* type MS
  * ^short = "Classification of the episode of care type"
  * ^slicing.discriminator.type = #value
  * ^slicing.discriminator.path = "coding.system"
  * ^slicing.rules = #open
  * ^slicing.description = "A national service-type classification is required; additional type codings from other systems are allowed"
* type contains serviceType 1..1 MS
* type[serviceType] from EpisodeOfCareTypeVS (required)
  * ^short = "National service-type classification of the episode of care"
  * coding.system = Canonical(EpisodeOfCareTypeCS)
* reason MS
  * ^short = "List of medical conditions expected to be addressed during care"
* reason.use MS
  * ^short = "Purpose of the reason value"
* reason.use from EpisodeOfCareReasonUseVS
* reason.value MS
  * ^short = "Medical reason requiring consideration"
* reason.value only CodeableReference(UZCoreCondition or UZCoreProcedure or UZCoreObservation or UZCoreHealthcareService)
* reason.value from $icd-10-vs (preferred)
* reason.value ^slicing.discriminator.type = #value
* reason.value ^slicing.discriminator.path = "concept.coding.system"
* reason.value ^slicing.rules = #open
* reason.value ^slicing.description = "Reasons coded in ICD-10; codes from other systems are allowed alongside them"
* reason.value ^slicing.ordered = false
* reason.value contains icd10 0..* MS
* reason.value[icd10] from $icd-10-vs (required)
* reason.value[icd10].concept.coding.system = "http://hl7.org/fhir/sid/icd-10"
* reason.value[icd10] ^short = "Medical reason coded in ICD-10"
* diagnosis.use MS
  * ^short = "Role of the diagnosis in the episode of care"
* diagnosis.condition MS
* diagnosis.condition only CodeableReference(UZCoreCondition)
* diagnosis.condition from $icd-10-vs (preferred)
* diagnosis.condition ^slicing.discriminator.type = #value
* diagnosis.condition ^slicing.discriminator.path = "concept.coding.system"
* diagnosis.condition ^slicing.rules = #open
* diagnosis.condition ^slicing.description = "Diagnoses coded in ICD-10; codes from other systems are allowed alongside them"
* diagnosis.condition ^slicing.ordered = false
* diagnosis.condition contains icd10 0..* MS
* diagnosis.condition[icd10] from $icd-10-vs (required)
* diagnosis.condition[icd10].concept.coding.system = "http://hl7.org/fhir/sid/icd-10"
* diagnosis.condition[icd10] ^short = "ICD-10 diagnosis related to the encounter"
* patient MS
  * ^short = "Patient associated with this episode of care"
* patient only Reference(UZCorePatient)
* managingOrganization MS
  * ^short = "Organization responsible for care coordination"
* managingOrganization only Reference(UZCoreOrganization)
* period MS
* referralRequest MS
* referralRequest only Reference(UZCoreServiceRequest)
* careManager MS
  * ^short = "Care coordinator for the patient"
* careManager only Reference(UZCorePractitioner or UZCorePractitionerRole)
* careTeam MS
  * ^short = "Other practitioners providing care in this episode"
* careTeam only Reference(UZCoreCareTeam)

Instance: UZCoreEpisodeOfCare-Example
InstanceOf: UZCoreEpisodeOfCare
Title: "Example for EpisodeOfCare"
Description: "Test example of an episode of care for the UZCoreEpisodeOfCare profile."
Usage: #example

* identifier[0].system = "http://dhp.uz/ids/episode-of-care"
* identifier[0].value = "EOC-2025-0001"

* status = #active
* statusHistory[0].status = #planned
* statusHistory[0].period.start = "2025-07-28"
* statusHistory[0].period.end = "2025-08-01"

* type[0].coding[0].system = "https://terminology.dhp.uz/fhir/core/CodeSystem/episode-of-care-type-cs"
* type[0].coding[0].code = #mserv-0001-00001
* type[0].text = "Preventive services"

* reason[0].use.coding[0].system = "https://terminology.dhp.uz/fhir/core/CodeSystem/episode-of-care-reason-use-cs"
* reason[0].use.coding[0].code = #mserv-0002-00002
* reason[0].use.text = "Preventive visit"
* reason[0].value = Reference(example-headache)
* diagnosis[0].condition = Reference(example-headache)
* diagnosis[0].use.coding[0].system = "http://terminology.hl7.org/CodeSystem/diagnosis-role"
* diagnosis[0].use.coding[0].code = #DD
* diagnosis[0].use.text = "Primary diagnosis"
* patient = Reference(example-salim)
* managingOrganization = Reference(example-organization)

* period.start = "2025-08-01"


* careManager = Reference(example-practitioner)


Instance: UZCoreEpisodeOfCare-Example02
InstanceOf: UZCoreEpisodeOfCare
Title: "Example of EpisodeOfCare"
Description: "Example EpisodeOfCare for pregnancy management and related treatment services"
Usage: #example

* identifier[0].system = "http://dhp.uz/ids/episode-of-care"
* identifier[0].value = "EOC-2025-0001"
* status = #planned
* statusHistory[0].status = #active
* statusHistory[0].period.start = "2025-08-16"
* statusHistory[0].period.end = "2025-09-01"

* type[0].coding[0].system = "https://terminology.dhp.uz/fhir/core/CodeSystem/episode-of-care-type-cs"
* type[0].coding[0].code = #mserv-0001-00004
* type[0].text = "Treatment services"

* reason[0].use.coding[0].system = "https://terminology.dhp.uz/fhir/core/CodeSystem/episode-of-care-reason-use-cs"
* reason[0].use.coding[0].code = #mserv-0002-00001
* reason[0].use.text = "Disease"
* reason[0].value = Reference(example-pregnancy)
* diagnosis[0].condition = Reference(example-pregnancy)
* diagnosis[0].use.coding[0].system = "http://terminology.hl7.org/CodeSystem/diagnosis-role"
* diagnosis[0].use.coding[0].code = #DD
* diagnosis[0].use.text = "Primary diagnosis"
* patient = Reference(example-emma)
* managingOrganization = Reference(example-organization)

* period.start = "2025-08-01"
* careManager = Reference(example-practitioner)
