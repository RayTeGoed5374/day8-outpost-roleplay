-- orp-casino settings. Casinos work on every map: staff put a table where they stand with /casino add
-- (see docs/CASINO.md); they are saved on the server. Casinos written here are added, for example:
-- { id = 'vegas', label = 'Lucky Seven', pos = { x = 0, y = 60, z = 0 } }
Config = {
    Casinos = {},

    -- Bets are paid from and to this account: 'cash' or 'bank'
    Account = 'cash',

    -- Smallest and largest bet per spin
    MinBet = 10,
    MaxBet = 1000,

    -- Most a character may lose per day (from ResetHour to ResetHour); 0 = no limit
    DailyLossLimit = 5000,
    ResetHour = 6,

    -- Slot machine: three reels with these symbols; weight = how often a symbol comes up,
    -- pay = what three in a row pays, times the bet. Two cherries anywhere pay TwoCherries times the bet.
    Slots = {
        { id = 'cherry', weight = 30, pay = 5 },
        { id = 'lemon',  weight = 25, pay = 8 },
        { id = 'bell',   weight = 20, pay = 12 },
        { id = 'bar',    weight = 15, pay = 20 },
        { id = 'seven',  weight = 8,  pay = 50 },
        { id = 'gem',    weight = 2,  pay = 200 },
    },
    TwoCherries = 2,

    -- Roulette with one zero (European). Pays: a number 35 to 1, red/black, odd/even and low/high 1 to 1.
    Roulette = true,

    -- Seconds between two spins of one player, against macro spam
    SpinCooldownSeconds = 2,

    -- Show every casino on the map and the compass
    Blips = true,
}
