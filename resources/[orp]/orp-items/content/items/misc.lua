ReplaceItem('partsMaster', {
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'missingIcon',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mmetal',
        RepairTools = 'resourceRepairKit',
        Stacknumber = '50',
        DegradationBreaksAfter = 'false',
        EconomicValue = '750',
        Group = 'Resources',
    },
})

ReplaceItem('bucketEmpty', {
    tags = 'scrap100',
    properties = {
        HoldType = '34',
        Meshfile = '@:Other/Items/Crafting/Metal/IronBucketEmptyPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mmetal',
        Stacknumber = '1',
        EconomicValue = '84',
        Class = 'ItemClassWaterContainer',
        WaterCapacity = '1',
        SoundPickup = 'bucket_grab',
        SoundPlace = 'bucket_place',
        Action0 = {
            Class = 'BailLiquid',
            Delay = '.35',
            Sound_start = 'bucketbail_water',
        },
        Action1 = {
            Class = 'CollectWater',
            Delay = '.35',
            Change_item_to = 'bucketRiverWater',
            ReduceWater = 'true',
            Sound_start = 'bucketfill_water',
        },
        Group = 'Tools/Traps',
    },
})

ReplaceItem('bucketRiverWater', {
    properties = {
        HoldType = '34',
        Meshfile = '@:Other/Items/Crafting/Metal/IronBucketWaterPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mmetal',
        Stacknumber = '1',
        EconomicValue = '88',
        Class = 'ItemClassWaterContainer',
        WaterCapacity = '1',
        InitialFillRatio = '1.0',
        SoundPickup = 'bucket_water_grab',
        SoundPlace = 'bucket_water_place',
        Action1 = {
            Class = 'DumpWater',
            Delay = '.5',
            Change_item_to = 'bucketEmpty',
            Sound_start = 'bucketplace_water',
        },
        Group = 'Tools/Traps',
    },
})

ReplaceItem('invisibleRecipesForRepairCost', {
    extends = 'schematicMaster',
    properties = {
        CreativeMode = 'None',
    },
})

ReplaceItem('plantedGraceCorn1Schematic', {
    extends = 'schematicNoQualityRecipeMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'plantedCorn1',
        CustomIconTint = 'ff9f9f',
        Unlocks = 'plantedGraceCorn1',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'plantedGraceCorn1', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('skillBookMaster', {
    extends = 'schematicMaster',
    properties = {
        CreativeMode = 'None',
        EconomicValue = '500',
        Action0 = {
            Class = 'Eat',
            Consume = 'true',
            Delay = '1.0',
            ActionExpBonusMultiplier = '0',
            Sound_start = 'recipe_unlocked',
        },
    },
})

ReplaceItem('blankNoteMaster', {
    properties = {
        CreativeMode = 'None',
        HoldType = '21',
        Meshfile = '@:Other/Items/Misc/bookPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mpaper',
        CustomIcon = 'questMaster',
        Stacknumber = '50',
        EconomicValue = '1600',
        SellableToTrader = 'false',
        Weight = '2',
        ScrapTimeOverride = '10.0',
        Group = 'Special Items',
    },
})

ReplaceItem('noteDuke01', {
    extends = 'blankNoteMaster',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'readTheNote',
        CustomIcon = 'challengeQuestMaster',
        NoScrapping = 'true',
        SoundPickup = 'map_grab',
        SoundPlace = 'map_place',
        Action0 = {
            Class = 'Eat',
            Delay = '1.0',
            Sound_start = 'read_mod',
            Sound_in_head = 'true',
            PromptTitle = 'noteDuke01',
            PromptDescription = 'noteDuke01Desc',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '100' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '.dukeNoteRead', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveBuff', buff = 'buffDukeNote' },
        },
    },
})

ReplaceItem('challengeQuestMaster', {
    extends = 'questMaster',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'qc_ZombieGroupDesc',
        CustomIcon = 'challengeQuestMaster',
        EconomicValue = '400',
    },
})

ReplaceItem('treasureQuestMaster', {
    extends = 'questMaster',
    tags = 'treasureMap',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'qt_desc',
        CustomIcon = 'treasureQuestMaster',
    },
})

ReplaceItem('q_basicSurvival', {
    extends = 'questMaster',
    properties = {
        CreativeMode = 'None',
        Action0 = {
            QuestGiven = 'intro_buried_supplies',
        },
    },
})

ReplaceItem('qt_taylor', {
    extends = 'treasureQuestMaster',
    properties = {
        SoundPickup = 'map_grab',
        SoundPlace = 'map_place',
        Action0 = {
            QuestGiven = 'treasure_taylor',
        },
    },
})

ReplaceItem('qt_nickole', {
    extends = 'treasureQuestMaster',
    properties = {
        SoundPickup = 'map_grab',
        SoundPlace = 'map_place',
        Action0 = {
            QuestGiven = 'treasure_nickole',
        },
    },
})

ReplaceItem('qt_stephan', {
    extends = 'treasureQuestMaster',
    properties = {
        SoundPickup = 'map_grab',
        SoundPlace = 'map_place',
        Action0 = {
            QuestGiven = 'treasure_stephan',
        },
    },
})

ReplaceItem('qt_jennifer', {
    extends = 'treasureQuestMaster',
    properties = {
        SoundPickup = 'map_grab',
        SoundPlace = 'map_place',
        Action0 = {
            QuestGiven = 'treasure_jennifer',
        },
    },
})

ReplaceItem('qt_claude', {
    extends = 'treasureQuestMaster',
    properties = {
        SoundPickup = 'map_grab',
        SoundPlace = 'map_place',
        Action0 = {
            QuestGiven = 'treasure_claude',
        },
    },
})

ReplaceItem('qt_sarah', {
    extends = 'treasureQuestMaster',
    properties = {
        SoundPickup = 'map_grab',
        SoundPlace = 'map_place',
        Action0 = {
            QuestGiven = 'treasure_sarah',
        },
    },
})

ReplaceItem('qt_raphael', {
    extends = 'treasureQuestMaster',
    properties = {
        SoundPickup = 'map_grab',
        SoundPlace = 'map_place',
        Action0 = {
            QuestGiven = 'treasure_raphael',
        },
    },
})

ReplaceItem('qtest_nextTraderAdmin', {
    extends = 'questMaster',
    properties = {
        ItemTypeIcon = 'computer',
        CustomIconTint = '210,0,210',
        Action0 = {
            QuestGiven = 'test_nexttrader',
        },
        CreativeMode = 'Dev',
        Group = 'Special Items',
    },
})

ReplaceItem('candle', {
    tags = 'junk',
    properties = {
        Class = 'ItemClassTorch',
        DisplayType = 'meleeCandle',
        HoldType = '49',
        Meshfile = '@:Other/Items/Tools/candlePrefab.prefab',
        Material = 'Morganic',
        Stacknumber = '50',
        EconomicValue = '24',
        SoundPickup = 'candle_grab',
        SoundPlace = 'candle_place',
        Group = 'Decor/Miscellaneous',
        LightValue = '.16',
        LightSource = 'lightSource',
        AlwaysActive = 'true',
        Action1 = {
            Class = 'PlaceAsBlock',
            Delay = '.5',
            Blockname = 'candleWallLightPlayer',
        },
    },
    effects = {
        { 'effect_group', name = 'light/douse always', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AttachParticleEffectToEntity', particle = 'p_candle_firstperson', parent_transform = '.item',
                { 'requirement', name = 'CVarCompare', cvar = '_underwater', operation = 'LT', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemoveParticleEffectFromEntity', particle = 'p_candle_firstperson' },
            { 'triggered_effect', trigger = 'onSelfWaterSurface', action = 'AttachParticleEffectToEntity', particle = 'p_candle_firstperson', parent_transform = '.item' },
            { 'triggered_effect', trigger = 'onSelfWaterSubmerge', action = 'RemoveParticleEffectFromEntity', particle = 'p_candle_firstperson' },
            { 'passive_effect', name = 'HypothermalResist', operation = 'base_add', value = '5',
                { 'requirement', name = 'CVarCompare', cvar = '_underwater', operation = 'LT', value = '1' },
            },
        },
    },
})

ReplaceItem('smallEngine', {
    tags = 'junk',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MsmallEngine',
        RepairTools = 'resourceRepairKit',
        Stacknumber = '1',
        Weight = '200',
        EconomicValue = '1000',
        Group = 'Resources',
        DegradationBreaksAfter = 'false',
        SoundPickup = 'engine_grab',
        SoundPlace = 'engine_place',
        Attributes = {
            DegradationMax = '1000,6000',
            VehicleNoise = '1,.1',
            VehicleMaxSpeed = '5,18',
            VehicleAcceleration = '7,14',
            VehicleMetersPerLiter = '8,12',
            VehicleIdleSecondsPerLiter = '6,12',
            VehicleStartDelayInSeconds = '1,.1',
            VehicleStartChance = '.5,.99',
            VehicleTankSize = '1000, 2000',
            VehicleFuelItem = 'ammoGasCan',
        },
    },
    raw = {
        { 'property', name = 'Material', value = 'MmechanicalParts' },
    },
})

ReplaceItem('carBattery', {
    tags = 'junk,scrap100',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        UnlockedBy = 'craftingElectrician',
        Material = 'MresourceScrapLeadLarge',
        Stacknumber = '1',
        Weight = '160',
        EconomicValue = '500',
        Group = 'Resources,Chemicals',
        DegradationBreaksAfter = 'false',
        ShowQuality = 'true',
        SoundPickup = 'battery_lead_grab',
        SoundPlace = 'battery_lead_place',
        Attributes = {
            DegradationMax = '1000,6000',
            BatteryMaxLoadInVolts = '24, 36',
            BatteryDischargeTimeInMinutes = '30,90',
        },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '5000,10000', tier = '1,6' },
        },
    },
})

ReplaceItem('casinoCoin', {
    tags = 'dukes,scrap100',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceScrapBrassSmall',
        MeltTimePerUnit = '.4',
        Weight = '1',
        Stacknumber = '20000',
        EconomicValue = '5',
        EconomicBundleSize = '1',
        SellableToTrader = 'false',
        SoundPickup = 'coins_grab',
        SoundPlace = 'coins_place',
    },
})

ReplaceItem('oldCash', {
    tags = 'dukes',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MoldCash',
        FuelValue = '1',
        Weight = '1',
        Stacknumber = '10000',
        EconomicValue = '7',
        Group = 'Resources',
        SoundPickup = 'oldcash_grab',
        SoundPlace = 'oldcash_place',
    },
})

ReplaceItem('solarCell', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mglass',
        NoScrapping = 'true',
        Stacknumber = '1',
        Weight = '0',
        EconomicValue = '12000',
        TraderStageTemplate = 'electricTier3',
        Group = 'Resources',
        SoundPickup = 'solarcell_grab',
        SoundPlace = 'solarcell_place',
        SellableToTrader = 'false',
        ShowQuality = 'true',
        Attributes = {
            DegradationMax = '1000,6000',
        },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '1000,6000', tier = '1,6' },
        },
    },
})

ReplaceItem('wildChicken', {
    tags = 'wildChicken',
    properties = {
        Class = 'ItemClassWildChicken',
        CreativeMode = 'None',
        HoldType = '88',
        Meshfile = '@:Entities/Animals/Bird/animalBirdChickenHeldPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MfoodRawMeat',
        Stacknumber = '1',
        Weight = '14',
        EconomicValue = '0',
        SellableToTrader = 'false',
        Group = 'Resources',
        DegradationBreaksAfter = 'false',
        SoundPickup = 'chickenwild_grab',
        SoundPlace = 'chickenwild_place',
        RestrictedMove = 'true,CollectorCatalysts,ToolBelt',
        Candrop = 'false',
        FreakoutTime = '5000',
        SneakModifier = '-0.1',
        RunModifier = '3',
        DecayModifier = '.5',
        NoScrapping = 'true',
        PickupStressCVar = 'stressTimer',
        PickedUpEntityName = 'animalChicken',
        PickedUpAltEntityName = 'animalChickenHostile',
        PickupSound = 'chickenpickup',
        DropSound = 'chickendrop',
        DropSoundMaxStress = 'chickenstressmax_drop',
        StressSound = 'chickenstress',
        MaxStressSound = 'chickenstressmax',
        DropEntityBuff = 'buffChickenStressChicken',
        PickupPlayerBuff = 'buffChickenStress',
        ZombieHordeGS = '15',
        AngryChickenGS = '30',
        MurderChickensGS = '100',
        FullStressDropStress = '40000',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'triggered_effect', trigger = 'onSelfHoldingItemCreated', action = 'AddBuff', buff = 'buffChickenStress' },
        },
    },
})

ReplaceItem('domesticatedChicken', {
    tags = 'domesticatedChicken',
    properties = {
        CreativeMode = 'Player',
        HoldType = '88',
        Meshfile = '@:Entities/Animals/Bird/animalBirdChickenHeldPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MfoodRawMeat',
        Stacknumber = '1',
        Weight = '14',
        EconomicValue = '200',
        Group = 'Resources',
        DegradationBreaksAfter = 'false',
        SoundPickup = 'chickendomesticated_grab',
        SoundPlace = 'chickendomesticated_place',
    },
})

ReplaceItem('unit_iron', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        CustomIcon = 'resourceScrapIron',
        Material = 'Mmetal',
        Stacknumber = '30000',
        Weight = '1',
        Group = 'Resources',
        ResourceUnit = 'true',
        MeltTimePerUnit = '.25',
        UserHidden = 'true',
        CraftingIngredientTime = '.5',
        CreativeMode = 'None',
        ReplaceResourceUnit = 'resourceScrapIron',
    },
})

ReplaceItem('unit_brass', {
    extends = 'unit_iron',
    properties = {
        CustomIcon = 'resourceScrapBrass',
        Material = 'Mbrass',
        MeltTimePerUnit = '.4',
        CreativeMode = 'None',
        ReplaceResourceUnit = 'resourceScrapBrass',
    },
})

ReplaceItem('unit_lead', {
    extends = 'unit_iron',
    properties = {
        CustomIcon = 'resourceScrapLead',
        Material = 'Mlead_scrap',
        CreativeMode = 'None',
        ReplaceResourceUnit = 'resourceScrapLead',
    },
})

ReplaceItem('unit_glass', {
    extends = 'unit_iron',
    properties = {
        CustomIcon = 'resourceCrushedSand',
        Material = 'Mglass',
        CreativeMode = 'None',
        ReplaceResourceUnit = 'resourceCrushedSand',
    },
})

ReplaceItem('unit_stone', {
    extends = 'unit_iron',
    properties = {
        CustomIcon = 'resourceRockSmall',
        Material = 'Mstone',
        CreativeMode = 'None',
        CraftingIngredientTime = '.25',
        ReplaceResourceUnit = 'resourceRockSmall',
    },
})

ReplaceItem('unit_clay', {
    extends = 'unit_iron',
    properties = {
        CustomIcon = 'resourceClayLump',
        Material = 'MresourceClayLump',
        CreativeMode = 'None',
        ReplaceResourceUnit = 'resourceClayLump',
    },
})

ReplaceItem('masterSkillMagazine', {
    extends = 'schematicMaster',
    properties = {
        CreativeMode = 'None',
        Stacknumber = '20',
        EconomicValue = '100',
        Group = 'Books,BooksOnly,TCReading',
        SoundPickup = 'magazine_grab',
        SoundPlace = 'magazine_place',
        Action0 = {
            Class = 'Eat',
            Delay = '1.0',
            Sound_start = 'ui_mag_read',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('harvestingToolsSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'harvestingToolsCSM,csm',
    properties = {
        CustomIcon = 'bookToolsDigest',
        DescriptionKey = 'harvestingToolsSkillMagazineDesc',
        Unlocks = 'craftingHarvestingTools',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingHarvestingTools', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingHarvestingTools', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('repairToolsSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'repairToolsCSM,csm',
    properties = {
        CustomIcon = 'bookHandyLand',
        DescriptionKey = 'repairToolsSkillMagazineDesc',
        Unlocks = 'craftingRepairTools',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingRepairTools', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingRepairTools', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('salvageToolsSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'salvageToolsCSM,csm',
    properties = {
        CustomIcon = 'bookScrapping4Fun',
        DescriptionKey = 'salvageToolsSkillMagazineDesc',
        Unlocks = 'craftingSalvageTools',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingSalvageTools', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingSalvageTools', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('knucklesSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'knucklesCSM,csm',
    properties = {
        CustomIcon = 'bookFuriousFists',
        DescriptionKey = 'knucklesSkillMagazineDesc',
        Unlocks = 'craftingKnuckles',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingKnuckles', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingKnuckles', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('bladesSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'bladesCSM,csm',
    properties = {
        CustomIcon = 'bookKnifeGuy',
        DescriptionKey = 'bladesSkillMagazineDesc',
        Unlocks = 'craftingBlades',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingBlades', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingBlades', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('clubsSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'clubsCSM,csm',
    properties = {
        CustomIcon = 'bookBigHitters',
        DescriptionKey = 'clubsSkillMagazineDesc',
        Unlocks = 'craftingClubs',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingClubs', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingClubs', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('sledgehammersSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'sledgehammersCSM,csm',
    properties = {
        CustomIcon = 'bookGetHammered',
        DescriptionKey = 'sledgehammersSkillMagazineDesc',
        Unlocks = 'craftingSledgehammers',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingSledgehammers', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingSledgehammers', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('spearsSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'spearsCSM,csm',
    properties = {
        CustomIcon = 'bookSharpSticks',
        DescriptionKey = 'spearsSkillMagazineDesc',
        Unlocks = 'craftingSpears',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingSpears', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingSpears', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('bowsSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'bowsCSM,csm',
    properties = {
        CustomIcon = 'bookBowHunters',
        DescriptionKey = 'bowsSkillMagazineDesc',
        Unlocks = 'craftingBows',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingBows', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingBows', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('handgunsSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'handgunsCSM,csm',
    properties = {
        CustomIcon = 'bookHandgunMagazine',
        DescriptionKey = 'handgunsSkillMagazineDesc',
        Unlocks = 'craftingHandguns',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingHandguns', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingHandguns', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('shotgunsSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'shotgunsCSM,csm',
    properties = {
        CustomIcon = 'bookShotgunWeekly',
        DescriptionKey = 'shotgunsSkillMagazineDesc',
        Unlocks = 'craftingShotguns',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingShotguns', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingShotguns', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('riflesSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'riflesCSM,csm',
    properties = {
        CustomIcon = 'bookRifleWorld',
        DescriptionKey = 'riflesSkillMagazineDesc',
        Unlocks = 'craftingRifles',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingRifles', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingRifles', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('machineGunsSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'machineGunsCSM,csm',
    properties = {
        CustomIcon = 'bookTacticalWarfare',
        DescriptionKey = 'machineGunsSkillMagazineDesc',
        Unlocks = 'craftingMachineGuns',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingMachineGuns', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingMachineGuns', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('explosivesSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'explosivesCSM,csm',
    properties = {
        CustomIcon = 'bookExplosiveMagazine',
        DescriptionKey = 'explosivesSkillMagazineDesc',
        Unlocks = 'craftingExplosives',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingExplosives', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingExplosives', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('roboticsSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'roboticsCSM,csm',
    properties = {
        CustomIcon = 'bookTechPlanet',
        DescriptionKey = 'roboticsSkillMagazineDesc',
        Unlocks = 'craftingRobotics',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingRobotics', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingRobotics', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('seedSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'seedCSM,csm',
    properties = {
        CustomIcon = 'bookSouthernFarming',
        DescriptionKey = 'seedSkillMagazineDesc',
        Unlocks = 'craftingSeeds',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingSeeds', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingSeeds', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('electricianSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'electricianCSM,csm',
    properties = {
        CustomIcon = 'bookWiring101',
        DescriptionKey = 'electricianSkillMagazineDesc',
        Unlocks = 'craftingElectrician',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingElectrician', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingElectrician', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('trapsSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'trapsCSM,csm',
    properties = {
        CustomIcon = 'bookElectricalTraps',
        DescriptionKey = 'trapsSkillMagazineDesc',
        Unlocks = 'craftingTraps',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingTraps', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingTraps', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('workstationSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'workstationCSM,csm',
    properties = {
        CustomIcon = 'bookForgeAhead',
        DescriptionKey = 'workstationSkillMagazineDesc',
        Unlocks = 'craftingWorkstations',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingWorkstations', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingWorkstations', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('vehiclesSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'vehiclesCSM,csm',
    properties = {
        CustomIcon = 'bookVehicleAdventures',
        DescriptionKey = 'vehiclesSkillMagazineDesc',
        Unlocks = 'craftingVehicles',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingVehicles', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement_group', op = 'or',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'HasBuff', buff = 'buffNerdOutfit' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'nerdPointChance', operation = 'set', value = '1' },
        },
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'CVarCompare', cvar = 'nerdPointChance', operation = 'EQ', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '@$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingVehicles', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('twitchTurd', {
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'twitchTurd',
        HoldType = '40',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mdirt',
        Stacknumber = '1',
        SoundPickup = 'poop_grab',
        SoundPlace = 'poop_place',
    },
})

ReplaceItem('biomeBadge1', {
    tags = 'biomeBadge1',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'biomeBadge1',
        DescriptionKey = 'biomeBadge1Desc',
        EquipSlot = 'BiomeBadge',
        ShowQuality = 'false',
        KeepOnDeath = 'true',
        AllowUnEquip = 'false',
        IsCosmetic = 'false',
        AutoEquip = 'true',
        ReplaceByTag = 'CanReplace1',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
    },
    effects = {
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'SetItemInSlot', item_name = 'biomeWeatherItem1', equip_slot = 'BiomeBadge' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = 'biomeWeatherItem1', operation = 'set', value = '1' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'DisplayType' },
    },
})

ReplaceItem('biomeBadge2', {
    extends = 'biomeBadge1',
    tags = 'CanReplace1,biomeBadge2',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'biomeBadge2',
        DescriptionKey = 'biomeBadge2Desc',
        ReplaceByTag = 'CanReplace2',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'SetItemInSlot', item_name = 'biomeWeatherItem1', equip_slot = 'BiomeBadge' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = 'biomeWeatherItem1', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'SetItemInSlot', item_name = 'biomeWeatherItem2', equip_slot = 'BiomeBadge2' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = 'biomeWeatherItem2', operation = 'set', value = '1' },
        },
    },
})

ReplaceItem('biomeBadge3', {
    extends = 'biomeBadge1',
    tags = 'CanReplace1,CanReplace2,biomeBadge3',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'biomeBadge3',
        DescriptionKey = 'biomeBadge3Desc',
        ReplaceByTag = 'CanReplace3',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'SetItemInSlot', item_name = 'biomeWeatherItem1', equip_slot = 'BiomeBadge' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = 'biomeWeatherItem1', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'SetItemInSlot', item_name = 'biomeWeatherItem2', equip_slot = 'BiomeBadge2' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = 'biomeWeatherItem2', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'SetItemInSlot', item_name = 'biomeWeatherItem3', equip_slot = 'BiomeBadge3' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = 'biomeWeatherItem3', operation = 'set', value = '1' },
        },
    },
})

ReplaceItem('biomeBadge4', {
    extends = 'biomeBadge1',
    tags = 'CanReplace1,CanReplace2,CanReplace3,biomeBadge4',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'biomeBadge4',
        DescriptionKey = 'biomeBadge4Desc',
        ReplaceByTag = 'None',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'SetItemInSlot', item_name = 'biomeWeatherItem1', equip_slot = 'BiomeBadge' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = 'biomeWeatherItem1', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'SetItemInSlot', item_name = 'biomeWeatherItem2', equip_slot = 'BiomeBadge2' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = 'biomeWeatherItem2', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'SetItemInSlot', item_name = 'biomeWeatherItem3', equip_slot = 'BiomeBadge3' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = 'biomeWeatherItem3', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'SetItemInSlot', item_name = 'biomeWeatherItem4', equip_slot = 'BiomeBadge4' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = 'biomeWeatherItem4', operation = 'set', value = '1' },
        },
    },
})

ReplaceItem('biomeWeatherItem1', {
    tags = 'biomeBadge1',
    properties = {
        CustomIcon = 'biomeWeatherItem1',
        DescriptionKey = 'biomeWeatherItem1Desc',
        EquipSlot = 'BiomeBadge',
        ShowQuality = 'false',
        KeepOnDeath = 'false',
        IsCosmetic = 'false',
        ReplaceByTag = 'CanReplace1',
        SoundPickup = 'biomegear_smoke_grab',
        SoundPlace = 'biomegear_smoke_place',
        UnlockedBy = 'Burnt Survival',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
        },
        { 'effect_group',
            { 'requirement', name = 'CVarCompare', cvar = '_equipReload', operation = 'LT', value = '1' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$BurntHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$DesertHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$SnowHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$WastelandHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$BurntHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge1', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$DesertHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge2', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$SnowHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge3', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$WastelandHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge4', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$BurntHazardTimerMax', operation = 'set', value = '180' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'DisplayType' },
    },
})

ReplaceItem('biomeWeatherItem2', {
    extends = 'biomeWeatherItem1',
    tags = 'CanReplace1,biomeBadge2',
    properties = {
        CustomIcon = 'biomeWeatherItem2',
        DescriptionKey = 'biomeWeatherItem2Desc',
        EquipSlot = 'BiomeBadge2',
        ReplaceByTag = 'CanReplace2',
        SoundPickup = 'biomegear_desert_grab',
        SoundPlace = 'biomegear_desert_place',
        UnlockedBy = 'Desert Survival',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
        },
        { 'effect_group',
            { 'requirement', name = 'CVarCompare', cvar = '_equipReload', operation = 'LT', value = '1' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$BurntHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$DesertHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$SnowHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$WastelandHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$BurntHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge1', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$DesertHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge2', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$SnowHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge3', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$WastelandHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge4', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$DesertHazardTimerMax', operation = 'set', value = '180' },
        },
    },
})

ReplaceItem('biomeWeatherItem3', {
    extends = 'biomeWeatherItem1',
    tags = 'CanReplace1,CanReplace2,biomeBadge3',
    properties = {
        CustomIcon = 'biomeWeatherItem3',
        DescriptionKey = 'biomeWeatherItem3Desc',
        EquipSlot = 'BiomeBadge3',
        ReplaceByTag = 'CanReplace3',
        SoundPickup = 'biomegear_snow_grab',
        SoundPlace = 'biomegear_snow_place',
        UnlockedBy = 'Snow Survival',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
        },
        { 'effect_group',
            { 'requirement', name = 'CVarCompare', cvar = '_equipReload', operation = 'LT', value = '1' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$BurntHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$DesertHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$SnowHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$WastelandHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$BurntHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge1', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$DesertHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge2', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$SnowHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge3', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$WastelandHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge4', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$SnowHazardTimerMax', operation = 'set', value = '180' },
        },
    },
})

ReplaceItem('biomeWeatherItem4', {
    extends = 'biomeWeatherItem1',
    tags = 'CanReplace1,CanReplace2,CanReplace3,biomeBadge4',
    properties = {
        CustomIcon = 'biomeWeatherItem4',
        DescriptionKey = 'biomeWeatherItem4Desc',
        EquipSlot = 'BiomeBadge4',
        ReplaceByTag = 'None',
        SoundPickup = 'biomegear_radiation_grab',
        SoundPlace = 'biomegear_radiation_place',
        UnlockedBy = 'Wasteland Survival',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
        },
        { 'effect_group',
            { 'requirement', name = 'CVarCompare', cvar = '_equipReload', operation = 'LT', value = '1' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$BurntHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$DesertHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$SnowHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$WastelandHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$BurntHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge1', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$DesertHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge2', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$SnowHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge3', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$WastelandHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge4', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$WastelandHazardTimerMax', operation = 'set', value = '180' },
        },
    },
})

ReplaceItem('pimpMiningHelmetAdmin', {
    tags = 'head,armor,armorHead,mediumArmor,mediumArmorPenalty,admin,noMods',
    properties = {
        Class = 'ItemClassArmor',
        IsCosmetic = 'false',
        CreativeMode = 'Dev',
        CustomIcon = 'armorMinerHelmet',
        CustomIconTint = '210,0,210',
        ItemTypeIcon = 'computer',
        Waterproof = '.15',
        Material = 'Mplastics',
        RepairTools = 'resourceRepairKit',
        Weight = '10',
        EconomicValue = '500',
        Stacknumber = '1',
        DegradationBreaksAfter = 'false',
        Encumbrance = '.01',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        EquipSlot = 'Head',
        ShowQuality = 'false',
        ArmorGroup = 'groupAdmin',
        Group = 'Special Items',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Miner/HeadgearMorphMatrix/{race}{variant}/gearMiner{hair}Head.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    effects = {
        { 'effect_group', name = 'pimpMiningHelmetAdmin', tiered = 'false',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '7,9', tier = '1,6' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '7,9', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.054', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '9999', tags = 'admin' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '0', tags = 'admin' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.04' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'triggered_effect', trigger = 'onSelfEquipChanged', action = 'AddPartFPV', part = 'HeadLightCam', prefab = '@:Entities/Lighting/miningHelmetLightSource.prefab', parentTransform = 'CameraNode', localPos = '0,0.1,0', localRot = '-90,180,0' },
            { 'triggered_effect', trigger = 'onSelfEquipChanged', action = 'AddPartTPV', part = 'HeadLight', prefab = '@:Entities/Lighting/miningHelmetLightSource.prefab', parentTransform = 'Spotlight', localPos = '0,0,0', localRot = '90,0,0' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemovePart', part = 'HeadLight' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemovePart', part = 'HeadLightCam' },
            { 'triggered_effect', trigger = 'onSelfItemActivate', action = 'SetPartActive', part = 'HeadLight', active = '@!.IsFPV' },
            { 'triggered_effect', trigger = 'onSelfItemActivate', action = 'SetPartActive', part = 'HeadLightCam', active = '@.IsFPV' },
            { 'triggered_effect', trigger = 'onSelfItemDeactivate', action = 'SetPartActive', part = 'HeadLight', active = 'false' },
            { 'triggered_effect', trigger = 'onSelfItemDeactivate', action = 'SetPartActive', part = 'HeadLightCam', active = 'false' },
        },
    },
    raw = {
        { 'property', name = 'Degradation', value = '250', param1 = 'true' },
    },
})

ReplaceItem('toughGuyShirtAdmin', {
    tags = 'upperbody,chest,noMods,biomeBadge1,biomeBadge2,biomeBadge3,biomeBadge4',
    properties = {
        IsCosmetic = 'false',
        DisplayType = 'clothingToughGuy',
        CreativeMode = 'Dev',
        CustomIcon = 'armorBikerOutfit',
        CustomIconTint = '210,0,210',
        ItemTypeIcon = 'computer',
        ShowQuality = 'false',
        Group = 'Special Items',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'IsEquipped' },
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'HypothermalResist', operation = 'base_add', value = '100' },
            { 'passive_effect', name = 'HyperthermalResist', operation = 'base_add', value = '100' },
            { 'passive_effect', name = 'HealthMax', operation = 'base_add', value = '19900' },
            { 'display_value', name = 'dHealthMax', value = '20000' },
            { 'passive_effect', name = 'HealthMax', operation = 'base_subtract', value = '@$PlayerLevelBonus' },
            { 'passive_effect', name = 'ScavengingTime', operation = 'base_set', value = '0.01' },
            { 'display_value', name = 'dLootTime', value = '0' },
        },
        { 'effect_group',
            { 'requirement', name = 'IsEquipped' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AddBuff', buff = 'buffEntitySpawnHeal' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AddBuff', buff = 'buffBandolierChest' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemoveBuff', buff = 'buffBandolierChest' },
        },
        { 'effect_group',
            { 'requirement', name = 'IsEquipped' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$BurntHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$DesertHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$SnowHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$WastelandHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$BurntHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge1', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$DesertHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge2', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$SnowHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge3', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$WastelandHazardTimer', operation = 'set', value = '180',
                { 'requirement', name = 'WornItems', tags = 'biomeBadge4', operation = 'GTE', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$BurntHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$DesertHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$SnowHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$WastelandHazardTimerMax', operation = 'set', value = '180' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$BiomeBadgeLevel', operation = 'set', value = '4' },
            { 'display_value', name = 'dBiomeBadgeLevel', value = '4' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorBikerOutfit', param1 = 'DescriptionKey' },
    },
})

ReplaceItem('ringOfFireAdmin', {
    tags = 'upperbody,hands,armor,armorHands,admin,noMods',
    properties = {
        IsCosmetic = 'false',
        CreativeMode = 'Dev',
        CustomIcon = 'armorBikerGloves',
        CustomIconTint = '210,0,210',
        ItemTypeIcon = 'computer',
        Stacknumber = '1',
        ShowQuality = 'false',
        Group = 'Special Items',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'IsEquipped' },
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '9999', tags = 'admin' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '0', tags = 'admin' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AddBuff', buff = 'buffRingOfFire' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemoveBuff', buff = 'buffRingOfFire' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorBikerGloves', param1 = 'DescriptionKey' },
    },
})

ReplaceItem('staminaBootsAdmin', {
    tags = 'lowerbody,feet,admin,noMods',
    properties = {
        IsCosmetic = 'false',
        CreativeMode = 'Dev',
        CustomIcon = 'armorBikerBoots',
        CustomIconTint = '210,0,210',
        ItemTypeIcon = 'computer',
        DisplayType = 'clothingStaminaBoots',
        Stacknumber = '1',
        ShowQuality = 'false',
        Group = 'Special Items',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'IsEquipped' },
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '9999', tags = 'admin' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '0', tags = 'admin' },
            { 'passive_effect', name = 'StaminaMax', operation = 'base_add', value = '19900' },
            { 'display_value', name = 'dStaminaMax', value = '20000' },
            { 'passive_effect', name = 'StaminaMax', operation = 'base_subtract', value = '@$PlayerLevelBonus' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AddBuff', buff = 'buffDontBreakMyLeg' },
            { 'display_value', name = 'dFallDamage', value = '-1' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemoveBuff', buff = 'buffDontBreakMyLeg' },
        },
        { 'effect_group',
            { 'requirement', name = 'IsEquipped' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AddBuff', buff = 'buffEntitySpawnHeal' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorBikerBoots', param1 = 'DescriptionKey' },
    },
})

ReplaceItem('staminaOnlyBootsAdmin', {
    tags = 'lowerbody,feet,admin,noMods',
    properties = {
        IsCosmetic = 'false',
        CreativeMode = 'Dev',
        CustomIcon = 'armorBikerBoots',
        CustomIconTint = '51, 204, 255',
        ItemTypeIcon = 'computer',
        DisplayType = 'clothingStaminaOnlyBoots',
        Stacknumber = '1',
        ShowQuality = 'false',
        Group = 'Special Items',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'IsEquipped' },
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '9999', tags = 'admin' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '0', tags = 'admin' },
            { 'passive_effect', name = 'StaminaMax', operation = 'base_add', value = '19900' },
            { 'display_value', name = 'dStaminaMax', value = '20000' },
            { 'passive_effect', name = 'StaminaMax', operation = 'base_subtract', value = '@$PlayerLevelBonus' },
        },
        { 'effect_group',
            { 'requirement', name = 'IsEquipped' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AddBuff', buff = 'buffEntitySpawnHeal' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorBikerBoots', param1 = 'DescriptionKey' },
    },
})

ReplaceItem('rocketBootsAdmin', {
    tags = 'lowerbody,feet,admin,noMods',
    properties = {
        IsCosmetic = 'false',
        CreativeMode = 'Dev',
        CustomIcon = 'armorBikerBoots',
        CustomIconTint = '6900D2',
        ItemTypeIcon = 'computer',
        Stacknumber = '1',
        ShowQuality = 'false',
        Group = 'Special Items',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '9999', tags = 'admin' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '0', tags = 'admin' },
            { 'passive_effect', name = 'JumpStrength', operation = 'perc_add', value = '4.2' },
            { 'passive_effect', name = 'StaminaLoss', operation = 'perc_add', value = '-.75', tags = 'jumping' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AddBuff', buff = 'buffDontBreakMyLeg' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemoveBuff', buff = 'buffDontBreakMyLeg' },
            { 'triggered_effect', trigger = 'onSelfJump', action = 'PlaySound', sound = 'm136_fire', play_in_head = 'false' },
            { 'triggered_effect', trigger = 'onSelfJump', action = 'AddBuff', buff = 'buffRocketBootsAirborne' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorBikerBoots', param1 = 'DescriptionKey' },
    },
})

ReplaceItem('noteTestersDelightAdmin', {
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'resourcePaper',
        ItemTypeIcon = 'computer',
        CustomIconTint = '210,0,210',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mmetal',
        Stacknumber = '1',
        Weight = '0',
        SellableToTrader = 'false',
        Group = 'Special Items',
        Action0 = {
            Class = 'OpenBundle',
            Delay = '0',
            Create_item = 'pimpMiningHelmetAdmin,toughGuyShirtAdmin,giveXP_T300_admin,gunHandgunPistolAdmin,gunToolDiggerAdmin,drinkJarFullRespecAdmin,meleeToolPaintToolAdmin,meleeToolSalvageWrenchAdmin,meleeToolHammerOfGodAdmin,noteTestersElectricityAdmin,qtest_nextTraderAdmin,resourceYuccaFibers,resourceWood,resourceRockSmall,resourceFeather,ammo762mmBulletBall,ammo762mmBulletBall,ammo762mmBulletBall,ammo762mmBulletBall,ammo762mmBulletBall,ammo762mmBulletBall,ammo762mmBulletBall,ammo762mmBulletBall,gunMGT3M60,modGunDrumMagazineExtender,modGunMeleeRadRemover,resourceRepairKit,casinoCoin,cntWoodWritableCrate,vehicleMotorcyclePlaceable,ammoGasCanBundle,thrownGrenadeNukeAdmin',
            Create_item_count = '1,1,1,1,1,1,1,1,1,1,50,100,100,100,100,150,150,150,150,150,150,150,150,6,1,1,25,20000,500,1,5,500',
        },
    },
})

ReplaceItem('noteTestingAdmin', {
    properties = {
        CreativeMode = 'Console',
        CustomIcon = 'resourcePaper',
        ItemTypeIcon = 'computer',
        CustomIconTint = '210,0,210',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mmetal',
        Stacknumber = '1',
        Weight = '0',
        SellableToTrader = 'false',
        Group = 'Special Items',
        Action0 = {
            Class = 'OpenBundle',
            Delay = '0',
            Create_item = 'pimpMiningHelmetAdmin,toughGuyShirtAdmin,giveXP_T300_admin,gunHandgunPistolAdmin,gunToolDiggerAdmin,drinkJarFullRespecAdmin,meleeToolPaintToolAdmin,meleeToolSalvageWrenchAdmin,meleeToolHammerOfGodAdmin,noteTestersElectricityAdmin,qtest_nextTraderAdmin,resourceYuccaFibers,resourceWood,resourceRockSmall,resourceFeather,ammo762mmBulletBall,ammo762mmBulletBall,ammo762mmBulletBall,ammo762mmBulletBall,ammo762mmBulletBall,ammo762mmBulletBall,ammo762mmBulletBall,ammo762mmBulletBall,gunMGT3M60,modGunDrumMagazineExtender,modGunMeleeRadRemover,resourceRepairKit,casinoCoin,cntWoodWritableCrate,vehicleMotorcyclePlaceable,ammoGasCanBundle,thrownGrenadeNukeAdmin',
            Create_item_count = '1,1,1,1,1,1,1,1,1,1,50,100,100,100,100,150,150,150,150,150,150,150,150,6,1,1,25,20000,500,1,5,500',
        },
    },
})

ReplaceItem('noteAchievementAdmin', {
    properties = {
        CreativeMode = 'Console',
        CustomIcon = 'resourcePaper',
        ItemTypeIcon = 'computer',
        CustomIconTint = '0,100,255',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mmetal',
        Stacknumber = '1',
        Weight = '0',
        SellableToTrader = 'false',
        Group = 'Special Items',
        Action0 = {
            Class = 'OpenBundle',
            Delay = '0',
            Create_item = 'pimpMiningHelmetAdmin,toughGuyShirtAdmin,giveXP_T300_admin,gunHandgunPistolAdmin,gunToolDiggerAdmin,meleeToolHammerOfGodAdmin,resourceYuccaFibers,resourceWood,resourceRockSmall,resourceFeather,resourceRepairKit,casinoCoin,cntWoodWritableCrate,vehicleMotorcyclePlaceable,vehicleGyrocopterPlaceable,modVehicleMega,modVehicleMega,ammoGasCanBundle,ammoGasCanBundle,ammoGasCanBundle,testZombieSpawnBlock,gunHandgunT2Magnum44,ammo44MagnumBulletBall,ammo44MagnumBulletBall,meleeWpnBladeT1HuntingKnife,modMeleeSerratedBlade',
            Create_item_count = '1,1,1,1,1,1,100,100,100,100,25,20000,500,1,1,1,1,5,5,5,500,6,300,300,6,1',
        },
    },
})

ReplaceItem('noteTestersElectricityAdmin', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'meleeToolWireTool',
        Action0 = {
            Create_item = 'meleeToolWireTool,ammoGasCan,ammoDartIron,ammo9mmBulletBall,ammoShotgunShell,autoTurret,shotgunTurret,electricwirerelay,switch,pressureplate,pressureplateLong,tripwirepost,motionsensor,electrictimerrelay,speaker,electricfencepost,dartTrap,bladeTrap,solarbank,generatorbank,batterybank,carBattery,carBattery,carBattery,carBattery,smallEngine,smallEngine,smallEngine,smallEngine,solarCell,solarCell,solarCell,solarCell',
            Create_item_count = '1,6000,500,200,100,10,10,10,10,10,10,10,10,10,10,10,10,10,1,1,2,6,6,6,6,1,1,1,1,6,6,6,6',
        },
    },
})

ReplaceItem('upgradeResourcesPackAdmin', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'cntShippingCrateHero',
        CustomIconTint = 'D200D2',
        Action0 = {
            Create_item = 'meleeToolRepairT3Nailgun,resourceWood,resourceClayLump,resourceRockSmall,resourceCobblestones,resourceScrapIron,resourceForgedIron,resourceConcreteMix,resourceForgedSteel',
            Create_item_count = '1,6000,6000,6000,1000,6000,500,1000,500',
        },
    },
})

ReplaceItem('craftingResourcesPackAdmin', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'cntShippingCrateHero',
        CustomIconTint = '6900D2',
        Action0 = {
            Create_item = 'resourceAcid,resourceCloth,resourceDuctTape,resourceElectricParts,resourceMechanicalParts,resourceMetalPipe,resourceGlue,resourceHeadlight,resourceLeather,resourceNail,resourceOil,resourceScrapPolymers,resourceSewingKit,resourceSpring,resourceYuccaFibers,resourceLegendaryParts',
            Create_item_count = '100,250,500,1000,1000,500,500,50,250,1000,50,1000,20,500,6000,25',
        },
    },
})

ReplaceItem('workstationsPackAdmin', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'forge',
        CustomIconTint = 'D200D2',
        Action0 = {
            Create_item = 'campfire,forge,workbench,cementMixer,chemistryStation,toolCookingPot,toolCookingGrill,toolBeaker,toolAnvil,toolBellows,toolForgeCrucible,foodRawMeat,giveXP_T6_admin,resourceCoal,resourceWood,resourceClayLump,resourceRockSmall,resourceCobblestones,resourceScrapIron',
            Create_item_count = '1,1,1,1,1,1,1,1,1,1,1,125,1,6000,6000,6000,6000,1000,6000',
        },
    },
})

ReplaceItem('levelDesignToolsAdmin', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'cementMixer',
        CustomIconTint = 'D200D2',
        Action0 = {
            Create_item = 'meleeToolPaintToolAdmin,gunToolDiggerAdmin,meleeToolBlockReplaceTool,woodShapes:cube,woodShapes:cubeHalf,concreteShapes:cube,concreteShapes:cubeHalf,terrainFiller,terrGravel,terrAsphalt',
            Create_item_count = '2,1,1,1,500,500,500,500,500,500,500',
        },
    },
})

ReplaceItem('giveXP_T1_admin', {
    properties = {
        CreativeMode = 'Dev',
        DescriptionKey = 'giveXP_T1_admin_Desc',
        CustomIcon = 'XP',
        CustomIconTint = '9C8867',
        Stacknumber = '1',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '11024' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDeathFoodDrinkAdjust' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffGiveFourPoints' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'schematicMaster', param1 = 'ItemTypeIcon,AltItemTypeIcon' },
    },
})

ReplaceItem('giveXP_T2_admin', {
    properties = {
        CreativeMode = 'Dev',
        DescriptionKey = 'giveXP_T2_admin_Desc',
        CustomIcon = 'XP',
        CustomIconTint = 'CF7F29',
        Stacknumber = '1',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '89762' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDeathFoodDrinkAdjust' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffGiveFourPoints' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'schematicMaster', param1 = 'ItemTypeIcon,AltItemTypeIcon' },
    },
})

ReplaceItem('giveXP_T3_admin', {
    properties = {
        CreativeMode = 'Dev',
        DescriptionKey = 'giveXP_T3_admin_Desc',
        CustomIcon = 'XP',
        CustomIconTint = 'A2A41B',
        Stacknumber = '1',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '260816' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDeathFoodDrinkAdjust' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffGiveFourPoints' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'schematicMaster', param1 = 'ItemTypeIcon,AltItemTypeIcon' },
    },
})

ReplaceItem('giveXP_T4_admin', {
    properties = {
        CreativeMode = 'Dev',
        DescriptionKey = 'giveXP_T4_admin_Desc',
        CustomIcon = 'XP',
        CustomIconTint = '42C234',
        Stacknumber = '1',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '643874' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDeathFoodDrinkAdjust' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffGiveFourPoints' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'schematicMaster', param1 = 'ItemTypeIcon,AltItemTypeIcon' },
    },
})

ReplaceItem('giveXP_T5_admin', {
    properties = {
        CreativeMode = 'Dev',
        DescriptionKey = 'giveXP_T5_admin_Desc',
        CustomIcon = 'XP',
        CustomIconTint = '315DCE',
        Stacknumber = '1',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '1257878' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDeathFoodDrinkAdjust' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffGiveFourPoints' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'schematicMaster', param1 = 'ItemTypeIcon,AltItemTypeIcon' },
    },
})

ReplaceItem('giveXP_T6_admin', {
    properties = {
        CreativeMode = 'Dev',
        DescriptionKey = 'giveXP_T6_admin_Desc',
        CustomIcon = 'XP',
        CustomIconTint = 'A42ACC',
        Stacknumber = '1',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '3006628' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDeathFoodDrinkAdjust' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffGiveFourPoints' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'schematicMaster', param1 = 'ItemTypeIcon,AltItemTypeIcon' },
    },
})

ReplaceItem('giveXP_T300_admin', {
    properties = {
        CreativeMode = 'Dev',
        DescriptionKey = 'giveXP_T300_admin_Desc',
        CustomIcon = 'XP',
        CustomIconTint = 'FF00FF',
        Stacknumber = '1',
        Action0 = {
            Consume = 'false',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '999999999' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffRefillStatsTesting' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffGiveFourPoints' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'schematicMaster', param1 = 'ItemTypeIcon,AltItemTypeIcon' },
    },
})

ReplaceItem('TEST_ITEM_00', {
    extends = 'resourcePaper',
    tags = 'ammo',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'shapeFont0',
        CustomIconTint = '000000',
        Stacknumber = '500',
        Group = 'Decor/Miscellaneous',
    },
})

ReplaceItem('TEST_ITEM_01', {
    extends = 'resourcePaper',
    tags = 'ammo',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'shapeFont1',
        CustomIconTint = '996633',
        Stacknumber = '500',
        Group = 'Decor/Miscellaneous',
    },
})

ReplaceItem('TEST_ITEM_02', {
    extends = 'resourcePaper',
    tags = 'ammo',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'shapeFont2',
        CustomIconTint = 'FF0000',
        Stacknumber = '500',
        Group = 'Decor/Miscellaneous',
    },
})

ReplaceItem('TEST_ITEM_03', {
    extends = 'resourcePaper',
    tags = 'ammo',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'shapeFont3',
        CustomIconTint = 'FF9900',
        Stacknumber = '500',
        Group = 'Decor/Miscellaneous',
    },
})

ReplaceItem('TEST_ITEM_04', {
    extends = 'resourcePaper',
    tags = 'ammo',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'shapeFont4',
        CustomIconTint = 'FFFF00',
        Stacknumber = '500',
        Group = 'Decor/Miscellaneous',
    },
})

ReplaceItem('TEST_ITEM_05', {
    extends = 'resourcePaper',
    tags = 'ammo',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'shapeFont5',
        CustomIconTint = '00FF00',
        Stacknumber = '500',
        Group = 'Decor/Miscellaneous',
    },
})

ReplaceItem('TEST_ITEM_06', {
    extends = 'resourcePaper',
    tags = 'ammo',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'shapeFont6',
        CustomIconTint = '0000FF',
        Stacknumber = '500',
        Group = 'Decor/Miscellaneous',
    },
})

ReplaceItem('TEST_ITEM_07', {
    extends = 'resourcePaper',
    tags = 'ammo',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'shapeFont7',
        CustomIconTint = 'CC66FF',
        Stacknumber = '500',
        Group = 'Decor/Miscellaneous',
    },
})

ReplaceItem('TEST_ITEM_08', {
    extends = 'resourcePaper',
    tags = 'ammo',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'shapeFont8',
        CustomIconTint = '808080',
        Stacknumber = '500',
        Group = 'Decor/Miscellaneous',
    },
})

ReplaceItem('TEST_ITEM_09', {
    extends = 'resourcePaper',
    tags = 'ammo',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'shapeFont9',
        CustomIconTint = 'FFFFFF',
        Stacknumber = '500',
        Group = 'Decor/Miscellaneous',
    },
})

ReplaceItem('missingItem', {
    properties = {
        CustomIcon = 'missingIcon',
        CustomIconTint = '90ff90',
        CreativeMode = 'None',
        Material = 'MresourceOil',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
    },
})

ReplaceItem('UselessThing', {
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'missingIcon',
        HoldType = '40',
        Meshfile = '@:Other/Items/Crafting/rock_smallPrefab.prefab',
        Material = 'MresourceRockSmall',
        Stacknumber = '1',
    },
})
