Instance: example-dispensary-observation-episode
InstanceOf: UZCoreEpisodeOfCare
Title: "Example UZ Core EpisodeOfCare - Dispensary Observation"
Description: "An active period of dispensary observation, identified by its dedicated episode type rather than a general preventive-service classification."
Usage: #example
* language = #uz
* status = #active
* type[serviceType] = episode-of-care-type-cs#chr-0130-0001 "Dispanser kuzatuvi"
* reason[0].use = episode-of-care-reason-use-cs#mserv-0002-00001 "Kasallik"
* reason[0].value[icd10].concept = $icd-10#I10
* patient = Reference(example-salim)
* managingOrganization = Reference(example-organization)
* period.start = "2026-06-17"
