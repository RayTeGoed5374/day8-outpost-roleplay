ReplaceItem('resourceRockSmallBundle', {
    properties = {
        CustomIcon = 'resourceRockSmall',
        ItemTypeIcon = 'bundle',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        UnlockedBy = 'perkArtOfMiningPallets',
        Material = 'Morganic',
        Stacknumber = '5',
        EconomicValue = '6000',
        SellableToTrader = 'false',
        Group = 'Resources',
        SoundPickup = 'stone_grab',
        SoundPlace = 'stone_place',
        Action0 = {
            Class = 'OpenBundle',
            Delay = '0',
            Sound_start = 'close_garbage',
            Create_item = 'resourceRockSmall',
            Create_item_count = '6000',
        },
    },
})

ReplaceItem('resourceWoodBundle', {
    extends = 'resourceRockSmallBundle',
    properties = {
        CustomIcon = 'resourceWood',
        EconomicValue = '3000',
        SoundPickup = 'wood_grab',
        SoundPlace = 'wood_place',
        Action0 = {
            Create_item = 'resourceWood',
            Create_item_count = '6000',
        },
    },
})

ReplaceItem('resourceScrapIronBundle', {
    extends = 'resourceRockSmallBundle',
    properties = {
        CustomIcon = 'resourceScrapIron',
        SoundPickup = 'scrapiron_grab',
        SoundPlace = 'scrapiron_place',
        Action0 = {
            Create_item = 'resourceScrapIron',
            Create_item_count = '6000',
        },
    },
})

ReplaceItem('resourcePotassiumNitratePowderBundle', {
    extends = 'resourceRockSmallBundle',
    properties = {
        CustomIcon = 'resourcePotassiumNitratePowder',
        SoundPickup = 'nitratepowder_grab',
        SoundPlace = 'nitratepowder_place',
        Action0 = {
            Create_item = 'resourcePotassiumNitratePowder',
            Create_item_count = '6000',
        },
    },
})

ReplaceItem('resourceLeadBundle', {
    extends = 'resourceRockSmallBundle',
    properties = {
        CustomIcon = 'resourceScrapLead',
        SoundPickup = 'lead_grab',
        SoundPlace = 'lead_place',
        Action0 = {
            Create_item = 'resourceScrapLead',
            Create_item_count = '6000',
        },
    },
})

ReplaceItem('resourceScrapBrassBundle', {
    extends = 'resourceRockSmallBundle',
    properties = {
        CustomIcon = 'resourceScrapBrass',
        SoundPickup = 'brass_grab',
        SoundPlace = 'brass_place',
        Action0 = {
            Create_item = 'resourceScrapBrass',
            Create_item_count = '6000',
        },
    },
})

ReplaceItem('resourceCoalBundle', {
    extends = 'resourceRockSmallBundle',
    properties = {
        CustomIcon = 'resourceCoal',
        SoundPickup = 'coal_grab',
        SoundPlace = 'coal_place',
        Action0 = {
            Create_item = 'resourceCoal',
            Create_item_count = '6000',
        },
    },
})

ReplaceItem('resourceOilShaleBundle', {
    extends = 'resourceRockSmallBundle',
    properties = {
        CustomIcon = 'resourceOilShale',
        SoundPickup = 'oilshale_grab',
        SoundPlace = 'oilshale_place',
        Action0 = {
            Create_item = 'resourceOilShale',
            Create_item_count = '6000',
        },
    },
})

ReplaceItem('resourceGunPowderBundle', {
    extends = 'resourceRockSmallBundle',
    tags = 'T3',
    properties = {
        CustomIcon = 'resourceGunPowder',
        UnlockedBy = 'craftingExplosives',
        EconomicValue = '1000',
        SoundPickup = 'gunpowder_grab',
        SoundPlace = 'gunpowder_place',
        Action0 = {
            Create_item = 'resourceGunPowder',
            Create_item_count = '1000',
        },
        Group = 'Resources,Chemicals,CFChemicals',
    },
})

ReplaceItem('resourceRockSmall', {
    properties = {
        HoldType = '40',
        Meshfile = '@:Other/Items/Crafting/rock_smallPrefab.prefab',
        DropScale = '6',
        Material = 'MresourceRockSmall',
        Stacknumber = '6000',
        RepairAmount = '300',
        RepairTime = '.5',
        Weight = '5',
        MeltTimePerUnit = '.5',
        EconomicValue = '50',
        EconomicBundleSize = '50',
        SoundPickup = 'stone_grab',
        SoundPlace = 'stone_place',
        Action0 = {
            Class = 'ThrowAway',
            Delay = '1.2',
            Throw_strength_default = '8',
            Throw_strength_max = '60',
            Max_strain_time = '1.25',
            Sound_start = 'swoosh',
        },
        ThrowableDecoy = 'true',
        DistractionTags = 'zombie,requires_contact',
        Group = 'Resources',
        CraftingIngredientTime = '.2',
        TrackerIndexName = 'quest_stone',
    },
    effects = {
        { 'effect_group', name = 'decoy', tiered = 'false',
            { 'passive_effect', name = 'DistractionRadius', operation = 'base_set', value = '25' },
            { 'passive_effect', name = 'DistractionLifetime', operation = 'base_set', value = '1' },
            { 'passive_effect', name = 'DistractionStrength', operation = 'base_set', value = '100' },
        },
    },
})

ReplaceItem('resourceSnowBall', {
    properties = {
        HoldType = '40',
        Meshfile = '@:Other/Items/Misc/snowballPrefab.prefab',
        HandMeshfile = '@:Other/Items/Misc/snowball_FP_Prefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/snowballPrefab.prefab',
        DropScale = '1.5',
        Material = 'MresourceSnowBall',
        Weight = '5',
        Stacknumber = '6000',
        EconomicValue = '5',
        EconomicBundleSize = '150',
        SellableToTrader = 'false',
        SoundPickup = 'snowball_grab',
        SoundPlace = 'snowball_place',
        Action0 = {
            Class = 'ThrowAway',
            Delay = '1.2',
            Throw_strength_default = '8',
            Throw_strength_max = '60',
            Max_strain_time = '1.25',
            Sound_start = 'swoosh',
        },
        ThrowableDecoy = 'true',
        DistractionTags = 'zombie,requires_contact',
        Group = 'Resources',
    },
    effects = {
        { 'effect_group', name = 'decoy', tiered = 'false',
            { 'passive_effect', name = 'DistractionRadius', operation = 'base_set', value = '15' },
            { 'passive_effect', name = 'DistractionLifetime', operation = 'base_set', value = '1' },
            { 'passive_effect', name = 'DistractionStrength', operation = 'base_set', value = '80' },
        },
    },
})

ReplaceItem('resourceAcid', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceAcid',
        Weight = '0',
        Stacknumber = '100',
        EconomicValue = '140',
        EconomicBundleSize = '1',
        Group = 'Resources,Chemicals',
        SoundPickup = 'bottle_acid_grab',
        SoundPlace = 'bottle_acid_place',
    },
})

ReplaceItem('resourceYuccaFibers', {
    properties = {
        HoldType = '16',
        Meshfile = '@:Other/Items/Crafting/plant_fibersPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Weight = '1',
        Material = 'MresourceYuccaFibers',
        RepairTime = '1',
        RepairAmount = '30',
        Stacknumber = '6000',
        FuelValue = '1',
        EconomicValue = '5',
        EconomicBundleSize = '50',
        SellableToTrader = 'false',
        Group = 'Resources',
        CraftingIngredientTime = '.2',
        SoundPickup = 'plantfibers_grab',
        SoundPlace = 'plantfibers_place',
    },
})

ReplaceItem('resourceWood', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceWood',
        Weight = '5',
        Stacknumber = '6000',
        FuelValue = '50',
        EconomicValue = '25',
        EconomicBundleSize = '50',
        Group = 'Resources',
        RepairAmount = '100',
        LootExpValue = '1',
        CraftingIngredientTime = '.2',
        TrackerIndexName = 'quest_wood',
        SoundPickup = 'wood_grab',
        SoundPlace = 'wood_place',
    },
})

ReplaceItem('resourceCrushedSand', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceCrushedSand',
        Weight = '4',
        NoScrapping = 'true',
        Stacknumber = '6000',
        EconomicValue = '50',
        EconomicBundleSize = '50',
        Group = 'Resources',
        SoundPickup = 'sand_grab',
        SoundPlace = 'sand_place',
    },
})

ReplaceItem('resourceBrokenGlass', {
    properties = {
        DisplayType = 'foodRaw',
        HoldType = '21',
        Meshfile = '@:Other/Items/Misc/brokenGlassPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceBrokenGlass',
        Stacknumber = '6000',
        Weight = '4',
        EconomicValue = '5',
        EconomicBundleSize = '50',
        Group = 'Resources',
        CraftingIngredientTime = '.2',
        SoundPickup = 'brokenglass_grab',
        SoundPlace = 'brokenglass_place',
        Action0 = {
            Class = 'Eat',
            Delay = '1',
            Sound_start = 'player_eating',
            PromptTitle = 'resourceBrokenGlassPromptTitle',
            PromptDescription = 'resourceBrokenGlassPromptDesc',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'foodHealthAmount', operation = 'set', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffInternalBleeding' },
        },
    },
})

ReplaceItem('resourceScrapIron', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceScrapIron',
        Weight = '1',
        Stacknumber = '6000',
        EconomicValue = '10',
        EconomicBundleSize = '10',
        Group = 'Resources',
        RepairTime = '.5',
        RepairAmount = '20',
        CraftingIngredientTime = '.2',
        SoundPickup = 'scrapiron_grab',
        SoundPlace = 'scrapiron_place',
    },
})

ReplaceItem('resourceForgedIron', {
    tags = 'scrap100',
    properties = {
        CustomIconTint = 'c2d6d6',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceForgedIron',
        Stacknumber = '500',
        EconomicValue = '12',
        CraftingIngredientTime = '10',
        RepairTime = '.5',
        RepairAmount = '270',
        Group = 'Resources',
        SoundPickup = 'forgedmetal_grab',
        SoundPlace = 'forgedmetal_place',
    },
})

ReplaceItem('resourceMetalPipe', {
    tags = 'scrap100',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceMetalPipe',
        Stacknumber = '500',
        EconomicValue = '12',
        Group = 'Resources',
        RepairTime = '1',
        RepairAmount = '800',
        SoundPickup = 'ironpipe_grab',
        SoundPlace = 'ironpipe_place',
    },
})

ReplaceItem('resourceForgedSteel', {
    tags = 'scrap100',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceForgedSteel',
        Stacknumber = '500',
        EconomicValue = '50',
        Group = 'Resources',
        CraftingIngredientTime = '15',
        RepairTime = '1',
        RepairAmount = '400',
        SoundPickup = 'forgedmetal_grab',
        SoundPlace = 'forgedmetal_place',
    },
})

ReplaceItem('resourceScrapPolymers', {
    tags = 'junk',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceScrapPolymers',
        Weight = '1',
        Stacknumber = '1000',
        EconomicValue = '16',
        Group = 'Resources',
        CraftingIngredientTime = '.2',
        SoundPickup = 'polymers_grab',
        SoundPlace = 'polymers_place',
    },
})

ReplaceItem('resourceScopeLens', {
    tags = 'scrap100',
    properties = {
        HoldType = '21',
        Meshfile = '@:Other/Items/Misc/brokenGlassPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceBrokenGlass',
        Stacknumber = '10',
        Weight = '20',
        EconomicValue = '5',
        EconomicBundleSize = '10',
        Group = 'Resources',
        CraftingIngredientTime = '.2',
        SoundPickup = 'scopelens_grab',
        SoundPlace = 'scopelens_place',
    },
})

ReplaceItem('resourceSewingKit', {
    tags = 'junk,medical,armorLightSkill,armorMediumSkill,armorHeavySkill',
    properties = {
        DisplayType = 'sewingKit',
        Material = 'Mcloth',
        Weight = '0',
        Stacknumber = '50',
        EconomicValue = '50',
        Group = 'Resources,Medical',
        SoundPickup = 'sewingkit_grab',
        SoundPlace = 'sewingkit_place',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveBuff', buff = 'buffInjuryBleeding' },
            { 'display_value', name = 'dStopsBleeding', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveBuff', buff = 'buffLaceration' },
            { 'display_value', name = 'dStopsLaceration', value = '1' },
            { 'triggered_effect', trigger = 'onSelfSecondaryActionEnd', action = 'RemoveBuff', target = 'other', buff = 'buffInjuryBleeding' },
            { 'triggered_effect', trigger = 'onSelfSecondaryActionEnd', action = 'RemoveBuff', target = 'other', buff = 'buffLaceration' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'medicalBandage', param1 = 'DescriptionKey,UnlockedBy' },
        { 'property', class = 'Action0',
            { 'property', name = 'Class', value = 'Eat' },
            { 'property', name = 'Delay', value = '2.5' },
            { 'property', name = 'Sound_start', value = 'player_bandage' },
            { 'requirement', name = 'CVarCompare', cvar = 'lacerationBleedingStatus', operation = 'GTE', value = '1' },
        },
    },
})

ReplaceItem('resourceOilShale', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceOilShale',
        Stacknumber = '6000',
        FuelValue = '5',
        EconomicValue = '10',
        EconomicBundleSize = '10',
        Group = 'Resources',
        SoundPickup = 'oilshale_grab',
        SoundPlace = 'oilshale_place',
    },
})

ReplaceItem('resourceBone', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceBone',
        Weight = '1',
        Stacknumber = '1200',
        RepairAmount = '270',
        EconomicValue = '5',
        SellableToTrader = 'false',
        Group = 'Resources',
        CraftingIngredientTime = '.2',
        SoundPickup = 'bones_grab',
        SoundPlace = 'bones_place',
    },
})

ReplaceItem('resourceLeather', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceLeather',
        Weight = '5',
        RepairAmount = '150',
        Stacknumber = '250',
        FuelValue = '5',
        EconomicValue = '22',
        Group = 'Resources',
        CraftingIngredientTime = '.2',
        SoundPickup = 'leather_grab',
        SoundPlace = 'leather_place',
    },
})

ReplaceItem('resourceAnimalFat', {
    tags = 'farmerFoodBonus',
    properties = {
        HoldType = '31',
        DisplayType = 'foodRaw',
        Meshfile = '@:Other/Items/Food/parcelGenericPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceAnimalFat',
        FuelValue = '20',
        Stacknumber = '500',
        EconomicValue = '20',
        CraftingIngredientTime = '15',
        Group = 'Food/Cooking,CFFood/Cooking',
        SoundPickup = 'animalfat_grab',
        SoundPlace = 'animalfat_place',
        Action0 = {
            Class = 'Eat',
            Delay = '1',
            Sound_start = 'player_eating',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$foodAmountAdd', operation = 'add', value = '5' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'foodHealthAmount', operation = 'add', value = '2' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyStats', stat = 'Health', operation = 'add', value = '-5' },
            { 'display_value', name = 'foodHealthAmount', value = '-5' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '.foodStaminaBonusAdd', operation = 'add', value = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffProcessConsumables' },
        },
    },
})

ReplaceItem('resourceTestosteroneExtract', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceTestosteroneExtract',
        Stacknumber = '10',
        EconomicValue = '500',
        EconomicBundleSize = '1',
        Group = 'Resources,Chemicals,CFChemicals',
        CraftingIngredientTime = '2',
        SoundPickup = 'testosterone_grab',
        SoundPlace = 'testosterone_place',
    },
})

ReplaceItem('resourceQueenBee', {
    properties = {
        CreativeMode = 'None',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceTestosteroneExtract',
        Stacknumber = '10',
        EconomicValue = '500',
        EconomicBundleSize = '1',
        Group = 'Resources',
        CraftingIngredientTime = '2',
        SoundPickup = 'beeswax_grab',
        SoundPlace = 'beeswax_place',
    },
})

ReplaceItem('resourceBeeswax', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceTestosteroneExtract',
        Stacknumber = '10',
        EconomicValue = '500',
        EconomicBundleSize = '1',
        Group = 'Resources',
        CraftingIngredientTime = '2',
        SoundPickup = 'beeswax_grab',
        SoundPlace = 'beeswax_place',
    },
})

ReplaceItem('resourceChickenFeed', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mdirt',
        Stacknumber = '250',
        EconomicValue = '10',
        EconomicBundleSize = '10',
        Group = 'Food/Cooking,Resources',
        SoundPickup = 'chickenfeed_grab',
        SoundPlace = 'chickenfeed_place',
    },
})

ReplaceItem('resourceCropHopsFlower', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        CustomIcon = 'plantedHop3Harvest',
        Material = 'MresourceCrop',
        Stacknumber = '500',
        EconomicValue = '12',
        EconomicBundleSize = '1',
        CraftingIngredientTime = '20',
        Group = 'Food/Cooking,CFFood/Cooking',
        SoundPickup = 'plantfibers_grab',
        SoundPlace = 'plantfibers_place',
    },
})

ReplaceItem('resourceCropAloeLeaf', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceCrop',
        Stacknumber = '500',
        EconomicValue = '12',
        CraftingIngredientTime = '5',
        Group = 'Science',
        SoundPickup = 'aloeleaf_grab',
        SoundPlace = 'aloeleaf_place',
    },
})

ReplaceItem('resourceCropChrysanthemumPlant', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        CustomIcon = 'plantedChrysanthemum3Harvest',
        Material = 'MresourceCrop',
        Stacknumber = '500',
        EconomicValue = '12',
        CraftingIngredientTime = '5',
        Group = 'Food/Cooking,CFFood/Cooking',
        SoundPickup = 'plantfibers_grab',
        SoundPlace = 'plantfibers_place',
    },
})

ReplaceItem('resourceCropCottonPlant', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        CustomIcon = 'plantedCotton3Harvest',
        Material = 'MresourceCrop',
        Stacknumber = '500',
        EconomicValue = '12',
        CraftingIngredientTime = '2',
        Group = 'Resources',
        SoundPickup = 'plantfibers_grab',
        SoundPlace = 'plantfibers_place',
    },
})

ReplaceItem('resourceCropGoldenrodPlant', {
    properties = {
        DescriptionKey = 'resourceCropChrysanthemumPlantDesc',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        CustomIcon = 'plantedGoldenrod3HarvestPlayer',
        Material = 'MresourceCrop',
        Stacknumber = '500',
        EconomicValue = '12',
        CraftingIngredientTime = '5',
        Group = 'Food/Cooking,CFFood/Cooking',
        SoundPickup = 'plantfibers_grab',
        SoundPlace = 'plantfibers_place',
    },
})

ReplaceItem('resourceCropCoffeeBeans', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceCrop',
        Stacknumber = '500',
        EconomicValue = '12',
        CraftingIngredientTime = '5',
        Group = 'Food/Cooking,CFFood/Cooking',
        SoundPickup = 'coffeebeans_grab',
        SoundPlace = 'coffeebeans_place',
    },
})

ReplaceItem('resourceScrapBrass', {
    tags = 'brass',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceScrapBrassSmall',
        MeltTimePerUnit = '.4',
        Stacknumber = '6000',
        Weight = '1',
        EconomicValue = '20',
        EconomicBundleSize = '10',
        Group = 'Resources',
        CraftingIngredientTime = '.2',
        SoundPickup = 'brass_grab',
        SoundPlace = 'brass_place',
    },
})

ReplaceItem('resourceScrapLead', {
    tags = 'lead',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceScrapLeadSmall',
        Stacknumber = '6000',
        Weight = '1',
        EconomicValue = '10',
        EconomicBundleSize = '10',
        Group = 'Resources',
        CraftingIngredientTime = '.2',
        SoundPickup = 'lead_grab',
        SoundPlace = 'lead_place',
    },
})

ReplaceItem('resourceClayLump', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceClayLump',
        Weight = '5',
        Stacknumber = '6000',
        EconomicValue = '6',
        EconomicBundleSize = '150',
        Group = 'Resources',
        CraftingIngredientTime = '.2',
        SoundPickup = 'clay_grab',
        SoundPlace = 'clay_place',
    },
})

ReplaceItem('resourceCobblestones', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceCobblestones',
        Stacknumber = '1000',
        EconomicValue = '10',
        EconomicBundleSize = '100',
        Group = 'Resources',
        CraftingIngredientTime = '.25',
        SoundPickup = 'cobblestones_grab',
        SoundPlace = 'cobblestones_place',
    },
})

ReplaceItem('resourceCement', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceCement',
        Stacknumber = '1000',
        EconomicValue = '25',
        EconomicBundleSize = '50',
        Group = 'Resources',
        SoundPickup = 'cement_grab',
        SoundPlace = 'cement_place',
    },
})

ReplaceItem('resourceConcreteMix', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceConcreteMix',
        Weight = '20',
        Stacknumber = '1000',
        EconomicValue = '125',
        EconomicBundleSize = '50',
        TraderStageTemplate = 'midTier1',
        Group = 'Resources',
        SoundPickup = 'cementmix_grab',
        SoundPlace = 'cementmix_place',
    },
})

ReplaceItem('resourceCloth', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mcloth',
        Stacknumber = '250',
        RepairAmount = '50',
        FuelValue = '1',
        Weight = '1',
        EconomicValue = '10',
        EconomicBundleSize = '10',
        Group = 'Resources',
        UnlockedBy = 'perkWasteTreasuresCloth',
        CraftingIngredientTime = '.2',
        SoundPickup = 'cloth_grab',
        SoundPlace = 'cloth_place',
    },
})

ReplaceItem('resourcePaper', {
    tags = 'junk',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourcePaper',
        Stacknumber = '500',
        FuelValue = '1',
        Weight = '1',
        EconomicValue = '10',
        EconomicBundleSize = '10',
        Group = 'Resources,Chemicals,CFChemicals',
        CraftingIngredientTime = '.2',
        SoundPickup = 'paper_grab',
        SoundPlace = 'paper_place',
    },
})

ReplaceItem('resourceElectricParts', {
    tags = 'junk',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MelectricParts',
        Weight = '1',
        Stacknumber = '1000',
        EconomicValue = '32',
        Group = 'Resources',
        CraftingIngredientTime = '.2',
        SoundPickup = 'parts_grab',
        SoundPlace = 'parts_place',
    },
})

ReplaceItem('resourceHeadlight', {
    tags = 'junk',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceForgedSteel',
        Stacknumber = '50',
        Weight = '10',
        EconomicValue = '150',
        Group = 'Resources',
        SoundPickup = 'headlight_grab',
        SoundPlace = 'headlight_place',
    },
})

ReplaceItem('resourceMechanicalParts', {
    tags = 'junk',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MmechanicalParts',
        Weight = '5',
        Stacknumber = '1000',
        EconomicValue = '32',
        Group = 'Resources',
        CraftingIngredientTime = '.2',
        SoundPickup = 'parts_grab',
        SoundPlace = 'parts_place',
    },
})

ReplaceItem('resourceSpring', {
    tags = 'junk,scrap100',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceForgedSteel',
        Stacknumber = '500',
        Weight = '10',
        EconomicValue = '22',
        Group = 'Resources',
        SoundPickup = 'spring_grab',
        SoundPlace = 'spring_place',
    },
})

ReplaceItem('resourceGlue', {
    tags = 'junk',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Morganic',
        Weight = '10',
        Stacknumber = '500',
        EconomicValue = '20',
        Group = 'Resources,Chemicals,CFChemicals',
        SoundPickup = 'glue_grab',
        SoundPlace = 'glue_place',
    },
})

ReplaceItem('resourceDuctTape', {
    tags = 'junk',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mcloth',
        Weight = '7',
        EconomicValue = '25',
        Stacknumber = '500',
        Group = 'Resources',
        SoundPickup = 'ducttape_grab',
        SoundPlace = 'ducttape_place',
    },
})

ReplaceItem('resourceFeather', {
    tags = 'junk',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceFeather',
        Stacknumber = '250',
        FuelValue = '1',
        EconomicValue = '10',
        EconomicBundleSize = '10',
        Group = 'Resources',
        TrackerIndexName = 'quest_feather',
        SoundPickup = 'feather_grab',
        SoundPlace = 'feather_place',
    },
})

ReplaceItem('resourceArrowHeadIron', {
    tags = 'scrap100',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mmetal',
        Stacknumber = '500',
        EconomicValue = '12',
        EconomicBundleSize = '5',
        Group = 'Ammo/Weapons,Ammo',
        SoundPickup = 'arrowheads_iron_grab',
        SoundPlace = 'arrowheads_iron_place',
    },
})

ReplaceItem('resourceArrowHeadSteelAP', {
    tags = 'scrap100',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mmetal',
        Stacknumber = '500',
        EconomicValue = '40',
        EconomicBundleSize = '5',
        Group = 'Ammo/Weapons,Ammo',
        SoundPickup = 'arrowheads_steel_grab',
        SoundPlace = 'arrowheads_steel_place',
    },
})

ReplaceItem('resourceCoal', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceCoal',
        Stacknumber = '6000',
        FuelValue = '100',
        EconomicValue = '10',
        EconomicBundleSize = '10',
        Group = 'Resources',
        CraftingIngredientTime = '0.5',
        SoundPickup = 'coal_grab',
        SoundPlace = 'coal_place',
    },
})

ReplaceItem('resourcePotassiumNitratePowder', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceCoal',
        Stacknumber = '6000',
        EconomicValue = '10',
        EconomicBundleSize = '10',
        Group = 'Resources',
        CraftingIngredientTime = '0.5',
        SoundPickup = 'nitratepowder_grab',
        SoundPlace = 'nitratepowder_place',
    },
})

ReplaceItem('resourceGunPowder', {
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mdirt',
        Stacknumber = '1000',
        EconomicValue = '10',
        EconomicBundleSize = '10',
        Group = 'Resources,Chemicals,CFChemicals',
        SoundPickup = 'gunpowder_grab',
        SoundPlace = 'gunpowder_place',
    },
})

ReplaceItem('resourceBuckshot', {
    tags = 'scrap100',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mlead_scrap',
        Stacknumber = '1000',
        EconomicValue = '10',
        EconomicBundleSize = '10',
        Group = 'Ammo/Weapons,Ammo',
        SoundPickup = 'buckshot_grab',
        SoundPlace = 'buckshot_place',
    },
})

ReplaceItem('resourceBulletCasing', {
    tags = 'scrap100',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceScrapBrassSmall',
        MeltTimePerUnit = '.4',
        Stacknumber = '1000',
        EconomicValue = '10',
        EconomicBundleSize = '10',
        Group = 'Ammo/Weapons,Ammo',
        SoundPickup = 'bulletcasings_grab',
        SoundPlace = 'bulletcasings_place',
    },
})

ReplaceItem('resourceBulletTip', {
    tags = 'scrap100',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceScrapLeadSmall',
        Stacknumber = '1000',
        EconomicValue = '10',
        EconomicBundleSize = '10',
        Group = 'Ammo/Weapons,Ammo',
        SoundPickup = 'bullettips_grab',
        SoundPlace = 'bullettips_place',
    },
})

ReplaceItem('resourceNail', {
    tags = 'ammo,ranged,attStrength,perkMiner69r,scrap100',
    properties = {
        Meshfile = '@:Other/Items/Tools/nailProjectilePrefab.prefab',
        HoldType = '45',
        HandMeshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceScrapIron',
        Stacknumber = '1000',
        EconomicValue = '10',
        EconomicBundleSize = '10',
        Group = 'Resources',
        SoundPickup = 'nails_grab',
        SoundPlace = 'nails_place',
        Action1 = {
            Class = 'Projectile',
            Explosion = {
                ParticleIndex = '0',
            },
            FlyTime = '1',
            LifeTime = '.75',
        },
    },
    effects = {
        { 'effect_group', name = 'resourceNail', tiered = 'false',
            { 'passive_effect', name = 'EntityDamage', operation = 'base_set', value = '5' },
            { 'passive_effect', name = 'BlockDamage', operation = 'base_set', value = '.1' },
            { 'passive_effect', name = 'DamageModifier', operation = 'perc_set', value = '0', tags = 'earth,metal,cloth' },
            { 'passive_effect', name = 'DamageModifier', operation = 'perc_set', value = '.1', tags = 'wood' },
            { 'passive_effect', name = 'ProjectileVelocity', operation = 'base_set', value = '20' },
            { 'passive_effect', name = 'ProjectileStickChance', operation = 'perc_set', value = '0' },
        },
    },
})

ReplaceItem('resourceRocketTip', {
    tags = 'T3,scrap100',
    properties = {
        PreviousTechItem = 'resourceArrowHeadIron',
        UnlockedBy = 'craftingExplosives',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mlead_scrap',
        Stacknumber = '500',
        EconomicValue = '50',
        Group = 'Ammo/Weapons,Ammo',
        SoundPickup = 'rockettip_grab',
        SoundPlace = 'rockettip_place',
    },
})

ReplaceItem('resourceRocketCasing', {
    tags = 'T3,scrap100',
    properties = {
        PreviousTechItem = 'resourceArrowHeadIron',
        UnlockedBy = 'craftingExplosives',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mmetal',
        Stacknumber = '50',
        EconomicValue = '77',
        Group = 'Ammo/Weapons,Ammo',
        SoundPickup = 'rocketcasing_grab',
        SoundPlace = 'rocketcasing_place',
    },
})

ReplaceItem('resourceWaterFilter', {
    properties = {
        CreativeMode = 'None',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mmetal',
        Stacknumber = '50',
        EconomicValue = '750',
        Group = 'Resources',
    },
})

ReplaceItem('resourceRepairKit', {
    tags = 'junk,scrap100',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Msteel',
        Stacknumber = '25',
        EconomicValue = '186',
        RepairTime = '3',
        RepairAmount = '32000',
        Group = 'Resources',
        SoundPickup = 'repairkits_grab',
        SoundPlace = 'repairkits_place',
    },
})

ReplaceItem('resourceArmorCraftingKit', {
    tags = 'junk',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Msteel',
        Stacknumber = '25',
        EconomicValue = '186',
        Group = 'Resources',
        SoundPickup = 'repairkits_grab',
        SoundPlace = 'repairkits_place',
    },
})

ReplaceItem('resourceLegendaryParts', {
    tags = 'WasteTreasuresCompleteHarvest,armorLightSkill,armorMediumSkill,armorHeavySkill',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Msteel',
        Stacknumber = '25',
        EconomicValue = '186',
        Group = 'Resources',
        SoundPickup = 'repairkits_grab',
        SoundPlace = 'repairkits_place',
    },
})

ReplaceItem('resourceOil', {
    tags = 'junk',
    properties = {
        UnlockedBy = 'craftingVehicles',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceOil',
        Stacknumber = '50',
        EconomicValue = '100',
        Group = 'Resources,Chemicals,CFChemicals',
        SoundPickup = 'oil_grab',
        SoundPlace = 'oil_place',
    },
})

ReplaceItem('resourcePaint', {
    tags = 'junk',
    properties = {
        CreativeMode = 'Player',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mpaint',
        Weight = '1',
        Stacknumber = '1000',
        Group = 'Resources,Chemicals,CFChemicals',
        EconomicValue = '12',
        EconomicBundleSize = '50',
        CraftingIngredientTime = '.2',
        SoundPickup = 'paint_grab',
        SoundPlace = 'paint_place',
    },
})

ReplaceItem('resourceDoorKnob', {
    tags = 'junk,scrap100',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'resourceBrassObjectGroupDesc',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceScrapBrassMedium',
        MeltTimePerUnit = '.4',
        Stacknumber = '250',
        Weight = '50',
        EconomicValue = '40',
        Group = 'Resources',
        SoundPickup = 'doorknob_grab',
        SoundPlace = 'doorknob_place',
    },
})

ReplaceItem('resourceCandleStick', {
    tags = 'junk,scrap100',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'resourceBrassObjectGroupDesc',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceScrapBrassMedium',
        MeltTimePerUnit = '.4',
        Stacknumber = '250',
        Weight = '150',
        EconomicValue = '120',
        Group = 'Resources',
    },
})

ReplaceItem('resourceRadiator', {
    tags = 'junk,scrap100',
    properties = {
        DescriptionKey = 'resourceBrassObjectGroupDesc',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceScrapBrassLarge',
        MeltTimePerUnit = '.4',
        Stacknumber = '5',
        Weight = '250',
        EconomicValue = '200',
        Group = 'Resources',
        SoundPickup = 'radiator_grab',
        SoundPlace = 'radiator_place',
    },
})

ReplaceItem('resourceFishingWeight', {
    tags = 'junk,scrap100',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'resourceLeadObjectGroupDesc',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceScrapLeadSmall',
        Stacknumber = '500',
        Weight = '5',
        EconomicValue = '25',
        Group = 'Resources',
    },
})

ReplaceItem('resourceTrophy1', {
    tags = 'junk,scrap100',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'resourceBrassObjectGroupDesc',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceScrapBrassMedium',
        MeltTimePerUnit = '.4',
        Stacknumber = '250',
        Weight = '50',
        EconomicValue = '40',
        Group = 'Resources',
        SoundPickup = 'trophy_grab',
        SoundPlace = 'trophy_place',
    },
})

ReplaceItem('resourceTrophy2', {
    tags = 'junk,scrap100',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'resourceLeadObjectGroupDesc',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceScrapLeadMedium',
        Stacknumber = '250',
        Weight = '10',
        EconomicValue = '48',
        Group = 'Resources',
        SoundPickup = 'trophy_grab',
        SoundPlace = 'trophy_place',
    },
})

ReplaceItem('resourceSilverNugget', {
    tags = 'gems',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'MresourceSilverNugget',
        Stacknumber = '250',
        EconomicValue = '250',
        CraftingIngredientTime = '15',
        Group = 'Resources',
        DescriptionKey = 'rareOresGroupDesc',
        SoundPickup = 'nuggets_grab',
        SoundPlace = 'nuggets_place',
    },
})

ReplaceItem('resourceGoldNugget', {
    extends = 'resourceSilverNugget',
    tags = 'gems',
    properties = {
        EconomicValue = '700',
        CraftingIngredientTime = '15',
        DescriptionKey = 'rareOresGroupDesc',
        SoundPickup = 'nuggets_grab',
        SoundPlace = 'nuggets_place',
    },
})

ReplaceItem('resourceRawDiamond', {
    extends = 'resourceSilverNugget',
    tags = 'gems',
    properties = {
        EconomicValue = '1500',
        CraftingIngredientTime = '60',
        DescriptionKey = 'rareOresGroupDesc',
        SoundPickup = 'diamonds_grab',
        SoundPlace = 'diamonds_place',
    },
})

ReplaceItem('resourceLockPick', {
    tags = 'junk,explosivesSkill,resourceLockPick,lockPickSkill,scrap100',
    properties = {
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mmetal',
        Weight = '5',
        Stacknumber = '50',
        SellableToTrader = 'true',
        EconomicValue = '100',
        Group = 'Tools/Traps',
        UnlockedBy = 'craftingWorkstations',
        SoundPickup = 'lockpicks_grab',
        SoundPlace = 'lockpicks_place',
    },
})

ReplaceItem('resourceLockPickBundle', {
    properties = {
        CustomIcon = 'resourceLockPick',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'resourceLockPickBundleDesc',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mmetal',
        Stacknumber = '5',
        Weight = '0',
        EconomicValue = '5000',
        Group = 'Tools/Traps',
        SoundPickup = 'lockpicks_grab',
        SoundPlace = 'lockpicks_place',
        UnlockedBy = 'perkGreatHeistComplete',
        Action0 = {
            Class = 'OpenBundle',
            Delay = '0',
            Sound_start = 'close_garbage',
            Create_item = 'resourceLockPick',
            Create_item_count = '50',
        },
    },
})
