Profile: UZCoreAdverseEvent
Parent: AdverseEvent
Id: uz-core-adverse-event
Title: "UZ Core AdverseEvent"
Description: "Uzbekistan Core AdverseEvent profile, used to represent an adverse event that may be associated with unintended consequences for a patient or research participant."
* ^status = #active
* ^experimental = true
* ^date = "2025-08-01"
* ^publisher = "Uzinfocom"

* identifier MS
* status MS
* status from AdverseEventStatusVS (required)
* actuality MS
* actuality from AdverseEventActualityVS (required)

* code ^binding.additional[+].purpose = #candidate
* code ^binding.additional[=].valueSet = Canonical(BloodTransfusionComplicationVS)

* subject MS
* subject only Reference(UZCorePatient or UZCoreGroup or UZCorePractitioner or UZCoreRelatedPerson or UZCoreResearchSubject)

* encounter MS
* encounter only Reference(UZCoreEncounter)

* occurrence[x] MS
* occurrence[x] only dateTime or Period or Timing

* detected MS
* recordedDate MS

* resultingEffect MS
* resultingEffect only Reference(UZCoreCondition or UZCoreObservation)

* location MS
* location only Reference(UZCoreLocation)

* seriousness MS
* seriousness from AdverseEventSeriousnessVS (example)

* outcome MS
* outcome from AdverseEventOutcomeVS (example)

* recorder MS
* recorder only Reference(UZCorePatient or UZCorePractitioner or UZCorePractitionerRole or UZCoreRelatedPerson or UZCoreResearchSubject)

* participant MS

* participant.function MS
* participant.function from http://hl7.org/fhir/ValueSet/adverse-event-participant-function (example)

* participant.actor MS
* participant.actor only Reference(UZCorePatient or UZCorePractitioner or UZCorePractitionerRole or UZCoreRelatedPerson or UZCoreResearchSubject)


* suspectEntity MS
* suspectEntity.instance[x] MS
* suspectEntity.instance[x] only Reference(UZCoreImmunization or UZCoreProcedure or UZCoreSubstance or UZCoreMedication or UZCoreMedicationAdministration or MedicationStatement or UZCoreDevice or UZCoreBiologicallyDerivedProduct or UZCoreResearchStudy)

* note MS




// First example: a near-miss (potential) adverse event intercepted before any harm reached the patient
Instance: example-averted-medication-error
InstanceOf: UZCoreAdverseEvent
Title: "Example Adverse Event - Averted Medication Error"
Description: "A potential adverse event (near miss): a contraindicated prednisone order was intercepted before administration, so no dose reached the patient and no harm occurred"
Usage: #example

* status = $event-status#in-progress "In Progress"
* actuality = $adverse-event-actuality#potential "Potential Adverse Event"
* subject = Reference(example-salim)
* encounter = Reference(example-encounter)

* occurrenceDateTime = "2026-04-30T10:30:00+05:00"
* detected = "2026-04-30T10:35:00+05:00"
* recordedDate = "2026-04-30T11:15:00+05:00"

* location = Reference(example-location-1)

* seriousness = $adverse-event-seriousness#serious "Serious"

* recorder = Reference(example-practitioner)

* participant[0].function = http://terminology.hl7.org/CodeSystem/v3-ParticipationType#AUT "author (originator)"
* participant[0].actor = Reference(example-practitioner)

* suspectEntity[0].instanceReference = Reference(example-prednisone)

* note[0].text = "Prednisone was ordered despite a documented contraindication. The order was flagged by clinical decision support and intercepted by the pharmacist before administration, so no dose reached the patient. Investigation in progress."




// Second example: a serious actual adverse event resulting in death
Instance: example-fatal-anaphylaxis
InstanceOf: UZCoreAdverseEvent
Title: "Example Adverse Event - Fatal Anaphylaxis"
Description: "A serious actual adverse event: the patient developed anaphylaxis following amoxicillin administration and died despite resuscitation"
Usage: #example

* status = $event-status#completed "Completed"
* actuality = $adverse-event-actuality#actual "Adverse Event"
* subject = Reference(example-david)
* encounter = Reference(example-encounter)

* occurrenceDateTime = "2026-04-30T10:30:00+05:00"
* detected = "2026-04-30T10:45:00+05:00"
* recordedDate = "2026-04-30T11:15:00+05:00"

* resultingEffect[0] = Reference(example-anaphylaxis)

* location = Reference(example-location)

* seriousness = $adverse-event-seriousness#serious "Serious"
* outcome[0] = $sct#405535005 "Adverse incident resulting in death"

* recorder = Reference(example-practitioner)

* participant[0].function = http://terminology.hl7.org/CodeSystem/v3-ParticipationType#AUT "author (originator)"
* participant[0].actor = Reference(example-practitioner)

* suspectEntity[0].instanceReference = Reference(example-amoxicillin)

* note[0].text = "Patient developed anaphylaxis shortly after amoxicillin administration and died despite resuscitation efforts."




// Medication examples for suspectEntity[0].instanceReference references
Instance: example-prednisone
InstanceOf: Medication
Title: "Example Medication"
Description: "Example medication suspected as the cause of the adverse event"
Usage: #example

* code = $medical-product-classification#H02AB07 "prednisone"
* status = #active


Instance: example-amoxicillin
InstanceOf: Medication
Title: "Amoxicillin 500 mg capsule"
Description: "Example medication suspected as the cause of the adverse event"
Usage: #example

* code = $medical-product-classification#J01CA04 "amoxicillin"
* status = #active


// Resulting effect Condition referenced by example-fatal-anaphylaxis
Instance: example-anaphylaxis
InstanceOf: UZCoreCondition
Title: "Example UZ Core Condition - Anaphylaxis"
Description: "Anaphylactic reaction following amoxicillin administration, recorded as the resulting effect of an adverse event"
Usage: #example

* language = #en
* clinicalStatus = $condition-clinical#active "Active"
* verificationStatus = $condition-ver-status#confirmed "Confirmed"
* severity = $sct#24484000 "Severe"
* code = $sct#39579001 "Anaphylaxis"
* subject = Reference(example-david)
* onsetDateTime = "2026-04-30T10:40:00+05:00"
* recordedDate = "2026-04-30T11:00:00+05:00"

RuleSet: TransfusionForAdverseEvent(date)
* status = $event-status#completed "Completed"
* code = $sct#116859006 "Transfusion of blood product"
* subject = Reference(example-patient)
* encounter = Reference(example-encounter)
* occurrencePeriod.start = "2026-{date}T10:00:00+05:00"
* occurrencePeriod.end = "2026-{date}T10:25:00+05:00"
* performer[0].actor = Reference(example-practitioner)
* used[0].reference = Reference(example-blood-component-product)

Instance: example-transfusion-for-allergic-reaction
InstanceOf: UZCoreProcedure
Usage: #example
Title: "Example UZ Core Procedure - Transfusion Followed by Allergic Transfusion Reaction"
Description: "A red cell transfusion during which the patient developed an allergic transfusion reaction."
* insert TransfusionForAdverseEvent(03-10)

Instance: example-allergic-transfusion-reaction
InstanceOf: UZCoreAdverseEvent
Usage: #example
Title: "Example UZ Core AdverseEvent - Allergic Transfusion Reaction"
Description: "Allergic transfusion reaction with rash and itching during a red cell transfusion; the transfusion was stopped and antihistamines given."
* language = #en
* status = $event-status#completed "Completed"
* actuality = $adverse-event-actuality#actual "Adverse Event"
* code = $sct#361098001 "Allergic transfusion reaction"
* subject = Reference(example-patient)
* encounter = Reference(example-encounter)
* occurrenceDateTime = "2026-03-10T10:25:00+05:00"
* detected = "2026-03-10T10:25:00+05:00"
* recordedDate = "2026-03-10T10:40:00+05:00"
* location = Reference(example-location)
* seriousness = $adverse-event-seriousness#non-serious
* recorder = Reference(example-practitioner)
* suspectEntity[0].instanceReference = Reference(example-transfusion-for-allergic-reaction)
* suspectEntity[1].instanceReference = Reference(example-blood-component-product)
* note[0].text = "Rash and itching; transfusion stopped and antihistamines administered."

Instance: example-transfusion-for-hemolytic-reaction
InstanceOf: UZCoreProcedure
Usage: #example
Title: "Example UZ Core Procedure - Transfusion Followed by Immediate Hemolytic Transfusion Reaction"
Description: "A red cell transfusion during which the patient developed an immediate hemolytic transfusion reaction."
* insert TransfusionForAdverseEvent(03-11)

Instance: example-hemolytic-transfusion-reaction
InstanceOf: UZCoreAdverseEvent
Usage: #example
Title: "Example UZ Core AdverseEvent - Immediate Hemolytic Transfusion Reaction"
Description: "Immediate hemolytic transfusion reaction with chills, lower back pain and hemoglobinuria during a red cell transfusion."
* language = #en
* status = $event-status#completed "Completed"
* actuality = $adverse-event-actuality#actual "Adverse Event"
* code = $sct#36617002 "Immediate hemolytic transfusion reaction"
* subject = Reference(example-patient)
* encounter = Reference(example-encounter)
* occurrenceDateTime = "2026-03-11T10:25:00+05:00"
* detected = "2026-03-11T10:25:00+05:00"
* recordedDate = "2026-03-11T10:40:00+05:00"
* location = Reference(example-location)
* seriousness = $adverse-event-seriousness#serious
* recorder = Reference(example-practitioner)
* suspectEntity[0].instanceReference = Reference(example-transfusion-for-hemolytic-reaction)
* suspectEntity[1].instanceReference = Reference(example-blood-component-product)
* note[0].text = "Chills, lower back pain and hemoglobinuria."

Instance: example-transfusion-for-anaphylactic-reaction
InstanceOf: UZCoreProcedure
Usage: #example
Title: "Example UZ Core Procedure - Transfusion Followed by Anaphylactic Transfusion Reaction"
Description: "A red cell transfusion during which the patient developed an anaphylactic transfusion reaction."
* insert TransfusionForAdverseEvent(03-12)

Instance: example-anaphylactic-transfusion-reaction
InstanceOf: UZCoreAdverseEvent
Usage: #example
Title: "Example UZ Core AdverseEvent - Anaphylactic Transfusion Reaction"
Description: "Anaphylactic transfusion reaction with low blood pressure and bronchospasm during a red cell transfusion."
* language = #en
* status = $event-status#completed "Completed"
* actuality = $adverse-event-actuality#actual "Adverse Event"
* code = $sct#79337003 "Anaphylactic transfusion reaction"
* subject = Reference(example-patient)
* encounter = Reference(example-encounter)
* occurrenceDateTime = "2026-03-12T10:25:00+05:00"
* detected = "2026-03-12T10:25:00+05:00"
* recordedDate = "2026-03-12T10:40:00+05:00"
* location = Reference(example-location)
* seriousness = $adverse-event-seriousness#serious
* recorder = Reference(example-practitioner)
* suspectEntity[0].instanceReference = Reference(example-transfusion-for-anaphylactic-reaction)
* suspectEntity[1].instanceReference = Reference(example-blood-component-product)
* note[0].text = "Low blood pressure and bronchospasm."

Instance: example-transfusion-for-circulatory-overload
InstanceOf: UZCoreProcedure
Usage: #example
Title: "Example UZ Core Procedure - Transfusion Followed by Transfusion Reaction Due to Excess Volume"
Description: "A red cell transfusion during which the patient developed a transfusion reaction due to excess volume."
* insert TransfusionForAdverseEvent(03-13)

Instance: example-transfusion-circulatory-overload
InstanceOf: UZCoreAdverseEvent
Usage: #example
Title: "Example UZ Core AdverseEvent - Transfusion Reaction Due to Excess Volume"
Description: "Transfusion-associated circulatory overload with shortness of breath, raised blood pressure and lung crackles during a red cell transfusion."
* language = #en
* status = $event-status#completed "Completed"
* actuality = $adverse-event-actuality#actual "Adverse Event"
* code = $sct#35633007 "Transfusion reaction due to excess volume"
* subject = Reference(example-patient)
* encounter = Reference(example-encounter)
* occurrenceDateTime = "2026-03-13T10:25:00+05:00"
* detected = "2026-03-13T10:25:00+05:00"
* recordedDate = "2026-03-13T10:40:00+05:00"
* location = Reference(example-location)
* seriousness = $adverse-event-seriousness#serious
* recorder = Reference(example-practitioner)
* suspectEntity[0].instanceReference = Reference(example-transfusion-for-circulatory-overload)
* suspectEntity[1].instanceReference = Reference(example-blood-component-product)
* note[0].text = "Shortness of breath, elevated blood pressure and crackles in the lungs."

Instance: example-transfusion-for-febrile-reaction
InstanceOf: UZCoreProcedure
Usage: #example
Title: "Example UZ Core Procedure - Transfusion Followed by Febrile Transfusion Reaction Without Hemolysis"
Description: "A red cell transfusion during which the patient developed a febrile transfusion reaction without hemolysis."
* insert TransfusionForAdverseEvent(03-14)

Instance: example-febrile-transfusion-reaction
InstanceOf: UZCoreAdverseEvent
Usage: #example
Title: "Example UZ Core AdverseEvent - Febrile Transfusion Reaction Without Hemolysis"
Description: "Febrile non-hemolytic transfusion reaction with a temperature rise to 38.6 degrees Celsius during a red cell transfusion."
* language = #en
* status = $event-status#completed "Completed"
* actuality = $adverse-event-actuality#actual "Adverse Event"
* code = $sct#435001000124103 "Febrile transfusion reaction without hemolysis"
* code.coding[0].version = "http://snomed.info/sct/731000124108/version/20250901"
* subject = Reference(example-patient)
* encounter = Reference(example-encounter)
* occurrenceDateTime = "2026-03-14T10:25:00+05:00"
* detected = "2026-03-14T10:25:00+05:00"
* recordedDate = "2026-03-14T10:40:00+05:00"
* location = Reference(example-location)
* seriousness = $adverse-event-seriousness#non-serious
* recorder = Reference(example-practitioner)
* suspectEntity[0].instanceReference = Reference(example-transfusion-for-febrile-reaction)
* suspectEntity[1].instanceReference = Reference(example-blood-component-product)
* note[0].text = "Temperature increased to 38.6 degrees Celsius."
