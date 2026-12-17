-- orp-crafting settings: job-gated and public Lua crafting benches (replaces vanilla crafting/workstations).
Config = {
    Stations = {
        {
            id = 'mechanic_bench',
            label = 'Mechanic Workbench',
            job = 'mechanic', -- nil = public bench
            pos = { x = 845, y = 62, z = 670 },
            radius = 3.0,
            blip = 'ui_game_symbol_wrench',
            recipes = {
                {
                    id = 'repair_kit',
                    item = 'resourceRepairKit',
                    label = 'Repair Kit',
                    count = 1,
                    timeMs = 4000,
                    ingredients = {
                        { item = 'resourceForgedIron', count = 2 },
                        { item = 'resourceDuctTape', count = 1 },
                    },
                },
                {
                    id = 'lockpick',
                    item = 'resourceLockPick',
                    label = 'Lockpick',
                    count = 2,
                    timeMs = 3000,
                    ingredients = {
                        { item = 'resourceForgedIron', count = 1 },
                        { item = 'resourceMechanicalParts', count = 1 },
                    },
                },
            },
        },
        {
            id = 'medical_station',
            label = 'Medical Prep Station',
            job = 'ambulance',
            pos = { x = 1154, y = 62, z = 640 },
            radius = 3.0,
            blip = 'ui_game_symbol_medical',
            recipes = {
                {
                    id = 'first_aid_bandage',
                    item = 'medicalFirstAidBandage',
                    label = 'First Aid Bandage',
                    count = 2,
                    timeMs = 3000,
                    ingredients = {
                        { item = 'medicalBandage', count = 2 },
                        { item = 'medicalAloeCream', count = 1 },
                    },
                },
                {
                    id = 'first_aid_kit',
                    item = 'medicalFirstAidKit',
                    label = 'First Aid Kit',
                    count = 1,
                    timeMs = 5000,
                    ingredients = {
                        { item = 'medicalFirstAidBandage', count = 2 },
                        { item = 'drugAntibiotics', count = 1 },
                    },
                },
            },
        },
        {
            id = 'public_camp',
            label = 'Outpost Workbench',
            job = nil,
            pos = { x = -270, y = 61, z = 452 },
            radius = 3.0,
            blip = 'ui_game_symbol_workbench',
            recipes = {
                {
                    id = 'bandage',
                    item = 'medicalBandage',
                    label = 'Cloth Bandage',
                    count = 1,
                    timeMs = 2000,
                    ingredients = {
                        { item = 'resourceCloth', count = 2 },
                    },
                },
                {
                    id = 'boiled_water',
                    item = 'drinkJarBoiledWater',
                    label = 'Boiled Water',
                    count = 1,
                    timeMs = 2500,
                    ingredients = {
                        { item = 'drinkJarRiverWater', count = 1 },
                        { item = 'resourceWood', count = 2 },
                    },
                },
            },
        },
    },
}
