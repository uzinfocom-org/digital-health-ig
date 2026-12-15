# Breaking changes we have already shipped

Every breaking change UZ Core (C) and DHP Integrations (I) have released, grouped
by the kind of mistake behind it. The point of this file is to stop the same kind
from happening again, so read it two ways during a review:

- For anything the PR adds, ask the "when it is added" question of every kind
  that could apply. Most of these breaks went in at first publication and only
  surfaced a release or two later, when fixing them cost every implementer.
- For anything the PR changes that is already in a release, decide whether the
  change is breaking (see "Is it breaking?" below). If it is, ask the "when it
  changes" question, and hold the PR to the transition rules at the end.

This file is kept identical in the review skills of both repositories, because a
core change cascades into the integrations guide. Last brought up to date for
0.11.0 (October 2026). When a release ships a new breaking change, add it under
its kind here, in both copies. The changelogs' `#### Breaking changes` sections
are the source, but several breaks were filed under `#### Changed`, so read those
too.

## Is it breaking?

Compare against the latest release, not against `main`:

```bash
tag=$(git tag --sort=-v:refname | head -1)
git show "$tag:<path>"            # the artifact as released
git diff "$tag"...HEAD -- <path>  # what the PR changes relative to it
```

A change is breaking if an instance, query or dependent guide that was valid
against `$tag` stops being valid or changes meaning. In practice that is any of:
a canonical, `Coding.system`, identifier system or code that is renamed, moved or
removed; a version string that pinned references use; a cardinality or Must
Support that tightens; a binding that gets stronger or points at a different value
set; a reference target that narrows; a datatype or resource that changes; a code
whose meaning changes. Loosening can still break receivers that must now accept
more (kind 14).

An artifact that is only on `main` and in no release yet can still change freely -
say so in the review rather than treating it as breaking.

For a core PR, also grep the integrations repository for the artifact - if it
uses it, the change breaks that guide too and its next release needs a matching
entry.

## The kinds

### 1. Profile renamed or merged because its scope was in the name

C 0.5.0 `uz-core-clinical-condition` (added in 0.4.0) merged into `uz-core-condition`.
C 0.7.0 `uz-core-activity-definition` -> `uz-core-vaccination-activity-definition`,
then C 0.9.0 back to `uz-core-activitydefinition` when it was no longer vaccination only.
C 0.8.0 `uz-core-servicerequest-laboratory` -> `uz-core-servicerequest`, and
`uz-core-immunization-plan-definition` -> `uz-core-plan-definition`.
C 0.4.0 slice names changed to lowerCamelCase, breaking guides that sliced on them.

Cause: the use case was written into the id and canonical, so widening the scope
forced a new canonical - twice as a flip-flop.

When it is added: does the id name the resource only (`uz-core-<resource>`), with
the scope carried by constraints and the description? Will the next use case we
can already foresee fit under the same name?
When it changes: can the canonical stay and only the title and description
change, as ClaimResponse and the Forms page did?

### 2. Terminology artifact renamed, split, merged or removed

C 0.7.0 `mis2-*` ConceptMaps removed for `ssv-*`, and one map split by scope.
C 0.8.0 `lab-service-categories-vs` -> `service-request-categories-vs`,
`service-request-labresearch-code-vs` -> `service-request-code-vs`,
`dmed-position-to-snomed-cm` -> `dmed-position-to-dhp-position-cm`.
C 0.9.0 the `dmed-role-class-cs` supplement (added in 0.8.0) removed, so `PAT`
lost its Uzbek and Russian designations.
I 0.8.0 the breast finding code system, supplement and ConceptMap removed.

Cause: the name tied to one source system or one use, or one ConceptMap covering
several scopes.

When it is added: is the name about the concept rather than the source system or
the current use? Does each ConceptMap have a single source and target?
When it changes: is there a reason the old URL cannot stay? If it must go, can it
stay one release as `retired`?

### 3. Canonical on the wrong domain or under the wrong resource type

C 0.2.0 `medcore.uz` -> `dhp.uz`. C 0.3.0 the base moved to
`https://dhp.uz/fhir/core` and `https://terminology.dhp.uz/fhir/core`.
C 0.4.0 NamingSystems moved to `https://terminology.dhp.uz`.
C 0.5.0 patient satisfaction answers were coded under the Questionnaire URL
`https://dhp.uz/fhir/core/Questionnaire/PatientSatisfactionQuestionnaire`, then
moved to `https://terminology.dhp.uz/fhir/core/CodeSystem/patient-satisfaction-cs`.
C 0.6.0 four value sets moved from `https://dhp.uz/...` to `https://terminology.dhp.uz/...`.
C 0.8.0 `lab-service-categories-vs` likewise.

Cause: terminology placed on the conformance domain, or codes minted under a URL
that is not a CodeSystem.

When it is added: does the URL follow the pattern the modelling guidelines give
for this resource type? Is every `Coding.system` an actual CodeSystem canonical?
When it changes: any edit to an existing canonical is breaking - treat it as such.

### 4. External terminology under the wrong owner URI, status or licence

C 0.9.0 ICCC-3 moved from `https://terminology.dhp.uz/fhir/core/CodeSystem/iccc-3-cs`
to the HL7 Terminology canonical `http://terminology.hl7.org/CodeSystem/iccc-3`
(filed under Changed). C 0.10.0 ICHI moved from
`http://id.who.int/icd/release/11/beta/ichi` to `http://id.who.int/icd/release/11/ichi`,
and the SNOMED CT to ICHI ConceptMap (published since 0.9.0) was withdrawn because
WHO's CC BY-ND 3.0 IGO licence needs a separate agreement before a map can be published.

Cause: nobody checked the owner's official non-beta URI, whether HL7 Terminology
already defines the system, or what the licence allows.

When it is added: is this the owner's official URI, not a beta or DHP one? Does
HL7 Terminology (THO) already have it? Does the licence allow derivatives, maps
and redistribution?
When it changes: if the system URI must move, can the value set URL stay put
(ICCC-3's did)?

### 5. Identifier system moved

C 0.4.0 underscores removed from NamingSystem identifiers.
C 0.8.0 the Practitioner national ID moved from `https://dhp.uz/fhir/core/sid/pro/uz/argos`
to `https://dhp.uz/fhir/core/sid/pid/uz/ni`.
I 0.10.0 screening systems moved into the `sid/{namespace}/{country}/{type}`
pattern (`sid/uz/screening` -> `sid/doc/uz/screening`, `sid/org/uz/screening` ->
`sid/doc/uz/screening-case`, `sid/uz/screening-program-type` -> `sid/prg/uz/program`),
and a duplicate PINFL system `sid/uz/pinfl` was removed for core's `sid/pid/uz/ni`.

Cause: the pattern not followed, the wrong namespace, or a system core already had.

When it is added: does it follow `https://dhp.uz/fhir/core/sid/{namespace}/{country}/{type}`
with the right namespace (`pid`, `pro`, `org`, `doc`, `prd`, `prg` ...)? Does core
already define this identifier?
When it changes: are the values unchanged, and does the changelog give an
old-to-new table?

### 6. Local code later replaced by an international standard

C 0.4.0 Ministry of Internal Affairs citizenship codes -> ISO 3166-1 alpha-2.
C 0.9.0 local tobacco-use codes -> SNOMED CT.
C 0.11.0 16 of the 20 `screening-code-cs` codes (`mserv-0007-*`, minted in 0.8.0)
-> SNOMED CT, and I 0.11.0 the questionnaires coded with them followed.
I 0.8.0 the breast finding codes -> 9 SNOMED CT concepts.
I 0.9.0 vaginal discharge, urination and axillary node codes (`scrn-0019-*`,
`scrn-0016-*`, `scrn-0048-*`) -> SNOMED CT, and two wrong SNOMED obesity
concepts swapped for three others.
The reverse also happened: C 0.5.0 replaced HL7 `organization-type#prov` with the
national organization type classification, because the HL7 code did not fit.

Cause: local codes minted without searching SNOMED CT, LOINC, ICD or ISO first,
and SNOMED concepts picked without checking the hierarchy.

When it is added: for every local code, ask for the search that showed no
standard concept covers it, and run one yourself with the terminology agents.
Check the hierarchy of every SNOMED concept chosen. Conversely, check that an HL7
or international code really fits the national meaning.
When it changes: is there an old-to-new table, are codes with no equivalent kept,
and did the value set accept the replacements before the old codes went?

### 7. Existing code renumbered, reassigned or relabelled

C 0.4.0 organizational specialization `101` -> `101.0`.
C 0.6.0 the nationality code system was rebuilt from 306 to 512 entries and codes
were reused with new meanings (`#1` changed from "Ruslar" to "ADIGEY").
C 0.8.0 coverage types renumbered (`dtsj-treated-case` -> `covtp-0001-00001`,
`moh-budget` -> `covtp-0001-00008`, `self-pay` -> `covtp-0001-00009` ...), and the
display of `paytype-0001-0004` changed meaning.
I 0.9.0 a role code shortened (`his_centre_obstetrics_gynecology_obstetrician_gynecologist`
-> `his_centre_obgyn_obstetrician_gynecologist`).
I 0.10.0 integration area `screening` widened in place from cervical and breast
cancer screening to all screening.

Cause: the code format not settled before release, a source registry re-issued
its list, or a code's meaning edited in place. (See also taxonomy category 14.)

When it is added: does the code follow the national `xxx-0001-000NN` style and
length limits? Is the source list stable, and who owns it?
When it changes: never reuse a code with a new meaning or change what a display
says - retire the code and add a new one.

### 8. Version string wrong

C 0.9.1 ICD-O-3 `|3.2` -> `|3.2.0`. I 0.8.0 a body-site supplement carried the
FHIR version `5.0.0` instead of the SNOMED release `2026.1.0`. I 0.9.0 the LOINC
supplement `2.82` -> `2.82.0`. I 0.10.0 questionnaires `1.0` and `1.1` -> `1.0.0`
and `1.1.0`.

Cause: not SemVer, or the wrong release copied in.

When it is added: is the version SemVer, and for a supplement or external system,
is it the release of the thing supplemented?
When it changes: every `system|version` reference that pins the old string breaks.

### 9. Binding tightened or pointed at a different value set

C 0.6.0 PractitionerRole `code` rebound (required) to the position and profession
value set, Patient `gender` to the new administrative gender value set, and
Encounter, EpisodeOfCare and Provenance `type` sliced with a required national
coding. C 0.7.0 LabObservationDefinition `permittedDataType`, `permittedUnit` and
`component.code`. C 0.8.0 PlanDefinition schedule type extensible -> required.
I 0.8.0 the breast finding value set narrowed to 9 concepts. I 0.10.0 Form 066
surgical `Procedure.code` bound to `dmed-ichi-vs`.

When it is added: is the strength justified (taxonomy category 1), and is the
value set complete enough that required will not have to loosen later?
When it changes: will instances in production fail? Can an additional binding or
an extensible binding say the same thing?

### 10. Cardinality or Must Support tightened

C 0.6.0 `name` required on Organization and Location - and C 0.7.0 reverted it on
Location. C 0.7.0 PlanDefinition needs a second `useContext`. C 0.8.0
PractitionerRole `code` 0..1 -> 1..1, ServiceRequest `priority` required, Claim
`prescription` Must Support. I 0.8.0 Screening DiagnosticReport `supportingInfo`
Must Support. I 0.9.0 `meta.source` 1..1 on five screening profiles.

Cause: the requirement set before checking that every sender has the data. The
Location reversal shows the question was not asked.

When it is added and when it changes: does every system that sends this resource
have this data today? Ask the author which ones they checked.

### 11. Reference target narrowed

C 0.4.0 references narrowed to UZ Core profiles. C 0.6.0 Observation `specimen`
and `partOf`, Immunization `administeredProduct`, AdverseEvent `suspectEntity`,
Patient `managingOrganization`. C 0.9.0 MedicationDispense `authorizingPrescription`
and Claim `prescription` to UZ Core MedicationRequest. C 0.11.0 AdverseEvent
`suspectEntity.instance` to UZ Core BiologicallyDerivedProduct.

When it is added: if a UZ Core profile for the target is planned, say so in the
description now. (Taxonomy category 5 covers targeting UZ Core profiles from the start.)
When it changes: announce it a release ahead, as 0.8.0 did for Claim `prescription`.

### 12. Element, datatype or resource changed

C 0.4.0 disability moved from a Patient extension to Condition. I 0.10.0 the
fertility questionnaire's `infertility-icd-diagnosis` went from free-text `string`
to a repeating ICD-10 `coding`.

When it is added: is the data coded where codes exist, and is it on the resource
that owns it?

### 13. Package metadata and dependency cascade

C 0.9.2 the package carried `notForPublication` and a `file://` url from 0.2.0, so
packages2.fhir.org rejected every version from 0.6.0 and dependent guides linked
through `file://`. I 0.9.0 dropped hepatitis citizenship because core's
`iso-3166-2-vs` declared a supplement no package ships. Each integrations release
inherits core's breaking changes (I 0.8.0, 0.11.0).

When it is added: does the package metadata survive a publication build? Does a
new core value set validate on its own, outside this repository?
When it changes: which dependent guide breaks, and does its changelog say so?

### 14. Loosening or a behaviour change that hits receivers

C 0.5.0 Observation codes required -> preferred. C 0.6.0 HealthcareService
category and type required -> extensible. C 0.10.0 Procedure codes required ->
extensible, with ICHI alongside SNOMED CT. I 0.10.0 diabetes and cardiovascular
scores changed because their expressions still compared against codes 0.9.0 had
replaced. I 0.11.0 the program type identifier gained a non-SNOMED value.

When it changes: must receivers now accept codes, values or results they
previously rejected or computed differently? When a PR replaces codes, are all
expressions, ConceptMaps and value sets that mention the old ones updated in the
same PR?

### 15. Base value set narrowed without a reason

C 0.6.0 `request-resource-types-vs` keeps only `ImmunizationRecommendation` and
`MedicationRequest` of the base FHIR request resource types, and is bound
(required) to `ActivityDefinition.kind`. That fit the vaccination-only profile,
but since C 0.9.0 widened the profile to any activity, an ActivityDefinition whose
`kind` is ServiceRequest, Task or any other request type is invalid. Still open
after 0.11.0.

A binding audit of 0.11.0 found three more, all still open: `encounter-status-vs`
on `Encounter.status` (required) keeps 6 of the 9 base statuses, leaving out
`on-hold`, `discharged` and `discontinued`; `consent-purpose-of-use-vs` on
`Consent.provision.purpose` (required) keeps only `RECORDMGT` of the 62 base
purposes; `condition-participation-role-vs` on `Condition.participant.function`
leaves out `editor`, `transformer` and `transmitter`, though its binding is
extensible, so other codes still validate.

Cause: a value set made to carry Uzbek and Russian designations listed only the
codes the first use case needed, instead of the whole base set.

When it is added: when a UZ value set replaces the base binding on an element,
does it include every code the base value set has? If it lists a subset, ask what
the excluded codes would break - "we only need these today" is not a reason, and
translations come from a supplement over the full set.
When it changes: widening back to the base set is not breaking; narrowing further
is (kind 9).

### 16. Binding on a whole repeating element instead of a slice

C 0.11.0 sliced ServiceRequest `category` so that at most one category comes from
`ServiceRequestCategoriesVS` (required) and any other categories can sit
alongside it - before that the binding covered every category, so a second
category from another code system could not be added. A loosening, not a break.

The 0.11.0 binding audit found 22 more, all still open. Required (other codes
rejected): AuditEvent `agent.role`, `agent.authorization` and
`entity.securityLabel`; Consent `regulatoryBasis`, `provision.action` and
`provision.purpose`; DiagnosticReport `category`; Encounter `class`;
EpisodeOfCare `reason.value` and `diagnosis.condition` (ICD-10); Observation
`category` and `interpretation`; Procedure `bodySite`; RelatedPerson
`relationship`; ServiceRequest `reason`. Extensible: AllergyIntolerance
`reaction.manifestation`, Composition `category`, Encounter `participant.type`,
ImmunizationRecommendation `recommendation.vaccineCode`, Immunization
`protocolApplied.targetDisease`, ObservationDefinition `permittedUnit`,
Observation `component.interpretation`.

Cause: the value set was bound to the element as a whole, the way it is done for
a 0..1 element, without considering that a binding on a repeating element applies
to every repetition.

When it is added: is the element 0..* or 1..* and the binding required or
extensible? Then the binding belongs on an open slice, so codes from other
systems can still be added beside it.
When it changes: moving a whole-element binding onto a slice is a loosening and
not breaking; moving it the other way is (kind 9).

## Transition rules for a breaking change that has to happen

1. Ask first whether a non-breaking version exists - keep the canonical and change
   the title, keep the value set URL and move the code system, add an additional
   binding instead of tightening the main one, add a new code instead of
   redefining an old one.
2. Keep what was published resolvable where possible: retire codes (`inactive`,
   `status` `retired`) rather than delete them, as ICHI's withdrawn codes were,
   and keep codes with no replacement, as `mserv-0007-00003`, `-00011`, `-00012`
   and `-00017` were.
3. Accept the replacement before removing the original - the ServiceRequest value
   set accepted the SNOMED CT concepts before the screening codes were removed.
4. Announce narrowing a release ahead where it can wait (Claim `prescription`).
5. The PR adds a `#### Breaking changes` entry in all three changelogs, saying
   what implementers must change, with an old-to-new table for codes, canonicals
   or identifier systems, and a ConceptMap where the mapping is large (MVD to ISO).
6. For a core change, the integrations guide moves off the old artifact in the
   same release cycle, and its changelog says which core breaking changes reach it.

The gap so far: no renamed or removed canonical has ever stayed resolvable as
deprecated for a release - every one broke in the release that changed it. A PR
that renames or removes a canonical should say why that is not possible this time.
