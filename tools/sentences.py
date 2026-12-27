#!/usr/bin/env python3
"""Writes Emobag/Sentences/: what the game writes in the chat for each emote.

    python3 tools/sentences.py 1.60.1.71619

Addons cannot read these sentences, so they come from the game's files for the given build,
through wago.tools. Uses only the Python standard library.
"""
import csv
import io
import re
import sys
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent / "Emobag"
LOCALES = ["enUS", "frFR", "deDE", "esES", "esMX", "ptBR", "ruRU", "koKR", "zhTW"]
# The game has no Italian sentences: it writes the English ones.
TEST = {"enUS": 'if GetLocale() ~= "enUS" and GetLocale() ~= "enGB" and GetLocale() ~= "itIT" then return end'}
WITH_TARGET, ALONE = "2", "6"   # RelationshipFlags of what the player reads


def table(name, build, locale):
    url = f"https://wago.tools/db2/{name}/csv?build={build}&locale={locale}"
    request = urllib.request.Request(url, headers={"User-Agent": "curl/8"})
    with urllib.request.urlopen(request, timeout=60) as answer:
        return list(csv.DictReader(io.StringIO(answer.read().decode("utf-8-sig"))))


def quoted(text):
    return '"' + text.replace("\\", "\\\\").replace('"', '\\"') + '"'


def main(build):
    listed = set(re.findall(r'\{ "([A-Z]+)", "[A-Z]+", "', (ROOT / "Emotes.lua").read_text(encoding="utf-8")))
    tokens = {row["ID"]: row["Name"] for row in table("EmotesText", build, "enUS")}
    print("in the game, not in Emotes.lua:", " ".join(sorted(set(tokens.values()) - listed)) or "none")
    print("in Emotes.lua, not in the game:", " ".join(sorted(listed - set(tokens.values()))) or "none")
    missing = re.search(r"MISSING = \{(.*?)\}", (ROOT / "Emotes.lua").read_text(encoding="utf-8"), re.S)[1]
    print("in MISSING, but in the game:", " ".join(sorted(set(re.findall("[A-Z]+", missing)) & set(tokens.values()))) or "none")
    for locale in LOCALES:
        sentences = {}
        for row in table("EmotesTextData", build, locale):
            token = tokens.get(row["EmotesTextID"])
            if token in listed and row["RelationshipFlags"] in (WITH_TARGET, ALONE):
                sentences.setdefault(token, {})[row["RelationshipFlags"]] = re.sub(" +", " ", row["Text_lang"]).strip()
        lines = [f"    {token} = {{ {quoted(s.get(ALONE, ''))}, {quoted(s.get(WITH_TARGET, ''))} }},"
                 for token, s in sorted(sentences.items()) if any(s.values())]
        (ROOT / "Sentences" / f"{locale}.lua").write_text("\n".join([
            f"-- What the game writes for each emote: without a target, then with one. {locale}, build {build}.",
            "-- Made by tools/sentences.py: do not edit.",
            TEST.get(locale, f'if GetLocale() ~= "{locale}" then return end'),
            "local _, ns = ...",
            "ns.sentences = {", *lines, "}", ""]), encoding="utf-8", newline="\n")
        print(f"{locale}: {len(lines)} sentences")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
