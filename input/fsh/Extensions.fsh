Extension: GenderOtherUZ
Id: gender-other
Title: "Differentiation of the administrative gender 'other'"
Description: "Extension for more precise differentiation of the administrative gender 'other', aligned with German base profiles representation of the same concept."
Context: Patient.gender, RelatedPerson.gender, Person.gender, Practitioner.gender, Patient.contact.gender
* ^url = "https://dhp.uz/fhir/core/StructureDefinition/gender-other"
* ^experimental = true
* ^date = "2025-03-12"
* value[x] 1..
* value[x] only Coding
* value[x] from gender-other-vs (required)
  * obeys uzcore-gender-other-1
 
Extension: DiagnosisType
Id: diagnosis-type
Title: "Diagnosis type"
Description: "Extension to differentiate the diagnosis type, which is different from the condition type / category"
* ^context.type = #element
* ^context.expression = "Condition"
* ^experimental = true
* value[x] 1..
* value[x] only CodeableConcept
* value[x] from DiagnosisTypeVS (required)


Invariant: uzcore-gender-other-1
Description: "The differentiation of the gender indication 'other' may only be filled if the gender 'other' is specified (for use in an extension)"
* severity = #error
* expression = "%resource.where(gender='other').exists()"

Invariant: uzcore-gender-other-2
Description: "gender 'other' implies differentiation of the gender indication 'other' (for use in a profile)"
* severity = #error
* expression = "gender.exists() and gender = 'other' implies gender.extension('https://dhp.uz/fhir/core/StructureDefinition/gender-other').exists()"

Extension: CoverageArea
Id: coverage-area
Title: "Coverage area"
Description: "Administrative territory that this organization provides services to. Use the [SSVAdministrativeTerritoryToRegionsCM](ConceptMap-ssv-administrative-territory-to-regions-cm.html) ConceptMap to translate SSV territory codes to the required StateCS codes."
Context: Organization
* ^experimental = true
* value[x] 1..
* value[x] only CodeableConcept
* value[x] from StateVS (required)

Extension: ManagingOrganizationAttachment
Id: managing-organization-attachment
Title: "Managing organization attachment date"
Description: "Date when the patient was attached to the managing organization. In Uzbekistan, patients can only change their managing organization once a year."
Context: Patient
* ^context.type = #element
* ^context.expression = "Patient"
* ^experimental = true
* value[x] 1..
* value[x] only date


Extension: PatientNationality
Id: patient-nationality
Title: "Patient nationality"
Description: "The nationality of the patient."
Context: Patient
* ^url = "https://dhp.uz/fhir/core/StructureDefinition/patient-nationality"
* ^experimental = true

* extension contains
    code 1..1 MS

* extension[code].value[x] 1..1 MS
* extension[code].value[x] only CodeableConcept
* extension[code].valueCodeableConcept from NationalityVS (required)



// Turnaround Time for HealthcareService Profile
Invariant: uzcore-turnaround-time-1
Description: "Turnaround time must be expressed in hours, days, or weeks"
Severity: #error
Expression: "code.exists() and (code = 'h' or code = 'd' or code = 'wk')"

Extension: TurnaroundTime
Id: turnaround-time
Title: "Turnaround Time"
Description: "Expected turnaround time for the healthcare service"
Context: HealthcareService

* value[x] only Duration
// Laboratory TAT is typically measured in hours, days, or weeks; months are excluded due to variable month lengths.
* valueDuration obeys uzcore-turnaround-time-1


Extension: PaymentType
Id: payment-type
Title: "Payment Type"
Description: "Extension indicating the type of payment or financing model used for a requested laboratory service. It may be used when a laboratory test is ordered directly by a laboratory medical registrar without a prior physician referral, for example when the patient receives the laboratory service as a paid service. The extension can be used to distinguish paid laboratory services from services covered by state programs, insurance, or other financing mechanisms."
Context: ServiceRequest

* ^experimental = true

* value[x] only CodeableConcept
* valueCodeableConcept from PaymentTypeVS (required)

Extension: RecommendationAuthor
Id: recommendation-author
Title: "Recommendation Author"
Description: "Extension to indicate the author of the immunization recommendation"

* ^context.type = #element
* ^context.expression = "ImmunizationRecommendation"
* ^experimental = true

* value[x] 1..
* value[x] only Reference(UZCorePractitioner or UZCorePractitionerRole)


Extension: ClaimResponseCancellationReason
Id: claim-response-cancellation-reason
Title: "ClaimResponse Cancellation Reason"
Description: "Extension used to record the reason for cancellation of a ClaimResponse, particularly when a preauthorization expires before the claim process is completed."
Context: ClaimResponse

* ^url = "https://dhp.uz/fhir/core/StructureDefinition/claim-response-cancellation-reason"
* ^experimental = true
* ^date = "2026-06-24"

* value[x] 1..
* value[x] only CodeableConcept
* value[x] from CancellationReasonVS (required)
  * obeys uzcore-clmresp-cancellation-reason-1

Invariant: uzcore-clmresp-cancellation-reason-1
Description: "A cancellation reason code shall be provided."
Expression: "exists()"
Severity: #error
Extension: ServiceDefinition
Id: service-definition
Title: "Service Definition"
Description: "Canonical reference to the laboratory ObservationDefinition that specifies the service offered by this HealthcareService. Many per-organization HealthcareService offerings can point to one global ObservationDefinition catalogue entry."

* ^context.type = #element
* ^context.expression = "HealthcareService"
* ^experimental = true

* value[x] 1..1
* value[x] only Canonical(UZCoreLaboratoryObservationDefinition)

// Extension: CoverageKind
// Id: coverage-kind
// Title: "Coverage Kind"
// Description: "Extension indicating the kind of financing or coverage source for a requested service, such as state insurance, private insurance, self-pay, or other."
// Context: ServiceRequest

// * ^experimental = true

// * value[x] only CodeableConcept
// * valueCodeableConcept from CoverageKindVS (required)


Extension: PlanDefinitionStatusHistory 
Id: plan-definition-status-history 
Title: "PlanDefinition Status History" 
Description: "Records the history of status changes for a PlanDefinition, including the status, period during which the status was effective, reason for the status change, and the actor who performed the change."
Context: PlanDefinition

* ^status = #draft
* ^experimental = true

* extension contains
    status 1..1 MS and
    period 1..1 MS and
    reason 1..1 MS and
    changedBy 1..1 MS


* extension[status] ^short = "Status of the PlanDefinition during this period"
* extension[status].value[x] 1..1
* extension[status].value[x] only code
* extension[status].valueCode from PublicationStatusVS (required)

* extension[period] ^short = "Period during which this status was effective"
* extension[period].value[x] 1..1
* extension[period].value[x] only Period

* extension[reason] ^short = "Reason for changing the PlanDefinition status"
* extension[reason].value[x] 1..1
* extension[reason].value[x] only string

* extension[changedBy] ^short = "Person who changed the PlanDefinition status"
* extension[changedBy].value[x] 1..1
* extension[changedBy].value[x] only Reference
* extension[changedBy].valueReference only Reference(UZCorePractitioner or UZCorePractitionerRole)
Extension: Trustee
Id: trustee
Title: "Trustee"
Description: "Extension to specify a trustee (RelatedPerson or PractitionerRole)"
Context: MedicationRequest
* ^experimental = true
* value[x] only Reference(UZCoreRelatedPerson or UZCorePractitionerRole)

Extension: MedicationAdministrationFundingSource
Id: medicationadministration-funding-source
Title: "Funding source"
Description: "The funding line from which the administered medication stock was purchased. This may differ from the coverage the patient is treated under."
Context: MedicationAdministration
* ^experimental = true

* value[x] only CodeableConcept
* valueCodeableConcept from FinancingSourceVS (extensible)


Extension: SupplyDeliveryDeliverFrom
Id: supplydelivery-deliver-from
Title: "Deliver from"
Description: "The location the supplied items were dispatched from, such as the warehouse that sends stock in a transfer between warehouses. It is the delivery counterpart of SupplyRequest.deliverFrom: the request states the planned source, this extension the actual one."
Context: SupplyDelivery
* ^experimental = true
* ^date = "2026-11-02"
* value[x] 1..
* value[x] only Reference(UZCoreLocation)


Extension: SupplyRequestGroupIdentifier
Id: supplyrequest-group-identifier
Title: "Group identifier"
Description: "A shared identifier common to multiple independent supply requests that were activated or authorized more or less simultaneously by a single author. The same identifier on each request ties those requests together. Requests in the same group are generally treated independently when their state changes or they are maintained after creation. FHIR R5 SupplyRequest has no element for this: the extension pre-adopts SupplyRequest.groupIdentifier from the HL7 Orders and Observations incubator, until an official cross-version extension is published."
Context: SupplyRequest
* ^experimental = true
* ^date = "2026-11-17"
* ^purpose = "Pre-adopts SupplyRequest.groupIdentifier, which FHIR-49998 added to the SupplyRequest resource in the HL7 Orders and Observations incubator. FHIR R5 has no such element and no cross-version extension for it yet. This extension will be retired in favour of the official one when it is published."
* ^mapping[0].identity = "workflow"
* ^mapping[=].uri = "http://hl7.org/fhir/workflow"
* ^mapping[=].name = "Workflow Pattern"
* . ^mapping[0].identity = "workflow"
* . ^mapping[=].map = "Request.groupIdentifier"
* value[x] 1..
* value[x] only Identifier


Extension: DeviceUsageBasedOn
Id: deviceusage-based-on
Title: "Based On Device Request"
Description: "A device request that is fulfilled in whole or in part by this device usage."
Context: DeviceUsage
* ^experimental = true
* ^date = "2026-11-23"
* ^purpose = "FHIR R5 DeviceUsage.basedOn allows only ServiceRequest, and the standard event-basedOn extension has no DeviceUsage context. FHIR-59962 asks HL7 to allow DeviceRequest in DeviceUsage.basedOn. This extension will be retired when that change is published."
* ^mapping[0].identity = "workflow"
* ^mapping[=].uri = "http://hl7.org/fhir/workflow"
* ^mapping[=].name = "Workflow Pattern"
* . ^short = "Fulfilled device request"
* . ^mapping[0].identity = "workflow"
* . ^mapping[=].map = "Event.basedOn"
* value[x] 1..
* value[x] only Reference(UZCoreDeviceRequest)


Extension: GroupMemberExclusionReason
Id: group-member-exclusion-reason
Title: "Group member exclusion reason"
Description: "Reason why a member was taken out of a group, such as why a manager excluded a patient from a temporary risk group. The member is not removed from the group: `inactive` is set to `true` and `period.end` keeps the date of exclusion. FHIR R5 Group.member has no element for the reason."
Context: Group.member

* ^experimental = true
* ^date = "2026-12-10"

* value[x] 1..
* value[x] only CodeableConcept
* value[x] ^short = "Reason for the exclusion, as a code and text"
* value[x] from GroupMemberExclusionReasonVS (extensible)

Extension: MedicationManufacturerCountry
Id: medication-manufacturer-country
Title: "Medication manufacturer country"
Description: "Country of the manufacturer of a medicinal product, as in the medicinal product registry. FHIR R5 Medication has no element for it, and the standard medication-manufacturer extension holds only a reference to the manufacturer."
Context: Medication

* ^experimental = true
* ^date = "2026-12-24"

* value[x] 1..
* value[x] only CodeableConcept
* value[x] ^short = "ISO 3166 country of the manufacturer"
* value[x] from ISO3166_2 (required)
