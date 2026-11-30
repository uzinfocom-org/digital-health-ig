---
name: create-dhp-pr
description: Open a pull request to the UZ Core FHIR IG. Before the PR is created, applies the mechanical fixes from modelling-guidelines.md and terminology-quality-checklist.md to everything the branch adds or changes, runs the repo's checks and the build, adds the changelog entries, then pushes and opens the PR with gh. Use when asked to create, open, submit or raise a PR, or to get a branch ready for review.
---

# Creating a UZ Core IG pull request

A PR goes up only after the branch follows the modelling guidelines and the
terminology quality checklist wherever a rule has exactly one right answer.
Those fixes are applied here, before `gh pr create`, not left for review.

Work through the stages in order.

## Stage 1 - Scope

The branch must come off an up-to-date `main`. If you are on `main`, create a
branch first. Then list what the branch changes, including uncommitted and
untracked work:

```bash
git fetch origin
git diff --stat "$(git merge-base origin/main HEAD)"
git ls-files --others --exclude-standard -- input/
```

If the diff carries commits that are not yours, the branch came off another
feature branch: rebase it onto `origin/main` before going further.

Every fix below applies only to artifacts, concepts and pages the branch adds or
changes. Do not rework untouched files, and do not touch `input/excel/` or any
`.csv`/`.xlsx`/`.xls` file.

Find out what is already released, because released identifiers must not change:

```bash
LAST=$(git tag --sort=-v:refname | grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' | head -1)
git show "$LAST:<path>"   # the released version of a file
```

Never change the canonical URL, `Id`, name or concept code of an artifact that is
in `$LAST`, and leave the "existing exceptions - do not fix" list in
modelling-guidelines.md section 2.2 alone. Anything added after `$LAST` can still
be renamed freely.

## Stage 2 - Read the rules

Load the `uz-modelling-guidelines` skill and read `modelling-guidelines.en.md`
(or the Russian `modelling-guidelines.md`) in full, then
`terminology-quality-checklist.en.md`. The list in stage 3 tells you what to look
for; the guidelines are the authority when the two seem to differ.

## Stage 3 - Apply the mechanical fixes

A fix is mechanical when the rule leaves one right answer and applying it does
not change what the model means. Apply each of these to what the branch adds or
changes.

Naming (guidelines 2.2-2.7):
- Profile `UZCore[Resource]`, `Id: uz-core-[resource]` with the resource name as
  one lowercase word, `Title: "UZ Core [Resource]"`, `Description: "Uzbekistan
  Core [Resource] profile, used to ..."` with the resource name in CamelCase as
  FHIR writes it.
- File names `UZCore[Resource].fsh`, `[Purpose]CS.fsh`, `[Purpose]VS.fsh`
  (rename with `git mv`). Extensions go in `Extensions.fsh`, aliases in
  `Aliases.fsh`.
- Extension `Id` in kebab-case, `Title` in Title Case, a `Context:` line.
- Invariant keys `uzcore-[resource-abbreviation]-[n]` or
  `uzcore-[extension-purpose]-[n]`.
- SearchParameter `Id: uz-core-[resource]-[parameter]`, `name` in PascalCase with
  the `UZ` prefix.
- Slice names in lowerCamelCase; `^slicing.rules = #open` unless closing it is
  the point.

Canonical URLs and identifiers (2.4, 2.8):
- Our canonicals use `https://`. Profiles and extensions live on `dhp.uz`,
  CodeSystems, ValueSets and ConceptMaps on `terminology.dhp.uz`.
- Drop a hand-written `^url` on a Profile or Extension: SUSHI generates it from
  `sushi-config.yaml`.
- Every `Identifier` has a `system`. In a profile slice that is `system 1..1`
  plus a fixed `system = ...`; in examples it is always populated. Reuse existing
  systems, for example the PINFL is always `https://dhp.uz/fhir/core/sid/pid/uz/ni`.

Profile rules (4):
- Remove a cardinality that equals the base resource's. Check the base
  StructureDefinition, do not guess.
- Every `from ...` binding states its strength. Where one is missing SUSHI
  applies `required`, so writing `(required)` changes nothing, but mention it to
  the user so the author confirms the strength.
- `only Reference(...)` and `only Canonical(...)` name the UZ Core profile when
  one exists (`UZCorePatient`, not `Patient`).

Terminology (5):
- Only supplements carry `^version`, in SemVer, encoding the release they
  translate: `2026-01` -> `2026.1.0`, `20210222` -> `2021.2.22`, `2.82` ->
  `2.82.0`, `2025` -> `2025.0.0`. Remove `^version` from original CodeSystems
  and ValueSets.
- Supplements insert `SupplementCodeSystem` or `SupplementCodeSystemDraft`;
  original CodeSystems insert `OriginalCodeSystem` or `OriginalCodeSystemDraft`.
- An original CodeSystem's displays are Uzbek with `ru` and `en` designations; a
  supplement keeps the base English display and adds `ru` and `uz`.
- A ValueSet that includes codes a supplement translates carries the
  `$valueset-supplement` extension pointing at it, and includes from the original
  system, not from the supplement.
- Titles and descriptions: supplement `"[Concept] translations"` /
  `"[Concept] supplement with translations in Uzbek and Russian"`, ValueSet
  `"[Concept]"` / `"[Concepts in plural]"`. Sentence case, no artifact type in the
  Title (`CS`, `VS`, `Code System`, `Value Set`), no list of codes in the
  Description.
- Hierarchies use the `parent` property with
  `uri = "http://hl7.org/fhir/concept-properties#parent"` and `type = #code`. In a
  new CodeSystem, child codes do not embed their parent's code.
- Concepts follow checklist rules 2.2, 2.3 and 2.8: every concept has a display
  or designation, at most one preferred term per language, and no leading,
  trailing or double spaces or control characters in codes and terms. Run
  `scripts/check-concepts.py` from this skill (stage 4) and fix every error it
  reports for the CodeSystems the branch touches. Its warnings (shared terms,
  `@ $ # \` characters) are often legitimate: fix the obvious slips, such as a
  backslash where a slash was meant, and leave the rest.
- Aliases: use the alias from `Aliases.fsh` instead of a literal URL that has
  one, keep `Aliases.fsh` in alphabetical order, and remove duplicates and the
  aliases this branch left unused.

Examples (5.6):
- Every new profile has at least one `Usage: #example` instance named
  `example-[descriptive-name]`, titled `"Example [Profile Title] - [Scenario]"`,
  with an English Description and `* language = #uz`.

Profile pages (5.7):
- A new profile has `StructureDefinition-<id>-intro.md` and `-notes.md` in
  `input/pagecontent/`, and RU and UZ copies under
  `input/translations/{ru,uz}/pagecontent/` with the machine translation banner
  and explicit `{#quick-start}`, `{#finding}`, `{#identifier-slices}` anchors.
- Lines in code blocks stay under ~120 characters.
- Every JSON example in an intro validates against its profile (command in
  `AGENTS.md`).
- The notes end with the CapabilityStatement line from 5.7. After touching one,
  run `scripts/sync-capability-anchors.sh` so the anchor matches the resource's
  position.

Language (6):
- FSH text metadata (`Title`, `Description`, `^short`, `^definition`,
  `^description`) is English. Russian or Uzbek text there moves to the `.po`
  files under `input/translations/{ru,uz}/`; designations inside CodeSystems are
  the exception.

Changelog (`AGENTS.md`):
- An entry in all three changelogs under `### In development`, at its sorted
  place within the category. For an artifact added under *In development*, update
  its *Added* entry instead of adding a *Changed* one.

Files:
- Keep each file's existing line endings, and add nothing to the repository root.

Judgement items are not mechanical: do not change them, list them for the user
at the end. They include choosing a binding strength, replacing a local code
where a standard one may exist, whether a profile or extension should exist at
all, re-slicing a repeating coded element, replacing an invariant with a profile
constraint, recoding a published hierarchy, a ValueSet or CodeSystem nothing
uses (bind it or drop it), a translation that may be wrong, and example content
that would need invented clinical data.

## Stage 4 - Check

Run the review skill's checks against `main`. Fix every confirmed hit of checks
1-5, 10 and 13; hits of checks 6-8, 11 and 12 go on the judgement list, and
check 9 only asks you to justify each binding:

```bash
.claude/skills/review-dhp-pr/scripts/pr-checks.sh
```

Build the IG with `scripts/_genonce.sh`, then run the CI checks on the result:

```bash
python3 .github/scripts/check_artifact_versions.py
python3 .github/scripts/check_terminology_titles.py
scripts/lint-changelog-links.sh
python3 .claude/skills/create-dhp-pr/scripts/check-concepts.py <CodeSystem-id> ...
```

Pass `check-concepts.py` the ids of the CodeSystems the branch adds or changes;
without ids it checks every CodeSystem in the IG, which reports problems that are
not this branch's.

CI blocks the PR unless `output/qa.html` shows 0 errors and 0 warnings. Fix what
the build reports rather than adding lines to `input/ignoreWarnings.txt`. If a
fix changes the build result, build again.

## Stage 5 - Open the PR

Commit the fixes with a short message, push with tracking, and open the PR
against `main`:

```bash
git push -u origin HEAD
gh pr create --base main --title "<what changes, under 70 characters>" --body "<one or two sentences: what and why>"
```

Keep the description to one or two sentences. Link a related issue if there is
one.

Then tell the user what you fixed in stage 3, the judgement items you left, and
the PR link.
