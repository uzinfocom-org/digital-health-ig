Instance: example-dispensary-observation-episode
InstanceOf: UZCoreEpisodeOfCare
Title: "Example UZ Core EpisodeOfCare - Dispensary Observation"
Description: "An active period of dispensary observation, identified by its dedicated episode type rather than a general preventive-service classification."
Usage: #example
* language = #uz
* status = #active
* type[serviceType] = episode-of-care-type-cs#chr-0130-0001 "Dispanser kuzatuvi"
* patient = Reference(example-salim)
* managingOrganization = Reference(example-organization)
* period.start = "2026-06-17"

