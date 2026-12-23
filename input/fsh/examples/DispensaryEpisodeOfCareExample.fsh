Instance: example-dispensary-observation-episode
InstanceOf: UZCoreEpisodeOfCare
Title: "Example UZ Core EpisodeOfCare - Dispensary Observation"
Description: "An active period of dispensary observation, identified by its dedicated episode type rather than a general preventive-service classification."
Usage: #example
* language = #uz
* identifier.system = $dispensary-registration-number-dmed
* identifier.value = "72518"
* status = #active
* type[serviceType] = episode-of-care-type-cs#chr-0130-0001 "Dispanser kuzatuvi"
* reason[0].use = episode-of-care-reason-use-cs#mserv-0002-00001 "Kasallik"
* reason[0].value[icd10].concept = $icd-10#I10
* diagnosis[0].condition = Reference(example-dispensary-observation-condition)
* diagnosis[0].use = $encounter-diagnosis-use#final "Final"
* patient = Reference(example-salim)
* managingOrganization = Reference(example-organization)
* period.start = "2026-06-17"

Instance: example-dispensary-observation-condition
InstanceOf: UZCoreCondition
Title: "Example UZ Core Condition - Dispensary Observation"
Description: "Established hypertension linked from the dispensary-observation episode. Its identifier is the number of the same dispensary registration record with a suffix for the diagnosis."
Usage: #example
* language = #uz
* identifier.system = $dispensary-registration-number-dmed
* identifier.value = "72518-dispensary-diagnosis"
* clinicalStatus = $condition-clinical#active
* verificationStatus = $condition-ver-status#confirmed
* code = $icd-10#I10
* subject = Reference(example-salim)
* recordedDate = "2026-06-17"
