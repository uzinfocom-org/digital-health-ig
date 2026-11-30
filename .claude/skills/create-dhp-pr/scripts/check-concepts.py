#!/usr/bin/env python3
"""Check this IG's CodeSystem concepts against the rules of the terminology
quality checklist that software can verify:

  2.2  every concept has a display or a designation
  2.3  at most one preferred term per language
  2.4  no two active concepts share a preferred term in the same language
       (warning)
  2.8  codes and terms have no leading, trailing or double spaces and no
       control characters, and codes have no grave accent (errors); tabs,
       newlines and @ $ # \\ are warnings

A supplement, or a CodeSystem published here under another organisation's
canonical (ICD-O-3, ICHI), takes its codes and displays from that source, so
only its designations are checked (2.3 and 2.8).

Usage: check-concepts.py [CodeSystem-id ...]
Run from the repository root after a build or `sushi .`. Reads
fsh-generated/resources and input/vocabulary. Without ids it checks every
CodeSystem there; with ids, only those.
Exit status: 1 if an error was found, 2 if an id was not found, else 0.
"""
import glob
import json
import os
import re
import sys
from collections import defaultdict

DIRS = ["fsh-generated/resources", "input/vocabulary"]
OWN = ("https://terminology.dhp.uz/", "https://dhp.uz/")
PREFERRED_USES = {"preferredForLanguage"}
INACTIVE_STATUS = {"retired", "inactive", "deprecated"}
WARN_CHARS = "@$#\\"
DOUBLE_SPACE = re.compile(r"[^\S\t\r\n]{2,}")
NO_LANGUAGE = "(no language)"

wanted = set(sys.argv[1:])
seen = set()
errors = warnings = 0


def text_problems(value, is_code):
    """Return (errors, warnings) for one code or term (rule 2.8)."""
    errs, warns = [], []
    if value != value.strip():
        errs.append("leading or trailing whitespace")
    if DOUBLE_SPACE.search(value):
        errs.append("double space")
    if any(ord(c) < 32 and c not in "\t\r\n" for c in value):
        errs.append("control character")
    if is_code and "`" in value:
        errs.append("grave accent in code")
    if any(c in "\t\r\n" for c in value):
        warns.append("tab or newline")
    bad = sorted({c for c in value if c in WARN_CHARS})
    if bad:
        warns.append("contains " + " ".join(bad))
    return errs, warns


def is_active(concept):
    for prop in concept.get("property", []):
        if prop.get("code") == "status" and prop.get("valueCode") in INACTIVE_STATUS:
            return False
        if prop.get("code") == "inactive" and prop.get("valueBoolean"):
            return False
    return True


def walk(concepts):
    for c in concepts:
        yield c
        yield from walk(c.get("concept", []))


for d in DIRS:
    for path in sorted(glob.glob(os.path.join(d, "CodeSystem-*.json"))):
        with open(path, encoding="utf-8") as f:
            cs = json.load(f)
        if cs.get("resourceType") != "CodeSystem":
            continue
        if wanted and cs.get("id") not in wanted:
            continue
        seen.add(cs.get("id"))
        # Codes and displays that come from another source are not ours to fix
        borrowed = cs.get("content") == "supplement" or not cs.get("url", "").startswith(OWN)
        cs_lang = cs.get("language") or NO_LANGUAGE
        found = []
        terms = defaultdict(list)  # (language, term) -> codes

        for c in walk(cs.get("concept", [])):
            code = c.get("code", "")
            where = f"#{code}"
            designations = c.get("designation", [])
            if not borrowed and not c.get("display") and not designations:
                found.append(("E", "2.2", where, "no display or designation"))

            own = [] if borrowed else [(code, "code", True), (c.get("display"), "display", False)]
            for value, label, is_code in own + [
                (dg.get("value"), f"designation ({dg.get('language', '?')})", False) for dg in designations
            ]:
                if value is None:
                    continue
                errs, warns = text_problems(value, is_code)
                found += [("E", "2.8", where, f"{label}: {e}: {value!r}") for e in errs]
                found += [("W", "2.8", where, f"{label}: {w}: {value!r}") for w in warns]

            preferred = defaultdict(list)
            if c.get("display") and not borrowed:
                preferred[cs_lang].append(c["display"])
            for dg in designations:
                use = (dg.get("use") or {}).get("code")
                if use is None or use in PREFERRED_USES:
                    preferred[dg.get("language") or cs_lang].append(dg.get("value", ""))
            for lang, values in preferred.items():
                if len(values) > 1:
                    found.append(("E", "2.3", where, f"{len(values)} preferred terms in '{lang}': {values}"))
                if is_active(c) and not borrowed:
                    terms[(lang, values[0].strip().casefold())].append(code)

        for (lang, term), codes in sorted(terms.items()):
            if len(codes) > 1:
                found.append(("W", "2.4", "#" + ", #".join(codes), f"share the '{lang}' term {term!r}"))

        if found:
            print(f"\n{path} ({cs.get('id')})")
            for level, rule, where, msg in found:
                print(f"  {'error' if level == 'E' else 'warning'} {rule} {where}: {msg}")
                errors += level == "E"
                warnings += level == "W"

print(f"\nChecked {len(seen)} CodeSystem(s): {errors} error(s), {warnings} warning(s).")
missing = sorted(wanted - seen)
if missing:
    print(f"No CodeSystem with id: {', '.join(missing)}", file=sys.stderr)
    sys.exit(2)
sys.exit(1 if errors else 0)
