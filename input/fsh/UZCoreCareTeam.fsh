Profile: UZCoreCareTeam
Parent: CareTeam
Id: uz-core-careteam
Title: "UZ Core CareTeam"
Description: "Uzbekistan Core CareTeam profile, used to document the people and organizations involved in a patient's care and their periods of participation."

* ^status = #active
* ^experimental = true
* ^date = "2026-12-21"
* ^publisher = "Uzinfocom"

* status 1..1 MS
* status from CareTeamStatusVS (required)
* subject 1..1 MS
* subject only Reference(UZCorePatient)
* period MS
* participant MS
  * member 1..1 MS
  * member only Reference(UZCorePractitioner or UZCorePractitionerRole or UZCoreOrganization or UZCorePatient or UZCoreRelatedPerson or UZCoreCareTeam)
  * onBehalfOf only Reference(UZCoreOrganization)
  * coverage[x] 1..1 MS
  * coverage[x] only Period
  * coveragePeriod ^short = "Period of the member's participation in the care team"
  * coveragePeriod.start 1..1 MS
  * coveragePeriod.end MS
  * coveragePeriod obeys uzcore-ctm-1
* reason only CodeableReference(UZCoreCondition)
* managingOrganization only Reference(UZCoreOrganization)

Invariant: uzcore-ctm-1
Description: "The participant's coverage period must have a start value."
Severity: #error
Expression: "start.hasValue()"

Instance: example-careteam-membership
InstanceOf: UZCoreCareTeam
Title: "Example UZ Core CareTeam - Patient Care Team Membership"
Description: "A patient's active care team with ongoing, ended and time-limited participation."
Usage: #example
* language = #uz
* status = #active
* subject = Reference(example-salim)
* period.start = "2026-10-01"
* period.end = "2026-12-31"

* participant[0]
  * member = Reference(example-practitionerrole-freetext)
  * coveragePeriod.start = "2026-11-20"

* participant[+]
  * member = Reference(example-internist)
  * coveragePeriod.start = "2026-10-01"
  * coveragePeriod.end = "2026-11-15"

* participant[+]
  * member = Reference(xonobod-medical-association)
  * coveragePeriod.start = "2026-11-01"
  * coveragePeriod.end = "2026-12-31"
