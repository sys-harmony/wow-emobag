# Developing Emobag

`docs/`, `tests/` and `tools/` are for development: they never go into the players' zip (see `.pkgmeta`).

## Ground rules

WoW: Forever runs the modern client API (Midnight era) on Lua 5.1. Four rules shape the addon:

- **Macros are out of reach in combat.** They cannot be created, edited, deleted or picked up then: `Bars.lua` checks `InCombatLockdown()` before each of these. Playing an emote is fine.
- **Never delete a macro that may be on a bar.** Only the macro made for the drag under way can go, and only when the item is dropped back in the bag. `fresh` in `Bars.lua` keeps track of it.
- **Secret values.** Names can be secret: test them with `ns.IsSecret` before using them.
- **Identifiers are frozen.** An emote's token and a line's number are the keys of the players' saved data and of their macros: they never change, and a line's number is never reused.

## The files

Everything below lives in `Emobag/`, the addon folder.

| File | Role |
|---|---|
| `Locales/*.lua` | The texts, one language per file. `enUS.lua` is the fallback for every other one |
| `Sentences/*.lua` | What the game writes in the chat for each emote, one language per file. Made by `tools/sentences.py`, never edited by hand |
| `Core.lua` | Saved variables and migrations, small helpers, `/emobag` commands, startup |
| `Emotes.lua` | The list of emotes (category, icon, joke binding) and its match with the client's own list |
| `Quality.lua` | Counting uses, and the quality they give |
| `Lines.lua` | The player's `/me` lines: words that fill themselves in, crafting, playing |
| `Bars.lua` | The macros behind drag and drop |
| `Bag.lua` | The window: favorite slots, tabs, the emotes as icons or by name, search, tooltips, right-click menu |
| `Workshop.lua` | The bottom of the window, where `/me` lines are written |
| `Options.lua` | Options panel, add-ons menu button, key bindings |
| `Minimap.lua` | The minimap button |
| `CHANGELOG.md` | What changes, version by version, for players |

The text of the CurseForge and Wago page is in `docs/description.md`, English first, then French.

## Items

Everything in the bag is an item: a table with `key`, `category`, `icon`, `name` and `search`. An emote also has `token` and `command`, a line has `line`. The key is what gets saved: the emote's token (`CHICKEN`) or `me:<number>`.

The client's emotes are read at login from its own globals (`EMOTE1_TOKEN`, `EMOTE1_CMD1`...). Most emotes have several commands, in the client's language and in English, in no fixed order; two emotes can share one, and the game then plays the last of them. `MainCommand` picks the one to show and to put in macros: a command that plays this emote and no other, in the client's language if there is one. `ENGLISH` in `Emotes.lua` tells the English ones.

The client's list is the one of modern WoW, and Forever only has the emotes of Classic: the others would do nothing. They are in `MISSING`, in `Emotes.lua`. `tools/sentences.py` compares both lists with the game's files.

The other way round, the game has eight emotes that the client's list lacks. They are in `HIDDEN`, with an English command; the one in the client's language is `L.CMD_<TOKEN>`. Both are registered as slash commands of the addon, which come before the emotes in the chat box: pick a word that no emote of that language uses. If one is taken anyway, the emote keeps its other command.

An emote the client lacks is left out; one that `Emotes.lua` does not know goes to the Silly pouch with a default icon.

## Saved data

Everything is in `EmobagDB`, for the account, with a `schema` number. To change its format, raise `SCHEMA` in `Core.lua` and add a numbered migration to `MIGRATIONS`. Never edit a migration that has been published: add a new one.

Everything saved is independent of the client's language, but an emote's macro holds a command of that language: in another one, it does nothing, or plays another emote. `commands` notes the emote behind each command found in a macro, for each language, and `macroLanguages` the language the macros of the account and of each character are in. When it is not the client's, `TranslateMacros` in `Bars.lua` rewrites them at login, once. It only touches a macro that holds one emote command and nothing else, and leaves the name the player gave it.

Lines are saved with English words (`{target}`), whatever the language they were typed in, so they survive a change of client language.

A new option is declared in `DEFAULTS` (`Core.lua`) and in the `OPTIONS` list (`Options.lua`), with its texts in each language.

## Adding or changing an emote

One entry in `Emotes.lua`: token, category, icon, and optionally a joke binding (`SHAME`, `DRUNK` or `FEELINGS`).

```lua
{ "CHICKEN", "SILLY", "Spell_Magic_PolymorphChicken", "SHAME" },
```

Icons are the game's own (`Interface\Icons\...`). A missing one shows as a green square: scroll through the whole bag after a change.

To give it an item text, add a line to **every** file of `Locales/`: its name, then its effect.

```lua
E.CHICKEN = { "Chicken", "Removes all dignity for 10 sec. Cannot be dispelled." }
```

Rules for these texts:

- They read like a real item of the game in that language: "sec.", "yd range", "Requires Mining (1)". Write the joke again rather than translating it.
- One or two short sentences, 90 characters at most.
- They laugh at the emote or at the player using it, never at a class of real people.

After a game update, take its sentences again with the build number shown on the login screen: `python3 tools/sentences.py 1.60.1.71619`. An emote without a sentence only loses that line of its tooltip.

## Translating

Each file of `Locales/` starts with a test of `GetLocale()`. `esES.lua` serves both `esES` and `esMX`. `python3 tools/check.py` finds missing texts, wrong placeholders and names used twice.

The words `{target}`, `{zone}`, `{place}` and `{weapon}` are translated (`L.WORD_...`): the starter lines must use the translated ones.

## Tests

`lua5.1 tests/run.lua` plays every scenario in all 10 client languages; `lua5.1 tests/run.lua frFR` plays one, with the full log.

`tests/harness.lua` is a fake client. It is strict on purpose: a widget method it does not know, a macro name too long, a chat message during a lockdown or the deletion of a macro that is on a bar all fail. It also knows where every widget stands, and `02_bag.lua` checks that nothing overlaps.

What it cannot tell is how the window looks. Before a release, in game: open every tab, drag an emote to a bar and to a favorite slot, craft a line, play it with and without a target.

## Releasing

1. Rename the first section of `Emobag/CHANGELOG.md` to the new version: `## 0.2.0-beta (2027-01-15)`.
2. Update `docs/description.md` if needed, and the page on each site by hand.
3. Commit, then push a tag of the same name: `git tag 0.2.0-beta && git push origin main 0.2.0-beta`.

The release workflow runs the lint and the tests, checks that the changelog names the tag, then publishes to GitHub Releases. It also publishes to CurseForge and Wago once these are in place:

- in `Emobag.toc`, the two project numbers: `## X-Curse-Project-ID:` and `## X-Wago-ID:`;
- in the repository's secrets, `CF_API_TOKEN` and `WAGO_API_TOKEN`.
