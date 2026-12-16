#!/usr/bin/env python3
"""Fixture tests for scripts/check-concepts.py.

Run: python3 .claude/skills/create-dhp-pr/tests/test_check_concepts.py
"""
import json
import os
import subprocess
import sys
import tempfile
import unittest

SCRIPT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "scripts", "check-concepts.py")
OWN_URL = "https://terminology.dhp.uz/fhir/core/CodeSystem/"
PREFERRED = {"system": "http://terminology.hl7.org/CodeSystem/hl7TermMaintInfra", "code": "preferredForLanguage"}
DEFINITION = {"system": "http://snomed.info/sct", "code": "900000000000550004"}
SYNONYM = {"system": "http://snomed.info/sct", "code": "900000000000013009"}


def original(cs_id, concepts, language="uz", url=None):
    cs = {"resourceType": "CodeSystem", "id": cs_id, "url": url or OWN_URL + cs_id,
          "content": "complete", "concept": concepts}
    if language:
        cs["language"] = language
    return cs


def supplement(cs_id, concepts):
    return {"resourceType": "CodeSystem", "id": cs_id, "url": OWN_URL + cs_id, "language": "en",
            "content": "supplement", "supplements": "http://unitsofmeasure.org", "concept": concepts}


def dg(lang, value, use=None):
    d = {"language": lang, "value": value}
    if use:
        d["use"] = use
    return d


class CheckConcepts(unittest.TestCase):
    def run_on(self, *resources, ids=(), vocabulary=()):
        with tempfile.TemporaryDirectory() as root:
            for sub, items in (("fsh-generated/resources", resources), ("input/vocabulary", vocabulary)):
                os.makedirs(os.path.join(root, sub))
                for r in items:
                    name = r.pop("_file", f"{r['resourceType']}-{r['id']}.json")
                    with open(os.path.join(root, sub, name), "w", encoding="utf-8") as f:
                        json.dump(r, f, ensure_ascii=False)
            p = subprocess.run([sys.executable, "-I", SCRIPT, *ids], cwd=root, capture_output=True, text=True)
            return p.returncode, p.stdout, p.stderr

    def findings(self, out):
        return [l.strip() for l in out.splitlines() if l.startswith("  ")]

    def test_clean(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "display": "Birinchi", "designation": [dg("ru", "Первый"), dg("en", "First")]},
            {"code": "a2", "display": "Ikkinchi raqam", "designation": [dg("ru", "Второй"), dg("en", "Second one")]},
        ]))
        self.assertEqual(code, 0)
        self.assertEqual(self.findings(out), [])
        self.assertIn("Checked 1 CodeSystem(s): 0 error(s), 0 warning(s).", out)

    def test_2_2_no_designation(self):
        code, out, _ = self.run_on(original("a-cs", [{"code": "a1"}]))
        self.assertEqual(code, 1)
        self.assertIn("error 2.2 #a1: no display or designation other than a definition", self.findings(out))

    def test_2_2_designation_alone_is_enough(self):
        code, out, _ = self.run_on(original("a-cs", [{"code": "a1", "designation": [dg("uz", "Birinchi")]}]))
        self.assertEqual((code, self.findings(out)), (0, []))

    def test_2_2_definition_is_not_a_term(self):
        code, out, _ = self.run_on(original("a-cs", [{"code": "a1", "designation": [dg("ru", "Определение", DEFINITION)]}]))
        self.assertEqual(code, 1)
        self.assertIn("error 2.2 #a1: no display or designation other than a definition", self.findings(out))

    def test_2_3_no_term_in_codesystem_language_is_a_warning(self):
        code, out, _ = self.run_on(original("a-cs", [{"code": "a1", "designation": [dg("ru", "Первый")]}]))
        self.assertEqual((code, self.findings(out)), (0, ["warning 2.3 #a1: no term in the CodeSystem's language 'uz'"]))

    def test_2_3_supplement_designation_in_base_language(self):
        code, out, _ = self.run_on(supplement("s-cs", [
            {"code": "TPA", "designation": [dg("ru", "Администратор"), dg("uz", "Administrator"), dg("en", "Administrator")]}]))
        self.assertEqual(code, 1)
        self.assertIn("error 2.3 #TPA: 2 preferred terms in 'en': ['(base display)', 'Administrator']", self.findings(out))

    def test_2_3_language_tags_ignore_case(self):
        code, out, _ = self.run_on(supplement("s-cs", [{"code": "mg", "designation": [dg("RU", "миллиграмм"), dg("ru", "мг")]}]))
        self.assertEqual(code, 1)

    def test_designation_without_language_uses_codesystem_language(self):
        no_lang = {"value": "Birinchisi"}
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "display": "Birinchi", "designation": [no_lang]},
            {"code": "a2", "designation": [{"value": "Ikki  nchi"}]}]))
        self.assertEqual(self.findings(out), ["error 2.3 #a1: 2 preferred terms in 'uz': ['Birinchi', 'Birinchisi']",
                                              "error 2.8 #a2: designation (?): double space: 'Ikki  nchi'"])

    def test_2_3_synonyms_alone_are_no_preferred_term(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "designation": [dg("uz", "Birinchi", SYNONYM)]},
            {"code": "a2", "designation": [dg("uz", "Ikkinchi", SYNONYM)],
             "property": [{"code": "status", "valueCode": "retired"}]},
            {"code": "a3", "designation": [{"value": "Uchinchi", "use": SYNONYM}]}]))
        self.assertEqual((code, self.findings(out)), (0, ["warning 2.3 #a1: no preferred term", "warning 2.3 #a3: no preferred term"]))

    def test_2_3_definition_is_no_term_in_the_codesystem_language(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "designation": [dg("uz", "Birinchi tartib raqami", DEFINITION), dg("ru", "Первый")]}]))
        self.assertEqual((code, self.findings(out)), (0, ["warning 2.3 #a1: no term in the CodeSystem's language 'uz'"]))

    def test_2_3_no_language_warning_needs_a_codesystem_language(self):
        code, out, _ = self.run_on(original("a-cs", [{"code": "a1", "designation": [dg("ru", "Первый")]}], language=None))
        self.assertEqual((code, self.findings(out)), (0, []))

    def test_2_3_no_language_warning_not_on_top_of_2_2(self):
        code, out, _ = self.run_on(original("a-cs", [{"code": "a1"}]))
        self.assertEqual(self.findings(out), ["error 2.2 #a1: no display or designation other than a definition"])

    def test_2_3_no_warnings_where_the_source_owns_displays(self):
        ext = original("icd-o-3", [{"code": "8000/0", "designation": [dg("ru", "Новообразование", SYNONYM)]}],
                       language="en", url="http://terminology.hl7.org/CodeSystem/icd-o-3")
        code, out, _ = self.run_on(vocabulary=[ext])
        self.assertEqual((code, self.findings(out)), (0, []))

    def test_language_tags_ignore_region(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "display": "Bir", "designation": [dg("en-US", "One"), dg("en", "First")]},
            {"code": "a2", "display": "Ikki", "designation": [dg("uz-Cyrl", "Икки"), dg("uz-Cyrl-UZ", "Иккинчи")]},
            {"code": "a3", "display": "Uch", "designation": [dg("uz-Cyrl", "Уч")]}]))
        f = self.findings(out)
        self.assertTrue(any(x.startswith("error 2.3 #a1: 2 preferred terms in 'en'") for x in f), f)
        self.assertTrue(any(x.startswith("error 2.3 #a2: 2 preferred terms in 'uz-cyrl'") for x in f), f)
        self.assertFalse(any("#a3" in x for x in f), f)

    def test_codesystem_language_ignores_case_and_region(self):
        upper = original("a-cs", [{"code": "a1", "display": "Bir", "designation": [dg("uz", "Birinchi")]}], language="UZ")
        self.assertTrue(any(x.startswith("error 2.3 #a1: 2 preferred terms in 'uz'")
                            for x in self.findings(self.run_on(upper)[1])))
        for lang in ("EN", "en-US"):
            ext = original("icd-o-3", [{"code": "8000/0", "display": "Neoplasm,  benign"}],
                           language=lang, url="http://terminology.hl7.org/CodeSystem/icd-o-3")
            self.assertEqual(self.run_on(vocabulary=[ext])[:2], (0, "\nChecked 1 CodeSystem(s): 0 error(s), 0 warning(s).\n"))

    def test_own_canonical_displays_checked_in_any_language(self):
        for lang, url in ((None, OWN_URL + "a-cs"), ("en", OWN_URL + "a-cs"), ("en", "https://dhp.uz/fhir/core/CodeSystem/a-cs")):
            code, out, _ = self.run_on(original("a-cs", [{"code": "a 1", "display": "First  one"}], language=lang, url=url))
            self.assertEqual(code, 1)
            self.assertEqual(self.findings(out), ["error 2.8 #a 1: display: double space: 'First  one'"], (lang, url))

    def test_2_2_not_for_supplement(self):
        code, out, _ = self.run_on(supplement("s-cs", [{"code": "mg"}]))
        self.assertEqual((code, self.findings(out)), (0, []))

    def test_2_3_display_and_designation_in_same_language(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "display": "Birinchi", "designation": [dg("uz", "Birinchisi")]}]))
        self.assertEqual(code, 1)
        self.assertTrue(any(f.startswith("error 2.3 #a1: 2 preferred terms in 'uz'") for f in self.findings(out)))

    def test_2_3_designation_copying_the_display(self):
        code, out, _ = self.run_on(original("a-cs", [{"code": "a1", "display": "Birinchi", "designation": [dg("uz", "Birinchi")]}]))
        self.assertEqual((code, self.findings(out)), (1, ["error 2.3 #a1: 2 preferred terms in 'uz': ['Birinchi', 'Birinchi']"]))

    def test_2_3_two_unmarked_designations(self):
        code, out, _ = self.run_on(supplement("s-cs", [
            {"code": "mg", "designation": [dg("ru", "миллиграмм"), dg("ru", "мг")]}]))
        self.assertEqual(code, 1)
        self.assertTrue(any(f.startswith("error 2.3 #mg: 2 preferred terms in 'ru'") for f in self.findings(out)))

    def test_2_3_preferred_plus_definition_is_fine(self):
        code, out, _ = self.run_on(supplement("s-cs", [
            {"code": "mg", "designation": [dg("ru", "миллиграмм", PREFERRED), dg("ru", "Тысячная доля грамма", DEFINITION),
                                           dg("uz", "milligramm", PREFERRED)]}]))
        self.assertEqual((code, self.findings(out)), (0, []))

    def test_2_3_supplement_display_is_preferred(self):
        code, out, _ = self.run_on(supplement("s-cs", [{"code": "mg", "display": "milligram", "designation": [dg("en", "mg")]}]))
        self.assertEqual((code, self.findings(out)), (1, ["error 2.3 #mg: 2 preferred terms in 'en': ['milligram', 'mg']"]))

    def test_2_3_two_preferred_terms_on_inactive_concept(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "display": "Bir", "designation": [dg("uz", "Birinchi")],
             "property": [{"code": "status", "valueCode": "retired"}]}]))
        self.assertEqual(code, 1)

    def test_2_3_preferred_use_counts_as_preferred(self):
        code, out, _ = self.run_on(supplement("s-cs", [
            {"code": "mg", "designation": [dg("ru", "миллиграмм", PREFERRED), dg("ru", "мг")]}]))
        self.assertEqual(code, 1)

    def test_2_3_missing_language_is_not_assumed_english(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "display": "Birinchi", "designation": [dg("en", "First"), dg("ru", "Первый")]}], language=None))
        self.assertEqual((code, self.findings(out)), (0, []))

    def test_2_4_shared_term_is_a_warning(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "display": "Yiring"}, {"code": "a2", "display": " yiring"}]))
        self.assertEqual(code, 1)  # the leading space is a 2.8 error
        self.assertIn("warning 2.4 #a1, #a2: share the 'uz' term 'yiring'", self.findings(out))

    def test_2_4_alone_exits_zero(self):
        code, out, _ = self.run_on(original("a-cs", [{"code": "a1", "display": "Yiring"}, {"code": "a2", "display": "Yiring"}]))
        self.assertEqual(code, 0)
        self.assertEqual(len(self.findings(out)), 1)
        self.assertIn("Checked 1 CodeSystem(s): 0 error(s), 1 warning(s).", out)

    def test_2_4_per_language(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "display": "Yiring", "designation": [dg("ru", "гной")]},
            {"code": "a2", "display": "Yiringli", "designation": [dg("ru", "гной")]}]))
        self.assertEqual(self.findings(out), ["warning 2.4 #a1, #a2: share the 'ru' term 'гной'"])

    def test_2_4_ignores_inactive_concepts(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "display": "Yiring", "property": [{"code": "status", "valueCode": "active"}]},
            {"code": "a2", "display": "Yiring", "property": [{"code": "status", "valueCode": "retired"}]},
            {"code": "a3", "display": "Yiring", "property": [{"code": "inactive", "valueBoolean": True}]},
            {"code": "a4", "display": "Yiring", "property": [{"code": "status", "valueCode": "deprecated"}]},
            {"code": "a5", "display": "Yiring", "property": [{"code": "status", "valueCode": "inactive"}]},
            {"code": "a6", "display": "yiring", "property": [{"code": "inactive", "valueBoolean": False}]},
        ]))
        self.assertEqual((code, self.findings(out)), (0, ["warning 2.4 #a1, #a6: share the 'uz' term 'yiring'"]))

    def test_2_4_supplement_designations_not_base_displays(self):
        code, out, _ = self.run_on(supplement("s-cs", [
            {"code": "a", "designation": [dg("uz", "yil"), dg("ru", "год")]},
            {"code": "{yyyy}", "designation": [dg("uz", "Yil"), dg("ru", "гг")]}]))
        self.assertEqual((code, self.findings(out)), (0, ["warning 2.4 #a, #{yyyy}: share the 'uz' term 'yil'"]))

    def test_2_4_external_canonical_designations_not_source_displays(self):
        ext = original("icd-o-3", [
            {"code": "8000/0", "display": "Neoplasm", "designation": [dg("ru", "Опухоль")]},
            {"code": "8000/1", "display": "Neoplasm", "designation": [dg("ru", "опухоль")]}],
            language="en", url="http://terminology.hl7.org/CodeSystem/icd-o-3")
        code, out, _ = self.run_on(vocabulary=[ext])
        self.assertEqual((code, self.findings(out)), (0, ["warning 2.4 #8000/0, #8000/1: share the 'ru' term 'опухоль'"]))

    def test_2_4_counts_nested_concepts(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "AAA", "display": "Guruh", "concept": [{"code": "1", "display": "Guruh"}]}]))
        self.assertEqual(self.findings(out), ["warning 2.4 #AAA, #1: share the 'uz' term 'guruh'"])

    def test_2_8_errors(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "display": "Birinchi "},
            {"code": "a2", "display": "Ikki  nchi"},
            {"code": "a3", "display": "Uch  inchi"},
            {"code": "a4", "display": "To\x07rt"},
            {"code": "a7", "display": "Yetti\x1f"},
            {"code": "a`5", "display": "Besh"},
            {"code": " a6", "display": "Olti"},
            {"code": "a8", "display": "Sakkiz\xa0"},
            {"code": "a9", "display": "To'qqiz\t"},
        ]))
        self.assertEqual(code, 1)
        f = self.findings(out)
        self.assertIn("error 2.8 #a1: display: leading or trailing whitespace: 'Birinchi '", f)
        self.assertIn("error 2.8 #a2: display: double space: 'Ikki  nchi'", f)
        self.assertIn("error 2.8 #a3: display: double space: 'Uch\\xa0 inchi'", f)
        self.assertIn("error 2.8 #a4: display: control character: 'To\\x07rt'", f)
        self.assertIn("error 2.8 #a`5: code: grave accent in code: 'a`5'", f)
        self.assertIn("error 2.8 # a6: code: leading or trailing whitespace: ' a6'", f)
        self.assertIn("error 2.8 #a7: display: control character: 'Yetti\\x1f'", f)
        self.assertEqual(sum("#a7:" in x for x in f), 1, f)
        self.assertIn("error 2.8 #a8: display: leading or trailing whitespace: 'Sakkiz\\xa0'", f)
        self.assertIn("error 2.8 #a9: display: leading or trailing whitespace: \"To'qqiz\\t\"", f)

    def test_2_8_warnings_only(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "display": "Bir\tinchi"},
            {"code": "a2", "display": "Ikki\r\nnchi"},
            {"code": "a3", "display": "Cells [#/area]"},
            {"code": "a4", "display": "Grave ` in a term is fine"},
            {"code": "a5", "display": "Mail@x $5 C:\\dir"},
            {"code": "a6", "display": "Olti\rqator"},
            {"code": "a7", "display": "Yetti\nqator"},
        ]))
        self.assertEqual(code, 0)
        self.assertEqual(self.findings(out), [
            "warning 2.8 #a1: display: tab or newline: 'Bir\\tinchi'",
            "warning 2.8 #a2: display: tab or newline: 'Ikki\\r\\nnchi'",
            "warning 2.8 #a3: display: contains #: 'Cells [#/area]'",
            "warning 2.8 #a5: display: contains $ @ \\: 'Mail@x $5 C:\\\\dir'",
            "warning 2.8 #a6: display: tab or newline: 'Olti\\rqator'",
            "warning 2.8 #a7: display: tab or newline: 'Yetti\\nqator'",
        ])

    def test_2_8_checks_designations(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "display": "Birinchi", "designation": [dg("ru", "Первый  раз")]},
            {"code": "a2", "display": "Ikkinchi", "designation": [dg("ru", "Кот-д`Ивуар")]}]))
        self.assertEqual(self.findings(out), ["error 2.8 #a1: designation (ru): double space: 'Первый  раз'"])
        self.assertIn("error 2.8 #a1: designation (ru): double space: 'Первый  раз'", self.findings(out))

    def test_2_8_skips_definitions(self):
        code, out, _ = self.run_on(original("a-cs", [
            {"code": "a1", "display": "Birinchi", "designation": [dg("ru", "Первый  по счёту ", DEFINITION)]}]))
        self.assertEqual((code, self.findings(out)), (0, []))

    def test_supplement_checks_designations_not_codes(self):
        code, out, _ = self.run_on(supplement("s-cs", [
            {"code": "{#}/L", "display": "per  liter", "designation": [dg("ru", "на литр "), dg("uz", "litrga")]}]))
        self.assertEqual(code, 1)
        self.assertEqual(self.findings(out), ["error 2.8 #{#}/L: designation (ru): leading or trailing whitespace: 'на литр '"])

    def test_external_canonical_checks_designations_only(self):
        ext = original("icd-o-3", [
            {"code": "8000/0", "display": "Neoplasm,  benign", "designation": [dg("ru", "Новообразование  доброкачественное")]},
            {"code": "8000/1", "display": "Neoplasm,  benign"}],
            language="en", url="http://terminology.hl7.org/CodeSystem/icd-o-3")
        code, out, _ = self.run_on(vocabulary=[ext])
        self.assertEqual(code, 1)
        self.assertEqual(self.findings(out), [
            "error 2.8 #8000/0: designation (ru): double space: 'Новообразование  доброкачественное'"])
        self.assertIn("input/vocabulary/CodeSystem-icd-o-3.json", out)

    def test_external_canonical_in_uzbek_checks_displays(self):
        ext = original("iccc-3-cs", [
            {"code": "I", "display": "Limfoid  leykozlar", "designation": [dg("uz", "Leykozlar")]},
            {"code": "II", "display": "Limfoid  leykozlar"},
            {"code": "III"},
            {"code": "IV `x", "display": "Boshqa"}],
            language="uz", url="http://terminology.hl7.org/CodeSystem/iccc-3")
        code, out, _ = self.run_on(vocabulary=[ext])
        f = self.findings(out)
        self.assertEqual(code, 1)
        self.assertIn("error 2.8 #I: display: double space: 'Limfoid  leykozlar'", f)
        self.assertTrue(any(x.startswith("error 2.3 #I: 2 preferred terms in 'uz'") for x in f), f)
        self.assertIn("error 2.2 #III: no display or designation other than a definition", f)
        self.assertIn("warning 2.4 #I, #II: share the 'uz' term 'limfoid  leykozlar'", f)
        self.assertFalse(any("code:" in x for x in f), f)

    def test_2_2_is_a_warning_where_the_source_owns_displays(self):
        ext = original("who-ichi", [{"code": "VA1.ZY.ZZ"}], language=None, url="http://id.who.int/icd/release/11/ichi")
        code, out, _ = self.run_on(vocabulary=[ext])
        self.assertEqual((code, self.findings(out)),
                         (0, ["warning 2.2 #VA1.ZY.ZZ: no display or designation other than a definition"]))

    def test_fragment_and_empty_codesystems(self):
        frag = original("frag-cs", [{"code": "34", "display": "Interventions"}], language=None,
                        url="http://id.who.int/icd/release/11/ichi")
        frag["content"] = "fragment"
        empty = original("empty-cs", None)
        del empty["concept"]
        code, out, _ = self.run_on(frag, empty)
        self.assertEqual((code, self.findings(out)), (0, []))
        self.assertIn("Checked 2 CodeSystem(s)", out)

    def test_unreadable_file_is_skipped(self):
        good = original("good-cs", [{"code": "g1", "display": "Yaxshi"}])
        with tempfile.TemporaryDirectory() as root:
            res = os.path.join(root, "fsh-generated", "resources")
            os.makedirs(res)
            with open(os.path.join(res, "CodeSystem-good-cs.json"), "w", encoding="utf-8-sig") as f:
                json.dump(good, f)
            with open(os.path.join(res, "CodeSystem-broken.json"), "w", encoding="utf-8") as f:
                f.write("{not json")
            p = subprocess.run([sys.executable, "-I", SCRIPT, "good-cs"], cwd=root, capture_output=True, text=True)
        self.assertEqual(p.returncode, 0, p.stderr)
        self.assertIn("Checked 1 CodeSystem(s)", p.stdout)
        self.assertIn("Skipped unreadable", p.stderr)

    def test_ids_select_codesystems(self):
        bad = original("bad-cs", [{"code": "b1"}])
        good = original("good-cs", [{"code": "g1", "display": "Yaxshi"}])
        code, out, _ = self.run_on(bad, good, ids=["good-cs"])
        self.assertEqual(code, 0)
        self.assertIn("Checked 1 CodeSystem(s)", out)
        self.assertEqual(self.run_on(bad, good, ids=["bad-cs"])[0], 1)

    def test_unknown_id_exits_2(self):
        code, _, err = self.run_on(original("a-cs", [{"code": "a1", "display": "Bir"}]), ids=["a-cs", "typo-cs"])
        self.assertEqual(code, 2)
        self.assertIn("typo-cs", err)

    def test_errors_outrank_unknown_id(self):
        code, _, err = self.run_on(original("a-cs", [{"code": "a1"}]), ids=["a-cs", "typo-cs"])
        self.assertEqual(code, 1)
        self.assertIn("typo-cs", err)

    def test_other_resources_ignored(self):
        vs = {"resourceType": "ValueSet", "id": "trap", "url": OWN_URL + "x", "_file": "CodeSystem-trap.json"}
        code, out, _ = self.run_on(vs)
        self.assertEqual(code, 0)
        self.assertIn("Checked 0 CodeSystem(s)", out)


if __name__ == "__main__":
    unittest.main(verbosity=1)
