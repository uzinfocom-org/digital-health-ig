---
name: review-dhp-pr
description: Review a pull request to the UZ Core FHIR IG the way the maintainer does - terminology bindings, reference targets, dangling artifacts, translations, example realism, and the domain questions worth asking, and whether a change repeats a kind of breaking change already shipped in a past release. Use when asked to review a PR, review a branch, or check contributions to this IG before merging.
---

# Reviewing a UZ Core IG pull request

This skill encodes the review the maintainer actually performs on contributions to
this IG, derived from the feedback given on ~40 merged and closed PRs.

The single most important thing to understand: **most defects here are not FSH
syntax errors.** SUSHI and the IG Publisher already catch those, and CI blocks the
PR at 0 errors / 0 warnings. What CI cannot catch, and what nearly every review
comment in this repo is about, is whether the *modelling decision* is right:

- Is this binding strength telling implementers the truth?
- Does this artifact duplicate something that already exists, here or in an
  international standard?
- Does the example describe something that could actually happen to a patient?
- Does this reflect how the thing works in Uzbekistan today?

Work through the four stages below in order. Do not skip stage 3 - it is where the
majority of real findings come from, and it is the part no linter can do.

## Stage 1 - Establish scope

**A PR:**

```bash
gh pr view <N> --json title,body,author,headRefName,baseRefName,labels,isDraft
gh pr diff <N>
gh pr checkout <N>
```

**Local work, no PR** (your own branch before pushing, or uncommitted edits):
review the current checkout against `main` (or the base you were given). The
scope is everything since the branch left the base, *including* uncommitted and
untracked files:

```bash
git diff "$(git merge-base main HEAD)"
git ls-files --others --exclude-standard -- input/
```

Skip the PR-only checks below (labels, draft state, author's language). If the
checkout is not on a branch of its own, say what you are reviewing first.

Then read the diff in full. If the PR touches more than ~5 FSH files, read each
changed file whole rather than only the hunks - several past findings (duplicate
rules, restated cardinalities, contradictions between sibling profiles) are only
visible with the surrounding context.

Check these before anything else, because they end the review early:

- **Empty PR.** If the diff is empty the branch was pushed without the work, or
  branched off the wrong base. Say so and stop (PR #240).
- **Wrong base.** A commit list full of unrelated commits means the branch came
  off another feature branch. Ask them to branch from `main` (PR #145).
- **Draft-worthy.** If CI is red on errors the author still has work to do; move
  it to draft and ask for a ping when ready rather than reviewing line by line
  (PR #136).
- **Labels.** `team-work-required` means feedback is pending on the author;
  `expert-review-required` means it is waiting on the maintainer. Ask the author
  to drop `team-work-required` when they have addressed the feedback (PR #87).

Read `modelling-guidelines.en.md` (or the Russian `modelling-guidelines.md`)
before stage 2 - it carries the naming, canonical URL, cardinality, binding,
slicing and versioning rules the PR is supposed to follow, and this skill
deliberately does not restate them.

## Stage 2 - Mechanical checks

```bash
.claude/skills/review-dhp-pr/scripts/pr-checks.sh                # vs main
.claude/skills/review-dhp-pr/scripts/pr-checks.sh origin/main    # vs another base
```

It diffs the working tree against the merge-base with the base, so uncommitted
edits and untracked files are checked too - the same run works for a checked-out
PR and for local work. Untracked files under `.claude/` are ignored.

13 checks, each derived from a real past finding and each naming the PR that
motivated it: canonical domains, hand-written `^url`, non-SemVer versions,
non-English prose in FSH, dangling ValueSets and CodeSystems, identical ru/uz
designations, every binding the PR touches, base-resource reference targets,
edited wrapper scripts, `ignoreWarnings.txt` relaxations, and CRLF line endings.

Every hit is a hint. Open the file and confirm before writing a comment - the
script deliberately over-reports rather than miss things.

Findings are reported as real `file:line`, on stdout, one per violation.
Exit status is `0` when nothing was found, `1` when a violation check hit, and
`2` when the base branch does not exist. Check 9 is advisory - it prompts rather
than accuses, fires on most healthy PRs, and never sets exit `1`.

**CSV and Excel files are out of scope.** Anything under `input/excel/` or ending
in `.csv`/`.xlsx`/`.xls` is filtered out before any check runs, and is not listed
in the scope section either. The analytics team owns those files; the maintainer
does not review them. This holds for stage 3 as well - do not comment on their
contents, encoding, line endings, or whether they were updated alongside the FSH,
and do not treat an Excel-only PR as an empty one.

If you change the script, run its tests:

```bash
.claude/skills/review-dhp-pr/tests/run-tests.sh
```

57 fixture cases in an isolated git worktree - your working tree, branch and
index are untouched. Nine are regression tests for bugs that shipped in this
script: findings truncated to one of forty, findings written to stderr, a crash
on newly-added files, an empty pathspec that made FSH-only checks scan the whole
diff, pre-existing lines reported in merely-touched files, CRLF names that never
matched, paths containing a space or non-ASCII characters (which git pads or
quotes in the diff header), and a literal TAB inside an added line - each of the
last three shifted or truncated a field so that checks reported clean. The
ninth is the opposite failure: checks 6 and 7 matched artifacts only by NAME,
so a ValueSet correctly bound by id (`from gender-other-vs`, the commoner style
here) was reported as dangling - a wrong comment aimed at a contributor. Five
more cover local review: the script once diffed commits only, so uncommitted and
untracked work went unchecked and a violation below uncommitted lines was missed
entirely. Add a case whenever you add a check.

The harness runs with `pipefail` and the script now exits non-zero on findings,
so `run_all | grep -q ...` fails even when grep matches. Capture output into a
variable first and assert with the `has` / `sect_of` helpers.

**If you write ad-hoc greps of your own, mind three traps in this repo.** Some
shells alias `grep` to ugrep, which errors on `\b` inside an alternation - use
`/usr/bin/grep`. 61 of the FSH files are CRLF, so any artifact
name harvested from a file carries a trailing `\r` and every later comparison
silently misses - strip it with `tr -d '\r'`. And `Aliases.fsh` and
`LabCodesCM.fsh` contain literal tabs, so never use TAB as a field separator
over FSH content. All three have produced confidently wrong answers before.

## Stage 3 - Judgement review

Read `references/feedback-taxonomy.md` and work through it. It has 17 categories
covering everything the maintainer has raised, each with the real examples and,
more usefully, **the question to ask**. Bindings, duplicated terminology, example
realism and "how does this actually work in Uzbekistan" are the four that recur
most and produce the highest-value findings.

Then read `references/breaking-change-history.md`. It lists every breaking change
UZ Core and the integrations guide have shipped, grouped into 16 kinds, each with
the question that would have caught it. Use it in both directions:

- For every artifact the PR adds, ask the "when it is added" questions of the
  kinds that apply. Most past breaks went in at first publication - a scope in a
  profile id, a local code SNOMED CT already had, a non-SemVer version - and only
  cost implementers a release or two later.
- For every change to an artifact that is already in a release, compare against
  the latest tag, not `main` (the file shows how). If the change is breaking, hold
  it to the transition rules at the end of that file, and treat a repeat of a past
  kind as a finding even when CI is green.

Consult a terminology server when a code or mapping is in question - any
SNOMED CT or LOINC search agent or MCP server this session has, or
`$lookup`/`$expand` on `https://tx.fhir.org/r5` directly. Several past findings
were wrong SNOMED hierarchies and codes that already existed in CVX or SNOMED.

If this session has the FSH reviewer agents below, launch them alongside your
own stage 3 pass, in parallel (one message, several Agent calls), each given
the changed `.fsh` paths, the base they were diffed against, and the FHIR
version from `sushi-config.yaml`:

- `fsh-modelling-guidelines-reviewer` - give it `modelling-guidelines.md`.
- `fsh-best-practices-reviewer` - always.
- `fsh-qa-issues-checker` - only when `output/qa.json` is newer than the newest
  changed FSH file; otherwise its report describes another build.
- **Not** `fsh-csv-fidelity-checker` - CSV and Excel are out of scope here (stage 2).

Tell every agent, in its prompt, that files under `input/excel/` and any
`.csv`/`.xlsx`/`.xls` are out of scope - not to be reviewed, cited as stale, or
asked to be updated - and that a past change shipped the same way is not a
precedent: `references/breaking-change-history.md` lists what not to repeat.
Agents left uninstructed have done both.

They complement this stage; they do not replace it, because they do not know the
domain history in `references/feedback-taxonomy.md`. Treat their output like the
stage 2 script's: hints to confirm in the file before they become review comments.

## Stage 4 - Write the review

Tone matters here: the contributors are analysts and modellers who are learning
FHIR, not FHIR experts, and the review style is deliberately explanatory rather
than terse.

The essentials:

- **Explain why, always.** A bare "change this to extensible" teaches nothing.
  Say what breaks for implementers if it stays as is.
- **Link the authority** - `modelling-guidelines.md`, the FHIR spec page, or the
  rendered IG page - rather than asserting the rule.
- **Use ```suggestion blocks** for anything one line long, so the author can
  click to accept.
- **Ask, do not assert, on domain matters.** The author usually knows the
  Uzbek healthcare reality better; the reviewer knows FHIR. Questions like
  "does the immunization system actually issue a business identifier per dose?"
  surfaced several real modelling errors.
- **Match the author's language.** Reply in Russian to Russian-speaking authors,
  English to English-speaking ones. Check their PR description and past comments.
- **Breaking changes need a changelog entry.** If a breaking change survives the
  review, the PR adds a `#### Breaking changes` entry in en/ru/uz saying what
  implementers must change, with an old-to-new table. Name the past release that
  broke the same way, so the author sees it is a pattern and not a one-off.
- **Say what is good.** Approvals in this repo carry real praise, and trivial
  findings are explicitly labelled trivial so the author knows the PR is close.

Deliver the review as a written summary by default. Only post to GitHub - via
`gh pr review` / `gh pr comment` - if the user explicitly asks you to, since
posting is outward-facing and hard to retract.

If a finding is genuinely trivial (a typo, a stale alias, a version bump) the
maintainer's habit is to fix it directly on the branch and note that in the
review rather than send it back. Do this only when asked to; otherwise list such
items under a "trivial, happy to fix these myself" heading.

End the review with a short "What I did" note, a few lines naming what each
stage actually covered, so the maintainer can see how deep the review went.
Name the stage 2 result, which guideline sections and taxonomy categories you
checked, which agents you ran, which codes you looked up and which existing
pages you compared against, for example: "Stage 2: pr-checks.sh clean. Stage 3:
walked guidelines §5.1 and §5.7, compared the notes with Location, looked up
the two care-team-status codes, ran the guidelines reviewer agent." Leave out
what you skipped rather than claiming it, and say why if a stage was skipped.
