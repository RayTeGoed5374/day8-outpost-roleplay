-- orp-bounty settings. Bounty boards work on every map: staff put a board where they stand with
-- /bountyboard add (see docs/BOUNTY.md); they are saved on the server. Boards written here are added, for example:
-- { id = 'sheriff', label = 'Sheriff bounty board', pos = { x = 0, y = 60, z = 0 } }
Config = {
    Boards = {},

    -- Rewards are paid into this account: 'cash' or 'bank'
    Account = 'bank',

    -- Pay per kill while a contract runs. The first line whose match (a Lua pattern) is found in the
    -- creature's class pays; a class without a matching line pays nothing and does not count.
    PerKill = {
        { match = 'Infernal',      pay = 100 },
        { match = 'Charged',       pay = 80 },
        { match = 'Radiated',      pay = 60 },
        { match = 'Feral',         pay = 35 },
        { match = '^animalZombie', pay = 20 },
        { match = '^zombie',       pay = 15 },
    },

    -- Contracts on every board: kills needed, minutes allowed, reward on completion.
    -- match (optional) limits the contract to classes containing that pattern.
    Contracts = {
        { id = 'sweep', label = 'Street sweep',  kills = 15, minutes = 20, reward = 400 },
        { id = 'horde', label = 'Horde breaker', kills = 40, minutes = 45, reward = 1500 },
        { id = 'feral', label = 'Feral hunt',    kills = 5,  minutes = 30, reward = 900, match = 'Feral' },
    },

    -- Most a character earns from bounties per day (from ResetHour to ResetHour); 0 = no cap
    DailyCap = 5000,
    ResetHour = 6,

    -- Minutes before a new contract after one ends (completed, failed or cancelled)
    CooldownMinutes = 10,

    -- A kill counts only when the killer is at most this many metres from the creature
    MaxKillDistance = 60,

    -- Boards on the map and the compass, with this game UI sprite
    Blips = true,
    BlipIcon = 'ui_game_symbol_map_trader',
}
