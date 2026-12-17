Recipe('resourceClayLump', {
    count = '1',
    craft_area = 'forge',
    craft_time = '1',
    tags = 'use_smelter',
    craft_exp_gain = '0',
    is_trackable = 'false',
    always_unlocked = 'true',
    material_based = 'true',
    use_ingredient_modifier = 'false',
    ingredients = {
        { 'unit_clay', '5' },
    },
})

Recipe('resourceCrushedSand', {
    count = '1',
    craft_area = 'forge',
    craft_time = '1',
    tags = 'use_smelter',
    craft_exp_gain = '0',
    is_trackable = 'false',
    always_unlocked = 'true',
    material_based = 'true',
    use_ingredient_modifier = 'false',
    ingredients = {
        { 'unit_glass', '4' },
    },
})

Recipe('resourceRockSmall', {
    count = '1',
    craft_area = 'forge',
    craft_time = '1',
    tags = 'use_smelter',
    craft_exp_gain = '0',
    is_trackable = 'false',
    always_unlocked = 'true',
    material_based = 'true',
    use_ingredient_modifier = 'false',
    ingredients = {
        { 'unit_stone', '5' },
    },
})

Recipe('resourceScrapBrass', {
    count = '1',
    craft_area = 'forge',
    craft_time = '1',
    tags = 'use_smelter',
    craft_exp_gain = '0',
    is_trackable = 'false',
    always_unlocked = 'true',
    material_based = 'true',
    use_ingredient_modifier = 'false',
    ingredients = {
        { 'unit_brass', '1' },
    },
})

Recipe('resourceScrapIron', {
    count = '1',
    craft_area = 'forge',
    craft_time = '1',
    tags = 'use_smelter',
    craft_exp_gain = '0',
    is_trackable = 'false',
    always_unlocked = 'true',
    material_based = 'true',
    use_ingredient_modifier = 'false',
    ingredients = {
        { 'unit_iron', '1' },
    },
})

Recipe('resourceScrapLead', {
    count = '1',
    craft_area = 'forge',
    craft_time = '1',
    tags = 'use_smelter',
    craft_exp_gain = '0',
    is_trackable = 'false',
    always_unlocked = 'true',
    material_based = 'true',
    use_ingredient_modifier = 'false',
    ingredients = {
        { 'unit_lead', '1' },
    },
})

Recipe('ammoDartIron', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '3' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_iron' },
        },
    },
})

Recipe('ammoDartIron', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '3' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceScrapIron' },
        },
    },
})

Recipe('drinkJarEmpty', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_glass', '24' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_glass' },
        },
    },
})

Recipe('drinkJarEmpty', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceCrushedSand', '6' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceCrushedSand' },
        },
    },
})

Recipe('glassBulletproofBlockVariantHelper', {
    count = '1',
    craft_area = 'forge',
    craft_tool = 'toolForgeCrucible',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_glass', '112' },
        { 'unit_stone', '10' },
        { 'unit_lead', '40' },
        { 'unit_iron', '20' },
        { 'unit_clay', '20' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_clay,unit_stone,unit_glass,unit_iron,unit_lead' },
        },
    },
})

Recipe('glassBulletproofBlockVariantHelper', {
    count = '1',
    craft_area = 'forge',
    craft_tool = 'toolForgeCrucible',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceCrushedSand', '28' },
        { 'resourceRockSmall', '2' },
        { 'resourceScrapLead', '40' },
        { 'resourceScrapIron', '20' },
        { 'resourceClayLump', '4' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceClayLump,resourceRockSmall,resourceCrushedSand,resourceScrapIron,resourceScrapLead' },
        },
    },
})

Recipe('glassBlockVariantHelper', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_glass', '12' },
        { 'unit_lead', '5' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_clay,unit_glass,unit_lead' },
        },
    },
})

Recipe('glassBlockVariantHelper', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceCrushedSand', '3' },
        { 'resourceScrapLead', '5' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceCrushedSand,resourceScrapLead' },
        },
    },
})

Recipe('ironBars', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '100' },
        { 'unit_clay', '20' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_clay,unit_iron' },
        },
    },
})

Recipe('ironBars', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '100' },
        { 'resourceClayLump', '4' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceClayLump,resourceScrapIron' },
        },
    },
})

Recipe('ironBarsCentered', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '100' },
        { 'unit_clay', '20' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_clay,unit_iron' },
        },
    },
})

Recipe('ironBarsCentered', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '100' },
        { 'resourceClayLump', '4' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceClayLump,resourceScrapIron' },
        },
    },
})

Recipe('ironBarsCNR', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '100' },
        { 'unit_clay', '20' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_clay,unit_iron' },
        },
    },
})

Recipe('ironBarsCNR', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '100' },
        { 'resourceClayLump', '4' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceClayLump,resourceScrapIron' },
        },
    },
})

Recipe('metalTrussingIBeamBlockVariantHelper', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '40' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_iron' },
        },
    },
})

Recipe('metalTrussingIBeamBlockVariantHelper', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '40' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceScrapIron' },
        },
    },
})

Recipe('resourceArrowHeadIron', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '2' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_iron' },
        },
    },
})

Recipe('resourceArrowHeadIron', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '2' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceScrapIron' },
        },
    },
})

Recipe('resourceArrowHeadSteelAP', {
    count = '1',
    craft_area = 'forge',
    craft_tool = 'toolForgeCrucible',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '5' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '0,1,2,3,4', operation = 'perc_add', value = '.56,.56,.56,.34,.15', tags = 'unit_iron' },
        },
    },
})

Recipe('resourceArrowHeadSteelAP', {
    count = '1',
    craft_area = 'forge',
    craft_tool = 'toolForgeCrucible',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '5' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '0,1,2,3,4', operation = 'perc_add', value = '.56,.56,.56,.34,.15', tags = 'resourceScrapIron' },
        },
    },
})

Recipe('resourceBuckshot', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_lead', '3' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_lead' },
        },
    },
})

Recipe('resourceBuckshot', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapLead', '3' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceScrapLead' },
        },
    },
})

Recipe('resourceBulletCasing', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_brass', '5' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_brass' },
        },
    },
})

Recipe('resourceBulletCasing', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapBrass', '5' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceScrapBrass' },
        },
    },
})

Recipe('resourceBulletTip', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_lead', '2' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_lead' },
        },
    },
})

Recipe('resourceBulletTip', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapLead', '2' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceScrapLead' },
        },
    },
})

Recipe('resourceCement', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_stone', '10' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_stone' },
        },
    },
})

Recipe('resourceCement', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceRockSmall', '2' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceRockSmall' },
        },
    },
})

Recipe('resourceForgedIron', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '10' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_iron' },
        },
    },
})

Recipe('resourceForgedIron', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '10' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceScrapIron' },
        },
    },
})

Recipe('resourceForgedSteel', {
    count = '1',
    craft_area = 'forge',
    craft_tool = 'toolForgeCrucible',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '20' },
        { 'unit_clay', '10' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '0,1,2,3,4', operation = 'perc_add', value = '.56,.56,.56,.34,.15', tags = 'unit_iron' },
        },
    },
})

Recipe('resourceForgedSteel', {
    count = '1',
    craft_area = 'forge',
    craft_tool = 'toolForgeCrucible',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '20' },
        { 'resourceClayLump', '2' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '0,1,2,3,4', operation = 'perc_add', value = '.56,.56,.56,.34,.15', tags = 'resourceScrapIron' },
        },
    },
})

Recipe('resourceMetalPipe', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '10' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_iron' },
        },
    },
})

Recipe('resourceMetalPipe', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '10' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceScrapIron' },
        },
    },
})

Recipe('resourceNail', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '1' },
        { 'unit_clay', '5' },
    },
})

Recipe('resourceNail', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '1' },
        { 'resourceClayLump', '1' },
    },
})

Recipe('resourceRocketCasing', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering,learnable',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '50' },
        { 'unit_clay', '30' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_clay,unit_iron' },
        },
    },
})

Recipe('resourceRocketCasing', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering,learnable',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '50' },
        { 'resourceClayLump', '6' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceClayLump,resourceScrapIron' },
        },
    },
})

Recipe('resourceRocketTip', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering,learnable',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_lead', '50' },
        { 'unit_clay', '30' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_clay,unit_lead' },
        },
    },
})

Recipe('resourceRocketTip', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering,learnable',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapLead', '50' },
        { 'resourceClayLump', '6' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceClayLump,resourceScrapLead' },
        },
    },
})

Recipe('resourceScopeLens', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_glass', '56' },
        { 'unit_clay', '30' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_clay,unit_glass' },
        },
    },
})

Recipe('resourceScopeLens', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceCrushedSand', '14' },
        { 'resourceClayLump', '6' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceClayLump,resourceCrushedSand' },
        },
    },
})

Recipe('toolAnvil', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering,learnable',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '1000' },
        { 'unit_clay', '100' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_clay,unit_iron' },
            { 'passive_effect', name = 'CraftingTier', operation = 'base_set', level = '1', value = '1', tags = 'toolAnvil' },
        },
    },
})

Recipe('toolAnvil', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering,learnable',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '1000' },
        { 'resourceClayLump', '20' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceClayLump,resourceScrapIron' },
            { 'passive_effect', name = 'CraftingTier', operation = 'base_set', level = '1', value = '1', tags = 'toolAnvil' },
        },
    },
})

Recipe('toolCookingGrill', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '25' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_iron' },
            { 'passive_effect', name = 'CraftingTier', operation = 'base_set', level = '1', value = '1', tags = 'toolCookingGrill' },
        },
    },
})

Recipe('toolCookingGrill', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '25' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceScrapIron' },
            { 'passive_effect', name = 'CraftingTier', operation = 'base_set', level = '1', value = '1', tags = 'toolCookingGrill' },
        },
    },
})

Recipe('toolCookingPot', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '25' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_iron' },
            { 'passive_effect', name = 'CraftingTier', operation = 'base_set', level = '1', value = '1', tags = 'toolCookingPot' },
        },
    },
})

Recipe('toolCookingPot', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '25' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_iron' },
            { 'passive_effect', name = 'CraftingTier', operation = 'base_set', level = '1', value = '1', tags = 'toolCookingPot' },
        },
    },
})

Recipe('trapGlassBusinessCTRSheet1x1', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_glass', '20' },
        { 'unit_stone', '5' },
        { 'unit_lead', '5' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_glass,unit_lead' },
        },
    },
})

Recipe('trapGlassBusinessCTRSheet1x1', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceCrushedSand', '5' },
        { 'resourceRockSmall', '1' },
        { 'resourceScrapLead', '5' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceCrushedSand,resourceScrapLead' },
        },
    },
})

Recipe('trapGlassBusinessSheet1x1', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_glass', '20' },
        { 'unit_stone', '5' },
        { 'unit_lead', '5' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_clay,unit_stone,unit_glass,unit_lead' },
        },
    },
})

Recipe('trapGlassBusinessSheet1x1', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceCrushedSand', '5' },
        { 'resourceRockSmall', '1' },
        { 'resourceScrapLead', '5' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceCrushedSand,resourceScrapLead' },
        },
    },
})

Recipe('metalFenceRailingTrellisSheetBlockVariantHelper', {
    count = '1',
    craft_area = 'forge',
    tags = 'use_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    material_based = 'true',
    ingredients = {
        { 'unit_iron', '15' },
        { 'unit_clay', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'unit_iron' },
        },
    },
})

Recipe('metalFenceRailingTrellisSheetBlockVariantHelper', {
    count = '1',
    craft_area = 'forge',
    tags = 'replace_smelter,perkAdvancedEngineering',
    is_trackable = 'false',
    ingredients = {
        { 'resourceScrapIron', '15' },
        { 'resourceClayLump', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', operation = 'perc_add', level = '0,1,2,3,4', value = '.25,.25,.25,.12,.06', tags = 'resourceScrapIron' },
        },
    },
})
