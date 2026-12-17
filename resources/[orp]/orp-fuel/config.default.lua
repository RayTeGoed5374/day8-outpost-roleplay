-- orp-fuel settings (Navezgane gas stations; edit in config.lua for other maps).
Config = {
    PricePerLitre = 2,       -- currency per unit of fuel (100 = full tank)
    MaxDistance = 8.0,       -- vehicle must be within this radius of the pump
    RefuelMsPerUnit = 35,    -- time per fuel unit (100 units = 3.5 s)
    BlipIcon = 'ui_game_symbol_gas',
    Stations = {
        { id = 'diersville_gas', name = 'Diersville Pass-N-Gas',   pos = { x = 820,   y = 62, z = 695 } },
        { id = 'perishton_gas',  name = 'Perishton Fuel Stop',     pos = { x = -1240, y = 62, z = 1130 } },
        { id = 'joel_gas',       name = 'Outpost Fuel Pump',       pos = { x = -255,  y = 61, z = 465 } },
        { id = 'desert_gas',     name = 'Canyon Pass-N-Gas',       pos = { x = 640,   y = 62, z = -1120 } },
    },
}
