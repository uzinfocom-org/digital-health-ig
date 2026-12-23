### Version 0.16.0

#### Added

[DHP purpose of use](ValueSet-dhp-purpose-of-use-vs.html) lists the nine HL7 codes proposed for first-phase access control. [Restricted access](restricted-access.html) describes treatment relationships, including that a planned visit grants no access and a booked appointment grants read access shortly before the visit, the rules for recording data against a visit, patient search, handling of sensitive and hidden records, and purpose of use.

[Group member exclusion reason](StructureDefinition-group-member-exclusion-reason.html) is a new extension on `Group.member` that records why a member was taken out of a group, such as when a manager excludes a patient from a temporary risk group; the member stays in the group with `inactive` set to `true` and `period.end`. The reason is coded from the new [Group member exclusion reason](ValueSet-group-member-exclusion-reason-vs.html) value set (extensible binding): SNOMED CT `723510000` entered in error and `74964007` other, with Uzbek and Russian names in their [supplement](CodeSystem-group-member-exclusion-reason-snomed-cs.html), and the local code `group-0002-00001` for a member who no longer meets the group criteria, from the new [Group member exclusion reason](CodeSystem-group-member-exclusion-reason-cs.html) code system. Details go in `text`.

[Registry status](ValueSet-registry-status-vs.html) tells whether a patient is registered in a registry, has been deregistered, or has never been registered, using codes from the new local [Registry status](CodeSystem-registry-status-cs.html) code system with Uzbek, Russian and English names.

[UZ Core Appointment](StructureDefinition-uz-core-appointment.html) represents a planned visit of a patient, such as a follow-up consultation with a general practitioner booked into a [UZ Core Slot](StructureDefinition-uz-core-slot.html). Like the slot, its `serviceCategory` comes from the [TXMK service categories](ValueSet-txmk-service-categories-vs.html), its `specialty` from [Profession specializations](ValueSet-profession-specialization-vs.html) and its `appointmentType` from the HL7 [appointment type](ValueSet-appointment-type-vs.html). Its `reason` comes from the new [appointment reason](ValueSet-appointment-reason-vs.html) value set, which combines the encounter reason and encounter purpose codes with the HL7 [encounter reason](https://hl7.org/fhir/R5/valueset-encounter-reason.html) value set of SNOMED CT codes. Its [status](ValueSet-appointment-status-vs.html) and [cancellation reason](ValueSet-appointment-cancellation-reason-vs.html) use the HL7 codes with Uzbek and Russian names in supplements. Its [appointment identifier](NamingSystem-uzb-appointment-identifier.html) is the source system's name and the appointment's ID in it, such as `dmed-6004649`.

[UZ Core CareTeam](StructureDefinition-uz-core-careteam.html) records a patient's team, its status, its overall period and each member's period of participation, with a required start date. Its [statuses](ValueSet-care-team-status-vs.html) use HL7 codes with Uzbek and Russian labels. The [care team example](CareTeam-example-careteam-membership.html) shows current and ended participation.

[UZ Core DocumentReference](StructureDefinition-uz-core-documentreference.html) references a document of any kind and carries or links its content, such as a patient's discharge summary in PDF or the versioned text of a consent that patients agree to, where a new version [replaces](DocumentReference-example-consent-text-document-v2.html) the previous one and a patient's [Consent](Consent-example-research-consent.html) points to the version the patient read, with the [document reference status](ValueSet-document-reference-status-vs.html) value set and its Uzbek and Russian [translations](CodeSystem-document-reference-status-cs.html).

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) adds an [example of an inpatient stay](Encounter-example-salim-inpatient-encounter.html) that ended with a discharge home.

[UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) and [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) add examples of a [general practitioner](Practitioner-example-general-practitioner.html) and [their role](PractitionerRole-example-general-practitioner-role.html), a [hospital internist](Practitioner-example-hospital-internist.html) and [their role](PractitionerRole-example-hospital-internist-role.html), and an [ambulance doctor](Practitioner-example-ambulance-doctor.html) and [their role](PractitionerRole-example-ambulance-doctor-role.html).

[UZ Core ResearchStudy](StructureDefinition-uz-core-researchstudy.html) describes a research study that patients can take part in, such as a voluntary research group a manager creates in the PHR administration panel, with links to the study [questionnaire](Questionnaire-example-research-questionnaire.html) and the [consent text](DocumentReference-example-consent-text-document-v2.html) in `relatedArtifact`, and its recruitment state in `progressStatus.state`, searchable with the new [progress-state](SearchParameter-uz-core-researchstudy-progress-state.html) search parameter. A `classifier` from [research study artifact](CodeSystem-research-study-artifact-cs.html) tells the questionnaire from the consent text. Each wording of the consent text is a DocumentReference that is never edited; a new wording replaces the previous one with `relatesTo.code` = `replaces`.

[UZ Core ResearchSubject](StructureDefinition-uz-core-researchsubject.html) records the participation of a patient in a research study, such as a voluntary research group the patient joins in the Patient Portal after giving consent and answering the study questionnaire, with the state of participation (on-study, ineligible, off-study) from the [research subject state](ValueSet-research-subject-state-vs.html) value set and its Uzbek and Russian [translations](CodeSystem-research-subject-state-cs.html). UZ Core Consent has examples of a [research participation consent](Consent-example-research-consent.html), the [same consent after the patient left](Consent-example-research-consent-inactive.html) and the [consent of an ineligible patient](Consent-example-research-consent-ineligible.html), marked as research consents with `category` `research` and `provision.purpose` `HRESCH`; the UZ Core Consent page notes that only the data-sharing Consent drives access control.

[UZ Core Schedule](StructureDefinition-uz-core-schedule.html) represents the availability of practitioners, rooms, devices or services over a planning horizon, such as the schedule of a general practitioner's office offered for online booking; the bookable periods within it are [UZ Core Slots](StructureDefinition-uz-core-slot.html). Its `serviceCategory` comes from the [TXMK service categories](ValueSet-txmk-service-categories-vs.html) and its `specialty` from [Profession specializations](ValueSet-profession-specialization-vs.html). The [schedule identifier](NamingSystem-uzb-schedule-identifier.html) identifies it, in the system `https://dhp.uz/fhir/core/sid/doc/uz/schedule`, which the [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html) lists. Its [example](Schedule-example-gp-schedule.html) is the schedule of a general practitioner and [their office room](Location-example-gp-office-room.html).

[UZ Core Slot](StructureDefinition-uz-core-slot.html) represents a period of time in a schedule that can be booked for an appointment or is busy or blocked, such as a 30-minute visit to a general practitioner offered for online booking. Its `serviceCategory` comes from the [TXMK service categories](ValueSet-txmk-service-categories-vs.html), its `specialty` from [Profession specializations](ValueSet-profession-specialization-vs.html), and its `appointmentType` and `status` from the HL7 [appointment type](ValueSet-appointment-type-vs.html) and [slot status](ValueSet-slot-status-vs.html), with Uzbek and Russian names in their supplements.

[UZ Core Substance](StructureDefinition-uz-core-substance.html) records a substance or a specific unit or batch of a product, such as a food sample taken by a sanitary-epidemiological laboratory, with its manufacturer and manufacturing date in the HL7 `manufacturingBatch` extension. The [sanitary sample number](NamingSystem-uzb-sanitary-sample-number.html) identifies it, in the system `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample`, which the [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html) lists. Its [status](ValueSet-substance-status-vs.html) and [category](ValueSet-substance-category-vs.html) use HL7 codes, with Uzbek and Russian names in their supplements.

[UZ Core Task Evidence Request](StructureDefinition-uz-core-evidence-request-task.html) records a request to collect evidence that a Ministry of Health employee creates in the PHR administration panel based on selected patient cases or specimen test results; the [task codes](CodeSystem-task-codes-cs.html) gain `evidence-request`, and the new [task input type](CodeSystem-task-input-type-cs.html) code system holds `evidence-basis`, which marks each case or result in `input`.

#### Changed

[Act reason translations](CodeSystem-actreason-cs.html) adds Russian and Uzbek names for `CAREMGT`, `COC`, `HPAYMT` and `HRESCH`, and gives `DISASTER`, `ETREAT`, `FAMRQT`, `GOV`, `HDIRECT`, `HOPERAT`, `HPRGRP`, `HSYSADMIN`, `PATRQT`, `PWATRNY`, `RECORDMGT` and `TREAT` Uzbek names in place of the English ones.

[Blood transfusion complication](ValueSet-blood-transfusion-complication-vs.html) replaces the US Edition code `435001000124103` febrile transfusion reaction without hemolysis, which DHP rejects as unknown, with SNOMED CT International `73301000` febrile transfusion reaction. Send `73301000` without a `version`. The separate supplement for the US code is removed.

[Condition codes](ValueSet-condition-code-vs.html) give Uzbek and Russian names to five SNOMED CT codes the ambulance service records as diagnoses: aspiration into the respiratory tract, shock (including circulatory collapse) and multiple organ failure from a new [supplement](CodeSystem-condition-code-snomed-cs.html), and cardiac arrhythmia and bleeding from the [ambulance call reason supplement](CodeSystem-encounter-reason-use-ambulance-sct-cs.html).

[Device product type](CodeSystem-device-product-type-cs.html) and [Device property type](CodeSystem-device-property-type-cs.html) are now marked as fragments (`content` = `fragment`) of the Pharmaceutical Committee device registry lists. Device property type adds 13 physical properties, such as area, density and radius, and Device product type adds `10800` non-sterile cutting instruments.

[Device property type](CodeSystem-device-property-type-cs.html) adds `country-of-origin`, the country where a device was made, which can differ from the manufacturer's country, and [UZ Core Device](StructureDefinition-uz-core-device.html) gets a matching `countryOfOrigin` property slice with ISO 3166 country codes.

[Encounter class](ValueSet-encounter-class-vs.html) adds `OBSENC` observation encounter and `SS` short stay for day hospital visits, with Uzbek and Russian names in the [act code translations](CodeSystem-actcode-cs.html), so UZ Core Encounter and UZ Core Appointment accept them.

[Encounter reason use](ValueSet-encounter-reason-use-vs.html) adds two local ambulance call reasons, `emer6-0001-00004` sudden onset of illness and `emer6-0001-00006` paramedic examination, and SNOMED CT `27624003` chronic disease, with Uzbek and Russian names in its [supplement](CodeSystem-encounter-reason-use-ambulance-sct-cs.html).

[Identifiers](identifiers.html#mis-scoped-identifiers) describe numbers that a medical information system assigns and that are unique only within it: each information system sends them in its own system under a root. The new [DMED dispensary registration number](NamingSystem-uzb-dispensary-registration-number-dmed.html) (`https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration/dmed`) and [DMED inpatient stay identifier](NamingSystem-uzb-medical-record-number-dmed.html) (`https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number/dmed`) are the systems of DMED, listed in the [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html). The [dispensary registration number](NamingSystem-uzb-dispensary-registration-number.html) now describes the root and lets every resource sent for a record, not only the EpisodeOfCare, carry its number with a suffix naming the resource, such as `72414-dispensary-diagnosis` for the Condition, as the [dispensary observation example](EpisodeOfCare-example-dispensary-observation-episode.html) shows.

[Laboratory report type](CodeSystem-lab-report-types-cs.html) adds the air sample report `lab-rep-152` and the air, microclimate and soil sampling acts `lab-rep-153`, `lab-rep-154` and `lab-rep-155` of the sanitary and epidemiological service laboratories.

[Location kind](CodeSystem-location-kinds-cs.html) adds `Warehouse` and [Location types](ValueSet-location-types-vs.html) adds SNOMED CT `257727001` warehouse, with Uzbek and Russian names, so a [UZ Core Location](StructureDefinition-uz-core-location.html) can carry the identifier and type of a warehouse or storeroom.

[ServiceRequest procedures and investigations](ValueSet-service-request-code-vs.html) lists SNOMED CT `715537001` transportation by ambulance, for ordering ambulance transport, with Uzbek and Russian names from the [ambulance encounter type supplement](CodeSystem-encounter-type-ambulance-sct-cs.html).

The [DHP CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) adds CareTeam, ChargeItem, DeviceRequest, DeviceUsage and FamilyMemberHistory with their interactions and search parameters, and declares `create` for Device. Device, GuidanceResponse, Library, Measure and RiskAssessment now support conditional create. The `_sort`, `_total`, `_summary` and `_count` result parameters are now listed for every resource.

The [immunization](PlanDefinition-example-uz-core-immunization-plan-definition.html) and [regional screening](PlanDefinition-example-uz-core-regional-screening-plan-definition.html) PlanDefinition examples define the `actor` that their `action.participant.actorId` points to.

[UZ Core Group](StructureDefinition-uz-core-group.html) adds the [exclusion reason](StructureDefinition-group-member-exclusion-reason.html) extension on `member` as Must Support: a system that receives Groups must store the reason and show it with the member, as in the [risk group example](Group-example-cardiovascular-risk-group.html).

[UZ Core Medication](StructureDefinition-uz-core-medication.html) binds `code` to [Medication classification](ValueSet-medication-classification-vs.html) as extensible instead of required, so a product that has neither an INN code nor a matching ATC code, such as dried calendula flowers, is sent with its name in `code.text` and its registry identifier.

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html) can target the UZ Core profiles of clinical records, such as Observation, Condition, Encounter, ServiceRequest, Procedure and AllergyIntolerance, so a system can record which practitioner changed a record, as in the [corrected ambulance heart rate example](Provenance-example-ambulance-observation-correction-provenance.html). Its `encounter` now targets [UZ Core Encounter](StructureDefinition-uz-core-encounter.html).

#### Breaking changes

Dispensary registration records are no longer sent in the root system `https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration`, which is now not selectable in the [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html); senders use their own system, such as `…/dispensary-registration/dmed`. The value changes too: the EpisodeOfCare, like the other resources of the record, carries the record number with a suffix naming the resource, so a sender that changes only the system does not find its records.

| | Before | After |
|---|---|---|
| `system` | `https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration` | `https://dhp.uz/fhir/core/sid/doc/uz/dispensary-registration/dmed` |
| EpisodeOfCare `value` | `72414` | `72414-dispensary` |

Resources already sent in another system keep it until the sender updates them, so a sender that switches systems has to update its existing resources in place rather than send them again, or they are duplicated.

CareTeam references in CarePlan, ChargeItem, Encounter, EpisodeOfCare, Goal, Group, MedicationDispense, Procedure, Provenance and SupplyRequest now require the national profile. Update the referenced resources to meet its requirements.

| Previous target | New target |
|---|---|
| `CareTeam` | [`UZCoreCareTeam`](StructureDefinition-uz-core-careteam.html) |

References to Appointment, Communication, Consent, DocumentReference, Group, InventoryItem, MedicationAdministration, MedicationDispense, MedicationRequest, Practitioner, PractitionerRole, QuestionnaireResponse, ResearchStudy, ResearchSubject, ServiceRequest and Substance that still allowed any resource of that type now require its UZ Core profile. Update the referenced resources to meet its requirements.

[Patient/$relate](OperationDefinition-patient-relate.html) now refuses with an HTTP 4xx or 5xx status and an OperationOutcome, as FHIR R5 requires for a failed operation, instead of HTTP 200 and a Bundle holding only an OperationOutcome with severity `error`. Clients that read the refusal from a 200 response must read the OperationOutcome from the error response. A successful call still answers 200 with the same Bundle.

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) now requires exactly one national visit class and an end time for `discharged`, `completed` and `discontinued`. Before validating existing visits against this version, map an existing classification to a national class and backfill the end time from the source record. If it was never recorded, send a `data-absent-reason` extension on `actualPeriod.end`; such a visit gives no access to the patient after it is closed. Before upgrading a dependent guide to this release, check its Encounter examples against both rules.

| Element | Previous rule | New rule |
|---|---|---|
| `class[dhpClass]` | Optional | Exactly one national class |
| `actualPeriod.end` | Optional for all statuses | A value or `data-absent-reason` is required for `discharged`, `completed` and `discontinued` |

#### Documentation

The [home page](index.html) opens with an overview of who connects to the platform and what they share, and a panel that groups the 19 components and links each one to its section on the [Components](components.html) page. Its introduction now names the workflow guides and the terminologies the guide uses, in place of a Birth and Death registry, ICD-11 and CBPEPW-2020.

The [BiologicallyDerivedProductDispense](StructureDefinition-uz-core-biologicallyderivedproductdispense.html), [ChargeItem](StructureDefinition-uz-core-chargeitem.html), [Device](StructureDefinition-uz-core-device.html), [DeviceRequest](StructureDefinition-uz-core-devicerequest.html), [DeviceUsage](StructureDefinition-uz-core-deviceusage.html), [InventoryReport](StructureDefinition-uz-core-inventoryreport.html) and [Provenance](StructureDefinition-uz-core-provenance.html) pages and the [Supplies and stock](workflow-supplies.html) workflow link to their CapabilityStatement entries instead of saying the servers do not list them yet, and show how to search ChargeItem and InventoryReport.

### Version 0.15.0

#### Added

[AuditEvent detail value](CodeSystem-audit-event-detail-value-cs.html) is a new code system for authentication methods and failure reasons in `AuditEvent.entity.detail`, with value sets for [all its values](ValueSet-audit-event-detail-value-vs.html), [authentication methods](ValueSet-audit-event-auth-method-vs.html) and [authentication failure reasons](ValueSet-audit-event-auth-failure-reason-vs.html).

[Device risk class](CodeSystem-device-risk-class-cs.html), [Device product type](CodeSystem-device-product-type-cs.html) and [Device property type](CodeSystem-device-property-type-cs.html) code systems are added, with the 4 risk classes, 403 product types and 48 property types from the Pharmaceutical Committee device registry. A new [search parameter](SearchParameter-uz-core-device-manufacturer-country.html) finds devices by manufacturer country.

[Dispensary registration number](NamingSystem-uzb-dispensary-registration-number.html) is a new NamingSystem for a patient's dispensary observation record, so that deregistration and later corrections update the same EpisodeOfCare, as in the [dispensary observation example](EpisodeOfCare-example-dispensary-observation-episode.html).

Physiotherapy service code systems for [DMED](CodeSystem-dmed-physiotherapy-service-cs.html) (560 codes) and [DHP](CodeSystem-dhp-physiotherapy-service-cs.html) (97 codes) are added. A [ConceptMap](ConceptMap-dmed-physiotherapy-service-to-dhp-cm.html) maps 553 DMED codes to SNOMED CT or [physiotherapy procedure codes](CodeSystem-physiotherapy-procedure-cs.html) where those already cover the service, and to DHP codes otherwise. The DHP codes are added to [procedure codes](ValueSet-procedure-code-vs.html) and [ServiceRequest procedures and investigations](ValueSet-service-request-code-vs.html).

[UZ Core BiologicallyDerivedProduct](StructureDefinition-uz-core-biologically-derived-product.html) adds examples of [packed](BiologicallyDerivedProduct-example-packed-red-blood-cells.html), [washed](BiologicallyDerivedProduct-example-washed-red-cells.html) and [washed and irradiated](BiologicallyDerivedProduct-example-washed-irradiated-red-cells.html) red cells.

[UZ Core Flag](StructureDefinition-uz-core-flag.html) adds an [example of a lifted temporary blood donation deferral](Flag-example-donation-deferral-lifted-flag.html).

[UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) and [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) add examples of an [internist](Practitioner-example-internist.html) and [their role](PractitionerRole-example-internist-role.html).

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html) adds an [example of a Flag amendment](Provenance-example-flag-amendment-provenance.html) recording who lifted a deferral and when.

[Workflows](workflows.html) add three scenarios. [Patient registration and attachment](workflow-patient-registration.html) finds or creates a patient by PINFL with `Patient/$populate`, picks a doctor with `Organization/$practitioners` and `Practitioner/$specializations`, and attaches the patient, links a parent and child, and detaches the patient with `Patient/$attach`, `$relate` and `$detach`. [Supplies and stock](workflow-supplies.html) requests supplies with SupplyRequest, records the SupplyDelivery, and keeps and counts stock with InventoryItem and InventoryReport. [Population screening](workflow-screening.html) checks eligibility with `$screening-evaluate`, plans the screening as a ServiceRequest with `intent = plan`, links the questionnaires and results to it, and orders follow-up when a finding is positive. The overview also links the Blood Service, Sick Leave, Orders and screening flows in the DHP Integrations IG.

#### Changed

Audit value sets gain codes: [AuditEvent type](ValueSet-audit-event-type-vs.html) adds `110113` (Security Alert), [AuditEvent subtype](ValueSet-audit-event-subtype-vs.html) adds `110137` (User Security Attributes Changed), [AuditEvent role type](ValueSet-audit-participation-role-type-vs.html) adds `110152` (Destination Role ID) and `110153` (Source Role ID), [Purpose of use](ValueSet-audit-purpose-of-use-vs.html) adds `PATADMIN` (patient administration), and [Object role](ValueSet-object-role-vs.html) adds `11` (Security User Entity) and `13` (Security Resource).

[Blood product type](ValueSet-blood-product-type-snomed-vs.html) adds five SNOMED CT codes for washed, frozen and thawed red cells, with Uzbek and Russian names in its [supplement](CodeSystem-blood-product-type-snomed-cs.html).

[Coverage types](CodeSystem-coverage-type-cs.html) adds `covtp-0001-00015` (State Health Insurance under Decree No. PF-17), a general code for the DMED value `insurance_17_decree` when no specific fund is named. The three existing fund-specific codes are kept, and their Russian names now write the decree as УП-17.

[Dispensary observation example](EpisodeOfCare-example-dispensary-observation-episode.html) now links its diagnosis to a new Condition example, with `diagnosis.use` set to `final` (Final).

[Group kind](ValueSet-group-kind-vs.html) adds a risk group with four subgroups: environmental, occupational, product-related and infectious risk.

[Laboratory source system units](CodeSystem-lab-units-cs.html) adds `fl` and `1`, and the [ConceptMap](ConceptMap-lab-units-to-ucum-cm.html) maps them to UCUM `fL` (femtoliter) and `1`.

[Location types](CodeSystem-location-types-cs.html) adds 11 departments: blood collection, blood processing and blood component storage and issue for the blood service, and cardiology, burns, neurosurgery, oncohematology, neonatal pathology, cardiac intensive care, neurological intensive care and palliative care.

[Medication total volume local units](CodeSystem-medication-total-volume-local-units-cs.html) get their English names back, which the Russian names had overwritten, and so does `mserv-0004-00002` (Died) in [Encounter discharge disposition](CodeSystem-encounter-discharge-disposition-home-cs.html).

[Relationship type](ValueSet-relationship-type-vs.html) adds `FAMMEMB` (family member).

[Route of administration](ValueSet-route-code-vs.html) adds Uzbek and Russian names for 34 SNOMED CT routes.

The [DHP CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) adds BiologicallyDerivedProductDispense, Device, InventoryReport and Provenance with their interactions and search parameters, and declares conditional create for 15 more resources, among them ActivityDefinition, AdverseEvent, BiologicallyDerivedProduct, CarePlan, Communication, DiagnosticReport, Immunization, PlanDefinition, Slot and Specimen. The four new resources and 23 existing ones now name their UZ Core profile in `supportedProfile`, and Bundle now supports `delete`.

The [e-Prescription and dispensing](workflow-prescription.html), [e-Referral lifecycle](workflow-referral.html) and [Laboratory order to result](workflow-lab.html) workflows follow the current profiles. e-Prescription shows how the medicine is identified (an INN-only Medication for DMED prescriptions, Pharmaceutical Committee registry identifiers for the dispensed product) and adds MedicationAdministration, the DMED cancellation reason, reimbursement through Claim and ClaimResponse, and the MedicationKnowledge price model. The referral and laboratory pages use the R5 `concept` and `reason` elements, list the current payment type codes and all four priorities, and cancel open Tasks when a referral is revoked.

The [UCUM units supplement](CodeSystem-ucum-units-supp-cs.html) adds Uzbek and Russian names for 35 units.

The [unit of measurement map](ConceptMap-unit-of-measurement-cm.html) maps 18 more registry units to UCUM, among them the new [registry unit](CodeSystem-unit-of-measurement-cs.html) `1402` (millimole per litre).

[UZ Core AdverseEvent](StructureDefinition-uz-core-adverse-event.html) adds [blood transfusion complication codes](ValueSet-blood-transfusion-complication-vs.html) as an additional binding for `code`, with five examples of transfusion reactions.

[UZ Core Device](StructureDefinition-uz-core-device.html) adds the registry product types to the `type` value set, binds `property.type` to the new [Device property type](ValueSet-device-property-type-vs.html) codes, and adds Must Support `property` slices for `manufacturerCountry` (ISO 3166 country) and `riskClass` (registry risk class). The CT scanner and copper IUD examples show them.

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) and [UZ Core Task Referral Approval](StructureDefinition-uz-core-referral-approval-task.html) allow more than one `identifier`, so that profiles built on them can slice it by `system`.

[UZ Core Flag](StructureDefinition-uz-core-flag.html) adds the [workflow-statusReason](https://hl7.org/fhir/extensions/StructureDefinition-workflow-statusReason.html) extension as Must Support. A system that lifts a blood donor deferral sends the practitioner's justification in it, and a system that receives Flags must store it and show it with the flag.

[UZ Core MedicationKnowledge](StructureDefinition-uz-core-medicationknowledge.html) makes `regulatory.schedule` Must Support and adds a slice for the new [Medication regulatory schedule](CodeSystem-medication-regulatory-schedule-cs.html) codes from the medicinal product registry, `medication-regulatory-schedule-0001-00001` (Narcotic drug) and `medication-regulatory-schedule-0001-00002` (Psychotropic substance), as in the [diazepam example](MedicationKnowledge-example-medication-knowledge-psychotropic.html).

[UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) binds `doseQuantity` to [Medication unit](ValueSet-medication-total-volume-units-vs.html) instead of UCUM unit, so local units such as `piece` (dona) are allowed. The value set is renamed from Medication total volume unit, and its [supplement](CodeSystem-medication-total-volume-ucum-units-cs.html) adds Uzbek and Russian names for 31 more UCUM units, such as `mg/{dose}` (milligram per dose). It also recommends ATC and INN codes from [medication classification](ValueSet-medication-classification-vs.html) for `medication` with a preferred binding, as UZ Core MedicationDispense and MedicationAdministration already require, instead of the SNOMED CT example codes inherited from FHIR R5. SNOMED CT codes stay valid.

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html) now also accepts [MedicationRequest](StructureDefinition-uz-core-medicationrequest.html), [MedicationDispense](StructureDefinition-uz-core-medication-dispense.html), [MedicationAdministration](StructureDefinition-uz-core-medicationadministration.html), [DeviceRequest](StructureDefinition-uz-core-devicerequest.html) and UZ Core Flag in `target`, and an [example](Provenance-example-medication-request-provenance.html) records the prescriber's signature on a prescription. The [activity value set](ValueSet-provenance-activity-types-vs.html) adds `amend` (Amend (Update) Record Lifecycle Event), with Uzbek and Russian names in the [ISO 21089 supplement](CodeSystem-record-lifecycle-event-cs.html).

[UzPharm box group ID](NamingSystem-uz-pharm-box-id.html) is now described as the Pharmaceutical Committee registry ID of a registered product, as [UZ Core Medication](StructureDefinition-uz-core-medication.html) already says, not as a track-and-trace carton ID.

#### Breaking changes

[UZ Core AuditEvent](StructureDefinition-uz-core-auditevent.html) now requires `entity.detail.type` from [AuditEvent detail type](ValueSet-audit-event-detail-type-vs.html), which was only an example binding, and coded `entity.detail` values from [AuditEvent detail value](ValueSet-audit-event-detail-value-vs.html), limited to the authentication method or failure reason codes when `entity.detail.type` is one of those. A new [example](AuditEvent-example-auditevent-login-failure.html) shows a failed login.

#### Documentation

The [Questionnaires](forms.html) page no longer fails with HTTP 404 for `../null/...` when a form or language is picked before the first form has finished loading.

### Version 0.14.0

#### Added

[Dispensary deregistration reasons](ValueSet-dispensary-deregistration-reason-vs.html) reuse existing discharge codes for death, relocation, imprisonment and other reasons. Two codes added to the [local discharge disposition codes](CodeSystem-encounter-discharge-disposition-home-cs.html) cover recovery or sustained improvement (`chr-0129-0002`) and refusal of dispensary observation (`chr-0129-0003`), and the [Encounter discharge disposition](ValueSet-encounter-discharge-disposition-vs.html) value set includes them. The [DMED deregistration reason](CodeSystem-dmed-dispensary-deregistration-reason-cs.html) code system holds the seven values DMED sends, which a [ConceptMap](ConceptMap-dmed-dispensary-deregistration-reason-to-dhp-cm.html) maps to DHP codes, leaving `unspecified` unmapped, and [another ConceptMap](ConceptMap-dispensary-deregistration-reason-to-dhp-sct-cm.html) maps the two new codes to SNOMED CT.

[Health program](NamingSystem-uzb-health-program.html) identifiers, in the system `https://dhp.uz/fhir/core/sid/prg/uz/program`, record which national health program - screening, vaccination, dispensary follow-up - a resource was created under. It is one system for every national program, with a program id assigned by the Ministry of Health as the value, so a new program needs no new identifier system. The [identifiers](identifiers.html) page documents the new `prg` namespace, and the [IdentifierDomainCS CodeSystem](CodeSystem-identifier-domain-cs.html) lists it.

[UZ Core Communication](StructureDefinition-uz-core-communication.html) records information conveyed to patients, practitioners or organizations, such as a public health alert that patients see in the Patient Portal: an alert to the residents of a risk zone, which carries the zone's alert level I-IV under the national alert regulation, or an alert from a manager to an organization employee group. Its `category` is the HL7 [communication category](ValueSet-communication-category-vs.html) `alert`, with Uzbek and Russian names in its [supplement](CodeSystem-communication-category-cs.html), and the alert level comes from the new local [Alert level](CodeSystem-alert-level-cs.html) code system, with Uzbek, Russian and English names.

#### Changed

[Composition types](CodeSystem-composition-type-cs.html) `emdoc-0010-0106` is now the extract from a patient's medical record, inpatient or outpatient, as its Uzbek name already said: the Russian and English names no longer say inpatient. Form 027 uses it for both settings, and `Encounter.class` (`AMB` or `IMP`) tells them apart.

[Encounter type](ValueSet-encounter-type-vs.html) includes SNOMED CT `25179006` for a whole blood donation, with Uzbek and Russian names in its [supplement](CodeSystem-encounter-type-ambulance-sct-cs.html).

[EpisodeOfCare types](CodeSystem-episode-of-care-type-cs.html) adds a dedicated dispensary-observation type, `chr-0130-0001`, with Uzbek, Russian and English labels. An [example](EpisodeOfCare-example-dispensary-observation-episode.html) demonstrates it. The existing type value set includes the code automatically.

[Event status](ValueSet-procedure-event-status-vs.html), formerly Procedure event status, is now shared by UZ Core Procedure and UZ Core Communication.

[Group kind](ValueSet-group-kind-vs.html) adds the organization employee group.

[Inventory unit](ValueSet-inventory-unit-vs.html) includes the UCUM litre (`L`) for reporting stock quantities by volume.

[Payment type](ValueSet-payment-type-vs.html) adds state health insurance (`paytype-0001-0008`), with Uzbek, Russian and English names.

[ServiceRequest procedures and investigations](ValueSet-service-request-code-vs.html) includes SNOMED CT `310449005` referral to hospital, with Uzbek and Russian names in its [supplement](CodeSystem-screening-sct-cs.html).

The [cross-component resource architecture](components.html#cross-component-resource-architecture) diagram adds the Prescription, Supplies, Ambulance, and Appointment and Scheduling components and shows the newer UZ Core profiles where they are used. Buttons open or close every component at once and fit the diagram into view.

The [DHP CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) declares conditional create for 29 more resources, among them Patient, Encounter, Observation, Condition, ServiceRequest, Task, Medication, the Claim, Coverage, Invoice and payment resources, InventoryItem, SupplyRequest, SupplyDelivery and the conformance and terminology resources. It adds search parameters: `code`, `identifier`, `status` and `subject` on InventoryItem, `combo-date` on MedicationRequest, `subject-reference` on PlanDefinition, `identifier`, `patient`, `receiver`, `status` and `supplier` on SupplyDelivery, and `category`, `date`, `identifier`, `patient`, `requester`, `status`, `subject` and `supplier` on SupplyRequest. Its resources are sorted by type, so links from the profile pages to a resource's search parameters stay stable.

The guide's pages use the look of the [DHP developer documentation](https://docs.dhp.uz/): Onest and JetBrains Mono fonts, DHP green colours and logo, and a restyled header, menu, tables, notes and code blocks, which now have a copy button. A theme menu in the header switches between light, dark and the system setting.

[UZ Core AuditEvent](StructureDefinition-uz-core-auditevent.html) `agent.who` can also reference a [UZ Core Device](StructureDefinition-uz-core-device.html) or a [UZ Core Organization](StructureDefinition-uz-core-organization.html), for events with no person behind them, such as a scheduled job or a system logging in.

[UZ Core Device](StructureDefinition-uz-core-device.html) takes the registered model from the Pharmaceutical Committee registry, its [device item ID](NamingSystem-uz-pharm-device-item-id.html) and [device ID](NamingSystem-uz-pharm-device-id.html), in `type` slices, and the [registration certificate number](NamingSystem-registration-certificate-id.html) with its issue and expiry dates in an `identifier` slice. `identifier.use` and `identifier.type` are bound to value sets with Uzbek and Russian names.

[UZ Core DeviceUsage](StructureDefinition-uz-core-deviceusage.html) links to the [UZ Core DeviceRequest](StructureDefinition-uz-core-devicerequest.html) it fulfils with the [Based On Device Request](StructureDefinition-deviceusage-based-on.html) extension, as in the [copper IUD](DeviceUsage-example-deviceusage-iud.html) example.

[UZ Core Location](StructureDefinition-uz-core-location.html) now also covers areas, such as a mahalla set as a public health risk zone.

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html) now accepts ImagingStudy in `target` and UZ Core Organization and Device in `agent.who`, supporting provenance for imaging metadata. The example links a [mammography imaging study](ImagingStudy-example-imaging-study.html) to its order, procedure and PACS endpoint, with PACS and RIS represented as UZ Core Device examples. The activity and participant role value sets include `CREATE` and `enterer` for this scenario, and `CREATE` has Uzbek and Russian names in its [supplement](CodeSystem-data-operation-cs.html).

#### Breaking changes

[Registration certificate number](NamingSystem-registration-certificate-id.html) and [UzPharm box group ID](NamingSystem-uz-pharm-box-id.html) change their URIs to `https://uzpharminfo.uz/registrationNumber` and `https://uzpharminfo.uz/boxGroupId`, the ones the Pharmaceutical Committee registry loader already sends. A [UZ Core Medication](StructureDefinition-uz-core-medication.html) identifier with the old `registration_number` or `box_group_id` URI no longer falls into its slice, and searches by identifier must use the new URIs.

The [DHP CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) no longer lists DocumentReference, the `group` search parameter on Claim and ClaimResponse or the `program` search parameter on HealthcareService, so clients can no longer rely on them.

[UZ Core Provenance](StructureDefinition-uz-core-provenance.html) `agent.onBehalfOf` must reference a UZ Core Practitioner, PractitionerRole, Organization or Patient, or a CareTeam. A reference to a resource that does not conform to its UZ Core profile no longer validates.

#### Documentation

The [Components](components.html) page now describes Ambulance and Appointment and Scheduling, following their Technical Projects.

The [home page](index.html) no longer says the guide is a work in progress that is not ready for production use.

### Version 0.13.0

#### Added

[Blood product type](ValueSet-blood-product-type-snomed-vs.html) adds SNOMED CT `789265003` albumin human only product, with Uzbek and Russian names in its [supplement](CodeSystem-blood-product-type-snomed-cs.html).

[Composition types](CodeSystem-composition-type-cs.html) add `emdoc-0010-0471` for Order No. 399 form 112, a laboratory analysis of folic acid, 25-OH vitamin D and vitamin B12.

[Encounter admit source](ValueSet-encounter-admit-source-vs.html), [Encounter reason use](ValueSet-encounter-reason-use-vs.html) and [Encounter discharge disposition](ValueSet-encounter-discharge-disposition-vs.html) add ambulance call codes: 18 pick-up places, 27 local and 33 SNOMED CT call reasons, and `emer200` patient refused hospitalisation. [Encounter type](ValueSet-encounter-type-vs.html) adds five ambulance encounter types and SNOMED CT `715537001` transportation by ambulance, which [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) accepts in `type`. All have Uzbek and Russian names.

Every profile page now has a narrative intro and a Quick Start. New ones were added for [UZ Core BiologicallyDerivedProduct](StructureDefinition-uz-core-biologically-derived-product.html), [UZ Core Claim](StructureDefinition-uz-core-claim.html), [UZ Core ClaimResponse](StructureDefinition-uz-core-claim-response.html), [UZ Core Composition](StructureDefinition-uz-core-composition.html), [UZ Core DiagnosticReport](StructureDefinition-uz-core-diagnostic-report.html), [UZ Core Group](StructureDefinition-uz-core-group.html), [UZ Core InventoryItem](StructureDefinition-uz-core-inventoryitem.html), [UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html), [UZ Core MedicationDispense](StructureDefinition-uz-core-medication-dispense.html), [UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html), [UZ Core Task Referral Approval](StructureDefinition-uz-core-referral-approval-task.html), [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html), [UZ Core SupplyRequest](StructureDefinition-uz-core-supply-request.html) and [UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html).

[Medication dose form](CodeSystem-medication-doseform-cs.html) adds nine codes for DMED e-prescription and Pharmaceutical Committee registry dose forms that had none, such as `CTP101` poultice, `KIT101` kit and `TEA101` herbal tea, with Uzbek, Russian and English names.

[MedicationRequest status reason](ValueSet-medicationrequest-status-reason-vs.html) adds SNOMED CT `438833006` administration of medication contraindicated, with Uzbek and Russian names, for cancelling a DMED e-prescription.

[Physiotherapy procedure codes](CodeSystem-physiotherapy-procedure-cs.html) list 73 procedures, mapped to SNOMED CT in the [physiotherapy procedure map](ConceptMap-physiotherapy-procedure-to-snomed.html). [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) orders 23 of them by their SNOMED CT code and the other 50 by local code, which [procedure codes](ValueSet-procedure-code-vs.html) also include. ServiceRequest adds Must Support `orderDetail` for the [route](ValueSet-route-code-vs.html) and `location` for a [UZ Core Location](StructureDefinition-uz-core-location.html) or a [kind of place](ValueSet-service-request-location-vs.html), such as the patient's home, as in the [drug electrophoresis order](ServiceRequest-example-electrophoresis-request.html).

[Search](search.html), opened from the page header, finds resources by title, name, URL or description, and codes, terms and mappings, in English, Russian and Uzbek, narrowed by resource type.

[Unit of measurement codes](CodeSystem-unit-of-measurement-cs.html) add nine Pharmaceutical Committee registry units, mapped to UCUM in the [unit of measurement map](ConceptMap-unit-of-measurement-cm.html).

[UZ Core BiologicallyDerivedProductDispense](StructureDefinition-uz-core-biologicallyderivedproductdispense.html) records the issue of a biologically derived product to a patient's care team: the [dispense number](NamingSystem-uzb-bdp-dispense-number.html), order, recipient, product, practitioners and handover time. Its HL7 status, match status, origin relationship and performer function codes have Uzbek and Russian translations, and minimal, issued and returned examples show it.

[UZ Core CarePlan](StructureDefinition-uz-core-careplan.html) is a plan of care for a patient over time, such as nursing patronage visits, a course of treatment or a sick leave case. It groups the requests for planned activities and links the events that record performed ones, as in the [newborn patronage plan](CarePlan-example-newborn-patronage-careplan.html) and [massage course](CarePlan-example-massage-careplan.html) examples.

[UZ Core ChargeItem](StructureDefinition-uz-core-chargeitem.html) records a billable service, product or medication with its quantity and price, and links it to the event that provided it, such as a [MedicationDispense](StructureDefinition-uz-core-medication-dispense.html), procedure or laboratory test. It is identified by a new [ChargeItem identifier](NamingSystem-uzb-charge-item-identifier.html), and its status and code have Uzbek and Russian translations.

[UZ Core Device](StructureDefinition-uz-core-device.html) describes a physical medical device, such as a CT scanner or an intrauterine device: its SNOMED CT type, category, manufacturer, model, serial and lot numbers, status, and the organization and location it belongs to. HL7 device codes and SNOMED CT contraceptive device types have Uzbek and Russian translations.

[UZ Core DeviceRequest](StructureDefinition-uz-core-devicerequest.html) orders a device for a patient, by reference to a [UZ Core Device](StructureDefinition-uz-core-device.html) or by kind, with quantity, characteristics such as size, requester, performer, timing and reason, as in the [copper IUD](DeviceRequest-example-devicerequest-iud.html) and [wheelchair](DeviceRequest-example-devicerequest-wheelchair.html) orders. CarePlan activities can reference it.

[UZ Core DeviceUsage](StructureDefinition-uz-core-deviceusage.html) records that a patient uses, used or will use a device, such as a wheelchair or an implanted port, as a SNOMED CT concept or a reference to a [UZ Core Device](StructureDefinition-uz-core-device.html), with who reported it, when, the setting, how regularly it is used and why.

[UZ Core Flag](StructureDefinition-uz-core-flag.html) records a warning about a patient, first for blood donor eligibility and temporary or permanent medical deferral from donation, coded in a local code system: a temporary deferral ends at `period.end`, a permanent one has none. The new [Flag code](SearchParameter-uz-core-flag-code.html) search parameter finds a patient's active deferrals.

[UZ Core InventoryReport](StructureDefinition-uz-core-inventoryreport.html) reports a stock count at a location: the count type, each item's quantity and unit, and whether stock was added or removed and why, coded with the new [Inventory operation type](CodeSystem-inventory-operation-type-cs.html) and [Inventory operation reason](CodeSystem-inventory-operation-reason-cs.html), such as a scheduled count or a transfer.

[UZ Core MedicationKnowledge](StructureDefinition-uz-core-medicationknowledge.html) holds the approved prices of a [UZ Core Medication](StructureDefinition-uz-core-medication.html) - price ceiling, wholesale, retail and [SHIF](https://ig.shif.uz/build/core/en/index.html) price - each with its period, typed by the new [MedicationKnowledge cost type](CodeSystem-medicationknowledge-cost-type-cs.html) code system. The [associated medication](SearchParameter-uz-core-medicationknowledge-associated-medication.html) search parameter finds the prices of a Medication, also by registration number or GTIN.

[UZ Core SupplyDelivery](StructureDefinition-uz-core-supply-delivery.html) records where items were dispatched from, such as the sending warehouse, in the new [Deliver from](StructureDefinition-supplydelivery-deliver-from.html) extension, as in the [warehouse transfer example](SupplyDelivery-example-warehouse-transfer-supply-delivery.html). The profile page has a narrative intro and a Quick Start.

[UZ Core SupplyRequest](StructureDefinition-uz-core-supply-request.html) adds a [group identifier](StructureDefinition-supplyrequest-group-identifier.html) extension, pre-adopted from the HL7 Orders and Observations incubator, so the supplier handles requests placed together as one order. The [group identifier search parameter](SearchParameter-uz-core-supplyrequest-group-identifier.html) finds all requests in a group.

[Uzbekistan national medical services classifier (TXMK)](CodeSystem-txmk-cs.html) holds 10,699 medical services in 29 groups, with Uzbek, Russian and English names, and value sets for [service categories](ValueSet-txmk-service-categories-vs.html), [service names](ValueSet-txmk-service-names-vs.html) and [diagnostic imaging services](ValueSet-txmk-radiology-vs.html). Procedure, ActivityDefinition and ServiceRequest codes now include the imaging services, as in the [brain CT order](ServiceRequest-example-servicerequest-txmk-brain-ct.html).

#### Changed

[Allergen codes](ValueSet-allergen-codes-vs.html) now include [INN medicine names](CodeSystem-inn-medication-name-cs.html), so a drug allergy can name the active substance, as the [analgesic allergy example](AllergyIntolerance-example-analgesic-allergy.html) now does for paracetamol.

ConceptMap fixes found by IG Publisher 3.0.1 checks: 24 positions in the [DMED position map](ConceptMap-dmed-position-to-dhp-position-cm.html) move, including two nurse positions off physician codes. The [laboratory code map](ConceptMap-lab-pan-codes-to-loinc.html) corrects urine microscopy, plateletcrit, syphilis and spermatozoa codes, and the manual differential, ESR and Ureaplasma IgG are no longer equivalent. The [allergy substance map](ConceptMap-substance-to-snomed.html) maps hazelnut and walnut components to the food and corrects the wasp codes.

Each language's JSON copy of a resource now keeps the other languages as `translation` extensions, as the package does; before, they were removed.

Examples no longer set a display on HL7 codes where it differed from the HL7 display or was in Uzbek or Russian, such as the Organization identifier type and Patient marital status. The [health card number](NamingSystem-patient-id-uzb-health-card.html) and [pension number](NamingSystem-patient-id-uzb-pension-number.html) naming systems now use the HL7 displays.

[How resources relate](workflows.html#how-resources-relate) now covers CarePlan, Flag and AllergyIntolerance, shows `encounter` as optional, and says a Provenance signs the document Bundle.

ICCC-3 and WHO ICHI now require a code system version when their codes are exchanged, reflecting their version-dependent classification hierarchies.

[Inventory status](CodeSystem-inventoryitem-inventory-status-cs.html) now gives `in-fractionation` the Russian name «На фракционировании» instead of «В фракционировании».

[Laboratory method map](ConceptMap-lab-methods-to-loinc.html) maps mass spectrometry to SNOMED CT `1306402001` instead of a LOINC part, and fixes the sequencing and rapid immunoassay rows, which pointed at the neighbouring row's code.

[MedicationRequest status translations](CodeSystem-medicationrequest-status-cs.html) now give `ended` the Russian name «Окончено» instead of «Завершено», which duplicated `completed`.

Patient, Practitioner and RelatedPerson examples and the [identifier systems](identifiers.html) page now use made-up PINFLs that cannot belong to a real person, and the specialist certificate examples a made-up number and dates.

References in UZ Core profiles now target UZ Core profiles: every Device reference targets [UZ Core Device](StructureDefinition-uz-core-device.html), `basedOn` in Observation, Immunization and Procedure targets [UZ Core CarePlan](StructureDefinition-uz-core-careplan.html), and `Procedure.complication` targets [UZ Core Condition](StructureDefinition-uz-core-condition.html).

The [allergy substance code system](CodeSystem-allergy-reaction-substance-cs.html) links each component allergen to its whole extract through `parent`, so is-a filters find components under their extract.

The [FHIR types supplement](CodeSystem-fhir-types-cs.html) now gives each resource type an Uzbek and a Russian name, such as "Bemor" and "Пациент" for `Patient`, marked `preferredForLanguage`, instead of a translated definition.

The [Procedure example](Procedure-example-procedure.html) now points at an [outpatient physiotherapy visit](Encounter-example-physiotherapy-encounter.html) and a [right foot pain](Condition-example-foot-pain.html) condition of its own patient, in place of another patient's.

Titles and descriptions of code systems and value sets follow the [modelling guidelines](https://github.com/uzinfocom-org/digital-health-ig/blob/main/modelling-guidelines.en.md) naming pattern: a supplement is `[Concept] translations`, a value set `[Concept]`. Canonical URLs, ids and codes are unchanged.

[Unit of measurement codes](CodeSystem-unit-of-measurement-cs.html) rename `360` to LE (lipasemic unit), correct the names of `570` to millilitre per dose, and link 11 specific units to their generic unit through `parent`.

[Unit of measurement map](ConceptMap-unit-of-measurement-cm.html) adds UCUM targets for 30 units that had none, such as `[iU]`, `mg/{dose}` and `[CFU]`, maps `270` to `U/mL` instead of `[arb'U]/mL`, and makes `275` broader than `[CCID_50]`.

[UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html) adds Must Support slices for the TXMK service category and service. [Service categories](ValueSet-service-categories-vs.html), formerly cancer-related only, now include the laboratory categories.

[UZ Core Medication](StructureDefinition-uz-core-medication.html) no longer requires an `identifier`: it needs one with a system and value, or a code (`uzcore-med-1`), so a medicine prescribed by INN can be sent with only its INN or ATC code, as in the [INN medication example](Medication-example-inn-medication.html).

[UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) binds `statusReason` as extensible instead of required.

[UZ Core Organization](StructureDefinition-uz-core-organization.html) and [UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) no longer fix the identifier type display, which did not match HL7 and raised a terminology warning on every conforming instance: the slices fix only the system and code `XX` or `HC`.

[UZ Core Patient](StructureDefinition-uz-core-patient.html) accepts more than one birth certificate and no longer fixes its `use`, so a superseded certificate can be sent with `use = old` next to the current one with `use = official`.

[UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) allows translations of the specialist certificate text in `qualification.code.text`.

[UZ Core Procedure](StructureDefinition-uz-core-procedure.html) makes `complication` Must Support and recommends [blood donation complication codes](ValueSet-procedure-complication-vs.html), such as fainting, when `code` is SNOMED CT `25179006` Whole blood unit collection, as in the [blood donation example](Procedure-example-blood-donation-procedure.html). When `code` is SNOMED CT `116859006` Transfusion of blood product, it recommends [blood transfusion complication codes](ValueSet-blood-transfusion-complication-vs.html), such as febrile or hemolytic reactions.

#### Breaking changes

The request and participant resource type supplements, `https://terminology.dhp.uz/fhir/core/CodeSystem/request-resource-types-cs` and `https://terminology.dhp.uz/fhir/core/CodeSystem/participant-resource-type-cs`, are removed: they duplicated the [FHIR types supplement](CodeSystem-fhir-types-cs.html), which [Request resource types](ValueSet-request-resource-types-vs.html) and [Resource types](ValueSet-resource-type-vs.html) now use. Load `https://terminology.dhp.uz/fhir/core/CodeSystem/fhir-types-cs` instead.

The `uzpharmBoxGroupID` identifier slice of [UZ Core Medication](StructureDefinition-uz-core-medication.html) now holds the Pharmaceutical Committee registry identifier of the registered product, not a box-level track-and-trace identifier. Senders that put box identifiers there must stop doing so.

### Version 0.12.0

#### Added

Added [UZ Core MedicationAdministration](StructureDefinition-uz-core-medicationadministration.html) for a medication given to a patient, such as a dose on a ward. It points to the MedicationRequest it fulfils and records who gave the dose and how. A funding source extension records whether the stock came from a tender, humanitarian aid or another national financing source, which can differ from the patient's coverage.

Added [UZ Core InventoryItem](StructureDefinition-uz-core-inventoryitem.html) for stock of an item such as a blood component, medication or device. Each item carries a national inventory status, such as quarantine, awaiting tests or available, and points to the product it holds, with the lot number, expiry date and storage location of each physical unit.

Nursing visit purposes now include national codes for [population enumeration and home medication delivery](CodeSystem-nursing-visit-purpose-cs.html).

Nursing visit requests are categorised as SNOMED CT `439708006` Home visit, and [ServiceRequest procedures and investigations](ValueSet-service-request-code-vs.html) lists `440068009` for the newborn patronage on days 3, 15 and 30 and `410620009` for preventive child visits from 3 to 60 months. The Encounter of a home visit uses the encounter type `mserv-0001-00009` Patronaj with `Encounter.class` = `HH`.

[Patient/$attach](OperationDefinition-patient-attach.html) attaches a patient to a polyclinic, a family doctor or both in one call, checking them against the master data registry. At type level it finds or creates the patient by PINFL, so it replaces the `$populate` + `$attach` pair.

[Patient/$relate](OperationDefinition-patient-relate.html) records a parent-child relationship confirmed against the Ministry of Justice child registry. It finds or creates the child by PINFL and creates a RelatedPerson for the parent.

[Patient/$detach](OperationDefinition-patient-detach.html) reverses `$attach`: it clears the polyclinic, the family doctor and the attachment date in one call, and requires a `reason`.

[UZ Core Medication](StructureDefinition-uz-core-medication.html) now has a narrative intro and Quick Start, like the other profiles. It shows how to find an existing medication by a registry identifier or by INN or ATC code before registering a new one.

#### Changed

[UZ Core AllergyIntolerance](StructureDefinition-uz-core-allergy-intolerance.html) `reaction` can reference the MedicationAdministration that caused it, through the standard `openEHR-administration` extension. The analgesic allergy example links a skin rash to a paracetamol dose.

In the [ServiceRequest categories](ValueSet-service-request-categories-vs.html), SNOMED CT `20135006` now has its official display "Screening procedure" instead of "Screening and home visits", and its Uzbek and Russian translations no longer mention home visits, which have their own category `439708006` "Home visit".

[UZ Core Patient](StructureDefinition-uz-core-patient.html) and [UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) declare the `translation` extension on `name.text`, `family`, `given` and `suffix`: the name is in Uzbek, and its Russian and Karakalpak forms travel in one `HumanName` instead of a second name. The [Nodira](Patient-example-nodira.html) and [practitioner](Practitioner-example-practitioner.html) examples carry Russian forms, and both profile pages describe the pattern.

The [action code supplement](CodeSystem-action-code-cs.html) gives Uzbek and Russian designations to `order-service`, which the [regional screening PlanDefinition example](PlanDefinition-example-uz-core-regional-screening-plan-definition.html) uses.

#### Breaking changes

The [specialist certificate](NamingSystem-uzb-specialist-certificate.html) identifier system has moved from the document namespace to the healthcare professional namespace, since a certificate identifies a qualification of a professional rather than a document: `https://dhp.uz/fhir/core/sid/doc/uz/specialist-certificate` is now `https://dhp.uz/fhir/core/sid/pro/uz/specialist-certificate`. Senders of `Practitioner.qualification.identifier` switch to the new system; the value format (series followed by number, e.g. `CA123456`) is unchanged.

### Version 0.11.1

#### Added

[Screening and home visit program types](ValueSet-screening-program-type-vs.html) lists the values of a screening program identifier: eight SNOMED CT screening concepts and the national [screening and home visit codes](CodeSystem-screening-code-cs.html). It brings back `mserv-0007-00007` and `mserv-0007-00009`, removed in 0.11.0, as the DMED breast and cervical cancer screening programs, so they stay distinct from the HPV screening programs `268547008` and `171149006`. The screening service itself is still coded in SNOMED CT.

[Diagnosis types](CodeSystem-diagnosis-type-cs.html) add `gencl-0001-00013` "Diagnosis of a combined disease" (сочетанное заболевание), with Uzbek and Russian designations, so screening applications can send every diagnosis type their forms offer.

The [body site supplement](CodeSystem-body-site-cs.html) gives Uzbek and Russian designations to 1,001 SNOMED CT body structures instead of 4, and a new [laboratory method supplement](CodeSystem-lab-methods-sct-cs.html) gives them to 1,865 SNOMED CT methods.

#### Changed

Value sets on repeating coded elements now apply through an open slice instead of to the whole element, so codes from other systems can sit beside the national ones; the element keeps the national value set as a preferred binding. This covers AllergyIntolerance `reaction.manifestation`; AuditEvent `agent.role`, `agent.authorization` and `entity.securityLabel`; Composition `category`; Consent `regulatoryBasis` and `provision.action`; DiagnosticReport `category`; Encounter `class`; EpisodeOfCare `reason.value` and `diagnosis.condition`; Immunization `protocolApplied.targetDisease`; ImmunizationRecommendation `recommendation.vaccineCode`; Observation `category`; ObservationDefinition `permittedUnit`; Procedure `bodySite`; RelatedPerson `relationship`; and ServiceRequest `reason`. [UZ Core Observation](StructureDefinition-uz-core-observation.html) `interpretation` is bound extensible instead of required, as in base FHIR. Existing resources remain valid.

Four value sets that kept only part of the base FHIR value set they replace now include all of it. [Encounter status](ValueSet-encounter-status-vs.html) adds `on-hold`, `discharged` and `discontinued`; [request resource types](ValueSet-request-resource-types-vs.html), used by ActivityDefinition `kind`, lists all 17 request resource types instead of only ImmunizationRecommendation and MedicationRequest; [consent purpose of use](ValueSet-consent-purpose-of-use-vs.html) includes every purpose of use instead of only `RECORDMGT`, and Consent `provision.purpose` binds it extensible instead of required, as in base FHIR; and [condition participation roles](ValueSet-condition-participation-role-vs.html) adds `transmitter`. The new encounter statuses and resource types have Uzbek and Russian designations.

[UZ Core Observation](StructureDefinition-uz-core-observation.html) `bodySite` binds [body sites](ValueSet-body-site-vs.html), every SNOMED CT body structure, instead of the base FHIR body site value set, which it contains. [Laboratory methods](ValueSet-lab-method-vs.html), bound to `method`, add the SNOMED CT techniques, actions and evaluation procedures of the base FHIR observation methods to the national codes. Existing resources remain valid.

#### Documentation

[UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html) describes a screening invitation template: `kind` is `ServiceRequest`, `intent` is `plan`, and `profile` names UZ Core ServiceRequest. The screening examples and the application contract are in the integration guide.

### Version 0.11.0

#### Added

Added [UZ Core BiologicallyDerivedProduct](StructureDefinition-uz-core-biologically-derived-product.html) for a unit of blood or a blood component in [Blood Management](components.html#blood-management). A unit carries the [unit number](NamingSystem-uzb-blood-unit-number.html) its blood service assigned and, in `biologicalSourceEvent`, the [number of the donation](NamingSystem-uzb-blood-donation-number.html) it came from, which every component processed from that donation keeps. A processed or pooled component references its source units in `parent`, and `property` slices record the ABO group, RhD type, volume and hematocrit. It comes with SNOMED CT [blood product type](ValueSet-blood-product-type-snomed-vs.html), [blood group](ValueSet-blood-group-vs.html) and [RhD type](ValueSet-blood-rh-vs.html) value sets and [product category](ValueSet-product-category-vs.html) and [product status](ValueSet-product-status-vs.html) value sets, all with Uzbek and Russian designations.

Added [UZ Core SupplyRequest](StructureDefinition-uz-core-supply-request.html) for a request for supplies, such as a hospital ordering blood components from the blood service. It carries the hospital's [request number](NamingSystem-uzb-supply-request-number.html) and the [supply agreement number](NamingSystem-uzb-supply-contract-number.html) as identifiers, and a national [request type](ValueSet-request-type-vs.html) in `category`: stock replenishment, named (for a patient) or between institutions. `item` is bound (extensible) to the blood product types, `parameter` slices carry the blood group and RhD type the components must have, and `deliverFor` names the patient a named request is for. Its [status](ValueSet-supply-request-status-vs.html) value set has Uzbek and Russian designations.

Added [UZ Core SupplyDelivery](StructureDefinition-uz-core-supply-delivery.html) for a delivery made against a SupplyRequest, such as the blood service issuing a blood component to a hospital. It records the supplier's [delivery number](NamingSystem-uzb-supply-delivery-number.html), the supplier, receiver and destination, and the item delivered, which can reference a UZ Core BiologicallyDerivedProduct. Its [status](ValueSet-supply-delivery-status-vs.html) and [type](ValueSet-supply-delivery-type-vs.html) value sets have Uzbek and Russian designations.

A [SNOMED CT supplement for screening and home visits](CodeSystem-screening-sct-cs.html) gives Uzbek and Russian designations to the 15 SNOMED CT concepts that now code screening and patronage services in [ServiceRequest procedures and investigations](ValueSet-service-request-code-vs.html), which lists them by name.

[ServiceRequest categories](ValueSet-service-request-categories-vs.html) include SNOMED CT `310422005` "Prevention/screening invitation", with Uzbek and Russian designations in the [category supplement](CodeSystem-sr-sct-category-cs.html). A screening program's invitation or plan ServiceRequest carries it in `category`, so a dedicated invitation code in `code` is not needed.

#### Changed

[UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) `supportingInfo` can reference any resource, rather than only another ServiceRequest. `category` is now sliced: at most one category comes from [ServiceRequestCategoriesVS](ValueSet-service-request-categories-vs.html), with a required binding, and any other categories can sit alongside it from any code system.

[UZ Core Observation](StructureDefinition-uz-core-observation.html) allows more than one `basedOn` (0..* instead of 0..1), so an observation can point to both the order it answers and the plan that order belongs to. For example, a screening result can reference its referral and the screening program's plan ServiceRequest. Existing observations remain valid.

`suspectEntity.instance` on [UZ Core AdverseEvent](StructureDefinition-uz-core-adverse-event.html) now references [UZ Core BiologicallyDerivedProduct](StructureDefinition-uz-core-biologically-derived-product.html) rather than any BiologicallyDerivedProduct.

#### Breaking changes

16 of the 20 [screening and home visit codes](CodeSystem-screening-code-cs.html) have been removed in favour of SNOMED CT. [ServiceRequest procedures and investigations](ValueSet-service-request-code-vs.html) already accepted these SNOMED CT concepts through its procedure filter. Four codes stay because SNOMED CT has no suitable concept for them: `mserv-0007-00003` (cerebrovascular disease questionnaire), `mserv-0007-00011` (vaccination invitation), `mserv-0007-00012` (post-vaccination patronage) and `mserv-0007-00017` (patronage of women of reproductive age). Senders of a removed code switch to its SNOMED CT concept:

| Removed code | Service | SNOMED CT |
|---|---|---|
| `mserv-0007-00001` | Ischemic heart disease pre-test probability questionnaire | `171223006` Ischemic heart disease screening |
| `mserv-0007-00002` | Fertility questionnaire | `408961002` Fertility care assessment |
| `mserv-0007-00004` | Helminthic disease questionnaire | `171147008` Screening for intestinal helminthiasis |
| `mserv-0007-00005` | Cardiovascular disease risk questionnaire | `300007000` Screening for cardiovascular system disease |
| `mserv-0007-00006` | Diabetes questionnaire | `171183004` Diabetes mellitus screening |
| `mserv-0007-00007` | Breast cancer questionnaire | `268547008` Screening for malignant neoplasm of breast |
| `mserv-0007-00008` | Oncohematological disease questionnaire | `762445000` Screening for hematological disorder |
| `mserv-0007-00009` | Cervical cancer screening | `171149006` Screening for malignant neoplasm of cervix |
| `mserv-0007-00010` | Chronic diseases | `170549007` Chronic disease monitoring |
| `mserv-0007-00013` | Home-based inpatient care | `60689008` Home care of patient |
| `mserv-0007-00014` | Preventive medical examination | `103740001` Periodic physical examination |
| `mserv-0007-00015` | Pregnant women (12-31 weeks) | `424525001` Antenatal care |
| `mserv-0007-00016` | Postpartum follow-up (3-15-30 days) | `133906008` Postpartum care |
| `mserv-0007-00018` | Children (3-15-30 days) | `408987002` Newborn care assessment |
| `mserv-0007-00019` | Children (3-60 months) | `409027005` Infant care assessment |
| `mserv-0007-00020` | Breast cancer screening | `268547008` Screening for malignant neoplasm of breast |

The breast cancer questionnaire and breast cancer screening codes both map to `268547008`. The week, day and month ranges in the old names are not part of the SNOMED CT concepts.

#### Documentation

The [identifiers](identifiers.html) page adds a `prd` namespace for product identifiers, such as blood unit numbers, for numbers that no external registry already publishes a system for.

The [FHIR basics](fhir-basics.html) page no longer says applications must exchange local codes only. DHP uses a code from an international standard such as ICD-10, SNOMED CT or LOINC wherever one fits, and defines a local code only for a concept no standard covers, with ConceptMaps from those local codes to international terminologies.

A new [translation information](translationinfo.html) page explains that the Russian and Uzbek versions are machine translations that editors are reviewing, that the English text takes precedence where they differ, and how to report a translation problem.

### Version 0.10.0

#### Added

Added [ICHI](CodeSystem-who-ichi.html) in full - the WHO International Classification of Health Interventions, 21,747 concepts from the 2026-09-17 tabulation - under its own WHO canonical `http://id.who.int/icd/release/11/ichi`, with an [ICHI Codes](ValueSet-ichi-vs.html) value set.

677 of those concepts are marked `inactive` with `status` of `retired`. They are codes DMED still carries that WHO has withdrawn, kept so records already in DMED stay valid; `ichi-vs` leaves them out: they should not be used for new records.

[UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) now states where a schedule applies, through a `jurisdiction` use context slice bound (required) to a new [Uzbekistan Jurisdictions value set](ValueSet-jurisdiction-vs.html). A national schedule carries one entry with the country code `UZ`; a regional one carries an entry per region, using the same region codes as `Address.state`, so a patient's region can be matched against the schedules that apply to them.

At the Ministry of Health's request, the [immunization status reason value set](ValueSet-immunization-status-reason-vs.html) has grown from 4 to 8 codes, adding `PHILISOP` (philosophical objection), `RELIG` (religious objection), `VACEFF` (vaccine efficacy concerns) and `VACSAF` (vaccine safety concerns), so a vaccination that did not happen can say why beyond a patient objection. Their Uzbek and Russian designations are in the [act reason supplement](CodeSystem-actreason-cs.html).

Added `organizational-specialization-cs#176.0` for adult geriatrics, `coverage-type-cs#covtp-0001-00014` for the Vaqf charitable fund, `admit-source-local-cs#mserv-0006-00007` for a polyclinic referral, and `benefits-cs#regis0004.00024` for people with haematological diseases, an entitlement to state-funded high-tech specialized care under Presidential Decree UP-88 - gaps found auditing Form 066 against the live DMED system. The [encounter priority value set](ValueSet-encounter-priority-vs.html) now also includes `UR` (urgent) and `EL` (elective), and the [Provenance Participation Role Type value set](ValueSet-provenance-participation-role-type-vs.html) includes `attester`.

#### Changed

[Procedure Codes](ValueSet-procedure-code-vs.html) now includes ICHI alongside SNOMED CT, because DMED codes an operation in ICHI only, so `Procedure.code` can carry the statistical code a procedure is reported under as well as its clinical meaning - both as two codings on the same element where a procedure is recorded and reported. The binding is now extensible rather than required, so a guide can narrow `Procedure.code` to a national subset that includes codes WHO has withdrawn.

The ICHI canonical drops `beta`: the [ICHI NamingSystem](NamingSystem-who-ichi.html) moved from `http://id.who.int/icd/release/11/beta/ichi` to `http://id.who.int/icd/release/11/ichi`. The NamingSystem published the `beta` URI in 0.9.0 and 0.9.2, so anything that took the ICHI system URI from there has to move.

The example SNOMED CT to ICHI ConceptMap, published since 0.9.0, has been removed. WHO licenses ICHI under CC BY-ND 3.0 IGO, which makes a map or crosswalk between ICHI and another terminology subject to a separate written agreement with WHO; the guide cannot publish one until that agreement is in place.

`target` on [UZ Core Provenance](StructureDefinition-uz-core-provenance.html) now also accepts `Bundle`, since signing a whole FHIR document (as Form 066 does) previously had no valid target type.

#### Documentation

[UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) has a National or regional section showing both shapes of the jurisdiction use context.

[UZ Core Procedure](StructureDefinition-uz-core-procedure.html) now names both code systems its `code` accepts, and says to carry SNOMED CT and ICHI as two codings where a procedure is reported as well as recorded.

### Version 0.9.2

#### Changed

The package is now built as a publication build. Since 0.2.0 its `package.json` carried `notForPublication` and a `file://` url, so [packages2.fhir.org](https://packages2.fhir.org/packages/uz.dhp.core) rejected every version from 0.6.0 on, and guides depending on UZ Core linked to its artifacts through `file://` paths. The package now declares `https://dhp.uz/fhir/core`. Content is unchanged from 0.9.1.

### Version 0.9.1

#### Changed

[ICD-O-3.2](CodeSystem-icd-o-3.html) declared its version as `3.2`; it now declares `3.2.0`, which is the release identifier validators expect. Codings that pin the version have to move from `http://terminology.hl7.org/CodeSystem/icd-o-3|3.2` to `|3.2.0`.

### Version 0.9.0

#### Added

Added [UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) for ordering medications, with a [trustee extension](StructureDefinition-trustee.html) naming the relative (RelatedPerson) or patronage nurse (PractitionerRole) authorized to collect the medication on the patient's behalf. It comes with [status](ValueSet-medicationrequest-status-vs.html), [status reason](ValueSet-medicationrequest-status-reason-vs.html), [intent](ValueSet-medicationrequest-intent-vs.html) and [category](ValueSet-medicationrequest-admin-location-vs.html) value sets - the category adding a national [reimbursement order](CodeSystem-medication-request-order-type-cs.html) code - and [days of the week](ValueSet-days-of-week-vs.html), [event timing](ValueSet-event-timing-vs.html) and [timing abbreviation](ValueSet-timing-abbreviation-vs.html) value sets for dosage timing, all with Uzbek and Russian designations.

Added [ICD-O-3.2](CodeSystem-icd-o-3.html) in full - 330 topography and 1143 morphology codes, with Uzbek and Russian designations - under its HL7 Terminology canonical `http://terminology.hl7.org/CodeSystem/icd-o-3`, with [topography](ValueSet-icd-o-3-topography-vs.html) and [morphology](ValueSet-icd-o-3-morphology-vs.html) value sets.

Added a [unit of measurement CodeSystem](CodeSystem-unit-of-measurement-cs.html) with 181 local unit codes named in Uzbek, Russian and English, its [value set](ValueSet-unit-of-measurement-vs.html), and a [ConceptMap](ConceptMap-unit-of-measurement-cm.html) mapping 65 of them to UCUM.

`entity.detail` on [UZ Core AuditEvent](StructureDefinition-uz-core-auditevent.html) is now Must Support, with `detail.type` bound (example) to 13 new [audit event detail type](ValueSet-audit-event-detail-type-vs.html) codes covering authentication, the client, searches, resource versions and synchronisation.

The [encounter type CodeSystem](CodeSystem-encounter-type-cs.html) has grown from 7 to 8 codes, adding `mserv-0001-00008` for a screening encounter, available through the `nationalType` slice of `type` on [UZ Core Encounter](StructureDefinition-uz-core-encounter.html).

#### Changed

The [ICCC-3 CodeSystem](CodeSystem-iccc-3-cs.html) has moved from `https://terminology.dhp.uz/fhir/core/CodeSystem/iccc-3-cs` to its HL7 Terminology canonical `http://terminology.hl7.org/CodeSystem/iccc-3`, since the classification is IARC's rather than DHP's. The [value set](ValueSet-iccc-3-vs.html) keeps its URL.

The `passportLocal` and `passportInternational` identifier slices on [UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) are now 0..* rather than 0..1, matching [UZ Core Patient](StructureDefinition-uz-core-patient.html).

`authorizingPrescription` on [UZ Core MedicationDispense](StructureDefinition-uz-core-medication-dispense.html) now references [UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) rather than any MedicationRequest.

The [relationship type value set](ValueSet-relationship-type-vs.html) on [UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) now includes `FTH` (father) and `GUARD` (guardian), with their Uzbek and Russian designations added to [RoleCodeCS](CodeSystem-role-code-cs.html).

The [route of administration value set](ValueSet-route-code-vs.html) now includes 8 local [route codes](CodeSystem-route-codes-cs.html) for routes SNOMED CT does not cover, such as implantation, iontophoresis and skin scarification. It is bound (extensible) to `dosageInstruction.route` on UZ Core MedicationRequest and (example) to `route` on [UZ Core Immunization](StructureDefinition-uz-core-immunization.html).

The [DMED position SNOMED supplement](CodeSystem-dmed-position-sct-cs.html) now carries Uzbek designations alongside the Russian ones, replacing the English designations it had in 0.8.0.

The [DHP CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) now declares the platform operations - [Person/$populate](OperationDefinition-person-populate.html), [Patient/$populate](OperationDefinition-patient-populate.html), [Organization/$practitioners](OperationDefinition-organization-practitioners.html), [Practitioner/$organizations](OperationDefinition-practitioner-organizations.html) and [Practitioner/$specializations](OperationDefinition-practitioner-specializations.html) - each linked to its OperationDefinition. It also lists Bundle and Flag, and now has a canonical URL, name, title and version.

`prescription` on [UZ Core Claim](StructureDefinition-uz-core-claim.html) now references [UZ Core MedicationRequest](StructureDefinition-uz-core-medicationrequest.html) rather than any MedicationRequest, as announced in 0.8.0.

#### Breaking changes

UZ Core VaccinationActivityDefinition has been renamed to [UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html), as it is no longer limited to vaccination. This is a breaking change: the canonical URL moves from `https://dhp.uz/fhir/core/StructureDefinition/uz-core-vaccination-activity-definition` to `https://dhp.uz/fhir/core/StructureDefinition/uz-core-activitydefinition`, and instances must update `meta.profile`.

`code` is no longer fixed to `33879002` (active immunization) but bound (extensible) to [procedure codes](ValueSet-procedure-code-vs.html). The [vaccine code](ValueSet-vaccine-code-vs.html) binding on `product[x]` is now extensible, with an additional required binding when `code` is `33879002`, so a vaccination still names a vaccine from that value set.

The CVD risk screening questionnaire has been removed, along with the CvdRiskCategoryCS and CvdTobaccoUseCS code systems. The questionnaire and risk categories now live in the integration IG as `https://dhp.uz/fhir/integrations/Questionnaire/CVDRiskScreeningQuestionnaire` and `https://terminology.dhp.uz/fhir/integrations/CodeSystem/cvd-risk-category-cs`, which codes tobacco use in SNOMED CT instead, so references to the old core canonicals must switch.

The DMED role class supplement `https://terminology.dhp.uz/fhir/core/CodeSystem/dmed-role-class-cs`, added in 0.8.0, has been removed, so `PAT` in the [position and profession value set](ValueSet-position-and-profession-vs.html) no longer has Uzbek and Russian designations.

#### Documentation

The [Components](components.html) page now describes Blood Management, Nursing and Supplies. The [Referrals](components.html#referrals) section now covers the seven axes a referral is classified along, and how the referral ServiceRequest relates to the Tasks that drive its state-insurance approval.

Components with a workflow page now link to it, and each workflow page links back. The Prescription section points at the [e-Prescription and dispensing](workflow-prescription.html) workflow until its Technical Project is written.

The Components page now ends with an interactive [cross-component resource architecture](components.html#cross-component-resource-architecture) diagram showing the FHIR resources each of eleven components works with and which flow into another component. It marks which resources this IG defines and, with a ★, which ones a component is responsible for. Hovering over or tabbing to a resource shows the platform service that holds it, and clicking a component card opens its resource list.

The [e-Referral lifecycle](workflow-referral.html) no longer calls the ServiceRequest and Task profiles unpublished. Both are now published, as [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) and [UZ Core Task Referral Approval](StructureDefinition-uz-core-referral-approval-task.html), and are still experimental.

The [Laboratory order to result](workflow-lab.html) workflow's links and worked example now point at [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) instead of `uz-core-servicerequest-laboratory`, renamed in 0.8.0.

[UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html) now shows how to link a parent to their child so a system can let the parent act for them, with a new [example-mother-of-a-child](RelatedPerson-example-mother-of-a-child.html) example. The profile page explains matching children by PINFL, reading the child's age from `Patient.birthDate`, and why the relationship alone does not grant access.

### Version 0.8.0

#### Added

Added [UZ Core Composition](StructureDefinition-uz-core-composition.html) profile as the foundation for medical documents and digital forms, with terminology for the [document type](ValueSet-composition-type-vs.html) (470 national document, journal and form codes), [category](ValueSet-composition-category-vs.html), [status](ValueSet-composition-status-vs.html), [attestation mode](ValueSet-composition-att-mode-vs.html), and, on each section, the [narrative status](ValueSet-composition-narrative-status-vs.html), [ordering](ValueSet-composition-list-order-vs.html) and [reason a section is empty](ValueSet-composition-list-empty-reason-vs.html).

The operations the platform exposes are now published as OperationDefinitions, so implementers can see their parameters, error behaviour and idempotency without reading the platform documentation. [Person/$populate](OperationDefinition-person-populate.html) and [Patient/$populate](OperationDefinition-patient-populate.html) create a Person or Patient from an identity document - PINFL (`NI`), passport or ID card (`PPN`), or birth certificate (`BCT`) - populating it from the state registries, and return the existing resource rather than a duplicate when one already exists for that PINFL. [Organization/$practitioners](OperationDefinition-organization-practitioners.html), [Practitioner/$organizations](OperationDefinition-practitioner-organizations.html) and [Practitioner/$specializations](OperationDefinition-practitioner-specializations.html) resolve the links between practitioners and the organizations they work at.

A [status history extension](StructureDefinition-plan-definition-status-history.html) has been added to [UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html), recording each status the definition has held with the period it applied, the reason it changed and who changed it.

`characteristic` on [UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html) is now sliced with a `paymentType` slice bound (required) to [payment type](ValueSet-payment-type-vs.html), so a service can state the funding arrangements it is offered under. The `labCategory` slice on `category.coding` is now bound to [service categories](ValueSet-service-categories-vs.html) rather than to the laboratory-specific value set that has been renamed (see below).

Added the [International Classification of Childhood Cancer, 3rd edition](CodeSystem-iccc-3-cs.html) with its 140 diagnostic groups, subgroups and divisions, and the [value set](ValueSet-iccc-3-vs.html) selecting them, for classifying childhood cancers by morphology in registry reporting. It is intended for use in the integration IG.

The [diagnosis type CodeSystem](CodeSystem-diagnosis-type-cs.html) has grown from 12 to 22 codes, with `cancer-0003-0001` to `cancer-0003-0010` naming the document a cancer registration was established from - a medical record or an extract from one, a record or notification from an oncology, haematology or other medical institution, a death certificate, or the civil registry office. They flow into the [diagnosis type value set](ValueSet-diagnosis-type-vs.html), bound (required) to the [diagnosis type extension](StructureDefinition-diagnosis-type.html) on [UZ Core Condition](StructureDefinition-uz-core-condition.html).

The [discharge disposition CodeSystem](CodeSystem-encounter-discharge-disposition-home-cs.html) has grown from 6 to 9 codes, with `cancer-0001-0001` to `cancer-0001-0003` recording how cancer registry follow-up ended - the patient is alive, the diagnosis was not confirmed, or the patient was taken off the register once the follow-up period ran out. They flow into the [discharge disposition value set](ValueSet-encounter-discharge-disposition-vs.html), which is bound (required) to `admission.dischargeDisposition` on [UZ Core Encounter](StructureDefinition-uz-core-encounter.html).

Added an [observation day CodeSystem](CodeSystem-observation-day-cs.html) with local codes for the day of life on which a newborn observation was recorded, to discriminate the nested Composition sections of Form 097.

#### Changed

The `passportLocal` and `passportInternational` identifier slices on [UZ Core Patient](StructureDefinition-uz-core-patient.html) are now 0..* rather than 0..1, so a patient may carry more than one of each - for example a current ID card alongside a superseded paper passport, as described on the [identifiers](identifiers.html) page.

`prescription` on [UZ Core Claim](StructureDefinition-uz-core-claim.html) is now Must Support, for the reimbursement prescription the claim is made against. It references MedicationRequest and will be narrowed to UZ Core MedicationRequest once that profile is published.

The title and description of [UZ Core ClaimResponse](StructureDefinition-uz-core-claim-response.html) no longer split the resource name - "UZ Core Claim Response" is now "UZ Core ClaimResponse". Its canonical URL is unchanged.

The [position and profession value set](ValueSet-position-and-profession-vs.html), bound (required) to `code` on [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html), now also admits the v3 RoleClass code system in full, four v3 RoleCode codes (`TPA`, `PAYOR`, `ORG` and `VALIDATOR`) and ten named SNOMED CT concepts, so that every target of DMEDPositionToDHPPositionCM is valid against the binding. Uzbek and Russian designations for them are carried by the new [DMED position SNOMED supplement](CodeSystem-dmed-position-sct-cs.html) and DMED role class supplement. [DMEDRoleCS](CodeSystem-dmed-role-cs.html) grew from 5 to 43 codes and [RoleCodeCS](CodeSystem-role-code-cs.html) from 2 to 6 as a result.

The display of `paytype-0001-0004` in the [payment type CodeSystem](CodeSystem-payment-type-cs.html) has changed from "Davlat tomonidan moliyalashtiriladigan" ("State-funded") to "Davlat tarifi" ("State tariff"). The code is unchanged, so systems storing it should check that their own label still matches. A fifth code `paytype-0001-0005` ("Boshqalar", "Other") has been added for payment arrangements that the other four do not describe.

The `routine` and `order` designations in the [request priority](CodeSystem-request-priority-cs.html) and [request intent](CodeSystem-request-intent-cs.html) supplements have been shortened to a single term each - "Обычный" rather than "Обычный (плановый)", "Назначение" rather than "Назначение / Приказ" - and `urgent`, `asap` and `stat` gained Uzbek and Russian designations.

#### Breaking changes

UZ Core ServiceRequest Laboratory has been renamed to [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) and generalised from laboratory orders to any requested service - procedures, diagnostic investigations, consultations, screening and admissions. This is a breaking change: the canonical URL moves from `https://dhp.uz/fhir/core/StructureDefinition/uz-core-servicerequest-laboratory` to `https://dhp.uz/fhir/core/StructureDefinition/uz-core-servicerequest`, and instances must update `meta.profile`. `priority` is now Must Support and bound (required) to [request priority](ValueSet-request-priority-vs.html). The `category` and `code` bindings have changed with it - see below.

LabServiceCategoriesVS has been renamed to [ServiceRequestCategoriesVS](ValueSet-service-request-categories-vs.html) and widened to cover service requests of any kind, adding SNOMED CT categories for imaging, diagnostic, surgical, physiotherapy, therapeutic and outpatient procedures, consultation, admission, rehabilitation, telemedicine, screening and donation, with a [supplement](CodeSystem-sr-sct-category-cs.html) carrying their Uzbek and Russian designations. This is a breaking change: the canonical URL moves from `https://dhp.uz/fhir/core/ValueSet/lab-service-categories-vs` to `https://terminology.dhp.uz/fhir/core/ValueSet/service-request-categories-vs`.

ServiceRequestLabCodesVS has been replaced by [ServiceRequestCodesVS](ValueSet-service-request-code-vs.html), which adds the new [screening and home visit codes](CodeSystem-screening-code-cs.html) - 20 codes for screening questionnaires and programmes, among them cardiovascular risk, diabetes, breast cancer and cervical cancer, and for patronage (home visit) services - to the LOINC order codes, national laboratory panel codes and SNOMED CT procedures it already carried. This is a breaking change: the canonical URL moves from `https://terminology.dhp.uz/fhir/core/ValueSet/service-request-labresearch-code-vs` to `https://terminology.dhp.uz/fhir/core/ValueSet/service-request-code-vs`.

UZ Core Immunization PlanDefinition has been renamed to [UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html), because it now covers whole blood donation and screening schedules alongside immunization ones. This is a breaking change: the canonical URL moves from `https://dhp.uz/fhir/core/StructureDefinition/uz-core-immunization-plan-definition` to `https://dhp.uz/fhir/core/StructureDefinition/uz-core-plan-definition`, and instances must update `meta.profile`.

The profile now carries a `focus` use context naming the kind of schedule - `33879002` (active immunization), `25179006` (whole blood unit collection) or `360156006` (screening intent) - and a constraint requires exactly one of them, so a schedule of a given kind is found with `GET [base]/PlanDefinition?context-type-value=focus$http://snomed.info/sct|33879002`. The [immunization schedule type](ValueSet-immunization-schedule-type-vs.html) binding on the schedule category context is now required rather than extensible, so that the slicing can be validated.

`code` on [UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) is now mandatory (1..1).

The national identifier slice on [UZ Core Practitioner](StructureDefinition-uz-core-practitioner.html) now fixes `system` to the PINFL system `https://dhp.uz/fhir/core/sid/pid/uz/ni`, instead of `https://dhp.uz/fhir/core/sid/pro/uz/argos`. This matches the `NI` identifier type the slice already carried, and the system used for the same identifier on [UZ Core Patient](StructureDefinition-uz-core-patient.html) and [UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html).

All 13 codes in the [coverage type CodeSystem](CodeSystem-coverage-type-cs.html) have been renumbered from mnemonic codes to the `covtp-0001-000NN` pattern used by the other national code systems: `dtsj-treated-case` is now `covtp-0001-00001`, `moh-budget` is `covtp-0001-00008`, `self-pay` is `covtp-0001-00009`, and so on in the order the codes are listed. Displays and meanings are unchanged. This is a breaking change: coverage type codes stored under the previous version must be re-mapped.

The DMEDPositionToSnomedCM ConceptMap has been removed. Its mappings are now groups inside [DMEDPositionToDHPPositionCM](ConceptMap-dmed-position-to-dhp-position-cm.html), which maps DMED role and profession codes to national positions, SNOMED CT, v3 RoleCode and v3 RoleClass in a single map. Implementers referencing `https://terminology.dhp.uz/fhir/core/ConceptMap/dmed-position-to-snomed-cm` must use `https://terminology.dhp.uz/fhir/core/ConceptMap/dmed-position-to-dhp-position-cm` instead.

#### Documentation

The Forms page is now called [Questionnaires](forms.html), so that it is not read as the medical forms used in Uzbekistan. The page address is unchanged.

The [how to read this guide](how-to-read.html) page now says what to do when no code in a bound value set fits the data, for each binding strength, with worked JSON showing an extensible binding satisfied from the national list and then from SNOMED CT with the original wording kept in `text`.

### Version 0.7.0

#### Added

Added [UZ Core Claim](StructureDefinition-uz-core-claim.html) and [UZ Core ClaimResponse](StructureDefinition-uz-core-claim-response.html) profiles for insurance claims, pre-authorization and predetermination, and for the adjudication and reimbursement responses to them. They are supported by [claim type](ValueSet-claim-type-vs.html), [claim use](ValueSet-claim-use-vs.html) and [financial management status](ValueSet-fm-status-vs.html) terminology, plus [response category](ValueSet-claim-response-category-vs.html), [decision](ValueSet-claim-response-decision-vs.html) and [outcome](ValueSet-claim-response-outcome-vs.html) codes. A [cancellation reason extension](StructureDefinition-claim-response-cancellation-reason.html) records why a response was cancelled, for example when a pre-authorization expires before the claim completes.

Added [UZ Core Task Referral Approval](StructureDefinition-uz-core-referral-approval-task.html) profile for tracking the workflow steps of the state insurance referral and hospitalization approval process (Annex 1 to Resolution of the Cabinet of Ministers No. 694, 04.11.2025), with [task code](ValueSet-task-codes-vs.html), [status](ValueSet-task-status-vs.html), [intent](ValueSet-task-intent-vs.html) and [business status](ValueSet-task-business-status-vs.html) terminology. A warning-level constraint flags unfinished tasks that are past their requested end date but not marked overdue, for SLA monitoring.

Added [UZ Core Group](StructureDefinition-uz-core-group.html) profile for defined collections of entities - screening, vaccination and donation target groups and their outcome cohorts - with [group type](ValueSet-group-type-vs.html), [group kind](ValueSet-group-kind-vs.html), [membership basis](ValueSet-group-membership-basis-vs.html) and [characteristic kind](ValueSet-group-characteristic-kind-vs.html) terminology.

Added the CVD risk screening questionnaire, an early-detection form for cardiovascular disease risk that calculates its score and risk category from the answers using SDC FHIRPath expressions. The guide now depends on `hl7.fhir.uv.sdc` so those expressions resolve.

Added SNOMED CT supplements carrying Uzbek and Russian designations for [condition severity](CodeSystem-condition-severity-cs.html), [procedure outcome](CodeSystem-procedure-outcome-cs.html), [reaction type](CodeSystem-reaction-type-cs.html), [goal description](CodeSystem-goal-description-cs.html), [goal start event](CodeSystem-goal-start-event-cs.html) and [socioeconomic observation codes](CodeSystem-socioeconomic-observation-codes-cs.html).

Added a [UCUM units supplement](CodeSystem-ucum-units-supp-cs.html) with Uzbek and Russian translations of the unit displays, surfaced as the [UCUM units value set](ValueSet-ucum-units-supp-vs.html). `permittedUnit` on [UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html) is now bound to it (extensible) rather than to the UCUM common units value set, and `permittedDataType` is now bound (required) to the new [laboratory observation value types](ValueSet-permitted-data-type-vs.html) value set.

Added a [laboratory source system units CodeSystem](CodeSystem-lab-units-cs.html) holding the unit strings used by the source laboratory systems, its [value set](ValueSet-lab-units-vs.html), and a [ConceptMap translating them to UCUM](ConceptMap-lab-units-to-ucum-cm.html), so results arriving with local unit strings can be normalised.

Added DMED terminology bridges for [administration routes](ConceptMap-dmed-administration-route-to-dhp-sct-cm.html) mapped to the national and SNOMED CT route codes, and expanded the [measurement unit](ConceptMap-dmed-measure-unit-to-dhp-cm.html) and [vaccine code](ConceptMap-dmed-vaccine-to-cvx-cm.html) mappings, with further units added to the [DMED measurement unit code system](CodeSystem-dmed-measure-unit-cs.html).

#### Changed

The SNOMED CT value sets now select a hierarchy where one expresses the intent, instead of listing individual codes: [body site](ValueSet-body-site-vs.html) is any body structure, [procedure code](ValueSet-procedure-code-vs.html) any procedure, [target disease](ValueSet-target-disease-vs.html) any disease, [route code](ValueSet-route-code-vs.html) any route of administration, [condition severity](ValueSet-condition-severity-vs.html) any severity, [adverse event outcome](ValueSet-adverse-event-outcome-vs.html) any adverse reaction, and [goal description](ValueSet-goal-description-vs.html), [reaction type](ValueSet-reaction-type-vs.html) and [recommendation reason](ValueSet-recommendation-reason-vs.html) any clinical finding. This widens what these value sets accept compared with 0.6.0. [Procedure outcome](ValueSet-procedure-outcome-vs.html), [socioeconomic observation codes](ValueSet-socioeconomic-observation-codes-vs.html), [goal start event](ValueSet-goal-start-event-vs.html) and [action participant role](ValueSet-action-participant-role-vs.html) keep their explicit code lists, because their concepts share no ancestor narrow enough to select on.

The [laboratory panel code system](CodeSystem-lab-pan-cs.html) now declares `kind` and `parent` properties, so a client expanding the observation codes value set can tell panels apart from the analytes reported within them. Language designations on the panel codes were also corrected.

`component.code` on [UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html) gained an additional binding for the user interface flow: when a user creates a custom laboratory definition in the Patient Portal, the analyte code must be selected from LOINC. National laboratory panel codes remain reserved for the pre-defined laboratory catalogue.

`method` on [UZ Core Observation](StructureDefinition-uz-core-observation.html) now states its binding strength explicitly as extensible.

`participant.actor` on [UZ Core Condition](StructureDefinition-uz-core-condition.html) may now reference [UZ Core Organization](StructureDefinition-uz-core-organization.html).

On [UZ Core Location](StructureDefinition-uz-core-location.html) the tax identifier slice has been removed, and `name` is optional again (0..1), reverting the requirement introduced in 0.6.0.

#### Breaking changes

The organization type ConceptMaps have been renamed from the MIS2 prefix to SSV, matching the SSV ValueSets they map from: [SSVLevelTypeToSubordinationGroupCM](ConceptMap-ssv-level-type-to-subordination-group-cm.html), [SSVMedicalTypeToOrganizationalStructureCM](ConceptMap-ssv-medical-type-to-organizational-structure-cm.html) and [SSVServiceTypeToOrganizationalServiceGroupCM](ConceptMap-ssv-service-type-to-organizational-service-group-cm.html). The duplicate `mis2-*` ConceptMaps have been removed; implementers should reference the `ssv-*` canonical URLs. The nomenclature group mappings have been split out of SSVMedicalTypeToOrganizationalStructureCM into the new [SSVMedicalTypeToNomenclatureGroupCM](ConceptMap-ssv-medical-type-to-nomenclature-group-cm.html), so that each ConceptMap declares a single source and target scope.

[UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) now requires a second `useContext` stating the kind of schedule, bound (extensible) to the new [immunization schedule type](ValueSet-immunization-schedule-type-vs.html) value set. The choice-type slicing on `action.definition[x]` has been removed, because it made the validator reject `definitionCanonical`, and the examples now use `definitionCanonical`.

The UZ Core ActivityDefinition profile has been renamed to UZ Core VaccinationActivityDefinition and its canonical URL changed from `.../uz-core-activity-definition` to `.../uz-core-vaccination-activity-definition`. Implementers referencing the old canonical must update it.

#### Documentation

Added a [Forms](forms.html) page where any questionnaire published by this guide can be filled in as a working form, in Uzbek, Russian or English, to check the wording, answer options, skip logic and calculated results before implementing it. The page can pre-fill a form with sample answers and links to the underlying QuestionnaireResponse JSON.

The modelling guidelines now require terminology versions to be in SemVer format (`MAJOR.MINOR.PATCH`), because the DHP terminology platform cannot parse other formats, and describe how to encode release identifiers that are not SemVer, such as SNOMED CT's `2026-01`.

### Version 0.6.0

#### Added

Added [UZ Core DiagnosticReport](StructureDefinition-uz-core-diagnostic-report.html) profile for laboratory and diagnostic reports, with supporting terminology for [service category](ValueSet-diagnostic-report-service-category-vs.html), [status](ValueSet-diagnostic-report-status-vs.html) and [report types](ValueSet-lab-report-types-vs.html).

Added [UZ Core ServiceRequest](StructureDefinition-uz-core-servicerequest.html) profile for ordering services such as procedures, diagnostic investigations, or panels of investigations, including [payment type](ValueSet-payment-type-vs.html) and [request status](ValueSet-service-request-status-vs.html) terminology.

Added [UZ Core Specimen](StructureDefinition-uz-core-specimen.html) profile for clinical specimens, with terminology for [collection method](ValueSet-specimen-collection-method-vs.html), [specimen type](ValueSet-specimen-types-vs.html), [role](ValueSet-specimen-role-vs.html) and [status](ValueSet-specimen-status-vs.html). It is referenced from the ServiceRequest and DiagnosticReport profiles.

Added [UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html) profile so systems can publish definitions of laboratory tests - permitted units, measurement methods and sex-specific reference ranges - for the Patient Portal and integrating systems.

Added [UZ Core Immunization](StructureDefinition-uz-core-immunization.html) profile for recording vaccinations, with terminology for [target disease](ValueSet-target-disease-vs.html), [administration site](ValueSet-immunization-site-vs.html), [route](ValueSet-route-code-vs.html) and [funding source](ValueSet-funding-source-vs.html), plus a ConceptMap translating [national DMED vaccine codes to CVX](ConceptMap-dmed-vaccine-to-cvx-cm.html).

Added [UZ Core ImmunizationRecommendation](StructureDefinition-uz-core-immunization-recommendation.html) profile for vaccination forecasts, with [forecast status](ValueSet-recommendation-forecast-status-vs.html), [date criterion](ValueSet-recommendation-date-criterion-vs.html) and [reason](ValueSet-recommendation-reason-vs.html) terminology.

Added [UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) profile for national immunization schedules.

Added [UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html) profile for defining reusable clinical activities (procedures, tests, medication protocols) independent of a specific patient.

Added [UZ Core AdverseEvent](StructureDefinition-uz-core-adverse-event.html) profile for reporting adverse events, with [actuality](ValueSet-adverse-event-actuality-vs.html), [seriousness](ValueSet-adverse-event-seriousness-vs.html), [outcome](ValueSet-adverse-event-outcome-vs.html) and [status](ValueSet-adverse-event-status-vs.html) terminology.

Added [UZ Core Medication](StructureDefinition-uz-core-medication.html) profile with Uzbekistan-specific medication identifiers (marking ID, registration certificate, GTIN, box aggregation ID, national product/service classification code) and ATC-based [classification](ValueSet-medication-classification-vs.html) and [dose form](ValueSet-medication-doseform-vs.html) terminology.

Added [UZ Core Procedure](StructureDefinition-uz-core-procedure.html) profile, with [procedure status](ValueSet-procedure-event-status-vs.html), SNOMED CT-based [procedure codes](ValueSet-procedure-code-vs.html) and [outcome](ValueSet-procedure-outcome-vs.html) terminology, plus an example SNOMED CT to ICHI ConceptMap for reimbursement reporting.

Added [laboratory method codes](CodeSystem-lab-methods-cs.html), with ConceptMaps mapping the laboratory [panel and analyte codes](ConceptMap-lab-pan-codes-to-loinc.html) to LOINC and [method codes](ConceptMap-lab-methods-to-loinc.html) to SNOMED CT. The method codes are surfaced as the [laboratory methods value set](ValueSet-lab-method-vs.html), bound to `method` on [UZ Core Observation](StructureDefinition-uz-core-observation.html).

Added a [turnaround time extension](StructureDefinition-turnaround-time.html) to [UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html) for stating the expected result turnaround on laboratory services. The category and type bindings on this profile have also been relaxed from required to extensible, so implementers may add local codes.

Added DMED terminology bridges for ingesting data from the national DMED system: [country codes](ConceptMap-dmed-country-to-dhp-country-cm.html) mapped to ISO 3166, [measurement units](ConceptMap-dmed-measure-unit-to-dhp-cm.html) to UCUM, and DMED professions mapped to both SNOMED CT and [DHP positions](ConceptMap-dmed-position-to-dhp-position-cm.html).

Added State Health Insurance Fund (SHIF) and Ministry of Health (Minzdrav) identifier slices to [UZ Core Organization](StructureDefinition-uz-core-organization.html). SHIF-assigned provider codes are typed as `PRN` (provider number). A new [payor identification](payor-identification.html) page explains how payors and their contracted providers are identified.

#### Changed

Reference targets across several profiles now point to UZ Core profiles where they exist - for example [UZ Core Observation](StructureDefinition-uz-core-observation.html) `specimen` to UZ Core Specimen and `partOf` to UZ Core Procedure/Immunization, [UZ Core Immunization](StructureDefinition-uz-core-immunization.html) `administeredProduct` to UZ Core Medication, and [UZ Core AdverseEvent](StructureDefinition-uz-core-adverse-event.html) `suspectEntity` to UZ Core Medication. Referenced resources must now conform to the corresponding UZ Core profile.

[UZ Core Encounter](StructureDefinition-uz-core-encounter.html) `reason` and [UZ Core Observation](StructureDefinition-uz-core-observation.html) `basedOn` may now reference an ImmunizationRecommendation.

Corrected English display names in [OrganizationalSpecializationCS](CodeSystem-organizational-specialization-cs.html) (consistent casing; "Children" changed to "Pediatric"). Codes are unchanged.

`gender` on [UZ Core Patient](StructureDefinition-uz-core-patient.html) is now bound (required) to a new [administrative gender ValueSet](ValueSet-administrative-gender-vs.html) with Russian and Uzbek translations.

`managingOrganization` on [UZ Core Patient](StructureDefinition-uz-core-patient.html) is now Must Support and must reference [UZ Core Organization](StructureDefinition-uz-core-organization.html).

On [UZ Core Patient](StructureDefinition-uz-core-patient.html) and [UZ Core RelatedPerson](StructureDefinition-uz-core-relatedperson.html), the local passport identifier no longer fixes `use` to `official`: use `official` for the current ID card and `old` for a superseded paper passport sharing the same system. See the [identifiers](identifiers.html) page.

#### Breaking changes

[UZ Core PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) `code` is now bound (required) to the [position and profession ValueSet](ValueSet-position-and-profession-vs.html) (previously the practitioner-role value set); `specialty` remains bound (required) to the [profession specialization ValueSet](ValueSet-profession-specialization-vs.html). Implementers must populate practitioner roles with codes from these value sets.

`type` on [UZ Core Encounter](StructureDefinition-uz-core-encounter.html) and [UZ Core EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html), and `signature.type` on [UZ Core Provenance](StructureDefinition-uz-core-provenance.html), are now sliced so a national code is required while additional codings remain allowed.

The canonical URLs of the identifier-domain and EpisodeOfCare value sets (and the foreign passport and drivers-license value sets) moved from `https://dhp.uz/fhir/core/ValueSet/...` to `https://terminology.dhp.uz/fhir/core/ValueSet/...`. Implementers referencing these canonicals directly must update them.

The [nationality CodeSystem](CodeSystem-nationality-cs.html), used by the [nationality value set](ValueSet-nationality-vs.html) on [UZ Core Patient](StructureDefinition-uz-core-patient.html), has been rebuilt from the updated dmp.uz nationality list: it grew from 306 to 512 entries, displays were standardised to uppercase, with Russian and English designations added, and codes were reassigned - the same code can now denote a different nationality (e.g. `#1` changed from "Ruslar" to "ADIGEY"). This is a breaking change: nationality codes stored under the previous version must be re-mapped.

The multilingual translation extension (Uzbek base value plus Russian and Karakalpak translations) has been added to `name` on [UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html), and to `title` on [UZ Core ActivityDefinition](StructureDefinition-uz-core-activitydefinition.html), [UZ Core Laboratory ObservationDefinition](StructureDefinition-uz-core-laboratory-observation-definition.html), [UZ Core PlanDefinition](StructureDefinition-uz-core-plan-definition.html) and [UZ Core Questionnaire](StructureDefinition-uz-core-questionnaire.html). `name` is now required on [UZ Core Organization](StructureDefinition-uz-core-organization.html) and [UZ Core Location](StructureDefinition-uz-core-location.html).

#### Documentation

Added implementation guidance pages - [how to read this guide](how-to-read.html), [general guidance](general-guidance.html) and [Must Support](must-support.html) - plus end-to-end [workflow walkthroughs](workflows.html) for the [laboratory](workflow-lab.html), [immunization](workflow-immunization.html), [referral](workflow-referral.html), [patient journey](workflow-patient-journey.html) and [prescription](workflow-prescription.html) processes. Each profile now also has narrative intro and notes sections.

Added [guidance on validating resources against UZ Core](api-access.html#validation) using the command-line validator and validator.fhir.org.

Updated [API access](api-access.html) guidance: only ICD-10 and HL7 code systems currently validate on the playground, PKCE is mandatory for frontend clients, and the authentication details now link to the external SSO documentation.

Renamed the Services page to [Components](components.html) and expanded it with component descriptions and Russian/Uzbek translations.

### Version 0.5.0

#### Added

Added [UZ Core AllergyIntolerance](StructureDefinition-uz-core-allergy-intolerance.html) profile with supporting CodeSystems and ValueSets ([AllergenCodesVS](ValueSet-allergen-codes-vs.html), [ReactionSubstanceVS](ValueSet-allergy-reaction-substance-vs.html), [ReactionManifestationVS](ValueSet-allergy-reaction-manifestation-vs.html), [AllergyCategoryVS](ValueSet-allergy-category-vs.html), [AllergyTypeVS](ValueSet-allergy-type-vs.html), [AllergyClinicalStatusVS](ValueSet-allergy-clinical-status-vs.html), [AllergyVerificationStatusVS](ValueSet-allergy-verification-status-vs.html), [AllergyReactionSeverityVS](ValueSet-allergy-reaction-severity-vs.html)) along with ConceptMaps for translating local allergen and manifestation codes to SNOMED CT.

Added [laboratory observation codes](CodeSystem-lab-pan-cs.html) for panels and analytes used in Uzbekistan.

In [UZ Core HealthcareService](StructureDefinition-uz-core-healthcareservice.html), `category.coding` and `type.coding` are now sliced to support a new `labCategory` slice bound to [LabServiceCategoriesVS](ValueSet-service-request-categories-vs.html) (codes from [LabCategoriesCS](CodeSystem-lab-categories-cs.html)). Laboratory healthcare services should populate the `labCategory` slice in addition to the existing `dhpCategory`.

In [UZ Core Patient](StructureDefinition-uz-core-patient.html), [MahallaVS](ValueSet-mahalla-vs.html) (used for `address.city`) has been expanded to include codes from the new [Mahalla COATO](CodeSystem-mahalla-coato-cs.html) code system, providing 2,600+ COATO-based mahalla identifiers in addition to the existing MahallaCS codes.

In [UZ Core Socioeconomic Observation](StructureDefinition-uz-core-socioeconomic-observation.html), the **BenefitCS** code system has been expanded with new codes (e.g., `#regis0004.00020`, `#regis0004.00021`, `#regis0004.00022`, `#regis0004.00023`).

In [UZ Core Socioeconomic Observation](StructureDefinition-uz-core-socioeconomic-observation.html), new codes have been added to the **EducationCS** code system (e.g., `#regis0005.00011` "No education", `#regis0005.00012` "Specialty").

In [UZ Core Socioeconomic Observation](StructureDefinition-uz-core-socioeconomic-observation.html), the **SocialStatusCS** code system has been expanded (e.g., `#regis0010.00010` "School student", `#regis0010.00011` "Eligible for benefits").

A new term has been added to [DisabilityCS](CodeSystem-disability-cs.html):  
- `#regis0011.00005` "Disability not established"

For [UZ Core Encounter](StructureDefinition-uz-core-encounter.html), a new [AdmitSourceLocalCS](CodeSystem-admit-source-local-cs.html) code system has been created with the following codes:
- `#mserv-0006-00001` "Without referral / Self-referred"
- `#mserv-0006-00002` "Dispensary"
- `#mserv-0006-00003` "District psychiatry service"
- `#mserv-0006-00004` "Emergency medical service"
- `#mserv-0006-00005` "By court decision"
- `#mserv-0006-00006` "For examination"

Additionally, a new [AdmissionOriginVS](ValueSet-admission-origin-vs.html) ValueSet has been created which includes codes from [AdmitSourceHomeCS](CodeSystem-admit-source-home-cs.html).

For [UZ Core Encounter](StructureDefinition-uz-core-encounter.html), [EncounterPriorityCS](CodeSystem-encounter-priority-cs.html) has been expanded with missing codes based on HL7 `v3-ActPriority` (e.g., `#A`, `#CR`, `#EL`, `#R`, `#RR`, `#S`, `#T`, `#UD`, `#UR`), and a new [EncounterPriorityLocalCS](CodeSystem-encounter-local-priority-cs.html) code system has been created with local priority codes (e.g., `#transferred`, `#mandatory-treatment`, `#involuntary-hospitalization`).

For [UZ Core Encounter](StructureDefinition-uz-core-encounter.html), a new [ReAdmissionLocalCS](CodeSystem-re-admission-local-cs.html) code system has been created for readmission cases (e.g., `#first-time`, `#repeat-current-year`).

For [UZ Core Encounter](StructureDefinition-uz-core-encounter.html), [EncounterDischargeDispositionHomeCS](CodeSystem-encounter-discharge-disposition-home-cs.html) has been expanded with new codes:
- `#mserv-0004-00004` "Discharged"
- `#mserv-0004-00002` "Died"
- `#mserv-0004-00005` "Transferred to Ministry of Internal Affairs facility"
- `#mserv-0004-00006` "Moved to a charity home (residential care facility)"

For [UZ Core Encounter](StructureDefinition-uz-core-encounter.html), a new [EncounterLocalSubjectStatusCS](CodeSystem-encounter-local-subject-status-cs.html) code system has been created to represent patient status:
- `#loc-cs-001` "Recovered"
- `#loc-cs-002` "Improved"
- `#loc-cs-003` "Unchanged"
- `#loc-cs-004` "Worsened"

Although there is no dedicated profile for Coverage in UZ Core, a new **CoverageTypeCS** code system has been created due to requirements from SSV forms.  
It includes funding types through DTSJ and social funds (e.g., `#dtsj-treated-case`, `#dtsj-privileged-category`, `#saxovat-komak-fund`, `#womens-notebook-fund`, `#youth-notebook-fund`).

Added [document identifier namespace](identifiers.html#document-identifiers) (doc) to identifier systems.

Added `type.coding[organizationGrouping]` slice to [UZ Core Organization](StructureDefinition-uz-core-organization.html) using [OrganizationGroupingCS](CodeSystem-organization-grouping-uz-cs.html) for detailed facility grouping (e.g. `#104` "Specialized hospitals", `#210` "Family polyclinic"). Implementers should populate this new slice.

Added code I_6 "Organizations with foreign investors participation" to [OrganizationalSubordinationGroupCS](CodeSystem-organizational-subordination-group-cs.html). Implementers should use this code in `type.coding[subordinationGroup]` for applicable organizations.

[OrganizationalStructureCS](CodeSystem-organizational-structure-cs.html) expanded with new codes for outpatient facilities (e.g. `#200` polyclinics), educational institutions (`#300`), blood transfusion centers (`#400`), sanepid services (`#500`), and others. Some existing translations corrected (e.g. `#116` fixed from "Medical center center" to "Medical center"). Implementers should review if a more specific code now exists for their facilities.

Added [coverage area extension](StructureDefinition-coverage-area.html) to [UZ Core Organization](StructureDefinition-uz-core-organization.html) for specifying the administrative territory an organization serves, bound to [StateVS](ValueSet-state-vs.html). SSV territory codes can be mapped to StateCS using [SSVAdministrativeTerritoryToRegionsCM](ConceptMap-ssv-administrative-territory-to-regions-cm.html).

Added [example](Organization-xonobod-medical-association.html) demonstrating how to translate a MIS2 JSON organization into a UZ Core Organization resource using the ConceptMaps.

Added ConceptMaps for translating MIS2 codes to UZ Core terminology: [SSVMedicalTypeToOrganizationalStructureCM](ConceptMap-ssv-medical-type-to-organizational-structure-cm.html) for `type.coding[organizationalStructure]`, [SSVLevelTypeToSubordinationGroupCM](ConceptMap-ssv-level-type-to-subordination-group-cm.html) for `type.coding[subordinationGroup]`, and [SSVServiceTypeToOrganizationalServiceGroupCM](ConceptMap-ssv-service-type-to-organizational-service-group-cm.html) for `type.coding[organizationalServiceGroup]`. Implementers translating from MIS2 should use these maps to populate the corresponding slices.

#### Changed

In [UZ Core Observation](StructureDefinition-uz-core-observation.html), [ObservationCodesVS](ValueSet-observation-codes-vs.html) has been changed from required to **preferred** binding and now includes SNOMED CT codes in addition to LOINC and local codes. Implementers may use SNOMED CT codes where appropriate.

`type.coding[organizationalServiceGroup]` and `type.coding[specialization]` cardinality in [UZ Core Organization](StructureDefinition-uz-core-organization.html) widened from 0..1 to 0..\*. Implementers can now send multiple service group and specialization codes per organization.

#### Breaking changes

`UZCoreClinicalCondition` has been removed and merged into [UZ Core Condition](StructureDefinition-uz-core-condition.html). Implementers must update references from `uz-core-clinical-condition` to `uz-core-condition`. A new [ConditionCodeVS](ValueSet-condition-code-vs.html) ValueSet combining ICD-10 and SNOMED CT (preferred binding) is now used for `Condition.code`.

In the [Patient Satisfaction Questionnaire](Questionnaire-PatientSatisfactionQuestionnaire.html), `answerOption` codes have been moved out of the Questionnaire's own URL into a dedicated [PatientSatisfactionCS](CodeSystem-patient-satisfaction-cs.html) code system. Implementers populating QuestionnaireResponse answers for this questionnaire must update the Coding `system` from `https://dhp.uz/fhir/core/Questionnaire/PatientSatisfactionQuestionnaire` to `https://terminology.dhp.uz/fhir/core/CodeSystem/patient-satisfaction-cs`. Codes themselves are unchanged.

`type.coding[organizationType]` in [UZ Core Organization](StructureDefinition-uz-core-organization.html) now uses OrganizationTypeUZCS instead of the HL7 `organization-type` CodeSystem. For example, `$organization-type-cs#prov` must be replaced with a code from `organization-types-uz-cs` (e.g. `#I` "Distribution by management"). There is no 1:1 mapping - each organization must be classified into the new system (codes I-V).

#### Documentation

In [UZ Core Patient](StructureDefinition-uz-core-patient.html), the [identifiers documentation](identifiers.html) has been updated to clarify that the national identifier is the **PINFL** (Personal Identification Number of an Individual), and to clarify the difference between `medicalRecordTemp` and `unknownPatient` identifier usage.

Added an [example of a transaction bundle](Bundle-example-transaction-bundle.html) and an [example of a PractitionerRole with freetext qualifications](PractitionerRole-example-practitionerrole-freetext.html) for implementers needing reference patterns.

### Version 0.4.0
Added [UZ Core Goal](StructureDefinition-uz-core-goal.html) profile with associated codesystems and valuesets.

Added [UZ Core Questionnaire](StructureDefinition-uz-core-questionnaire.html) and [QuestionnaireResponse](StructureDefinition-uz-core-questionnaire-response.html) profiles with multilingual support for translated answer options.

Added [pension certificate identifier type](NamingSystem-patient-id-uzb-pension-number.html) (Номер пенсионного удостоверения) with NamingSystem support in [Patient](StructureDefinition-uz-core-patient.html) resource.

Clarified binding strength requirements in [modelling guidelines](https://github.com/uzinfocom-org/digital-health-ig/blob/main/modelling-guidelines.md).

Applied feedback from DHP Connectathon 1.

Fixed profile references to use UZ Core profiles where possible instead of base FHIR resources.

[Patient](StructureDefinition-uz-core-patient.html) citizenship now uses ISO 3166-1 alpha-2 codes instead of custom MVD codes.

Fixed [OrganizationalSpecialization](CodeSystem-organizational-specialization-cs.html) code consistency (101 → 101.0).

Fixed Russian translation for I_3 in [OrganizationalSubordinationGroup](CodeSystem-organizational-subordination-group-cs.html).

Clarified descriptions for [NomenclatureGroup](CodeSystem-nomenclature-group-cs.html), [OrganizationalStructure](CodeSystem-organizational-structure-cs.html), and [OrganizationalServiceGroup](CodeSystem-organizational-service-group-cs.html) to explain their purpose and hierarchy.

Added [managing organization attachment extension](StructureDefinition-managing-organization-attachment.html) to track when a patient was attached to a managing organization.

Added [ConceptMap](ConceptMap-countries-mvd-to-iso3166-alpha2-cm.html) for translating MVD country codes to ISO 3166-1 alpha-2 codes.

Added explicit slices for foreign patient passport numbers and drivers licenses with country code support.

Updated [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html) description.

Improved [identifier documentation](identifiers.html) including PINFL clarity and migration to alpha-2 country codes.

Added [vital signs section](vital-signs.html) with guidance and examples.

Added Karakalpak language (kaa) support in the MultilingualName ruleset, used for multilingual names in [Organization](StructureDefinition-uz-core-organization.html) and [Location](StructureDefinition-uz-core-location.html) profiles.

Updated IP holder to Ministry of Health.

UZ Core Clinical Condition added to differentiate clinical (ICD-10) and non-ICD-10 based conditions.

Patient disability status has been moved from the [Patient](StructureDefinition-uz-core-patient.html) resource (using a FHIR-standard extension) to the [Condition](StructureDefinition-uz-core-condition.html) resource.

Underscores have been removed from NamingSystem identifiers.

Added a [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) describing DHP's supported resources, profiles, operations and searchparameters.

Added IP statements, globals table, and a dependency table to the IG.

Canonical URLs of NamingSystems now start with `https://terminology.dhp.uz`.

Name of the [Observation Interpretation](CodeSystem-observation-interpretation-cs.html) codesystem supplement has been fixed.

Added multilingual terminology strategy with Uzbek-authored CodeSystems and THO supplements for UI localization.

Documented use of ConceptMaps and their associated strategy.

Updated slice names to follow best practice naming convention of lower camelCase.

Added support for international addresses in [Patient](StructureDefinition-uz-core-patient.html), [Practitioner](StructureDefinition-uz-core-practitioner.html), and [RelatedPerson](StructureDefinition-uz-core-relatedperson.html) resources.

Added Uzbek translations.

### Version 0.3.0

UZ Core profiles for [Encounter](StructureDefinition-uz-core-encounter.html), [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html), and [Observation](StructureDefinition-uz-core-observation.html) have been added.

Canonical URLs have been changed to `https://dhp.uz/fhir/core` for conformance resources and `https://terminology.dhp.uz/fhir/core` for terminology resources to accommodate future IGs, which will follow a pattern of `https://dhp.uz/fhir/<ig>`.

Russian translations have been added.

### Version 0.2.0

This is a first, in-development release of the IG that updates the canonical URLs of all resources to their final version.

#### Major changes
UZ Core profiles for AuditEvent, Consent, Condition, HealthcareService, Location, Organization, Patient, Practitioner, PractitionerRole, RelatedPerson, Provenance and the Socioeconomic Observation have been added.

Canonical URLs of profiles, terminology resources, and the IG have been changed from the temporary `medcore.uz` domain to the official `dhp.uz` domain.
