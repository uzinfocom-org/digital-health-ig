# What actually gets flagged on UZ Core IG pull requests

Derived from maintainer feedback on ~40 PRs (#87 through #262). Categories are
ordered roughly by how often they come up and how much damage they do if missed.

Each entry gives the recurring finding, the question to ask, and the PRs where it
happened so you can read the original exchange with
`gh api repos/uzinfocom-org/digital-health-ig/pulls/<N>/comments`.

Out of scope: CSV and Excel files under `input/excel/`. The analytics team owns
them and the maintainer does not review them. Do not comment on their contents,
encoding, line endings, or whether they were updated alongside the FSH.

---

## 1. Binding strength is wrong

The most frequent finding by a wide margin, and the one with the worst downstream
consequences. Authors default to `(example)` because it feels safe. It is not
safe - it tells implementers "we do not recommend these codes", so everyone
invents their own and interoperability is lost.

What each strength actually promises:

| Strength | Meaning | Validator behaviour |
|---|---|---|
| `required` | This is the complete, closed set | Rejects anything else |
| `extensible` | Use these when one fits; other codes allowed otherwise | Warns |
| `preferred` | A recommendation we will not enforce | Hint |
| `example` | Illustration only, no recommendation | Nothing |

Ask, in order:

1. **Could a legitimate code exist outside this list?** Private labs, imported
   records, a new vaccine. If yes, `required` is wrong - use `extensible`
   (PR #87, #234).
2. **Is the profile narrowed to one purpose?** A profile fixed to vaccination
   should bind its product codes `required`, because we want the validator to
   catch invalid vaccine codes (PR #237).
3. **Do we want everyone using these codes?** Then it is at least `extensible`,
   never `example` (PR #130, #201).
4. **Is this the most important field in the resource?** If so `example` is
   almost certainly wrong (PR #217).

Beware `extensible`: the validator then cannot tell a typo from a legitimate new
code. Weigh that against the flexibility (see `modelling-guidelines.md` §4).

**PRs:** #87, #130, #162, #201, #217, #234, #237

---

## 2. Terminology duplicated or reinvented

Three distinct failure modes, all expensive to undo after publication:

- **Local codes shadowing an international standard.** `immun-1`..`immun-145`
  re-created the CVX vaccine catalogue. Keep in a local CodeSystem only what CVX
  and SNOMED genuinely lack, and assemble the ValueSet from local plus standard
  codes (PR #130).
- **Two supplements for one base CodeSystem.** #217 and #218 each supplemented
  `fm-status`, `claim-type` and `claim-use` under different names, and the two
  disagreed on `#claim`. One supplement per base CodeSystem. When two PRs collide
  like this, sequence them: merge one, then strip the duplicates from the other
  (PR #217, #218).
- **Codes that already exist in this IG.** New admit-source codes duplicated
  `mserv-0003-00001..00005`; a new supplement was created where codes should have
  been added to the existing `ActReasonCS` (PR #125, #130).

Ask: **where did these codes come from, and does something standard already cover
them?** Check SNOMED and LOINC via the terminology agents before accepting a new
local CodeSystem.

**PRs:** #125, #130, #217, #218

---

## 3. Examples that are not clinically coherent

Examples are what implementers copy, so a broken example propagates. This gets
scrutinised hard.

Real findings:

- Paracetamol given a route that is external; `count = 5` and `countMax = 5`
  alongside `duration = 6 mo`, `frequency = 2`, `period = 1 d` and two
  `timeOfDay` values, which contradicts `timing`'s own definition; `authoredOn`
  of 2026-03-02 with dosage bounds and dispense validity running January to
  February, i.e. prescribed after treatment ended; `effectiveDosePeriod` of three
  months against a five-day dosage (PR #235).
- `use = #claim` on a Claim and its ClaimResponse when the only real flow is SHIF
  preauthorization, contradicting the profile's own `^short` and sitting oddly
  next to `preAuthRef` and "expired preauthorization" (PR #217, #218).
- Six Task examples using different patients at different points in a workflow,
  so no single chain of events an implementer could follow. Reworked into one
  patient through all six approval stages (PR #210).
- Business identifiers invented for resources that do not get them in practice -
  the resource `id` already provides uniqueness (PR #130, #134).
- Examples referencing ATC where real exchange uses INN (PR #184).

Ask: **walk the example as a story. Do the dates order correctly? Would a
clinician recognise this? Do sibling examples tell one coherent story?**

Examples that do not conform to any profile belong in `Standalone-examples.fsh`
(PR #144).

**PRs:** #130, #134, #144, #184, #210, #216, #217, #218, #235

---

## 4. How does this actually work in Uzbekistan?

The highest-value question in the whole review, and the one only a human asking
can answer. The reviewer knows FHIR; the author knows the domain. Several real
modelling errors surfaced this way.

Questions actually asked:

- "Does the immunization system assign a business identifier to each dose?
  Confirm - if not, drop it from the example and drop the NamingSystem too."
- "Who will create these identifiers and how will they work?" (PR #144)
- "Where did these 19 codes come from? That does not look like enough." (PR #87)
- "Could there be other lab reports in the republic - private labs, say - that
  are not in this list?" (PR #87)
- "How are prescriptions written today? Free text only?" (PR #184)
- "How does patronage work now? Can each prescription name who may collect it?"
- "Are disability and military service automatically benefit categories?"
  (PR #125)
- "MIS2 allows several service group types - COMBINED, EMERGENCY, INPATIENT,
  OUTPATIENT - but we allow only one. Should this be 0..*?" (PR #100)
- "Is this ConceptMap the complete list, or will it grow? Say so in the
  description." (PR #140)
- "What payors exist besides SHIF?" (PR #196)

Ask these as genuine questions, not rhetorical ones.

**PRs:** #87, #100, #125, #130, #134, #140, #144, #184, #196

---

## 5. Reference and Canonical targets not constrained to UZ Core

Where a UZ Core profile exists, references must target it:

```fsh
* patient only Reference(UZCorePatient)
* insurer only Reference(UZCoreOrganization)
* request only Reference(UZCoreClaim)
```

Leave the base resource only where no national profile exists. This makes the
publisher render links to the national profile pages and lets the validator check
targets conform.

Also check **consistency between sibling profiles** - Claim constrained
`patient`, `insurer` and `provider` while ClaimResponse did not, so the pair
disagreed (PR #217).

Where a target profile is not merged yet, note the dependency and sequence the
PRs rather than leaving it unconstrained.

**PRs:** #87, #217, #228

---

## 6. Dangling artifacts

A ValueSet or CodeSystem nothing binds to confuses implementers. Two shapes:

- **New and never wired up.** "This new valueset is not actually used anywhere -
  you need to add a binding to the profile" (PR #201).
- **Orphaned by the change itself.** A binding is redirected and leaves the old
  ValueSet with no users. Delete it, or say what it is for (PR #169, #125).

Check 6 and 7 in `pr-checks.sh` cover artifacts the PR adds. Also check whether
the PR *orphans* an existing one.

As of the last full scan the IG carries three dangling ValueSets, all of the
second shape - useful as reference for what the finding looks like in practice:

- `LabPanelVS` - its own comment says "necessary for code in
  `type.coding[labService]`", but that slice binds `observation-codes-vs`. The
  binding moved and the ValueSet was left behind, comment and all.
- `CoverageTypeVS` (`#draft`) - wraps `coverage-type-cs`; no Coverage profile
  exists yet, so it is groundwork rather than a mistake.
- `InternationalCountriesVS` - "excluding Uzbekistan, for international address
  use", but no address element binds it. Its sibling `CountriesDigitalMVDVS` is
  used, by a ConceptMap.

**PRs:** #125, #169, #201

---

## 7. Translation defects

Not cosmetic - a swapped translation is a clinical safety issue.

- **ru and uz swapped.** All codes swapped in one supplement (PR #246). In
  `CSAdverseEventseriousness`, `serious` and `non-serious` had their ru and uz
  values exchanged, so the IG said the opposite of the truth (PR #145).
- **Two different concepts translated identically.** Plague and Cholera both
  rendered "Vabo" (PR #134).
- **Simply wrong** (PR #125, #236 "по группам риска").
- **Weak English.** "Family doctor approval" reads better as "Approval by family
  doctor"; "Compensated Order" as "Reimburseable Order" (PR #210, #235).
- **Cyrillic in FSH.** `^short`, `^definition` and `^description` are
  English-only; ru and uz arrive through `input/translations/*.po`. Designations
  inside a CodeSystem are the one legitimate exception (PR #130).

When a translation is missing entirely, that is fine - it goes to the translator,
not back to the author (PR #141).

**PRs:** #125, #130, #134, #141, #145, #210, #235, #236, #246

---

## 8. Supplement mistakes

- **Version must mirror the base CodeSystem's release, in SemVer.** `claim-type`
  is a THO CodeSystem at 1.0.1, not core 5.0.0 (PR #218). Non-SemVer releases are
  encoded: `2026-01` → `2026.1.0`, `20210222` → `2021.2.22`, `2.82` → `2.82.0`,
  `2025` → `2025.0.0` (`modelling-guidelines.md` §5.1).
- **Add to the existing supplement** rather than creating a second one for the
  same base system (PR #130). Two supplements translating the same code make a
  server pick the display by load order: `$lookup` on `fhir-types#Patient`
  returned two ru designations, one of them a definition (PR #405). A subset
  is a ValueSet over the one supplement, not a new supplement. Ask: is this base
  system already supplemented anywhere in `input/`?
- **Translate the name, not the definition, and keep the base display.** The
  concept display must equal the base display. A translated definition goes in a
  separate designation with `use` SNOMED `900000000000550004`, beside the name
  with `$hl7TermMaintInfra#preferredForLanguage`; at most one designation per
  language without a `use` (PR #405).
- **ValueSet includes every code but the supplement translates only some.**
  Either translate the rest or include only the translated codes - do not ship a
  ValueSet where half the codes have no ru/uz display (PR #184).
- **ValueSets must include the original CodeSystem**, not the supplement, and
  carry the `valueset-supplement` extension pointing at the supplement
  (`modelling-guidelines.md` §5.3).
- **Only supplements carry an explicit `^version`.** Original CodeSystems and all
  ValueSets inherit the IG version.

**PRs:** #130, #184, #218, #258, #405

---

## 9. Redundant rules

Harmless to the build but confusing to the next modeller, and occasionally
actively harmful:

- **Cardinality identical to the base resource** - do not restate it
  (`modelling-guidelines.md` §4, PR #144).
- **The same rules written twice** in one profile, lines apart (PR #167).
- **A binding restated in `^short`** when the publisher already renders it
  (PR #87).
- **An invariant copied from the base spec.** A constraint duplicating
  `cnl-1` from CanonicalResource is already applied by the base (PR #144).
- **Restated `definition[x]` choice types broke validation** - identical to base
  R5, but restating them as choice-type slices made the validator reject
  `definitionCanonical` with "allows for the type uri but found type canonical"
  (PR #236).

**PRs:** #87, #144, #167, #218, #236

---

## 10. The wrong FHIR element or shape

The finding that needs the most FHIR knowledge:

- **`PlanDefinition.type` vs `useContext`.** Immunization schedule category was
  modelled as `type`, but `type` is "a high-level category that distinguishes the
  kinds of systems that would be interested in the plan definition". `useContext`
  is the right home, and it makes the plans searchable with
  `PlanDefinition?context-type-value=topic$...` (PR #236).
- **An extension where an existing element suffices.** INN codes were proposed as
  an extension; INN and ATC are already distinguishable by `system` (PR #184).
- **The link pointing the wrong way.** The catalogue reference belonged on
  HealthcareService (many per-organisation offerings) pointing to the one
  ObservationDefinition entry, not the reverse (PR #214).
- **Cardinality narrower than the source system.** MIS2 permits several service
  group types; the profile allowed one (PR #100).
- **A code system entry that is not really a type of the thing.** A generic
  "other" lab report code should be handled by putting the source system's own
  code in `coding` with its own `system`, and the original label in `text` -
  keeping the source code mappable later - rather than minting a national
  catch-all (PR #87).

Also check for **standard extensions before accepting a custom one**:
<https://hl7.org/fhir/extensions/> and
<https://packages2.fhir.org/xig?type=ext>.

**PRs:** #87, #100, #184, #214, #236

---

## 11. Naming

- **Do not spend a generic name on a narrow profile.** `UZCoreTask` was proposed
  for the state-insurance referral approval chain alone. That blocks a true base
  Task profile later and the canonical URL gets baked into downstream systems
  once published - renamed `UZCoreReferralApprovalTask` (PR #210).
- **Invariants** are `uzcore-[abbrev]-[n]`, e.g. `uzcore-imrec-1` (PR #134).
- **CodeSystem ids carry the resource prefix**, e.g. `medicationdispense-` (PR #216).
- **Titles and descriptions align with sibling artifacts** - one-word title,
  description phrased like its neighbours (PR #216).
- **Profiles and Extensions need no `^url`** - SUSHI generates it. Only
  terminology artifacts need one, because they live on `terminology.dhp.uz`
  (PR #144).
- **Terminology canonicals use `https://terminology.dhp.uz/fhir/core/...`**, not
  `https://dhp.uz/...` (PR #130, #134).

**PRs:** #130, #134, #144, #210, #216

---

## 12. Missing documentation

- **A new identifier needs a NamingSystem** explaining how it works - see the
  rendered `NamingSystem-uzb-hrm-argos.html` for the pattern (PR #167).
- **Explain why we invented our own** rather than reusing something that existed,
  so implementers understand the decision (PR #209).
- **A profile's Description says what it is used for**, like its siblings
  (PR #144).
- **A ConceptMap says whether its mapping list is complete** or will grow
  (PR #140).
- **Keep descriptions concise** (PR #143).
- **The changelog describes changes since the last release.** If the artifact
  is new under `### In development`, later edits to it belong in its *Added*
  entry; a *Changed*, *Removed* or *Breaking changes* entry about something no
  release has shipped reads as a break implementers never had (integrations
  PR #154: a rework of its own unreleased deferral reason CodeSystem). Check the
  last tag with `git ls-tree -r --name-only <tag>` before accepting such an entry.

**PRs:** #140, #143, #144, #167, #209

---

## 13. Build and CI hygiene

- **Never edit `_genonce.sh`, `_genonce.bat`, `_updatePublisher.*` or
  `_build.*`.** They are overwritten on publisher update and the change is lost.
  Set `JAVA_TOOL_OPTIONS` instead (PR #185, #186). One exception: a deliberate
  `-Xmx10g` is kept in `_genonce.bat` because analysts cannot build without it -
  do not let it get removed (PR #201).
- **Suppressing a warning is not fixing it.** Adding to `ignoreWarnings.txt`
  needs a reason. Where the publisher is buggy but will be fixed, keep validation
  on and wait, rather than dropping validation permanently - it never gets turned
  back on. Where it is our problem, fix it (PR #141).
- CI allows 0 errors and 0 warnings. `ignoreWarnings.txt` matching is
  `%foo%` contains, `foo%` startsWith, `%foo` endsWith, `foo` exact - no regex.

**PRs:** #141, #185, #186, #201

---

## 14. Code semantics must not drift

An existing code's meaning cannot be changed once published - a discharge
disposition code that meant "died" cannot be repurposed. Mint a new code
(PR #125).

Related: check new codes are not duplicates of existing ones in the same system,
and consider whether a hierarchy is warranted - if disability and military
service both imply a benefit category, that category can be their parent
(PR #125). Hierarchical CodeSystems must keep parent and child code namespaces
separate; child codes may not embed the parent code
(`modelling-guidelines.md` §5.1).

**PRs:** #125

---

## 15. Repository hygiene

- **Deleted files do not belong in `input/manual-fsh/`.** Git history has them;
  `manual-fsh` is for large pre-generated CodeSystems, not for deprecated files
  (PR #132).
- **Aliases are alphabetical**, and unrelated aliases should not be reused
  because they happen to have the right URL shape (PR #144).
- **CodeSystems over 100 codes** get pre-generated into `input/vocabulary/` with
  the FSH source moved to `input/manual-fsh/`, otherwise every SUSHI build slows
  down (`modelling-guidelines.md` §5.1).
- **Stray files** committed by accident - CSVs, unrelated terminology diffs -
  should be removed (PR #130, #218).

**PRs:** #130, #132, #144, #218

---

## 16. Process

- **Branch from `main`**, not from another feature branch, or the PR shows a long
  list of unrelated commits (PR #145).
- **Empty PRs** - check the Files Changed tab before reviewing (PR #240).
- **Draft while errors remain**; ready for review when CI is green (PR #136).
- **Remove `team-work-required`** once feedback is addressed (PR #87).
- **Check for duplicate PRs** covering the same ground (PR #141 vs #118).
- **A blocking question and a non-blocking question are different things** - say
  which one you are asking, so the author knows whether to wait (PR #141).
