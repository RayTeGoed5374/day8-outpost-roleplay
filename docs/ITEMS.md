# orp-items: every item and recipe in Lua

ORP owns its items and recipes. `orp-items` defines every item and every recipe of 7 Days to Die 3.5 in Lua, and it owns both configs (`owns_config { 'items', 'recipes' }`): the game no longer loads its own `items.xml` and `recipes.xml`. Day8 builds both from these Lua files when the server starts and hands them to the game, which registers them with its own code (Day8Core 0.7.67+).

```
resources/[orp]/orp-items/
  resource.lua
  content/items/      ammo.lua  armor.lua  book.lua  clothing.lua  drink.lua  food.lua  gun.lua  melee.lua  ...  misc.lua
  content/recipes/    backpack.lua  campfire.lua  chemistrystation.lua  cementmixer.lua  forge.lua  workbench.lua
```

## Changing an item
Edit its `Item` in the file of its category:
```lua
Item('drinkJarBoiledWater', {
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
- An item that is not in these files does not exist on the server. Order does not matter: an item always loads after the item it extends.

## Changing a recipe
Recipes are in `content/recipes/`, one file per workstation (`backpack.lua` for recipes without one):
```lua
Recipe('ammo9mmBulletBall', {
    count = '1',
    craft_area = 'workbench',
    craft_time = '2.4',
    tags = 'workbenchCrafting',
    ingredients = {
        { 'resourceBulletTip', '1' },
        { 'resourceGunPowder', '1' },
        { 'resourceBulletCasing', '1' },
    },
})
```
Leave a recipe out to remove it. One item may have several recipes.

## New items
Add an `Item(name, { ... })` in a file of your own in `content/items/`, and its `Recipe` in `content/recipes/`. See the Day8 content API for every function.

## Where the files came from
They were generated once from the game's own data (3.5 b16) and checked: all 1450 items and 633 recipes are identical to the game's. From now on these files are the source and are changed by hand.

## Install
`ensure orp-items` in `resources.cfg`, after `orp-core`. It is a content resource: changes take effect at the next server start.
