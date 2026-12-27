#!/usr/bin/env python3
"""Checks the emotes and the 9 language files of Emobag.

    python3 tools/check.py

Stops with an error (exit code 1) when something would break or look wrong in game;
prints warnings for things worth a look. Uses only the Python standard library.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent / "Emobag"
LOCALES = ["enUS", "frFR", "deDE", "esES", "itIT", "ptBR", "ruRU", "koKR", "zhTW"]
CATEGORIES = {"HELLO", "TAVERN", "DRAMA", "SILLY", "WAR"}
WORDS = ["TARGET", "ZONE", "PLACE", "WEAPON"]

errors, warnings = [], []


def read(name):
    return (ROOT / name).read_text(encoding="utf-8")


# --- Emotes -----------------------------------------------------------------
source = read("Emotes.lua")
emotes = re.findall(r'\{ "([A-Z]+)", "([A-Z]+)", "([\w&]+)"(?:, "([A-Z]+)")? \}', source)
rows = len(re.findall(r'^\s*\{ "', source, re.M))
if len(emotes) < rows:
    errors.append(f"Emotes.lua: {rows - len(emotes)} badly written row(s)")
tokens = [e[0] for e in emotes]
for token in sorted({t for t in tokens if tokens.count(t) > 1}):
    errors.append(f"emote listed twice: {token}")
for token, category, _, _ in emotes:
    if category not in CATEGORIES:
        errors.append(f"{token}: unknown category {category}")

# --- Languages --------------------------------------------------------------
STRING = r'"((?:[^"\\]|\\.)*)"'


def parse(locale):
    text = read(f"Locales/{locale}.lua")
    strings, own = {}, {}
    for key, value in re.findall(r"^L\.(\w+)\s*=\s*" + STRING + r"\s*$", text, re.M):
        if key in strings:
            errors.append(f"{locale}: L.{key} defined twice")
        strings[key] = value
    for token, name, use in re.findall(r"^E\.(\w+)\s*=\s*\{ " + STRING + ", " + STRING + r" \}\s*$", text, re.M):
        if token in own:
            errors.append(f"{locale}: E.{token} defined twice")
        own[token] = (name, use)
    lines = len(re.findall(r"^[LE]\.\w+\s*=", text, re.M))
    if lines != len(strings) + len(own):
        errors.append(f"{locale}: {lines - len(strings) - len(own)} line(s) this script cannot read")
    return strings, own


def placeholders(text):
    return re.findall(r"%[%\w]", text)


english, english_own = parse("enUS")
for locale in LOCALES:
    strings, own = parse(locale) if locale != "enUS" else (english, english_own)
    missing = set(english) - set(strings) - {"ADDON_NAME"}
    for key in sorted(missing):
        errors.append(f"{locale}: L.{key} missing")
    for key in sorted(set(strings) - set(english)):
        errors.append(f"{locale}: L.{key} does not exist in English")
    for key, value in strings.items():
        if key in english and placeholders(value) != placeholders(english[key]):
            errors.append(f"{locale}: L.{key} has {placeholders(value)}, English has {placeholders(english[key])}")
        if not value.strip():
            errors.append(f"{locale}: L.{key} is empty")
        # In French, : ! ? and % take a space before them; the texts of the game follow it too.
        if locale == "frFR" and re.search(r"\w[:!?](?:\s|$)", value):
            errors.append(f"frFR: L.{key}: space missing before : ! or ?")

    # Commands the addon adds: one word, in small letters, each its own.
    commands = [value for key, value in strings.items() if key.startswith("CMD_")]
    for command in commands:
        if not re.fullmatch(r"/[^\W\d_]+", command) or command != command.lower() or commands.count(command) > 1:
            errors.append(f"{locale}: {command} is not a good command")

    # Words that fill themselves in: distinct, and used by the starter lines in the client's language.
    words = [strings.get(f"WORD_{w}", english[f"WORD_{w}"]) for w in WORDS]
    if len(set(words)) != len(words):
        errors.append(f"{locale}: two words have the same name")
    for key in ("STARTER_BEER", "STARTER_WEAPON"):
        for used in re.findall(r"\{(.*?)\}", strings.get(key, "")):
            if used not in words:
                errors.append(f"{locale}: L.{key} uses {{{used}}}, which is not one of its words")
        if not re.search(r"\{", strings.get(key, "")):
            errors.append(f"{locale}: L.{key} uses no word")

    # Item texts
    for token in sorted(set(english_own) - set(own)):
        errors.append(f"{locale}: E.{token} missing")
    for token in sorted(set(own) - set(tokens)):
        errors.append(f"{locale}: E.{token} is not an emote of Emotes.lua")
    names = [name for name, _ in own.values()]
    for name in sorted({n for n in names if names.count(n) > 1}):
        errors.append(f"{locale}: two emotes are called {name}")
    for token, (name, use) in own.items():
        if len(name) > 24:
            warnings.append(f"{locale}: long name for {token}: {name}")
        if len(use) > 90:
            warnings.append(f"{locale}: long text for {token} ({len(use)} characters)")

# --- What the game writes (made by tools/sentences.py) -----------------------
written = {}
for path in sorted((ROOT / "Sentences").glob("*.lua")):
    text = path.read_text(encoding="utf-8")
    found = {token: pair for token, *pair in
             re.findall(r"^    ([A-Z]+) = \{ " + STRING + ", " + STRING + r" \},$", text, re.M)}
    if len(found) != len(re.findall(r"^    \S", text, re.M)):
        errors.append(f"{path.name}: line(s) this script cannot read")
    for token, (alone, with_target) in found.items():
        if "%" in alone or with_target.count("%") > 1 or "%" in with_target.replace("%s", ""):
            errors.append(f"{path.name}: {token}: unexpected %")
    written[path.name] = set(found)
    if f"Sentences\\{path.name}" not in read("Emobag.toc"):
        errors.append(f"{path.name} is not in Emobag.toc")
for name, found in written.items():
    for token in sorted(found ^ written["enUS.lua"]):
        errors.append(f"{name}: {token} is not in every language")

# --- Texts used by the code -------------------------------------------------
code = "\n".join(p.read_text(encoding="utf-8") for p in sorted(ROOT.glob("*.lua")))
tooltips = {key for key in english if key.endswith("_TT")} if re.search(r"""\.\. "_TT"\]""", code) else set()
used = tooltips | set(re.findall(r"\bL\.([A-Z]\w+)", code)) | set(re.findall(r'"([A-Z]+_[A-Z_]+)"', code)) & set(english)
for prefix in re.findall(r'L\["([A-Z]+_)"', code):
    used |= {key for key in english if key.startswith(prefix)}
for key in sorted(set(re.findall(r"\bL\.([A-Z]\w+)", code)) - set(english)):
    errors.append(f"the code uses L.{key}, which does not exist")
for key in sorted(set(english) - used):
    warnings.append(f"L.{key} is not used by the code")

for binding in re.findall(r'<Binding name="(\w+)"', read("Bindings.xml")):
    if binding.startswith("EMOBAG_FAVORITE") or f"BINDING_NAME_{binding}" in code:
        continue
    errors.append(f"Bindings.xml: {binding} has no name")

for message in warnings:
    print("warning:", message)
for message in errors:
    print("ERROR:", message)
print(f"{len(emotes)} emotes, {len(english_own)} with their own text, {len(english)} texts, "
      f"{len(LOCALES)} languages: {len(errors)} error(s), {len(warnings)} warning(s)")
sys.exit(1 if errors else 0)
