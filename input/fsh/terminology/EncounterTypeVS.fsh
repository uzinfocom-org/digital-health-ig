ValueSet: EncounterTypeVS
Id: encounter-type-vs
Title: "Encounter type"
Description: "Encounter types"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/encounter-type-vs"
* ^experimental = true

* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(EncounterTypeAmbulanceSCTCS)

* include encounter-type-cs#mserv-0001-00001
* include encounter-type-cs#mserv-0001-00002
* include encounter-type-cs#mserv-0001-00003
* include encounter-type-cs#mserv-0001-00004
* include encounter-type-cs#mserv-0001-00005
* include encounter-type-cs#mserv-0001-00006
* include encounter-type-cs#mserv-0001-00007
* include encounter-type-cs#mserv-0001-00008
* include encounter-type-cs#mserv-0001-00009

* include codes from system encounter-type-ambulance-cs

* include $sct#715537001 "Transportation by ambulance"
* include $sct#82942009 "Hospital admission, blood donor"
