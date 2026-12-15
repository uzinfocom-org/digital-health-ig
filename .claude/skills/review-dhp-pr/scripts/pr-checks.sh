#!/usr/bin/env bash
#
# Mechanical pre-checks for UZ Core IG pull requests.
#
# Usage:  .claude/skills/review-dhp-pr/scripts/pr-checks.sh [base-branch]
# Tests:  .claude/skills/review-dhp-pr/tests/run-tests.sh
#
# Every hit is a *hint*, not a verdict - open the file and confirm before
# writing a review comment. Each check names the past PR that motivated it.
#
# Design rules, each of which exists because breaking it produced a silent bug:
#
#   * Every check reports only on lines THIS PR ADDS. Reporting pre-existing
#     lines in a merely-touched file means reviewing someone for code they
#     did not write.
#   * Findings go to stdout and carry a real file:line, never a diff offset.
#   * No `... | grep -q .` to test for output - grep exits on first read and
#     SIGPIPEs the producer, which silently truncated checks 3 and 8 to a
#     single finding out of 40.
#   * Some shells alias `grep` to ugrep, which errors on `\b` inside an
#     alternation, so GNU grep is pinned below.
#   * Several FSH files use CRLF, so anything harvested from a file gets
#     `tr -d '\r'` or later comparisons silently miss.
#   * git appends a trailing TAB to the `+++ b/path` header when the path
#     contains a space, which shifted every downstream TSV field and made the
#     FSH checks report clean. The filename is right-trimmed below.
#   * git also wraps the path in quotes and octal-escapes it when it contains
#     non-ASCII (`+++ "b/input/fsh/\320\242.fsh"`), same silent-clean result.
#     `core.quotepath=false` plus quote-stripping keeps paths usable - this is
#     a Uzbek/Russian IG, so Cyrillic filenames are not far-fetched.
#   * Records use SOH (\001) as the field separator, not TAB: two FSH files in
#     this repo contain literal tabs, and a tab in an added line truncated the
#     content field so every content-matching check silently missed it.
#   * The diff runs from the merge-base to the WORKING TREE, not BASE...HEAD,
#     and untracked files count as wholly added. The checks read contents from
#     disk, so a commits-only diff skipped uncommitted work and gave line
#     numbers that no longer matched the file in a local review.
#   * LC_ALL=C pins byte semantics: check 5's octal range is a *byte* range
#     under mawk but would become a character range under gawk in a UTF-8
#     locale, where it would stop matching Cyrillic entirely.
#
# Exit status: 1 if any violation check produced a hit, else 0. Check 9 is
# advisory - it fires on most healthy PRs by design and does not affect it.
#
# CSV and Excel files under input/excel/ are out of scope by maintainer
# instruction and are filtered out of CHANGED below, so they appear in no check.

set -uo pipefail
export LC_ALL=C
cd "$(git rev-parse --show-toplevel)"

BASE="${1:-main}"
GREP=/usr/bin/grep
[ -x "$GREP" ] || GREP=$(command -v grep)

if ! git rev-parse --verify --quiet "$BASE^{commit}" >/dev/null; then
  printf 'Base "%s" is not a commit or branch in this repository.\n' "$BASE" >&2
  printf 'Pass a valid base, e.g. main, or fetch it first.\n' >&2
  exit 2
fi

MB=$(git merge-base "$BASE" HEAD 2>/dev/null) || {
  printf 'No merge-base between "%s" and HEAD.\n' "$BASE" >&2
  exit 2
}

mapfile -t ALL_FSH < <(find input/fsh input/manual-fsh -name '*.fsh' 2>/dev/null)
# grep with zero file arguments reads stdin and hangs; keep the array non-empty.
[ "${#ALL_FSH[@]}" -eq 0 ] && ALL_FSH=(/dev/null)

TMPDIR_SELF=$(mktemp -d)
trap 'rm -rf "$TMPDIR_SELF"' EXIT
ADDED_IDX="$TMPDIR_SELF/added.idx"
FOUND_FLAG="$TMPDIR_SELF/found"

hdr()  { printf '\n== %s\n' "$1"; }
none() { printf '   (clean)\n'; }

# CHANGED_ALL is the raw diff, used only to tell an empty PR apart from one that
# touches nothing but ignored files. CHANGED is what every check sees.
# Untracked files under .claude/ are local agent tooling, never IG content.
mapfile -t UNTRACKED < <(git -c core.quotepath=false ls-files --others --exclude-standard 2>/dev/null | "$GREP" -v '^\.claude/' || true)
declare -A IS_UNTRACKED=()
for p in "${UNTRACKED[@]}"; do IS_UNTRACKED[$p]=1; done
mapfile -t CHANGED_ALL < <({ git -c core.quotepath=false diff --name-only "$MB"; printf '%s\n' "${UNTRACKED[@]}"; } 2>/dev/null | "$GREP" -v '^$' | sort -u)
IGNORED_RE='^input/excel/|\.(csv|xlsx|xls)$'
mapfile -t CHANGED < <(printf '%s\n' "${CHANGED_ALL[@]}" | "$GREP" -vE "$IGNORED_RE" || true)
mapfile -t CHANGED_FSH < <(printf '%s\n' "${CHANGED[@]}" | "$GREP" '\.fsh$' || true)

# Emits, for every line this PR adds:  path <TAB> line-number <TAB> content
# Returns nothing when given no paths - an empty pathspec makes `git diff --`
# match the WHOLE tree, which leaked markdown into the FSH-only checks.
added_lines() {
  [ "$#" -eq 0 ] && return 0
  [ -n "${1:-}" ] || return 0
  local p tracked=() new=()
  for p in "$@"; do
    if [ -n "${IS_UNTRACKED[$p]:-}" ]; then new+=("$p"); else tracked+=("$p"); fi
  done
  {
    [ "${#tracked[@]}" -gt 0 ] && git -c core.quotepath=false diff --unified=0 "$MB" -- "${tracked[@]}"
    for p in "${new[@]}"; do git -c core.quotepath=false diff --no-index --unified=0 /dev/null "$p"; done
  } 2>/dev/null | tr -d '\r' | awk '
    /^\+\+\+ / {
      file = substr($0, 5)
      # git pads the header with a trailing tab when the path contains a space
      sub(/[ \t]+$/, "", file)
      # ... and wraps it in quotes when it contains non-ASCII or escapes
      if (file ~ /^".*"$/) file = substr(file, 2, length(file) - 2)
      file = (file == "/dev/null") ? "" : substr(file, 3)
      next
    }
    /^@@/ {
      if (file == "") next
      plus = $3; sub(/^\+/, "", plus); split(plus, b, ","); ln = b[1]; next
    }
    /^\+/ { if (file != "") { printf "%s%c%s%c%s\n", file, 1, ln, 1, substr($0,2); ln++ } }
  '
}

# Filter added lines by a regex on the content field, formatted as file:line.
sel() { awk -F$'\001' -v re="$1" '$3 ~ re { printf "   %s:%s: %s\n", $1, $2, $3 }'; }

# Print captured output, or "(clean)" when empty. Never uses grep -q.
# Runs in a pipeline subshell, so "a finding happened" is recorded via a file.
report() {
  local out; out=$(cat)
  if [ -n "$out" ]; then printf '%s\n' "$out"; : > "$FOUND_FLAG"; else none; fi
}

# Same, but does not affect the exit status - for checks that prompt rather
# than accuse, and so fire on most healthy PRs.
advise() {
  local out; out=$(cat)
  if [ -n "$out" ]; then printf '%s\n' "$out"; else none; fi
}


# Resolve the `Id:` that follows a `<kind>: <name>` declaration, so checks can
# match bindings written by id as well as by name.
artifact_id() {
  local kind="$1" name="$2"
  awk -v kind="$kind" -v name="$name" '
    { sub(/\r$/, "") }
    # only the declaration of THIS artifact, not any declaration of its kind
    $0 ~ ("^" kind ":[ \t]*" name "[ \t]*$") { want = 1; next }
    want && /^Id:[ \t]/ { print $2; exit }
    want && /^(Profile|Extension|Instance|CodeSystem|ValueSet|ConceptMap|Logical|NamingSystem):/ { want = 0 }
  ' "${ALL_FSH[@]}" 2>/dev/null | head -1
}

###############################################################################
hdr "0. Scope"
if [ "${#CHANGED_ALL[@]}" -eq 0 ] || [ -z "${CHANGED_ALL[0]}" ]; then
  printf '   NO FILES CHANGED vs %s.\n' "$BASE"
  printf '   The PR is empty, or was branched off another feature branch instead\n'
  printf '   of main - both happened before (PR #240 empty, PR #145 wrong base).\n'
  exit 0
fi
skipped=$(printf '%s\n' "${CHANGED_ALL[@]}" | "$GREP" -cE "$IGNORED_RE" || true)
if [ "${#CHANGED[@]}" -eq 0 ] || [ -z "${CHANGED[0]}" ]; then
  printf '   Only CSV/Excel files changed (%s). Nothing to check.\n' "$skipped"
  exit 0
fi
printf '%s\n' "${CHANGED[@]}" | sed 's/^/   /'
[ "${skipped:-0}" -gt 0 ] && printf '   (%s CSV/Excel file(s) ignored)\n' "$skipped"

# Index of added FSH lines, for the checks that need whole-file context but must
# still only report on what the PR added.
added_lines "${CHANGED_FSH[@]}" | cut -d$'\001' -f1,2 > "$ADDED_IDX"

###############################################################################
hdr "1. Terminology artifacts on the wrong canonical domain (PR #130, #134)"
# CodeSystem / ValueSet / ConceptMap must be terminology.dhp.uz, not dhp.uz
added_lines "${CHANGED_FSH[@]}" \
  | sel '\^url = "https://dhp\.uz/fhir/core/(ValueSet|CodeSystem|ConceptMap)' | report

hdr "2. http:// instead of https:// in our own canonicals"
added_lines "${CHANGED_FSH[@]}" \
  | sel '\^url = "http://(dhp|terminology\.dhp)\.uz' | report

###############################################################################
hdr "3. Hand-written ^url on a Profile or Extension (PR #144)"
# SUSHI generates these from sushi-config.yaml. Only terminology artifacts need
# an explicit ^url, because they live on the terminology.dhp.uz domain.
# Needs whole-file context to know which artifact a ^url belongs to, so it walks
# the file but reports only lines present in ADDED_IDX.
for f in "${CHANGED_FSH[@]}"; do
  [ -n "$f" ] && [ -f "$f" ] || continue
  tr -d '\r' < "$f" | awk -v F="$f" -v IDX="$ADDED_IDX" -v SOH=$'\001' '
    BEGIN { while ((getline l < IDX) > 0) { split(l, p, SOH); add[p[1] SOH p[2]] = 1 } }
    /^(Profile|Extension|Instance|CodeSystem|ValueSet|ConceptMap|Logical|NamingSystem):/ { kind = $1 }
    / *\^url *=/ && (kind == "Profile:" || kind == "Extension:") &&
      ((F SOH FNR) in add) { printf "   %s:%s: %s\n", F, FNR, $0 }
  '
done | report

###############################################################################
hdr "4. Explicit ^version that is not SemVer (modelling-guidelines 5.1)"
# Only supplements carry an explicit version, and it must be MAJOR.MINOR.PATCH.
# 2026-01 -> 2026.1.0, 20210222 -> 2021.2.22, 2.82 -> 2.82.0, 2025 -> 2025.0.0
added_lines "${CHANGED_FSH[@]}" \
  | awk -F$'\001' '$3 ~ /\^version *= *"/ && $3 !~ /\^version *= *"[0-9]+\.[0-9]+\.[0-9]+"/ && $3 !~ /\{version\}/ \
      { printf "   %s:%s: %s\n", $1, $2, $3 }' | report

###############################################################################
hdr "5. Non-English prose in ^short / ^definition / ^description (PR #130)"
# FSH is English-only; ru/uz arrive via input/translations/*.po. Designations
# inside a CodeSystem are the one legitimate place for Cyrillic.
added_lines "${CHANGED_FSH[@]}" \
  | awk -F$'\001' '$3 ~ /(\^short|\^definition|\^description) *= *"/ && $3 ~ /[\300-\326\330-\337\340-\366\370-\377]/ && $3 !~ /designation/ \
      { printf "   %s:%s: %s\n", $1, $2, $3 }' | report

###############################################################################
hdr "6. ValueSets this PR adds that nothing binds to (PR #201, #169, #125)"
# Bindings in this repo are written EITHER by name (`from GenderOtherVS`) or by
# id (`from gender-other-vs`) - the id form is the more common one. Matching
# only the name reported correctly-wired ValueSets as dangling, which would send
# a reviewer to write a wrong comment.
while read -r vs; do
  [ -n "$vs" ] || continue
  id=$(artifact_id ValueSet "$vs")
  n=$( { "$GREP" -rhoF -- "from $vs"       "${ALL_FSH[@]}"
         "$GREP" -rhoF -- "Canonical($vs)" "${ALL_FSH[@]}"
         "$GREP" -rhoF -- "valueSet = $vs" "${ALL_FSH[@]}"
         "$GREP" -rhoF -- "contains $vs"   "${ALL_FSH[@]}"
         [ -n "$id" ] && {
           "$GREP" -rhoF -- "from $id"       "${ALL_FSH[@]}"
           "$GREP" -rhoF -- "valueSet = $id" "${ALL_FSH[@]}"
         }; } 2>/dev/null | wc -l )
  [ "$n" -eq 0 ] && echo "   $vs is defined but never bound - dangling"
done < <(added_lines "${CHANGED_FSH[@]}" | cut -d$'\001' -f3 | sed -nE 's/^ValueSet:[[:space:]]*([A-Za-z0-9_-]+).*/\1/p') | report

hdr "7. CodeSystems this PR adds that no ValueSet includes (PR #201)"
# Same name-or-id problem as check 6: `include codes from system lab-pan-cs`.
while read -r cs; do
  [ -n "$cs" ] || continue
  id=$(artifact_id CodeSystem "$cs")
  n=$( { "$GREP" -rhoF -- "system $cs"     "${ALL_FSH[@]}"
         "$GREP" -rhoF -- "Canonical($cs)" "${ALL_FSH[@]}"
         "$GREP" -rhoF -- "from $cs"       "${ALL_FSH[@]}"
         [ -n "$id" ] && {
           "$GREP" -rhoF -- "system $id" "${ALL_FSH[@]}"
           "$GREP" -rhoF -- "from $id"   "${ALL_FSH[@]}"
         }; } 2>/dev/null | wc -l )
  [ "$n" -eq 0 ] && echo "   $cs is defined but no ValueSet includes it"
done < <(added_lines "${CHANGED_FSH[@]}" | cut -d$'\001' -f3 | sed -nE 's/^CodeSystem:[[:space:]]*([A-Za-z0-9_-]+).*/\1/p') | report

###############################################################################
hdr "8. ru and uz designations that are byte-identical (PR #134, #145, #246)"
# Usually copy-paste, or the two languages got swapped. Both shipped before.
for f in "${CHANGED_FSH[@]}"; do
  [ -n "$f" ] && [ -f "$f" ] || continue
  tr -d '\r' < "$f" | awk -v F="$f" -v IDX="$ADDED_IDX" -v SOH=$'\001' '
    BEGIN { while ((getline l < IDX) > 0) { split(l, p, SOH); add[p[1] SOH p[2]] = 1 } }
    /\.language *= *#(ru|uz)/ { split($0, a, "#"); lang = a[2]; gsub(/[^a-z]/, "", lang); next }
    /\.value *= *"/ {
      v = $0; sub(/.*= */, "", v)
      if (lang != "") { seen[lang] = v; line[lang] = FNR; lang = "" }
      if (("ru" in seen) && ("uz" in seen)) {
        if (seen["ru"] == seen["uz"] &&
            (((F SOH line["uz"]) in add) || ((F SOH line["ru"]) in add)))
          printf "   %s:%s: ru == uz -> %s\n", F, line["uz"], seen["uz"]
        delete seen; delete line
      }
    }
  '
done | report

###############################################################################
hdr "9. Every binding this PR touches - justify each one (PR #234, #130, #237, #87)"
# example = "we do NOT recommend these codes". That is almost never what is meant.
b=$(added_lines "${CHANGED_FSH[@]}" | sel '\((example|preferred|extensible|required)\)')
{
  if [ -n "$b" ]; then
    printf '%s\n' "$b"
    echo "   -> required: closed set, validator rejects anything else"
    echo "   -> extensible: use these when they fit, other codes allowed (the usual answer)"
    echo "   -> preferred: recommendation only, not enforced"
    echo "   -> example: illustrative, no recommendation at all"
  fi
} | advise

###############################################################################
hdr "10. Reference()/Canonical() to a base resource that has a UZ Core profile (PR #217, #87)"
mapfile -t PROFILES < <("$GREP" -rhE '^Profile:[[:space:]]*UZCore[A-Za-z]+' "${ALL_FSH[@]}" 2>/dev/null \
  | tr -d '\r' | sed -E 's/^Profile:[[:space:]]*UZCore//' | sort -u)
while IFS=$'\001' read -r file ln content; do
  targets=$(printf '%s' "$content" | sed -nE 's/.*only (Reference|Canonical)\(([^)]*)\).*/\2/p')
  [ -n "$targets" ] || continue
  for t in $(printf '%s' "$targets" | sed 's/ or / /g'); do
    for p in "${PROFILES[@]}"; do
      [ -n "$p" ] || continue
      if [ "$t" = "$p" ]; then
        printf '   %s:%s: %s\n' "$file" "$ln" "$content"
        printf '     -> targets base %s, but UZCore%s exists; use Reference(UZCore%s)\n' "$p" "$p" "$p"
      fi
    done
  done
done < <(added_lines "${CHANGED_FSH[@]}" | awk -F$'\001' '$3 ~ /only (Reference|Canonical)\(/') | report

###############################################################################
hdr "11. Build wrapper scripts edited (PR #185, #186)"
wrappers=$(printf '%s\n' "${CHANGED[@]}" \
  | "$GREP" -E '^(scripts/)?(_genonce|_gencontinuous|_updatePublisher|_build)\.(sh|bat)$' || true)
{
  if [ -n "$wrappers" ]; then
    printf '%s\n' "$wrappers" | sed 's/^/   /'
    echo "   -> these are the upstream IG Publisher wrappers; for local JVM settings"
    echo "      set JAVA_TOOL_OPTIONS in your shell instead of editing them"
  fi
} | report

###############################################################################
hdr "12. ignoreWarnings.txt relaxed"
{
  if printf '%s\n' "${CHANGED[@]}" | "$GREP" -q 'ignoreWarnings.txt'; then
    added_lines input/ignoreWarnings.txt | sel '.'
    echo "   -> Suppressing a warning is not the same as fixing it. Is this a publisher"
    echo "      bug we must wait out, or our own problem being hidden? (PR #141)"
  fi
} | report

###############################################################################
hdr "13. CRLF line endings"
# A file switched to CRLF shows up as a whole-file rewrite, hiding the real
# change. `git show BASE:f` fails for files the PR adds, so that is guarded -
# an unguarded `git show` made this check crash and then report clean.
for f in "${CHANGED_FSH[@]}"; do
  [ -n "$f" ] && [ -f "$f" ] || continue
  "$GREP" -qU $'\r$' "$f" 2>/dev/null || continue
  if git cat-file -e "$MB:$f" 2>/dev/null; then
    if ! git show "$MB:$f" 2>/dev/null | "$GREP" -qU $'\r$'; then
      echo "   $f switched to CRLF - the diff will look like a full rewrite"
    fi
  else
    echo "   $f is a new file using CRLF - most FSH here is LF"
  fi
done | report

printf '\nDone. Confirm every hit by reading the file before commenting.\n'

# 1 = at least one violation check hit (advisory check 9 excluded).
[ -e "$FOUND_FLAG" ] && exit 1
exit 0
