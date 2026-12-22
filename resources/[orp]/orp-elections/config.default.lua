-- orp-elections settings. Polling stations work on every map: staff put one where they stand with
-- /pollstation add (see docs/ELECTIONS.md); they are saved on the server. Stations written here are added, for example:
-- { id = 'townhall', label = 'Town hall', pos = { x = 0, y = 60, z = 0 } }
Config = {
    PollingStations = {},

    -- The name of the office
    Title = 'Mayor',

    -- What it costs to stand as a candidate, paid from the bank (not refunded)
    CandidateFee = 1000,

    -- How long candidates can register, how long the voting lasts, and how long the winner holds office (hours)
    CampaignHours = 48,
    VotingHours = 24,
    TermHours = 168,

    -- A new election starts by itself when a term ends (false: only staff start one with /election start)
    AutoRepeat = true,

    -- One vote per Steam account, so a second character of the same player cannot vote again
    OneVotePerAccount = true,

    -- Polling stations on the map and the compass, with this game UI sprite
    Blips = true,
    BlipIcon = 'ui_game_symbol_map_trader',
}
