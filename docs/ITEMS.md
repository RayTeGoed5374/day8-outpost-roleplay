# orp-items: every item in Lua

ORP owns its items. `orp-items` defines every item of 7 Days to Die 3.5 in Lua, one `ReplaceItem` per item, so the server's item data comes from these files and not from the game's XML. Day8 turns them into game data when the server starts (Day8Core 0.7.65+, the Lua content API).

```
resources/[orp]/orp-items/
  resource.lua
  content/items/
    ammo.lua  armor.lua  book.lua  clothing.lua  drink.lua  drug.lua  food.lua  gun.lua  medical.lua
    melee.lua  mod.lua  quest.lua  resource.lua  tier.lua  tool.lua  vehicle.lua  ...  misc.lua
```

## Changing an item
Edit its `ReplaceItem` in the file of its category. A definition looks like this:
```lua
ReplaceItem('drinkJarBoiledWater', {
    extends = 'drinkJarBase',
    tags = 'drink',
    properties = {
        Stacknumber = '10',
        Action0 = {
            Class = 'Eat',
            Delay = '1',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$waterAmountAdd', operation = 'add', value = '35' },
        },
    },
})
```
- `properties`: the item's settings; a table inside it (`Action0 = { ... }`) is a group of settings.
- `effects`: what the item does (passive and triggered effects, with their requirements).
- `raw`: anything else, written as elements.
- The whole definition is replaced: what is not in the Lua, the item does not have.

## New items
Use `Item(name, { ... })` in a file of your own in `content/items/`. See the Day8 content API for every function.

## Where the files came from
They were generated once from the game's own item data (3.5 b16) and checked: all 1450 items are identical to the game's. From now on these files are the source and are changed by hand.

## Install
`ensure orp-items` in `resources.cfg`, after `orp-core`. It is a content resource: changes take effect at the next server start.
