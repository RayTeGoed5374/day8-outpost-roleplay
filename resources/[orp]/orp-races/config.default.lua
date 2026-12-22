-- orp-races settings. Tracks work on every map: staff build them in the game with /track (see docs/RACES.md),
-- and they are saved on the server. Tracks written here are added to those, for example:
-- { id = 'loop', label = 'City Loop', laps = 2, start = { x = 0, y = 60, z = 0 },
--   checkpoints = { { x = 0, y = 60, z = 200 }, { x = 200, y = 60, z = 200 }, { x = 0, y = 60, z = 0 } } }
-- start: where racers join (press the key there). checkpoints: in order; the last one is the finish.
Config = {
    Tracks = {},

    -- How close (metres) a racer must come to a checkpoint; fast cars need some room
    CheckpointRadius = 12,

    -- Checkpoints only count from a vehicle
    RequireVehicle = true,

    -- Racers needed before the first who joined can /race start, and the most per race
    MinRacers = 2,
    MaxRacers = 8,

    -- Cash every racer pays to join; together it is the pot. 0 = free races.
    EntryFee = 100,
    -- How the pot is split over the first places, in percent (the rest leaves the economy)
    Payout = { 70, 20, 10 },

    -- Seconds of countdown, and minutes before an unfinished race ends
    CountdownSeconds = 5,
    MaxMinutes = 15,

    -- Best times kept per track
    BestTimes = 10,

    -- Show every start line on the map and the compass, with this icon (nil = the default icon)
    Blips = true,
    BlipIcon = nil,
}
