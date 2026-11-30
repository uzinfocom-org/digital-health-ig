#!/usr/bin/env python3
"""Check this IG's CodeSystem concepts against the rules of the terminology
quality checklist that software can verify:

  2.2  every concept has a term: a display or a designation that is not a
       definition
  2.3  at most one preferred term per language; an active concept with no
       preferred term, or a concept with no term in the CodeSystem's own
       language, is a warning
  2.4  no two active concepts share a preferred term in the same language
       (warning)
  2.8  codes and terms have no leading, trailing or double spaces and no
       control characters, and codes have no grave accent (errors); tabs,
       newlines and @ $ # \\ are warnings

A supplement takes its codes and displays from the system it translates, so
only its designations are checked, and its base display counts as the preferred
term in the supplement's language. A CodeSystem published here under another
organisation's canonical (ICD-O-3, ICHI) takes its codes from that source; its
displays are ours unless they are English or have no language, and where they
are not ours a missing term (2.2) is only a warning. Language tags are compared
without case or region (en-US is en, uz-Cyrl stays uz-cyrl).

Usage: check-concepts.py [CodeSystem-id ...]
Run from the repository root after a build or `sushi .`. Reads
fsh-generated/resources and input/vocabulary. Without ids it checks every
CodeSystem there; with ids, only those.
Exit status: 1 if an error was found, else 2 if an id was not found, else 0.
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
DEFINITION_USES = {"900000000000550004"}
INACTIVE_STATUS = {"retired", "inactive", "deprecated"}
WARN_CHARS = "@$#\\"
# Python counts \x1c-\x1f as whitespace; they are reported as control characters
EDGE_SPACE = re.compile(r"^[^\S\x1c-\x1f]|[^\S\x1c-\x1f]$")
DOUBLE_SPACE = re.compile(r"[^\S\t\r\n\x1c-\x1f]{2,}")
NO_LANGUAGE = "(no language)"

wanted = set(sys.argv[1:])
seen = set()
errors = warnings = 0


def text_problems(value, is_code):
    """Return (errors, warnings) for one code or term (rule 2.8)."""
    errs, warns = [], []
    if EDGE_SPACE.search(value):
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


def lang_of(tag, default):
    if not tag:
        return default
    parts = tag.lower().split("-")
    return "-".join(parts[:1] + [p for p in parts[1:2] if len(p) == 4 and p.isalpha()])


def walk(concepts):
    for c in concepts:
        yield c
        yield from walk(c.get("concept", []))


for d in DIRS:
    for path in sorted(glob.glob(os.path.join(d, "CodeSystem-*.json"))):
        try:
            with open(path, encoding="utf-8-sig") as f:
                cs = json.load(f)
        except (OSError, ValueError) as e:
            print(f"Skipped unreadable {path}: {e}", file=sys.stderr)
            continue
        if not isinstance(cs, dict) or cs.get("resourceType") != "CodeSystem":
            continue
        if wanted and cs.get("id") not in wanted:
            continue
        seen.add(cs.get("id"))
        supplement = cs.get("content") == "supplement"
        own_url = cs.get("url", "").startswith(OWN)
        cs_lang = lang_of(cs.get("language"), NO_LANGUAGE)
        # Codes and displays that come from another source are not ours to fix
        own_codes = own_url and not supplement
        own_displays = not supplement and (own_url or cs_lang not in ("en", NO_LANGUAGE))
        found = []
        terms = defaultdict(list)  # (language, term) -> codes

        for c in walk(cs.get("concept", [])):
            code = c.get("code", "")
            where = f"#{code}"
            designations = c.get("designation", [])
            terms_of_concept = [d for d in designations if (d.get("use") or {}).get("code") not in DEFINITION_USES]
            term_langs = {lang_of(d.get("language"), cs_lang) for d in terms_of_concept}
            if not supplement and not c.get("display") and not terms_of_concept:
                # Where the source owns the displays, the missing term is the source's to supply
                found.append(("E" if own_displays else "W", "2.2", where,
                              "no display or designation other than a definition"))

            own = ([(code, "code", True)] if own_codes else []) + (
                [(c.get("display"), "display", False)] if own_displays else [])
            for value, label, is_code in own + [
                (dg.get("value"), f"designation ({dg.get('language', '?')})", False) for dg in terms_of_concept
            ]:
                if value is None:
                    continue
                errs, warns = text_problems(value, is_code)
                found += [("E", "2.8", where, f"{label}: {e}: {value!r}") for e in errs]
                found += [("W", "2.8", where, f"{label}: {w}: {value!r}") for w in warns]

            preferred = defaultdict(list)
            if c.get("display"):
                preferred[cs_lang].append(c["display"])
            elif supplement:
                preferred[cs_lang].append("(base display)")
            for dg in designations:
                use = (dg.get("use") or {}).get("code")
                if use is None or use in PREFERRED_USES:
                    preferred[lang_of(dg.get("language"), cs_lang)].append(dg.get("value", ""))
            for lang, values in preferred.items():
                if len(values) > 1:
                    found.append(("E", "2.3", where, f"{len(values)} preferred terms in '{lang}': {values}"))
                # Designations in another language are ours even where the base displays are not
                if is_active(c) and (own_displays or lang != cs_lang):
                    terms[(lang, values[0].strip().casefold())].append(code)
            if own_displays and terms_of_concept and not preferred and is_active(c):
                found.append(("W", "2.3", where, "no preferred term"))
            if own_displays and cs_lang != NO_LANGUAGE and terms_of_concept and cs_lang not in set(preferred) | term_langs:
                found.append(("W", "2.3", where, f"no term in the CodeSystem's language '{cs_lang}'"))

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
sys.exit(1 if errors else 2 if missing else 0)
