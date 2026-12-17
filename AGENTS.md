# Uzbekistan Digital Health Platform FHIR Implementation Guide

## Modelling guidelines (required reading)

Before creating or modifying any FHIR profile, extension, value set, code system, naming system, instance, or other modelling artifact, you MUST read `modelling-guidelines.md` in full and follow it. It defines the naming conventions, canonical URL patterns, identifier systems, cardinality rules, binding strengths, slicing patterns, terminology and versioning rules, and structural conventions every artifact must follow.

Keep `modelling-guidelines.md` (Russian) and `modelling-guidelines.en.md` (English) in sync: change both in the same commit.

## Opening a pull request

Before opening a pull request, follow `.claude/skills/create-dhp-pr/SKILL.md`: it applies the mechanical fixes from the modelling guidelines and the terminology quality checklist to what the branch changes, runs the checks and the build, and then opens the PR.

## Build Commands
- **Full build**: `scripts/_build.sh` or `scripts/_genonce.sh` (main build command)
- **Offline build**: `scripts/_build.sh notx` (build without terminology server)
- **Update publisher**: `scripts/_build.sh update` (download latest IG publisher)
- **Jekyll build**: `scripts/_build.sh jekyll` (build static site only)
- **Clean**: `scripts/_build.sh clean` (remove temp directories)
- **Test**: No specific test framework - validation happens during build
- Scripts live in `scripts/` and run from the repository root. Don't commit scripts or programs to the root folder: IG Publisher 3.0.6+ reports them as an error

## Code Style & Conventions
- **FSH files**: Most are located in `input/fsh/` with extra-large codesystems in `input/manual-fsh/`
- **Vocabulary**: Pre-rendered extra-large codesystems are stored in `input/vocabulary/`
- **Content**: Markdown pages in `input/pagecontent/`
  - The `StructureDefinition-*-intro.md` fragments embed hand-written JSON examples that the IG build does **not** validate. Whenever you add or change one, validate it with the FHIR IG validator against the profile in its `meta.profile` (e.g. `java -jar input-cache/validator_cli.jar example.json -version 5.0.0 -ig . -profile <canonical-url>`) and fix any errors before committing.
  - Pages and artifact texts are read by implementers, who see the published JSON and XML, not the FSH sources: don't mention FSH in them (write "the complete examples are...", not "the complete FSH examples are...").
- **Changelog**: add entries under `### In development` in all three changelogs (`input/pagecontent/changelog.md` and `input/translations/{ru,uz}/pagecontent/changelog.md`). Within each `####` category, keep entries in alphabetical order by their visible text (ignore link brackets; Latin before Cyrillic), each language sorted on its own. Insert a new entry at its sorted place rather than at the end: entries that concurrent PRs add at the same spot conflict on GitHub. The changelog describes changes since the last release: when an artifact was added under *In development*, later changes to it update its *Added* entry rather than getting a *Changed*, *Removed* or *Breaking changes* entry of their own.
- **Canonical base**: `http://dhp.uz` and `https://terminology.dhp.uz` for terminologies
- **ID pattern**: Use lowercase with hyphens (e.g., `dhp`)
