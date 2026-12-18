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

    -- Blackjack against the dealer: endless deck, the dealer stands on 17, a blackjack pays
    -- BlackjackPays times the bet on top (1.5 = 3 to 2), double down on the first two cards.
    Blackjack = true,
    BlackjackPays = 1.5,

    -- Dice: two dice; bet under 7, on 7 or over 7. Pay = what comes back, times the bet.
    Dice = { under = 2, seven = 5, over = 2 },

    -- Wheel of fortune: the wheel stops on a segment; mult = what comes back, times the bet,
    -- count = how many segments of that kind the wheel has. Set to false to switch it off.
    Wheel = {
        { mult = 0,  count = 39 },
        { mult = 1,  count = 5 },
        { mult = 2,  count = 5 },
        { mult = 3,  count = 2 },
        { mult = 5,  count = 1 },
        { mult = 10, count = 1 },
        { mult = 15, count = 1 },
    },

    -- Seconds between two spins of one player, against macro spam
    SpinCooldownSeconds = 2,

    -- Show every casino on the map and the compass
    Blips = true,
}
