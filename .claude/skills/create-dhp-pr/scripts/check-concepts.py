#!/usr/bin/env python3
"""Check this IG's CodeSystem concepts against the rules of the terminology
quality checklist that software can verify:

  2.2  every concept has a designation (a display or a designation)
  2.3  at most one preferred term per language
  2.4  no two active concepts share a preferred term in the same language
       (warning; original CodeSystems only)
  2.8  codes and terms (in a supplement, only its designations) have no leading/trailing or double spaces, no control
       characters, and codes have no grave accent; tabs, newlines and
       @ $ # \\ are warnings

Usage: check-concepts.py [CodeSystem-id ...]
Run from the repository root after a build or `sushi .`. Reads
fsh-generated/resources and input/vocabulary. Without ids it checks every
CodeSystem this IG defines; with ids, only those.
Exit status: 1 if an error was found, else 0.
"""
import glob
import json
import os
import sys
from collections import defaultdict

DIRS = ["fsh-generated/resources", "input/vocabulary"]
OWN = ("https://terminology.dhp.uz/", "https://dhp.uz/")
PREFERRED_USES = {"preferredForLanguage"}
WARN_CHARS = "@$#\\"

wanted = set(sys.argv[1:])
errors = warnings = checked = 0


def text_problems(value, is_code):
    """Return (errors, warnings) for one code or term (rule 2.8)."""
    errs, warns = [], []
    if value != value.strip():
        errs.append("leading or trailing whitespace")
    if "  " in value:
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
        if prop.get("code") == "status" and prop.get("valueCode") in ("retired", "inactive", "deprecated"):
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
        if cs.get("resourceType") != "CodeSystem" or not cs.get("url", "").startswith(OWN):
            continue
        if wanted and cs.get("id") not in wanted:
            continue
        checked += 1
        supplement = cs.get("content") == "supplement"
        cs_lang = cs.get("language", "en")
        found = []
        terms = defaultdict(list)  # (language, term) -> codes

        for c in walk(cs.get("concept", [])):
            code = c.get("code", "")
            where = f"#{code}"
            designations = c.get("designation", [])
            if not c.get("display") and not designations:
                found.append(("E", "2.2", where, "no display or designation"))

            # A supplement's codes and displays belong to the system it translates
            own = [] if supplement else [(code, "code", True), (c.get("display"), "display", False)]
            for value, label, is_code in own + [
                (dg.get("value"), f"designation ({dg.get('language', '?')})", False) for dg in designations
            ]:
                if value is None:
                    continue
                errs, warns = text_problems(value, is_code)
                found += [("E", "2.8", where, f"{label}: {e}: {value!r}") for e in errs]
                found += [("W", "2.8", where, f"{label}: {w}: {value!r}") for w in warns]

            preferred = defaultdict(list)
            if c.get("display") and not supplement:
                preferred[cs_lang].append(c["display"])
            for dg in designations:
                use = (dg.get("use") or {}).get("code")
                if use is None or use in PREFERRED_USES:
                    preferred[dg.get("language", cs_lang)].append(dg.get("value", ""))
            for lang, values in preferred.items():
                if len(values) > 1:
                    found.append(("E", "2.3", where, f"{len(values)} preferred terms in '{lang}': {values}"))
                if is_active(c) and values and not supplement:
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

if wanted and checked < len(wanted):
    print(f"\nNot found or not this IG's CodeSystems: {len(wanted) - checked} of the ids given", file=sys.stderr)
print(f"\nChecked {checked} CodeSystem(s): {errors} error(s), {warnings} warning(s).")
sys.exit(1 if errors else 0)
