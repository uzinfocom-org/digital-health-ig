#!/usr/bin/env bash
#
# Fixture tests for pr-checks.sh.
#
# Usage:  .claude/skills/review-dhp-pr/tests/run-tests.sh
#
# Runs in a throwaway git worktree under $TMPDIR, so the caller's working tree,
# branch and index are never touched. Each case builds a branch, runs the
# checks, and asserts on the output.
#
# Every regression test below corresponds to a bug that shipped:
#   truncation  - `tee /dev/stderr | grep -q .` showed 1 finding out of 40
#   stdout      - checks 3 and 8 wrote findings to stderr, lost on redirect
#   newfile     - check 13 crashed on added files, then reported clean
#   pathspec    - empty pathspec made FSH-only checks scan the whole diff
#   prescoped   - checks flagged pre-existing lines in merely-touched files
#   crlf        - names harvested from CRLF files carried \r and never matched
#   spacepath   - a space in the path added a trailing tab, and non-ASCII got
#                 quoted + octal-escaped, in the +++ header,
#                 shifting every TSV field so all FSH checks reported clean

set -uo pipefail

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../.." && pwd)
SCRIPT="$REPO/.claude/skills/review-dhp-pr/scripts/pr-checks.sh"
[ -f "$SCRIPT" ] || { echo "cannot find pr-checks.sh at $SCRIPT" >&2; exit 1; }

WT=$(mktemp -d)
BASE_REF=$(git -C "$REPO" rev-parse HEAD)

# Branch names are worktree-global, so drop any left by an interrupted run.
for b in dhp-testbase dhp-testcase; do
  git -C "$REPO" branch -D "$b" >/dev/null 2>&1
done

git -C "$REPO" worktree add --detach -q "$WT" "$BASE_REF" || exit 1
cleanup() {
  git -C "$REPO" worktree remove --force "$WT" >/dev/null 2>&1
  rm -rf "$WT"
  for b in dhp-testbase dhp-testcase; do
    git -C "$REPO" branch -D "$b" >/dev/null 2>&1
  done
}
trap cleanup EXIT

cd "$WT"
git checkout -q -b dhp-testbase
BASE=dhp-testbase

pass=0; fail=0
ok()   { printf '  ok    %s\n' "$1"; pass=$((pass+1)); }
bad()  { printf '  FAIL  %s\n'  "$1"; printf '        %s\n' "$2"; fail=$((fail+1)); }

# reset worktree to the clean base between cases
reset_case() {
  git checkout -q dhp-testbase
  git branch -D dhp-testcase >/dev/null 2>&1
  git checkout -q -b dhp-testcase
}

# run the checks, capturing STDOUT ONLY - findings must never land on stderr
run_stdout() { bash "$SCRIPT" "$BASE" 2>/dev/null; }
run_all()    { bash "$SCRIPT" "$BASE" 2>&1; }
run_err()    { bash "$SCRIPT" "$@" 2>&1 >/dev/null; }

# The script exits non-zero when it finds something, and this harness runs with
# `pipefail`, so `run_all | grep -q ...` fails even when grep matches. Always
# capture output into a variable first, then assert with these helpers.
sect_of() { printf '%s' "$1" | sed -n "/== $2\\./,/== $3\\./p"; }
has()     { printf '%s' "$1" | grep -q "$2"; }

section() { printf '\n%s\n' "$1"; }

###############################################################################
section "scope"

reset_case
out=$(run_all)
case "$out" in
  *"NO FILES CHANGED"*) ok "empty diff reports empty PR" ;;
  *) bad "empty diff reports empty PR" "got: $(echo "$out" | head -3 | tr '\n' ' ')" ;;
esac

###############################################################################
section "regression: pathspec - non-FSH PR must not leak into FSH-only checks"

reset_case
mkdir -p input/pagecontent
cat >> input/pagecontent/zz-test.md <<'EOF'
Bind it with `* code from FooVS (example)` and `* subject only Reference(Patient)`.
EOF
git add -A >/dev/null && git commit -qm "md only"
out=$(run_all)
if printf '%s' "$out" | sed -n '/== 9\./,/== 10\./p' | grep -q 'FooVS'; then
  bad "markdown does not reach check 9" "binding text from .md was reported"
else
  ok "markdown does not reach check 9"
fi
# match a finding line, not check 10's own header (which contains "Reference")
if printf '%s' "$out" | sed -n '/== 10\./,/== 11\./p' | grep -q 'targets base'; then
  bad "markdown does not reach check 10" "Reference() from .md was reported"
else
  ok "markdown does not reach check 10"
fi

###############################################################################
section "regression: prescoped - pre-existing lines in a touched file"

reset_case
printf '\n// unrelated trailing comment\n' >> input/fsh/Extensions.fsh
git add -A >/dev/null && git commit -qm "touch Extensions"
out=$(run_all)
if printf '%s' "$out" | sed -n '/== 3\./,/== 4\./p' | grep -q 'Extensions.fsh'; then
  bad "pre-existing ^url not reported" "flagged ^url lines the PR never touched"
else
  ok "pre-existing ^url not reported"
fi

###############################################################################
section "regression: truncation + stdout - all findings, on stdout"

reset_case
python3 - <<'PY'
blocks = []
for i in range(40):
    blocks.append('Extension: ZzE%d\nId: zz-e-%d\n* ^url = "https://dhp.uz/fhir/core/StructureDefinition/zz-e-%d"' % (i, i, i))
open('input/fsh/ZzMany.fsh', 'w').write('\n'.join(blocks) + '\n')
PY
git add -A >/dev/null && git commit -qm "40 url lines"
# count inside check 3's section only - check 0 also lists the changed file
in_check3() { sed -n '/== 3\./,/== 4\./p' | grep -c 'ZzMany.fsh'; }
n=$(run_all | in_check3)
[ "$n" -eq 40 ] && ok "all 40 findings reported (was 1)" \
                || bad "all 40 findings reported (was 1)" "got $n"
n=$(run_stdout | in_check3)
[ "$n" -eq 40 ] && ok "findings on stdout, not stderr" \
                || bad "findings on stdout, not stderr" "got $n on stdout"

###############################################################################
section "regression: newfile - check 13 must not crash on added files"

reset_case
printf 'Profile: UZCoreZzCrlf\r\nParent: Patient\r\nId: uz-core-zz-crlf\r\n' > input/fsh/ZzCrlf.fsh
git add -A >/dev/null && git commit -qm "new CRLF file"
out=$(run_all)
if printf '%s' "$out" | grep -q 'integer expression expected'; then
  bad "check 13 does not crash on a new file" "shell error present"
else
  ok "check 13 does not crash on a new file"
fi
if printf '%s' "$out" | sed -n '/== 13\./,$p' | grep -q 'ZzCrlf.fsh'; then
  ok "new CRLF file is flagged"
else
  bad "new CRLF file is flagged" "not reported"
fi

###############################################################################
section "regression: crlf - names from CRLF files still match"

reset_case
printf 'Profile: UZCoreZzRef\r\nParent: Observation\r\nId: uz-core-zz-ref\r\n* subject only Reference(Patient)\r\n' > input/fsh/ZzRef.fsh
git add -A >/dev/null && git commit -qm "CRLF profile with base reference"
out=$(run_all | sed -n '/== 10\./,/== 11\./p')
printf '%s' "$out" | grep -q 'UZCorePatient exists' \
  && ok "base Reference found in a CRLF file" \
  || bad "base Reference found in a CRLF file" "not reported"

###############################################################################
section "detection"

reset_case
cat > input/fsh/terminology/ZzDanglingVS.fsh <<'EOF'
ValueSet: ZzDanglingVS
Id: zz-dangling-vs
Title: "Zz"
* ^url = "https://dhp.uz/fhir/core/ValueSet/zz-dangling-vs"
* ^version = "2026-01"
* ^status = #active
EOF
cat > input/fsh/ZzProfile.fsh <<'EOF'
Profile: UZCoreZzProfile
Parent: Observation
Id: uz-core-zz-profile
Title: "UZ Core Zz"
Description: "t"
* ^url = "https://dhp.uz/fhir/core/StructureDefinition/uz-core-zz-profile"
* ^short = "Тестовое описание"
* performer only Reference(Practitioner)
EOF
cat > input/fsh/terminology/ZzOrphanCS.fsh <<'EOF'
CodeSystem: ZzOrphanCS
Id: zz-orphan-cs
Title: "Zz"
* #a "Plague"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Vabo"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Vabo"
EOF
git add -A >/dev/null && git commit -qm "detection fixtures"
out=$(run_all)

assert_in() {
  printf '%s' "$out" | sed -n "/== $1\./,/== $2\./p" | grep -q "$3" \
    && ok "$4" || bad "$4" "check $1 did not report it"
}
assert_in 1  2  'zz-dangling-vs'   "check 1  wrong canonical domain"
assert_in 3  4  'uz-core-zz-profile' "check 3  hand-written ^url on Profile"
assert_in 4  5  '2026-01'          "check 4  non-SemVer version"
assert_in 5  6  'Тестовое'         "check 5  Cyrillic in ^short"
assert_in 6  7  'ZzDanglingVS'     "check 6  dangling ValueSet"
assert_in 7  8  'ZzOrphanCS'       "check 7  orphan CodeSystem"
assert_in 8  9  'ru == uz'         "check 8  identical ru/uz designations"
assert_in 10 11 'UZCorePractitioner exists' "check 10 base Reference target"

# file:line must be real, not a diff offset
if printf '%s' "$out" | grep -qE 'input/fsh/ZzProfile\.fsh:7: .*\^short'; then
  ok "findings carry real file:line"
else
  bad "findings carry real file:line" "$(printf '%s' "$out" | grep 'ZzProfile.fsh' | head -2 | tr '\n' ' ')"
fi

###############################################################################
section "regression: spacepath - a space in the path must not shift TSV fields"

reset_case
printf 'Profile: UZCoreZzSpace\nParent: Observation\nId: uz-core-zz-space\n* performer only Reference(Practitioner)\n' \
  > "input/fsh/Zz Space Test.fsh"
git add -A >/dev/null && git commit -qm "path with a space"
out=$(run_all | sed -n '/== 10\./,/== 11\./p')
printf '%s' "$out" | grep -q 'targets base Practitioner' \
  && ok "finding reported despite space in path" \
  || bad "finding reported despite space in path" "check 10 reported clean"
printf '%s' "$out" | grep -qE 'Zz Space Test\.fsh:4:' \
  && ok "space path keeps a correct file:line" \
  || bad "space path keeps a correct file:line" "$(printf '%s' "$out" | grep Space | head -1)"

# Same class: git quotes AND octal-escapes non-ASCII paths, e.g.
#   +++ "b/input/fsh/\320\242\320\265\321\201\321\202.fsh"
reset_case
printf 'Profile: UZCoreZzUtf\nParent: Observation\nId: uz-core-zz-utf\n* performer only Reference(Practitioner)\n' \
  > "input/fsh/Тест.fsh"
git add -A >/dev/null && git commit -qm "non-ascii path"
out=$(run_all)
has "$(sect_of "$out" 10 11)" 'targets base Practitioner' \
  && ok "finding reported despite non-ASCII path" \
  || bad "finding reported despite non-ASCII path" "check 10 reported clean"

###############################################################################
section "regression: tabs - a TAB inside an added line must not truncate content"

reset_case
# Aliases.fsh and LabCodesCM.fsh already contain literal tabs, so this is real.
printf 'Profile: UZCoreZzTab\nParent: Observation\nId: uz-core-zz-tab\n*\tcode from ObservationCodesVS (example)\n*\tperformer only Reference(Practitioner)\n' \
  > input/fsh/ZzTab.fsh
git add -A >/dev/null && git commit -qm "tab-indented rules"
out=$(run_all)
has "$(sect_of "$out" 9 10)" 'ObservationCodesVS' \
  && ok "tab-indented binding still detected" \
  || bad "tab-indented binding still detected" "check 9 missed it"
has "$(sect_of "$out" 10 11)" 'targets base Practitioner' \
  && ok "tab-indented reference still detected" \
  || bad "tab-indented reference still detected" "check 10 missed it"

reset_case
printf 'ValueSet:\tZzTabVS\nId: zz-tab-vs\nTitle: "Zz"\n* ^status = #active\n' > input/fsh/terminology/ZzTabVS.fsh
git add -A >/dev/null && git commit -qm "tab after ValueSet keyword"
out=$(run_all)
has "$(sect_of "$out" 6 7)" 'ZzTabVS' \
  && ok "tab after a declaration keyword still parsed" \
  || bad "tab after a declaration keyword still parsed" "check 6 missed it"

###############################################################################
section "false positives: bindings written by id, not by name"

# `from gender-other-vs` and `include codes from system lab-pan-cs` are the
# dominant style in this repo. Matching only the artifact NAME reported
# correctly-wired artifacts as dangling - a wrong comment to a contributor.
reset_case
cat > input/fsh/terminology/ZzIdVS.fsh <<'EOF'
ValueSet: ZzIdVS
Id: zz-id-vs
Title: "Zz"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/zz-id-vs"
* ^status = #active
* include codes from system zz-id-cs
EOF
cat > input/fsh/terminology/ZzIdCS.fsh <<'EOF'
CodeSystem: ZzIdCS
Id: zz-id-cs
Title: "Zz"
* ^url = "https://terminology.dhp.uz/fhir/core/CodeSystem/zz-id-cs"
* #a "A"
EOF
cat > input/fsh/ZzIdProfile.fsh <<'EOF'
Profile: UZCoreZzId
Parent: Observation
Id: uz-core-zz-id
Title: "UZ Core Zz Id"
Description: "t"
* code from zz-id-vs (extensible)
EOF
git add -A >/dev/null && git commit -qm "VS and CS wired up by id"
out=$(run_all)
has "$(sect_of "$out" 6 7)" 'ZzIdVS' \
  && bad "VS bound by id is not called dangling" "false positive" \
  || ok "VS bound by id is not called dangling"
has "$(sect_of "$out" 7 8)" 'ZzIdCS' \
  && bad "CS included by id is not called orphan" "false positive" \
  || ok "CS included by id is not called orphan"

# ... but a genuinely unwired pair must still be caught
sed -i 's|^\* code from zz-id-vs (extensible)$|// binding removed|' input/fsh/ZzIdProfile.fsh
sed -i 's|^\* include codes from system zz-id-cs$|// include removed|' input/fsh/terminology/ZzIdVS.fsh
git commit -aqm "unwire" >/dev/null
out=$(run_all)
has "$(sect_of "$out" 6 7)" 'ZzIdVS' \
  && ok "truly dangling VS still caught" || bad "truly dangling VS still caught" "missed"
has "$(sect_of "$out" 7 8)" 'ZzIdCS' \
  && ok "truly orphan CS still caught" || bad "truly orphan CS still caught" "missed"

###############################################################################
section "coverage: previously untested checks"

reset_case
cat > input/fsh/terminology/ZzHttpVS.fsh <<'EOF'
ValueSet: ZzHttpVS
Id: zz-http-vs
Title: "Zz"
* ^url = "http://terminology.dhp.uz/fhir/core/ValueSet/zz-http-vs"
* ^status = #active
EOF
printf '\n# wrapper touched\n' >> scripts/_genonce.sh
printf '\n%%zz test suppression%%\n' >> input/ignoreWarnings.txt
git add -A >/dev/null && git commit -qm "http url + wrapper + ignoreWarnings"
out=$(run_all)
printf '%s' "$out" | sed -n '/== 2\./,/== 3\./p' | grep -q 'zz-http-vs' \
  && ok "check 2  http:// canonical" || bad "check 2  http:// canonical" "not reported"
printf '%s' "$out" | sed -n '/== 11\./,/== 12\./p' | grep -q 'scripts/_genonce.sh' \
  && ok "check 11 wrapper script edited" || bad "check 11 wrapper script edited" "not reported"
printf '%s' "$out" | sed -n '/== 12\./,/== 13\./p' | grep -q 'zz test suppression' \
  && ok "check 12 ignoreWarnings relaxed" || bad "check 12 ignoreWarnings relaxed" "not reported"

reset_case
cat > input/fsh/ZzBind.fsh <<'EOF'
Profile: UZCoreZzBind
Parent: Observation
Id: uz-core-zz-bind
Title: "UZ Core Zz Bind"
Description: "t"
* code from ObservationCodesVS (example)
EOF
git add -A >/dev/null && git commit -qm "a binding"
out=$(run_all)
printf '%s' "$out" | sed -n '/== 9\./,/== 10\./p' | grep -q 'ObservationCodesVS' \
  && ok "check 9  binding listed for justification" || bad "check 9  binding listed" "not reported"

###############################################################################
section "CSV and Excel files are out of scope"

# The maintainer reviews FSH and narrative, not the analysts' spreadsheets.
# Ignored paths must not reach any check - including the scope listing, where
# they used to drown the FSH files that matter.
reset_case
cat > input/fsh/ZzExcel.fsh <<'EOF'
Profile: UZCoreZzExcel
Parent: Observation
Id: uz-core-zz-excel
Title: "UZ Core Zz Excel"
Description: "t"
EOF
mkdir -p "input/excel/Zz Source_v1.csv"
printf 'code;name\r' > "input/excel/Zz Source_v1.csv/ZzCS_v1.csv"
: > "input/excel/Zz Source_v1.xlsx"
git add -A >/dev/null && git commit -qm "fsh plus excel"
out=$(run_all)
scope=$(sect_of "$out" 0 1)
has "$scope" 'ZzExcel.fsh' \
  && ok "excel: FSH file still listed in scope" || bad "excel FSH in scope" "missing"
has "$scope" 'input/excel' \
  && bad "excel: ignored paths listed in scope" "still listed" || ok "excel: ignored paths not listed in scope"
has "$scope" '2 CSV/Excel file(s) ignored' \
  && ok "excel: ignored count reported" || bad "excel ignored count" "not reported"
has "$out" 'Excel source of truth' \
  && bad "excel: check 12 still present" "still present" || ok "excel: Excel check removed"

# An excel-only PR is not an empty PR, and must not be reported as one.
reset_case
mkdir -p input/excel
printf 'code;name\n' > input/excel/zz-only.csv
git add -A >/dev/null && git commit -qm "excel only"
out=$(run_all)
has "$out" 'Only CSV/Excel files changed' \
  && ok "excel: excel-only PR reported as nothing to check" || bad "excel-only PR" "not reported"
has "$out" 'NO FILES CHANGED' \
  && bad "excel: excel-only PR called empty" "called empty" || ok "excel: excel-only PR not called empty"

###############################################################################
section "coverage: CRLF and clean PRs"

reset_case
# a file that already exists as LF, converted to CRLF
python3 -c "
p='input/fsh/UZCorePatient.fsh'
d=open(p,'rb').read().replace(b'\r\n',b'\n').replace(b'\n',b'\r\n')
open(p,'wb').write(d)"
git add -A >/dev/null && git commit -qm "convert to CRLF"
out=$(run_all)
has "$(printf '%s' "$out" | sed -n '/== 13\./,$p')" 'switched to CRLF' \
  && ok "check 13 switched-to-CRLF branch" || bad "check 13 switched-to-CRLF" "not reported"

###############################################################################
section "diff shapes: separate hunks and comma-less @@ headers"

# `@@ -6,0 +7 @@` has no count after the +, and three separate hunks each
# restart the line counter. Getting this wrong shifts every reported line.
reset_case
python3 - <<'PY'
lines = ['Profile: UZCoreHunk', 'Parent: Observation', 'Id: uz-core-hunk',
         'Title: "T"', 'Description: "d"'] + ['* note%d' % i for i in range(30)]
open('input/fsh/ZzHunk.fsh', 'w').write('\n'.join(lines) + '\n')
PY
git add -A >/dev/null && git commit -qm "hunk base"
hunkbase=$(git rev-parse HEAD)
python3 - <<'PY'
d = open('input/fsh/ZzHunk.fsh').read().split('\n')
d.insert(6,  '* subject only Reference(Patient)')
d.insert(20, '* performer only Reference(Practitioner)')
d.insert(30, '* encounter only Reference(Encounter)')
open('input/fsh/ZzHunk.fsh', 'w').write('\n'.join(d))
PY
git commit -aqm "three single-line hunks" >/dev/null
out=$(bash "$SCRIPT" "$hunkbase" 2>&1)
missed=""
for ln in 7 21 31; do
  has "$out" "ZzHunk.fsh:$ln:" || missed="$missed $ln"
done
[ -z "$missed" ] && ok "line numbers correct across separate hunks" \
                 || bad "line numbers correct across separate hunks" "missed lines:$missed"

###############################################################################
section "false positives: correct FSH must not be flagged"

reset_case
cat > input/fsh/ZzFP.fsh <<'EOF'
Profile: UZCoreZzFP
Parent: Observation
Id: uz-core-zz-fp
Title: "UZ Core Zz FP"
Description: "t"
* subject only Reference(UZCorePatient)
* performer only Reference(UZCorePractitioner or UZCoreOrganization)

Instance: example-zz-fp
InstanceOf: UZCoreZzFP
Usage: #example
* status = #final
EOF
cat > input/fsh/terminology/ZzFPVS.fsh <<'EOF'
ValueSet: ZzFPVS
Id: zz-fp-vs
Title: "Zz FP"
* ^url = "https://terminology.dhp.uz/fhir/core/ValueSet/zz-fp-vs"
* ^status = #active
* include codes from system zz-fp-cs
EOF
cat > input/fsh/terminology/ZzFPCS.fsh <<'EOF'
CodeSystem: ZzFPCS
Id: zz-fp-cs
Title: "Zz FP"
* ^version = "2026.1.0"
* #a "Alpha"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Альфа"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Alfa"
EOF
sed -i 's|^\* subject only Reference(UZCorePatient)$|* subject only Reference(UZCorePatient)\n* code from zz-fp-vs (extensible)|' input/fsh/ZzFP.fsh
git add -A >/dev/null && git commit -qm "correct FSH"
out=$(run_all)
for spec in "3:4:Instance/Profile without ^url" "4:5:valid SemVer version" \
            "5:6:Cyrillic only inside a designation" "6:7:VS wired by id" \
            "7:8:CS included by id" "8:9:differing ru and uz" \
            "10:11:UZCore reference targets"; do
  c=${spec%%:*}; rest=${spec#*:}; n=${rest%%:*}; label=${rest#*:}
  if has "$(sect_of "$out" "$c" "$n")" '(clean)'; then
    ok "check $c quiet on $label"
  else
    bad "check $c quiet on $label" "$(sect_of "$out" "$c" "$n" | sed -n '2p')"
  fi
done

###############################################################################
section "clean PR produces no false positives"

reset_case
cat > input/fsh/ZzClean.fsh <<'EOF'
Profile: UZCoreZzClean
Parent: Observation
Id: uz-core-zz-clean
Title: "UZ Core Zz Clean"
Description: "A well-formed profile that should trip nothing"
* ^short = "Well formed"
* subject only Reference(UZCorePatient)
EOF
git add -A >/dev/null && git commit -qm "clean profile"
out=$(run_all)
dirty=""
for c in 1 2 3 4 5 6 7 8 10 11 12 13; do
  nxt=$((c+1))
  body=$(printf '%s' "$out" | sed -n "/== $c\./,/== $nxt\./p" | sed '1d;$d')
  printf '%s' "$body" | grep -q '(clean)' || dirty="$dirty $c"
done
[ -z "$dirty" ] && ok "no violation check fires on a clean PR" \
                || bad "no violation check fires on a clean PR" "fired:$dirty"

###############################################################################
section "exit status"

reset_case
mkdir -p input/pagecontent && echo "note" >> input/pagecontent/zz-exit.md
git add -A >/dev/null && git commit -qm "docs only"
bash "$SCRIPT" "$BASE" >/dev/null 2>&1
[ "$?" -eq 0 ] && ok "exit 0 when nothing found" || bad "exit 0 when nothing found" "got $?"

reset_case
cat > input/fsh/ZzBad.fsh <<'EOF'
Profile: UZCoreZzBad
Parent: Observation
Id: uz-core-zz-bad
Title: "Zz"
Description: "t"
* ^url = "https://dhp.uz/fhir/core/StructureDefinition/uz-core-zz-bad"
EOF
git add -A >/dev/null && git commit -qm "a violation"
bash "$SCRIPT" "$BASE" >/dev/null 2>&1
[ "$?" -eq 1 ] && ok "exit 1 when a violation is found" || bad "exit 1 when a violation is found" "got $?"

reset_case
bash "$SCRIPT" definitely-not-a-branch >/dev/null 2>&1
[ "$?" -eq 2 ] && ok "exit 2 on an invalid base" || bad "exit 2 on an invalid base" "got $?"
errout=$(run_err definitely-not-a-branch)
has "$errout" 'not a commit or branch' \
  && ok "invalid base explains itself" || bad "invalid base explains itself" "got: $errout"

###############################################################################
section "regression: local - uncommitted and untracked work is reviewed"

# Every case here leaves the tree dirty on purpose; wipe it so the next
# reset_case starts clean. This is the throwaway test worktree.
wipe() { git reset -q --hard; git clean -qfd; }

reset_case
cat > input/fsh/ZzNew.fsh <<'ZZ'
Profile: UZCoreZzNew
Parent: Observation
Id: uz-core-zz-new
Title: "Zz"
Description: "t"
* ^url = "https://dhp.uz/fhir/core/StructureDefinition/uz-core-zz-new"
ZZ
out=$(run_all)
has "$(sect_of "$out" 3 4)" 'ZzNew.fsh:6:' \
  && ok "untracked FSH file is checked" || bad "untracked FSH file is checked" "check 3: $(sect_of "$out" 3 4 | tr '\n' ' ')"
has "$(sect_of "$out" 0 1)" 'input/fsh/ZzNew.fsh' \
  && ok "untracked FSH file is in scope" || bad "untracked FSH file is in scope" "scope: $(sect_of "$out" 0 1 | tr '\n' ' ')"
wipe

reset_case
cat > input/fsh/ZzLines.fsh <<'ZZ'
Profile: UZCoreZzLines
Parent: Observation
Id: uz-core-zz-lines
Title: "Zz"
Description: "t"
* ^url = "https://dhp.uz/fhir/core/StructureDefinition/uz-core-zz-lines"
ZZ
git add -A >/dev/null && git commit -qm "committed violation"
# uncommitted: two comment lines above the violation shift it from 6 to 8
{ printf '// a\n// b\n'; cat input/fsh/ZzLines.fsh; } > zz.tmp && mv zz.tmp input/fsh/ZzLines.fsh
out=$(run_all)
c3=$(sect_of "$out" 3 4)
if has "$c3" 'ZzLines.fsh:8:' && ! has "$c3" 'ZzLines.fsh:6:'; then
  ok "line numbers match the working tree"
else
  bad "line numbers match the working tree" "check 3: $(printf '%s' "$c3" | tr '\n' ' ')"
fi
wipe

reset_case
printf '\n* ^url = "https://dhp.uz/fhir/core/StructureDefinition/zz-dirty"\n' >> input/fsh/Extensions.fsh
out=$(run_all)
has "$(sect_of "$out" 0 1)" 'input/fsh/Extensions.fsh' \
  && ok "uncommitted edit to a tracked file is in scope" || bad "uncommitted edit to a tracked file is in scope" "scope: $(sect_of "$out" 0 1 | tr '\n' ' ')"
wipe

reset_case
mkdir -p .claude/scratch && echo x > .claude/scratch/notes.md
out=$(run_all)
case "$out" in
  *"NO FILES CHANGED"*) ok "untracked .claude/ tooling is not reviewed" ;;
  *) bad "untracked .claude/ tooling is not reviewed" "got: $(sect_of "$out" 0 1 | tr '\n' ' ')" ;;
esac
wipe

###############################################################################
printf '\n%d passed, %d failed\n' "$pass" "$fail"
[ "$fail" -eq 0 ]
