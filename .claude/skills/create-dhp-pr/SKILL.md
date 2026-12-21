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

Read `modelling-guidelines.en.md` (or the Russian `modelling-guidelines.md`) in
full, then `terminology-quality-checklist.en.md`.

## Stage 3 - Apply the mechanical fixes

Go through what the branch adds or changes against every rule in both documents
and in `AGENTS.md`, and fix each violation that is mechanical: the rule leaves
one right answer and applying it does not change what the model means.

A few fixes need more than the rule says:
- For checklist rules 2.2, 2.3, 2.4 and 2.8, run `scripts/check-concepts.py`
  from this skill (stage 4) and fix every error it reports on a concept the
  branch adds or changes. Its warnings are often legitimate (a shared term, a
  `#` in a LOINC-style name) or need a translation (a concept with no term in
  the CodeSystem's language): fix the obvious slips, such as a backslash where a
  slash was meant, and list the rest as judgement items.
- After touching a CapabilityStatement link in a notes page, run
  `scripts/sync-capability-anchors.sh`.
- Keep each file's existing line endings.

Judgement items are not mechanical: do not change them, list them for the user
at the end. They include changing a binding strength the author set, replacing a local code
where a standard one may exist, whether a profile or extension should exist at
all, re-slicing a repeating coded element, replacing an invariant with a profile
constraint, recoding a published hierarchy, a ValueSet or CodeSystem nothing
uses (bind it or drop it), a translation that may be wrong, and example content
that would need invented clinical data.

## Stage 4 - Check

Run the `review-dhp-pr` skill's checks against the `origin/main` you fetched in
stage 1. Fix every confirmed hit of checks 1-5, 10 and 13; hits of checks 6-8,
11 and 12 go on the judgement list, and check 9 only asks you to justify each
binding:

```bash
.claude/skills/review-dhp-pr/scripts/pr-checks.sh origin/main
```

Build the IG with `scripts/_genonce.sh`, then run the CI checks on the result:

```bash
python3 .github/scripts/check_artifact_versions.py
python3 .github/scripts/check_terminology_titles.py
scripts/lint-changelog-links.sh
python3 .claude/skills/create-dhp-pr/scripts/check-concepts.py <CodeSystem-id> ...
```

Pass `check-concepts.py` the ids of the CodeSystems the branch adds or changes;
without ids it checks every CodeSystem in the IG. It reports every concept
in a CodeSystem, including ones the branch did not touch, so fix only those
the branch adds or changes. If you change the script, run
`python3 .claude/skills/create-dhp-pr/tests/test_check_concepts.py`.

CI blocks the PR unless `output/qa.html` shows 0 errors and 0 warnings. Fix what
the build reports rather than adding lines to `input/ignoreWarnings.txt`. If a
fix changes the build result, build again.

## Stage 5 - Open the PR

Commit the fixes with a short message, push with tracking, and open the PR
against `main`:

```bash
git push -u origin HEAD
gh pr create --base main --title "<what changes, under 70 characters>" --body "<one or two sentences: what and why>

Checked: <what was done>"
```

Keep the description to one or two sentences. Link a related issue if there is
one.

End the description with a "Checked:" line, a sentence or two on what this
run actually did, so the maintainer can see it on the PR: the guideline
sections whose fixes were applied, the `pr-checks.sh` result, the build's QA
counts, the CI scripts run, and the "What I did" note from `review-dhp-pr` if
that skill was run too. For example: "Checked: applied §3 and §5.7 fixes,
pr-checks.sh clean, build 0 errors 0 warnings, CI scripts clean,
review-dhp-pr walked §5.1 and §5.7 and compared the notes with Location."
Name only what was done, and say what was skipped and why.

Then tell the user what you fixed in stage 3, the judgement items you left, and
the PR link.
