-- orp-gangs settings. Turfs work on every map: staff mark one where they stand with
-- /turf add <id> <radius> [label] (see docs/GANGS.md); they are saved on the server. Turfs written here are added, for example:
-- { id = 'docks', label = 'The docks', pos = { x = 0, y = 60, z = 0 }, radius = 40 }
Config = {
    Turfs = {},

    -- What founding a gang costs, paid from the bank
    CreateFee = 5000,

    -- Most members per gang, and the longest gang name
    MaxMembers = 12,
    NameMax = 24,

    -- Members of one gang who must stand on a turf, with no other gang there, to capture it
    MinMembersToCapture = 2,

    -- Minutes a turf must be held to change hands; progress pauses while another gang is there too
    CaptureMinutes = 5,

    -- Minutes after a capture during which nobody can take the turf
    ProtectionMinutes = 60,

    -- What every turf pays its gang each hour, into the gang account
    IncomePerHour = 250,

    -- Members put money in the gang account from and leaders take it out to this account: 'cash' or 'bank'
    Account = 'cash',

    -- How often turfs are checked, in seconds
    TickSeconds = 15,

    -- Turfs on the map and the compass, with this game UI sprite
    Blips = true,
    BlipIcon = 'ui_game_symbol_map_trader',
}
