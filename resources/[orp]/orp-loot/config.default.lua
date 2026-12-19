-- orp-loot settings. Day8 copies this file to config.lua on the first start; change config.lua,
-- never this file. Missing settings in config.lua fall back to these defaults.
--
-- What is in the loot itself (containers, groups, templates) is in data/*.lua: the game's loot.xml as Lua
-- tables, with the same values. Change those files to change the loot for good, or use the overrides
-- below to change a few things without touching them.
Config = {
    -- 'day8': orp-loot fills every loot container, zombie loot bag and air drop (needs a Day8Core
    -- with the loot natives, SetLootMode).
    -- 'vanilla': the game rolls its own loot.xml. 'off': no loot at all.
    Mode = 'day8',

    -- A loot list orp-loot does not know (a container from another mod): 'game' lets the game roll it,
    -- 'empty' leaves it empty
    Unknown = 'game',

    -- true: start from the game's own loot options of the server (loot abundance, the abundance per kind,
    -- loot max tier, treasure map chance, as set in the gameplay settings), and apply the numbers below on top
    UseGameSettings = true,

    -- Multiplies how much loot there is: 1 = the game's amounts, 0.5 = half, 2 = double, 0 = none
    Abundance = 1.0,

    -- Multiplies the amount per kind of loot (1 = as it is). Kinds: food, drinks, ammo, medical,
    -- resources, armor, melee, ranged, dukes, magazines, books
    AbundanceByKind = {},

    -- Highest quality (tier) loot can have, 1 to 6
    MaxQuality = 6,

    -- The loot stage a roll uses: the game's loot stage of the player who opens it, times Scale, plus
    -- Bonus, kept between Min and Max
    LootStage = { Scale = 1.0, Bonus = 0, Min = 1, Max = 10000 },

    -- When a looted container fills again, in in-game hours (24 = one day). nil: the game's
    -- loot_respawn_days. 0: never.
    RespawnHours = nil,
    -- true: only a container that was emptied fills again (the game's way)
    RespawnOnlyWhenEmpty = true,
    -- true: a player within 16 m holds the refill back (the game's way)
    RespawnBlockedByPlayers = true,

    -- Changes per item, in every container and group:
    --   drugJailBreakers = false                 never in loot
    --   oldCash = { countScale = 2 }             twice as much each time it drops
    --   resourceGunPowder = { probScale = 0.5 }  half as likely
    --   ammo9mmBulletBall = { count = { 5, 30 }, prob = 0.2 }   a fixed amount and chance
    --   gunHandgunT1Pistol = { quality = { 1, 3 } }
    Items = {},

    -- Changes per loot group (data/groups.lua):
    --   groupHolidayGear = false                 never rolled
    --   groupAmmoBoxes = { count = { 1, 2 }, remove = { 'ammo44MagnumBulletAP' },
    --                      add = { { item = 'ammo9mmBulletBall', count = { 10, 20 }, prob = 0.5 } } }
    --   items = { ... } instead of add/remove replaces the group's entries
    -- add puts entries in the list the game picks from, as in loot.xml (count = how many picks); an
    -- entry with force_prob = true is tried on its own, but only while a pick has found nothing yet
    Groups = {},

    -- Changes per loot container (data/containers.lua), the same keys as Groups plus:
    --   cntGunSafe = { respawnHours = 0 }        never refills
    --   cntBirdnest = { abundance = 2 }          twice as much in bird nests
    --   cntTrashBin = false                      always empty
    --   cntMyCrate = { use = 'cntAmmoCrate' }    rolls another container's loot
    --   cntBirdnest = { bonus = { { item = 'foodEgg', count = { 1, 2 }, prob = 0.5 } } }
    --                                            tried once each after the container's own loot
    Containers = {},

    -- Places by name, for Rules and SafeZones: a sphere { center = { x, y, z }, radius = 60 } or a box
    -- { min = { x, y, z }, max = { x, y, z } } (Navezgane positions in the examples)
    Zones = {},

    -- Zones where loot containers stay empty (towns, spawn, police station), e.g. { 'spawn', 'downtown' }
    SafeZones = {},

    -- Rules: when every condition in `when` holds, the roll changes. Conditions (all optional):
    --   biome = 'desert' (or a list), zone = 'downtown' (or a list), poi = 'Gas Station' (a pattern of the
    --   POI's name), poiTier = { 3, 5 }, hours = { 22, 4 } (in-game hours, may wrap), kind = 'container' |
    --   'bag' | 'airdrop', containers = { 'cntGunSafe', ... }, job = 'police' (or a list, needs orp-core),
    --   onDuty = true
    -- Changes: abundance = 1.5, lootStageScale = 1.2, lootStageBonus = 10, empty = true, chance = 0.5 (the
    --   chance the container has loot at all), remove = { 'item or group', ... }, add = { entries tried
    --   once each, e.g. { item = 'casinoCoin', count = { 5, 20 }, prob = 0.1 } }
    -- Example:
    --   { when = { biome = 'wasteland' }, abundance = 1.3, lootStageBonus = 10 },
    --   { when = { hours = { 22, 4 }, containers = { 'cntGunSafe' } }, add = { { item = 'gunHandgunT1Pistol', prob = 0.1 } } },
    --   { when = { job = 'police', onDuty = true }, empty = true },
    Rules = {},

    -- The game's own settings some loot entries look at (sandbox options, events). orp-loot has no perks,
    -- quests or book perks: entries that need those do not drop, as in a game where nobody has them.
    Sandbox = { HarvestingOutput = 1, CropOutput = 1 },
    Events = { christmas = false },

    -- Who may use /loot (test rolls and statistics)
    AdminAce = 'orp.admin',
}
