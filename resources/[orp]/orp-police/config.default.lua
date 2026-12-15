-- orp-police settings. Positions are for Navezgane; on another map, put your own here.
-- shape: { type = 'box', min = {x,y,z}, max = {x,y,z} } or { type = 'sphere', center = {x,y,z}, radius = r }
Config = {
    -- Jobs that count as police (orp-core job names)
    PoliceJobs = { 'police' },

    -- The station: go on and off duty here. Navezgane: police_station_03 in the south-west town.
    Station = { id = 'police_station', label = 'Police Station',
        shape = { type = 'box', min = { x = -482, y = 70, z = 1712 }, max = { x = -422, y = 100, z = 1772 } } },
    -- true: /duty works anywhere
    DutyAnywhere = false,

    -- The jail: a prisoner who leaves this zone is reported to every officer on duty.
    -- By default the cells of the same police station. prison_01 (683,76,1836, 100x100) is an option
    -- once its zombies are cleared.
    Jail = { id = 'police_jail', label = 'Jail',
        shape = { type = 'box', min = { x = -482, y = 70, z = 1712 }, max = { x = -422, y = 100, z = 1772 } } },
    -- Where prisoners are put and released once Day8 can teleport players (day8-core#42).
    -- Check these in game and set them to a cell and the front door of your station.
    JailCell = { x = -452, y = 77, z = 1742 },
    ReleasePoint = { x = -452, y = 77, z = 1708 },

    -- Metres between officer and suspect for cuffs, search and jail; and for fines
    InteractDistance = 4,
    FineDistance = 15,
    -- Search only cuffed suspects
    SearchNeedsCuffs = true,

    -- Fines: highest single fine, and the job account that receives paid fines (nil: the money leaves
    -- the economy)
    MaxFine = 10000,
    FineSociety = 'police',

    -- Jail: longest sentence in minutes. Time only counts while the prisoner is online.
    MaxJailMinutes = 60,

    -- The buff that holds cuffed players once Day8 can apply buffs (day8-core#42)
    CuffBuff = 'buffOrpCuffed',

    -- 911 calls: kept this many minutes, and the most open at once
    CallMinutes = 30,
    MaxCalls = 20,
    -- Seconds between two 911 calls of the same player
    CallCooldown = 60,

    -- Lines kept in a player's police record
    RecordLines = 50,
}
