<p align="center">
  <img src="docs/images/banner.png" alt="Emobag: all your WoW Forever emotes, in one bag" width="900">
</p>

<p align="center">
  <a href="https://github.com/sys-harmony/wow-emobag/actions/workflows/tests.yml"><img src="https://github.com/sys-harmony/wow-emobag/actions/workflows/tests.yml/badge.svg" alt="Tests"></a>
  <a href="https://github.com/sys-harmony/wow-emobag/releases"><img src="https://img.shields.io/github/v/release/sys-harmony/wow-emobag?include_prereleases&sort=semver" alt="Latest release"></a>
  <a href="https://www.curseforge.com/wow/addons/emobag"><img src="https://img.shields.io/curseforge/dt/1903543?label=CurseForge" alt="CurseForge downloads"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/sys-harmony/wow-emobag" alt="MIT license"></a>
</p>

**Emobag** puts every emote of **World of Warcraft: Forever** in a bag. Each one is an item, with an icon, a tooltip and a quality that rises as you use it. Drag them to your action bars, keep eight of them in your favorite slots, and craft your own `/me` lines. Nothing else, and in 9 languages.

Get it on [CurseForge](https://www.curseforge.com/wow/addons/emobag), [Wago](https://addons.wago.io/addons/YK9OblNL) or from the [Releases](../../releases) page. Public beta: versions are `0.x.y-beta`.

<p align="center">
  <img src="docs/images/1-bag.png" alt="The bag, with its favorite slots, its tabs and the tooltip of the chicken emote" width="720">
</p>

## Highlights

- **The client's own emotes.** The list is read from the game at login, with each command in the player's language, and an emote added by a patch shows up without an update. The addon only adds a category, an icon and, for 45 of them, an item text ([`Emotes.lua`](Emobag/Emotes.lua)).
- **The ones it hides.** Eight emotes are in the game's files, but have no command. The addon registers one for each, in the player's language and in English, and never takes a word the game already uses.
- **What it will write.** Addons cannot read the sentence the game writes for an emote. They are taken from the game's files by [`sentences.py`](tools/sentences.py), so the tooltip can show it before the click ([`Sentences/`](Emobag/Sentences)).
- **Drag and drop through macros.** Emotes have no place on an action bar of their own: the addon writes a macro when a drag starts, reuses any macro that already does the same, and deletes the new one if it never leaves the bag ([`Bars.lua`](Emobag/Bars.lua)). An emote's macro is its plain command, so it works without the addon, except for the hidden ones. When the client changes language, the macros are rewritten in the new one at login.
- **Lines that stay editable.** A `/me` button calls the line by number: edit the line and every button follows. Numbers are never reused, so an old button cannot play the wrong line ([`Lines.lua`](Emobag/Lines.lua)).
- **Every use counts.** Uses are counted where the game plays emotes, whether they come from the bag, a macro, the chat box or another addon ([`Quality.lua`](Emobag/Quality.lua)).
- **Forever's rules.** Names the game keeps secret are never read, chat lockdowns are announced rather than hit, and nothing is dragged in combat.
- **Tested in every client language.** A fake WoW client loads the addon from its TOC on Lua 5.1 and plays 8 scenarios in one game, in all 10 client languages. It also measures the window: nothing may overlap or stick out, in German or in Korean.

## Repository layout

| Path | Content |
|---|---|
| [`Emobag/`](Emobag) | The addon, exactly as players get it |
| [`tests/`](tests) | Tests on Lua 5.1: a fake WoW client (`harness.lua`), the scenarios it plays (`scenarios/`) and their runner (`run.lua`) |
| [`tools/`](tools) | `check.py`: validation of the emotes and translations; `sentences.py`: the sentences the game writes, from its files |
| [`docs/`](docs) | [Development guide](docs/development.md) (adding an emote, translating, releasing), the CurseForge and Wago page text, images |
| [`.github/workflows/`](.github/workflows) | Lint and tests on every push; release on every tag |
| `.luacheckrc`, `.pkgmeta` | Lint rules, and packaging rules for the BigWigs packager |

## Development

```sh
luacheck .                # lint
python3 tools/check.py    # emotes and translations
lua5.1 tests/run.lua      # the test scenarios, in every client language
```

**Releases** are cut by pushing a tag. The release workflow runs the lint and the tests on the tagged commit, then the [BigWigs packager](https://github.com/BigWigsMods/packager) publishes the zip. The version number comes from the tag; what changed is in [`Emobag/CHANGELOG.md`](Emobag/CHANGELOG.md).

## Bugs and ideas

Open an [issue](../../issues/new/choose): a bug form, and one for item texts. Better jokes are always welcome, in any of the 9 languages.

## License

[MIT](LICENSE) © sys-harmony. World of Warcraft and the sentences in `Emobag/Sentences/` belong to Blizzard Entertainment; this fan project is not affiliated with or endorsed by Blizzard. The emoji in the images come from [Noto Emoji](https://github.com/googlefonts/noto-emoji) (SIL Open Font License).
