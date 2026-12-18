-- orp-lottery settings. Kiosks work on every map: staff put one where they stand with
-- /lotterykiosk add (see docs/LOTTERY.md); they are saved on the server. Kiosks written here are added, for example:
-- { id = 'square', label = 'Lottery kiosk', pos = { x = 0, y = 60, z = 0 } }
Config = {
    Kiosks = {},

    -- Tickets are paid from and the prize into this account: 'cash' or 'bank'
    Account = 'bank',

    TicketPrice = 100,

    -- Most tickets one character holds in one draw
    MaxTickets = 10,

    -- Percent of every ticket that does not go into the pot. It goes to this job's society account,
    -- or leaves the economy when HouseSociety is nil.
    HousePercent = 10,
    HouseSociety = nil,

    -- The draw is every day at this hour (server time, 0-23)
    DrawHour = 20,

    -- Fewer tickets than this, or fewer different players than MinPlayers: no winner, the pot and the
    -- tickets stay for the next draw
    MinTickets = 2,
    MinPlayers = 2,

    -- Added to the pot when a new round starts after a win
    SeedPot = 0,

    -- Kiosks on the map and the compass, with this game UI sprite
    Blips = true,
    BlipIcon = 'ui_game_symbol_coin',
}
