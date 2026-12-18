-- orp-spawn settings (Navezgane default locations; change in config.lua for other maps).
Config = {
    OpenOnCharacterReady = true,
    -- Who may use /spawn to open the spawn menu at any time (a teleport): an ace, or false for nobody
    SpawnCommandAce = 'orp.admin',
    AllowLastLocation = true,
    Locations = {
        { id = 'diersville', name = 'Diersville',   subtitle = 'Town centre & residential',  x = 850,   z = 665 },
        { id = 'perishton',  name = 'Perishton',    subtitle = 'Northwest crossroads',       x = -1280, z = 1160 },
        { id = 'joel',       name = 'Outpost Joel', subtitle = 'Pine forest trading post',   x = -273,  z = 449 },
        { id = 'hospital',   name = 'Hospital',     subtitle = 'EMS medical centre',         x = 1151,  z = 637 },
        { id = 'police',     name = 'Police HQ',    subtitle = 'Law enforcement station',    x = -452,  z = 1742 },
    },
}
