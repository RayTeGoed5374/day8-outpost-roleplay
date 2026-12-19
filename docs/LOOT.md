# orp-loot

Every loot container, zombie loot bag and air drop in Outpost Roleplay is filled from Lua. The loot itself is the game's own `loot.xml`, turned into Lua tables with the same values, so out of the box the loot is what players know from the game. From there a server changes it in one readable table instead of XML.

Needs a Day8Core with the loot natives (`SetLootMode`, `RegisterLootHandler`; see day8-core `docs/LOOT.md`).

## How it works
- orp-core switches the game's loot system off (`VanillaSystems.loot = false`). orp-loot takes loot over with `SetLootMode('day8')`, which keeps containers searchable, and registers its loot handler.
- When a player opens a container nobody opened yet (or one that refilled), a zombie loot bag or an air drop crate, Day8 asks orp-loot. orp-loot rolls the container's loot list from `data/*.lua` with the game's own rules: the number of picks, probabilities and probability templates by loot stage, groups in groups, quality templates, the loot abundance options, loot stage count modifiers, requirements and the POI tier bonus (the loot stage comes from Day8, as the game computes it).
- The items go into the container on the server and players take them out in the game's loot window (Take all, or Shift-click).
- A loot list orp-loot does not know (a container of another mod) is left to the game (`Unknown = 'game'`).
- Stop orp-loot and the loot goes back to what orp-core says.

## The data: `data/*.lua`
| File | What |
|---|---|
| `containers.lua` | `LootData.containers.<name>`: every loot container (`cntBirdnest`, `gunSafe`, `airDrop`, the zombie bags, ...) |
| `groups.lua` | `LootData.groups.<name>`: every loot group |
| `templates.lua` | `LootData.probTemplates`, `LootData.qualityTemplates`, `LootData.settings` (POI tier bonus) |
| `items.lua` | the loot kind of each item (food, ammo, ...) for the abundance per kind, and which items never stack |

The keys are the attribute names of `loot.xml` and a range is a list:
```lua
LootData.groups.groupBirdnest = {
    count = { 1, 2 },
    items = {
        { item = 'resourceFeather', count = { 1, 3 } },
        { item = 'foodEgg', count = 1, loot_prob_template = 'med' },
    },
}
```
Edit these files to change the loot for good. They were made once with a converter from the game's `loot.xml` (kept out of this repository); after a game update they can be made again.

The same shape is Day8's content API (`LootContainer`, `LootGroup`, `LootProbTemplate`, ...). To make the game itself use these tables as its `loot.xml` (for the game's own rolls, loot bundles and quest rewards too), add to orp-loot's `resource.lua`:
```lua
content_scripts { 'data/*.lua', 'content/loot.lua' }
owns_config { 'loot' }
```
A test checks that this gives the same `loot.xml` as the game's own.

## Settings: `config.lua`
| Setting | Default | What |
|---|---|---|
| `Mode` | `'day8'` | `'day8'` (orp-loot fills loot), `'vanilla'` (the game's own loot.xml, also with orp-core's switch off), `'off'` (no loot) |
| `Unknown` | `'game'` | loot lists orp-loot does not know: `'game'` or `'empty'` |
| `UseGameSettings` | `true` | start from the server's own loot options (abundance, abundance per kind, max tier, treasure map chance) |
| `Abundance` | `1.0` | how much loot: 0.5 half, 2 double, 0 none |
| `AbundanceByKind` | `{}` | per kind: `{ ammo = 0.5, food = 1.5 }` (food, drinks, ammo, medical, resources, armor, melee, ranged, dukes, magazines, books) |
| `MaxQuality` | `6` | highest quality loot can have |
| `LootStage` | `Scale 1, Bonus 0, Min 1, Max 10000` | the loot stage used: the game's loot stage times Scale plus Bonus |
| `RespawnHours` | the game's | hours after a container was looted until it fills again; 0 = never |
| `RespawnOnlyWhenEmpty`, `RespawnBlockedByPlayers` | `true` | the game's refill rules |
| `Items` | `{}` | per item, everywhere: `false` (never), `{ probScale = 0.5 }`, `{ countScale = 2 }`, `{ count = { 5, 30 }, prob = 0.2 }`, `{ quality = { 1, 3 } }` |
| `Groups` | `{}` | per group: `false`, `{ count = ..., add = { entries }, remove = { names }, items = { ... } }` |
| `Containers` | `{}` | per container: the same as groups, plus `respawnHours`, `abundance`, `use = 'otherContainer'`, `bonus = { entries tried once each }`, or `false` (always empty) |
| `Zones` | `{}` | named places: `{ center = { x, y, z }, radius = 60 }` or `{ min = {...}, max = {...} }` |
| `SafeZones` | `{}` | zones where containers stay empty (spawn, towns, the police station) |
| `Rules` | `{}` | conditions (`biome`, `zone`, `poi`, `poiTier`, `hours`, `kind`, `containers`, `job`, `onDuty`) with changes (`abundance`, `lootStageScale`, `lootStageBonus`, `empty`, `chance`, `remove`, `add`) |
| `Sandbox`, `Events` | | values some loot entries look at (harvest output options, the christmas event) |

Examples are in `config.default.lua`. A few notes:
- `add` in a group or container puts entries in the list the game picks from (as in `loot.xml`). For something extra on top, use `bonus` (containers) or a rule's `add`: those entries are tried once each, after the container's own loot.
- Entries that need a perk, a quest or a book perk do not drop: ORP has no perks (skills are off), as in a game where nobody has them.

## For other resources
| Export | What |
|---|---|
| `Roll(container, lootStage, { slots, abundance })` | a roll of a container's loot: `{ { name, count, quality, mods, durability }, ... }` (to fill a crate with `FillLootContainer`, or give a job reward) |
| `RollGroup(group, lootStage)` | a roll of one group |
| `RollFor(container, player)` | what orp-loot would put in a container for that player (all settings and rules) |
| `GetContainer(name)`, `GetGroup(name)` | the data |
| `SetOverride(kind, name, value)` | change `Items`, `Groups` or `Containers` while the server runs (e.g. an event doubles the ammo) |
| `AddRule(rule)` / `RemoveRule(id)` | a rule as in `Rules`, while the server runs |
| `OnBeforeRoll(fn, resource)` / `OnAfterRoll(fn, resource)` / `RemoveHook(id)` | `fn(ctx)` before a roll: return false (empty), a list of items (use these), or nil; `fn(ctx, items)` after: return a new list or nil. `ctx` has the container, loot stage, place and player |
| `Stats()` | rolls, stacks, empty containers, safe zone hits |

```lua
exports['orp-loot']:OnAfterRoll(function(ctx, items)
    if ctx.lootList == 'cntCashRegister' then
        items[#items + 1] = { name = 'casinoCoin', count = 25 }
        return items
    end
end, GetCurrentResourceName())
```
Day8's loot events (`lootContainerOpened`, `lootContainerFilled`, `lootContainerEmptied`) work next to it, for jobs and alarms.

## Admin
`/loot` shows the statistics; `/loot roll <container> [loot stage]` shows a roll (ace `orp.admin`).
