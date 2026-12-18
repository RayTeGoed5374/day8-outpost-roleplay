-- orp-heist settings. The vault below is for Navezgane; on another map, put your own positions here.
-- shape: { type = 'box', min = {x,y,z}, max = {x,y,z} } or { type = 'sphere', center = {x,y,z}, radius = r }
-- point: where the robber stands to crack the vault (hold the key)
Config = {
    Vaults = {
        { id = 'navezgane_bank', label = 'Navezgane Bank', point = { x = -1616, y = 82, z = 1822 },
          shape = { type = 'box', min = { x = -1629, y = 70, z = 1810 }, max = { x = -1604, y = 100, z = 1835 } },
          take = { 15000, 30000 } },
    },

    -- Police on duty needed before a vault can be cracked
    MinPolice = 3,

    -- What the robber needs in the inventory to start; it is used up. count = 0 needs nothing.
    RequiredItem = { name = 'resourceLockPick', count = 2 },

    -- Seconds to hold the key at the vault before the heist starts
    CrackSeconds = 10,

    -- Seconds the robbers must stay inside the bank while the vault opens
    Seconds = 300,

    -- Minutes before the same vault can be robbed again, and before any vault can be robbed again
    CooldownMinutes = 240,
    GlobalCooldownMinutes = 60,

    -- Jobs that can never rob a vault
    BlockedJobs = { 'police', 'ambulance' },

    -- Share the take with every other player in the bank who is not in a blocked job (the crew)
    ShareWithCrew = true,

    -- Show a marker at the vault (the bank already has a blip from orp-bank)
    Marker = true,
}
