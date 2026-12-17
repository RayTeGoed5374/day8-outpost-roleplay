ReplaceItem('armorParts', {
    extends = 'gunMGT1AK47Parts',
    tags = 'parts,armorParts,armorLightSkill,armorMediumSkill,armorHeavySkill',
    properties = {
        Material = 'MarmorHeavy',
        EconomicValue = '200',
        SoundPickup = 'parts_armor_grab',
        SoundPlace = 'parts_armor_place',
    },
})

ReplaceItem('armorPrimitiveMaster', {
    properties = {
        CreativeMode = 'None',
        Class = 'ItemClassArmor',
        CustomIcon = 'armorLumberjackHelmet',
        DisplayType = 'armorLight',
        Material = 'Mplants',
        Weight = '1',
        ScrapTimeOverride = '10.0',
        RepairTools = 'resourceRepairKit',
        DegradationBreaksAfter = 'false',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        DescriptionKey = 'armorMilitaryGroupDesc',
        Group = 'Clothing,Armor,TCArmor',
        RepairExpMultiplier = '12.8',
        EconomicValue = '200',
        SellableToTrader = 'false',
        UnlockedBy = 'craftingArmor',
        ShowQuality = 'true',
    },
})

ReplaceItem('armorPrimitiveHelmet', {
    tags = 'head,armor,armorHead,lightArmor,lightArmorDeg',
    properties = {
        DescriptionKey = 'armorPrimitiveHelmetDesc',
        DisplayType = 'armorPrimitiveHelmet',
        ArmorGroup = 'groupPrimitive',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        Group = 'Limited,Clothing,Armor,TCArmor',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Fiber/gear{sex}FiberPrefab.prefab',
            TransformName = 'head',
            Excludes = 'head',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    effects = {
        { 'effect_group', name = 'PrimitiveHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '1,1,1,1,1,2', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorPrimitiveMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPrimitiveOutfit', {
    tags = 'upperbody,chest,armor,armorChest,lightArmor,lightArmorDeg',
    properties = {
        DescriptionKey = 'armorPrimitiveOutfitDesc',
        DisplayType = 'armorPrimitiveOutfit',
        ArmorGroup = 'groupPrimitive',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        Group = 'Basics,Limited,Clothing,Armor,TCArmor',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Fiber/gear{sex}FiberPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'PrimitiveOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '1,1,1,1,1,2', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorPrimitiveMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPrimitiveGloves', {
    tags = 'upperbody,hands,armor,armorHands,lightArmor,lightArmorDeg',
    properties = {
        DescriptionKey = 'armorPrimitiveGlovesDesc',
        DisplayType = 'armorPrimitiveGloves',
        ArmorGroup = 'groupPrimitive',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_cloth_grab',
        SoundPlace = 'gloves_cloth_place',
        Group = 'Limited,Clothing,Armor,TCArmor',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Fiber/gear{sex}FiberPrefab.prefab',
            TransformName = 'hands',
            Excludes = '',
        },
    },
    effects = {
        { 'effect_group', name = 'PrimitiveGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '1,1,1,1,1,2', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorPrimitiveMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPrimitiveBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,lightArmor,lightArmorDeg',
    properties = {
        DescriptionKey = 'armorPrimitiveBootsDesc',
        DisplayType = 'armorPrimitiveBoots',
        ArmorGroup = 'groupPrimitive',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_straw_grab',
        SoundPlace = 'footwear_straw_place',
        Group = 'Limited,Clothing,Armor,TCArmor',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Fiber/gear{sex}FiberPrefab.prefab',
            TransformName = 'feet',
            Excludes = '',
        },
    },
    effects = {
        { 'effect_group', name = 'PrimitiveBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '1,1,1,1,1,2', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorPrimitiveMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorLightMaster', {
    properties = {
        CreativeMode = 'None',
        Class = 'ItemClassArmor',
        CustomIcon = 'armorLumberjackHelmet',
        DisplayType = 'armorLight',
        Material = 'MarmorMedium',
        SoundImpactHit = 'hitarmorleather',
        SoundImpactGraze = 'grazearmorleather',
        Weight = '1',
        ScrapTimeOverride = '10.0',
        RepairTools = 'resourceRepairKit',
        DegradationBreaksAfter = 'false',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        DescriptionKey = 'armorMilitaryGroupDesc',
        Group = 'Clothing,Armor,TCArmor',
        RepairExpMultiplier = '12.8',
        EconomicValue = '1000',
        TraderStageTemplate = 'armorTier1',
        UnlockedBy = 'craftingArmor',
        ShowQuality = 'true',
    },
})

ReplaceItem('armorLumberjackHelmet', {
    tags = 'head,armor,armorHead,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorLumberjackHelmetDesc',
        DisplayType = 'armorLumberjackHelmet',
        ArmorGroup = 'groupLumberjack',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/LumberJack/HeadgearMorphMatrix/{race}{variant}/gearLumberjack{hair}Head.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    effects = {
        { 'effect_group', name = 'LumberjackHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'HarvestCount', operation = 'perc_add', value = '.05,.1,.15,.2,.25,.5', tier = '1,2,3,4,5,6', tags = 'lumberjackHarvest' },
            { 'display_value', name = 'dHarvestCount', value = '.05,.1,.15,.2,.25,.5', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorLumberjackOutfit', {
    tags = 'upperbody,chest,armor,armorChest,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorLumberjackOutfitDesc',
        DisplayType = 'armorLumberjackOutfit',
        ArmorGroup = 'groupLumberjack',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/LumberJack/gear{sex}LumberJackPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'LumberjackOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'CarryCapacity', operation = 'base_add', value = '1,2,3,4,5,10', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dCarryCapacity', value = '1,2,3,4,5,10', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorLumberjackGloves', {
    tags = 'upperbody,hands,armor,armorHands,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorLumberjackGlovesDesc',
        DisplayType = 'armorLumberjackGloves',
        ArmorGroup = 'groupLumberjack',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/LumberJack/gear{sex}LumberJackPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'LumberjackGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'EntityDamage', operation = 'base_add', value = '2,4,6,8,10,15', tier = '1,2,3,4,5,6', tags = 'axe' },
            { 'display_value', name = 'dLumberJackDamage', value = '2,4,6,8,10,15', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorLumberjackBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorLumberjackBootsDesc',
        DisplayType = 'armorLumberjackBoots',
        ArmorGroup = 'groupLumberjack',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_regular_grab',
        SoundPlace = 'footwear_regular_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/LumberJack/gear{sex}LumberJackPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'LumberjackBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6', tags = 'running' },
            { 'display_value', name = 'dStaminaRegen', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPreacherHelmet', {
    tags = 'head,armor,armorHead,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge,armorPrecherHelmetCritChance',
    properties = {
        DescriptionKey = 'armorPreacherHelmetDesc',
        DisplayType = 'armorPreacherHelmet',
        ArmorGroup = 'groupPreacher',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Preacher/HeadgearMorphMatrix/{race}{variant}/gearPreacher{hair}Head.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    effects = {
        { 'effect_group', name = 'PreacherHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
            { 'display_value', name = 'dBartering', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'BarteringBuying', operation = 'base_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPreacherOutfit', {
    tags = 'upperbody,chest,armor,armorChest,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorPreacherOutfitDesc',
        DisplayType = 'armorPreacherOutfit',
        ArmorGroup = 'groupPreacher',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Preacher/gear{sex}PreacherPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'PreacherOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
            { 'display_value', name = 'dDamageResist', value = '.02,.04,.06,.08,.1,.15', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'EntityTagCompare', target = 'other', tags = 'zombie' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'perc_add', value = '.02,.04,.06,.08,.1,.15', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPreacherGloves', {
    tags = 'upperbody,hands,armor,armorHands,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorPreacherGlovesDesc',
        DisplayType = 'armorPreacherGloves',
        ArmorGroup = 'groupPreacher',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_cloth_grab',
        SoundPlace = 'gloves_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Preacher/gear{sex}PreacherPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'PreacherGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
            { 'display_value', name = 'dEntityDamage', value = '.1,.2,.3,.4,.5,.6', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'EntityDamage', operation = 'perc_add', value = '.1,.2,.3,.4,.5,.6', tier = '1,2,3,4,5,6' },
            { 'requirement', name = 'EntityTagCompare', target = 'other', tags = 'zombie' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPreacherBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge,armorPreacherBootsHealing',
    properties = {
        DescriptionKey = 'armorPreacherBootsDesc',
        DisplayType = 'armorPreacherBoots',
        ArmorGroup = 'groupPreacher',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Preacher/gear{sex}PreacherPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'PreacherBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
            { 'triggered_effect', trigger = 'onSelfEquipUpdate', action = 'ModifyCVar', cvar = '$treatedPreacher', operation = 'set', value = '.02,.04,.06,.08,.1,.2',
                { 'requirement', name = 'IsEquipped' },
            },
            { 'display_value', name = 'dTreatedCritHealing', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemoveCVar', cvar = '$treatedPreacher' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRogueHelmet', {
    tags = 'head,armor,armorHead,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorRogueHelmetDesc',
        DisplayType = 'armorRogueHelmet',
        ArmorGroup = 'groupRogue',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Stealth/gear{sex}StealthPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    effects = {
        { 'effect_group', name = 'RogueHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
            { 'passive_effect', name = 'ScavengingTime', operation = 'perc_add', value = '-.02,-.04,-.06,-.08,-.1,-.19', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'LootStage', operation = 'perc_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dLootStage', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRogueOutfit', {
    tags = 'upperbody,chest,armor,armorChest,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorRogueOutfitDesc',
        DisplayType = 'armorRogueOutfit',
        ArmorGroup = 'groupRogue',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_leather_grab',
        SoundPlace = 'outfit_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Stealth/gear{sex}StealthPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'RogueOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
            { 'display_value', name = 'dSneakEffectiveness', value = '.05,.1,.14,.18,.22,.3', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'CVarCompare', cvar = '_crouching', operation = 'Equals', value = '1' },
            { 'passive_effect', name = 'LightMultiplier', operation = 'perc_add', value = '-.05,-.1,-.14,-.18,-.22,-.3', tier = '1,2,3,4,5,6',
                { 'requirement', name = 'CVarCompare', cvar = '_lightlevel', operation = 'LTE', value = '65' },
            },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '-.03,-.05,-.07,-.1,-.13,-.2', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'CrouchSpeed', operation = 'perc_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'EnemySearchDuration', operation = 'perc_add', value = '.05,.1,.14,.18,.22,.3', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRogueGloves', {
    tags = 'upperbody,hands,armor,armorHands,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorRogueGlovesDesc',
        DisplayType = 'armorRogueGloves',
        ArmorGroup = 'groupRogue',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Stealth/gear{sex}StealthPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'RogueGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
            { 'display_value', name = 'dLockpickSpeed', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dLockpickSuccess', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'LockPickTime', operation = 'perc_add', value = '-.02,-.04,-.06,-.08,-.1,-.2', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'LockPickBreakChance', operation = 'perc_add', value = '-.02,-.04,-.06,-.08,-.1,-.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRogueBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorRogueBootsDesc',
        DisplayType = 'armorRogueBoots',
        ArmorGroup = 'groupRogue',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Stealth/gear{sex}StealthPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'RogueBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
            { 'display_value', name = 'dFallDamage', value = '1,2,3,4,5,6', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$rogueBootFallDMG', operation = 'set', value = '.01414',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$rogueBootFallDMG', operation = 'set', value = '.02828',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '2' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$rogueBootFallDMG', operation = 'set', value = '.044',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '3' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$rogueBootFallDMG', operation = 'set', value = '.05656',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '4' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$rogueBootFallDMG', operation = 'set', value = '.0707',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '5' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$rogueBootFallDMG', operation = 'set', value = '.08484',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '6' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$rogueBootFallDMG', operation = 'set', value = '0' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AddBuff', buff = 'buffRogueBoots' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemoveBuff', buff = 'buffRogueBoots' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorAthleticHelmet', {
    tags = 'head,armor,armorHead,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorAthleticHelmetDesc',
        DisplayType = 'armorAthleticHelmet',
        ArmorGroup = 'groupAthletic',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Fitness/HeadgearMorphMatrix/{race}{variant}/gearFitness{hair}Head.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    effects = {
        { 'effect_group', name = 'AthleticHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
            { 'display_value', name = 'dFitnessBartering', value = '-.02,-.04,-.06,-.08,-.1,-.2', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'BarteringBuying', operation = 'base_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6', tags = 'fitness' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorAthleticOutfit', {
    tags = 'upperbody,chest,armor,armorChest,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorAthleticOutfitDesc',
        DisplayType = 'armorAthleticOutfit',
        ArmorGroup = 'groupAthletic',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Fitness/gear{sex}FitnessPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'AthleticOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'HealthMax', operation = 'base_add', value = '2,4,6,8,10,20', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dHealthMax', value = '2,4,6,8,10,20', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorAthleticGloves', {
    tags = 'upperbody,hands,armor,armorHands,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorAthleticGlovesDesc',
        DisplayType = 'armorAthleticGloves',
        ArmorGroup = 'groupAthletic',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Fitness/gear{sex}FitnessPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'AthleticGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'StaminaMax', operation = 'base_add', value = '5,10,15,20,25,50', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dStaminaMax', value = '5,10,15,20,25,50', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorAthleticBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorAthleticBootsDesc',
        DisplayType = 'armorAthleticBoots',
        ArmorGroup = 'groupAthletic',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_regular_grab',
        SoundPlace = 'footwear_regular_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Fitness/gear{sex}FitnessPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'AthleticBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'RunSpeed', operation = 'perc_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dRunSpeed', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorEnforcerHelmet', {
    tags = 'head,armor,armorHead,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorEnforcerHelmetDesc',
        DisplayType = 'armorEnforcerHelmet',
        ArmorGroup = 'groupEnforcer',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_sunglasses_grab',
        SoundPlace = 'headwear_sunglasses_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Enforcer/HeadgearMorphMatrix/{race}{variant}/gearEnforcer{hair}Head.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Full',
        },
    },
    effects = {
        { 'effect_group', name = 'EnforcerHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'BarteringBuying', operation = 'base_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'BarteringSelling', operation = 'base_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorEnforcerOutfit', {
    tags = 'upperbody,chest,armor,armorChest,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge,armorEnforcerCritResist',
    properties = {
        DescriptionKey = 'armorEnforcerOutfitDesc',
        DisplayType = 'armorEnforcerOutfit',
        ArmorGroup = 'groupEnforcer',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Enforcer/gear{sex}EnforcerPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'EnforcerOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
            { 'triggered_effect', trigger = 'onSelfEquipUpdate', action = 'ModifyCVar', cvar = '$enforcerBuffResistance', operation = 'set', value = '.05,.1,.15,.2,.25,.4',
                { 'requirement', name = 'IsEquipped' },
            },
            { 'display_value', name = 'dCritResist', value = '.05,.1,.15,.2,.25,.4', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'GeneralDamageResist', operation = 'base_add', value = '0.05',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkEnforcerApparel', operation = 'Equals', value = '1' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemoveCVar', cvar = '$enforcerBuffResistance' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorEnforcerGloves', {
    tags = 'upperbody,hands,armor,armorHands,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorEnforcerGlovesDesc',
        DisplayType = 'armorEnforcerGloves',
        ArmorGroup = 'groupEnforcer',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Enforcer/gear{sex}EnforcerPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'EnforcerGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
            { 'display_value', name = 'dFuelUsage', value = '-.02,-.04,-.06,-.08,-.1,-.2', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'VehicleFuelUsePer', operation = 'perc_add', value = '-.02,-.04,-.06,-.08,-.1,-.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorEnforcerBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,lightArmor,lightArmorDeg,armorLightSkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorEnforcerBootsDesc',
        DisplayType = 'armorEnforcerBoots',
        ArmorGroup = 'groupEnforcer',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_regular_grab',
        SoundPlace = 'footwear_regular_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Enforcer/gear{sex}EnforcerPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'EnforcerBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'RunSpeed', operation = 'perc_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dRunSpeed', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMediumMaster', {
    properties = {
        CreativeMode = 'None',
        Class = 'ItemClassArmor',
        CustomIcon = 'armorAssassinHelmet',
        DisplayType = 'armorMedium',
        Material = 'MarmorMedium',
        SoundImpactHit = 'hitarmorleather',
        SoundImpactGraze = 'grazearmorleather',
        Weight = '1',
        ScrapTimeOverride = '10.0',
        RepairTools = 'resourceRepairKit',
        DegradationBreaksAfter = 'false',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        DescriptionKey = 'armorMilitaryGroupDesc',
        Group = 'Clothing,Armor,TCArmor',
        RepairExpMultiplier = '12.8',
        EconomicValue = '1000',
        TraderStageTemplate = 'armorTier1',
        UnlockedBy = 'craftingArmor',
        ShowQuality = 'true',
    },
})

ReplaceItem('armorFarmerHelmet', {
    tags = 'head,armor,armorHead,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorFarmerBonus',
    properties = {
        DescriptionKey = 'armorFarmerHelmetDesc',
        DisplayType = 'armorFarmerHelmet',
        ArmorGroup = 'groupFarmer',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_straw_grab',
        SoundPlace = 'headwear_straw_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Farmer/HeadgearMorphMatrix/{race}{variant}/gearFarmer{hair}Head.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    effects = {
        { 'effect_group', name = 'FarmerHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'passive_effect', name = 'LootProb', operation = 'perc_add', value = '2,4,6,8,10,20', tier = '1,2,3,4,5,6', tags = 'seedSkill' },
            { 'display_value', name = 'dLootProb', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorFarmerOutfit', {
    tags = 'upperbody,chest,armor,armorChest,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorFarmerBonus',
    properties = {
        DescriptionKey = 'armorFarmerOutfitDesc',
        DisplayType = 'armorFarmerOutfit',
        ArmorGroup = 'groupFarmer',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Farmer/gear{sex}FarmerPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'FarmerOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'display_value', name = 'dHarvestCount', value = '.1,.2,.3,.4,.5,1', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '10' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'farmerBonusHarvest' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '2' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '20' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'farmerBonusHarvest' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '3' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '30' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'farmerBonusHarvest' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '4' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '40' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'farmerBonusHarvest' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '5' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '50' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'farmerBonusHarvest' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '6' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'farmerBonusHarvest' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorFarmerGloves', {
    tags = 'upperbody,hands,armor,armorHands,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorFarmerBonus',
    properties = {
        DescriptionKey = 'armorFarmerGlovesDesc',
        DisplayType = 'armorFarmerGloves',
        ArmorGroup = 'groupFarmer',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_cloth_grab',
        SoundPlace = 'gloves_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Farmer/gear{sex}FarmerPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'FarmerGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'display_value', name = 'dRifleDamage', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'HoldingItemHasTags', tags = 'perkDeadEye' },
            { 'passive_effect', name = 'EntityDamage', operation = 'perc_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6', tags = 'perkDeadEye' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorFarmerBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorFarmerBonus',
    properties = {
        DescriptionKey = 'armorFarmerBootsDesc',
        DisplayType = 'armorFarmerBoots',
        ArmorGroup = 'groupFarmer',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Farmer/gear{sex}FarmerPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'FarmerBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'display_value', name = 'dHarvestCount', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '2' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'farmerBonusSeed' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '2' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '4' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'farmerBonusSeed' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '3' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '6' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'farmerBonusSeed' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '4' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '8' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'farmerBonusSeed' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '5' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '10' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'farmerBonusSeed' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '6' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '20' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'farmerBonusSeed' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorBikerHelmet', {
    tags = 'head,armor,armorHead,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorBikerBonus',
    properties = {
        DescriptionKey = 'armorBikerHelmetDesc',
        DisplayType = 'armorBikerHelmet',
        ArmorGroup = 'groupBiker',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metalplastic_grab',
        SoundPlace = 'headwear_metalplastic_place',
        SoundImpactHit = 'hitarmyhelmet',
        SoundImpactGraze = 'hitarmyhelmet',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Biker/HeadgearMorphMatrix/{race}{variant}/gearBiker{hair}Head.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    effects = {
        { 'effect_group', name = 'BikerHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.049' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '.02,.04,.061,.08,.1,.2', tier = '1,2,3,4,5,6', tags = 'buffInjuryStunned01' },
            { 'display_value', name = 'dStunResist', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorBikerOutfit', {
    tags = 'upperbody,chest,armor,armorChest,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorBikerBonus',
    properties = {
        DescriptionKey = 'armorBikerOutfitDesc',
        DisplayType = 'armorBikerOutfit',
        ArmorGroup = 'groupBiker',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_leather_grab',
        SoundPlace = 'outfit_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Biker/gear{sex}BikerPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'BikerOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'HealthMax', operation = 'base_add', value = '2,4,6,8,10,20', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dHealthMax', value = '2,4,6,8,10,20', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorBikerGloves', {
    tags = 'upperbody,hands,armor,armorHands,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorBikerBonus',
    properties = {
        DescriptionKey = 'armorBikerGlovesDesc',
        DisplayType = 'armorBikerGloves',
        ArmorGroup = 'groupBiker',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Biker/gear{sex}BikerPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'BikerGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'display_value', name = 'dEntityDamage', value = '.1,.2,.3,.4,.5,.6', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'HoldingItemHasTags', tags = 'meleeWeapon,knuckleSkill' },
            { 'passive_effect', name = 'EntityDamage', operation = 'perc_add', value = '.1,.2,.3,.4,.5,.6', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorBikerBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorBikerBonus',
    properties = {
        DescriptionKey = 'armorBikerBootsDesc',
        DisplayType = 'armorBikerBoots',
        ArmorGroup = 'groupBiker',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Biker/gear{sex}BikerPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'BikerBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'display_value', name = 'dStaminaLoss', value = '-.02,-.04,-.06,-.08,-.1,-.2', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'HoldingItemHasTags', tags = 'meleeWeapon,knuckleSkill' },
            { 'passive_effect', name = 'StaminaLoss', operation = 'perc_add', value = '-.02,-.04,-.06,-.08,-.1,-.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorScavengerHelmet', {
    tags = 'head,armor,armorHead,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorScavengerBonus',
    properties = {
        DescriptionKey = 'armorScavengerHelmetDesc',
        DisplayType = 'armorScavengerHelmet',
        ArmorGroup = 'groupScavenger',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Scavenger/HeadgearMorphMatrix/{race}{variant}/gearScavenger{hair}Head.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    effects = {
        { 'effect_group', name = 'ScavengerHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.049' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'display_value', name = 'dPlayerExpGain', value = '.1,.2,.3,.4,.5,.6', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'HoldingItemHasTags', tags = 'salvageTool' },
            { 'passive_effect', name = 'PlayerExpGain', operation = 'perc_add', value = '.1,.2,.3,.4,.5,.6', tier = '1,2,3,4,5,6', tags = 'Harvesting' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorScavengerOutfit', {
    tags = 'upperbody,chest,armor,armorChest,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorScavengerBonus',
    properties = {
        DescriptionKey = 'armorScavengerOutfitDesc',
        DisplayType = 'armorScavengerOutfit',
        ArmorGroup = 'groupScavenger',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Scavenger/gear{sex}ScavengerPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'ScavengerOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'passive_effect', name = 'CarryCapacity', operation = 'base_add', value = '1,2,3,4,5,10', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dCarryCapacity', value = '1,2,3,4,5,10', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorScavengerGloves', {
    tags = 'upperbody,hands,armor,armorHands,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorScavengerBonus',
    properties = {
        DescriptionKey = 'armorScavengerGlovesDesc',
        DisplayType = 'armorScavengerGloves',
        ArmorGroup = 'groupScavenger',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Scavenger/gear{sex}ScavengerPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'ScavengerGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'display_value', name = 'dHarvestSalvage', value = '.05,.1,.15,.2,.25,.3', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '1' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '5' },
            { 'requirement', name = 'HoldingItemHasTags', tags = 'salvagingSkill' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'salvageHarvest,allHarvest' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '2' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '10' },
            { 'requirement', name = 'HoldingItemHasTags', tags = 'salvagingSkill' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'salvageHarvest,allHarvest' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '3' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '15' },
            { 'requirement', name = 'HoldingItemHasTags', tags = 'salvagingSkill' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'salvageHarvest,allHarvest' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '4' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '20' },
            { 'requirement', name = 'HoldingItemHasTags', tags = 'salvagingSkill' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'salvageHarvest,allHarvest' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '5' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '25' },
            { 'requirement', name = 'HoldingItemHasTags', tags = 'salvagingSkill' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'salvageHarvest,allHarvest' },
        },
        { 'effect_group',
            { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '6' },
            { 'requirement', name = 'RandomRoll', seed_type = 'Random', min_max = '0,100', operation = 'LTE', value = '30' },
            { 'requirement', name = 'HoldingItemHasTags', tags = 'salvagingSkill' },
            { 'passive_effect', name = 'HarvestCount', operation = 'base_add', value = '1', tags = 'salvageHarvest,allHarvest' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorScavengerBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorScavengerBonus',
    properties = {
        DescriptionKey = 'armorScavengerBootsDesc',
        DisplayType = 'armorScavengerBoots',
        ArmorGroup = 'groupScavenger',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Scavenger/gear{sex}ScavengerPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'ScavengerBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'display_value', name = 'dStaminaLoss', value = '-.05,-.1,-.149,-.2,-.25,-.4', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'HoldingItemHasTags', tags = 'salvageTool' },
            { 'passive_effect', name = 'StaminaLoss', operation = 'perc_add', value = '-.05,-.1,-.15,-.2,-.25,-.4', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRangerHelmet', {
    tags = 'head,armor,armorHead,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorRangerBonus',
    properties = {
        DescriptionKey = 'armorRangerHelmetDesc',
        DisplayType = 'armorRangerHelmet',
        ArmorGroup = 'groupRanger',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Ranger/HeadgearMorphMatrix/{race}{variant}/gearRanger{hair}Head.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    effects = {
        { 'effect_group', name = 'RangerHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.049' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'BarteringBuying', operation = 'base_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'BarteringSelling', operation = 'base_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRangerOutfit', {
    tags = 'upperbody,chest,armor,armorChest,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorRangerBonus',
    properties = {
        DescriptionKey = 'armorRangerOutfitDesc',
        DisplayType = 'armorRangerOutfit',
        ArmorGroup = 'groupRanger',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_leather_grab',
        SoundPlace = 'outfit_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Ranger/gear{sex}RangerPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'RangerOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'HealthMax', operation = 'base_add', value = '2,4,6,8,10,20', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dHealthMax', value = '2,4,6,8,10,20', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRangerGloves', {
    tags = 'upperbody,hands,armor,armorHands,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorRangerBonus',
    properties = {
        DescriptionKey = 'armorRangerGlovesDesc',
        DisplayType = 'armorRangerGloves',
        ArmorGroup = 'groupRanger',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Ranger/gear{sex}RangerPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'RangerGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'display_value', name = 'dRangerDamage', value = '.05,.1,.15,.2,.25,.5', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'HoldingItemHasTags', tags = 'rangerDamage' },
            { 'passive_effect', name = 'EntityDamage', operation = 'perc_add', value = '.05,.1,.15,.2,.25,.5', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRangerBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorRangerBonus',
    properties = {
        DescriptionKey = 'armorRangerBootsDesc',
        DisplayType = 'armorRangerBoots',
        ArmorGroup = 'groupRanger',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Ranger/gear{sex}RangerPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'RangerBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'StaminaMax', operation = 'base_add', value = '10,20,30,40,50,60', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dStaminaMax', value = '10,20,30,40,50,60', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCommandoHelmet', {
    tags = 'head,armor,armorHead,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorCommandoBonus',
    properties = {
        DescriptionKey = 'armorCommandoHelmetDesc',
        DisplayType = 'armorCommandoHelmet',
        ArmorGroup = 'groupCommando',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Commando/HeadgearMorphMatrix/{race}{variant}/gearCommando{hair}Head.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    effects = {
        { 'effect_group', name = 'CommandoHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.049' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '.02,.04,.061,.08,.1,.2', tier = '1,2,3,4,5,6', tags = 'buffInjuryStunned01' },
            { 'display_value', name = 'dStunResist', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCommandoOutfit', {
    tags = 'upperbody,chest,armor,armorChest,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorCommandoBonus',
    properties = {
        DescriptionKey = 'armorCommandoOutfitDesc',
        DisplayType = 'armorCommandoOutfit',
        ArmorGroup = 'groupCommando',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Commando/gear{sex}CommandoPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'CommandoOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'triggered_effect', trigger = 'onSelfEquipUpdate', action = 'ModifyCVar', cvar = '$commandoCritNaturalHealing', operation = 'set', value = '.02,.04,.06,.08,.1,.2',
                { 'requirement', name = 'IsEquipped' },
            },
            { 'display_value', name = 'dNaturalCritHealing', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$commandoCritNaturalHealing', operation = 'set', value = '0' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCommandoGloves', {
    tags = 'upperbody,hands,armor,armorHands,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorCommandoBonus',
    properties = {
        DescriptionKey = 'armorCommandoGlovesDesc',
        DisplayType = 'armorCommandoGloves',
        ArmorGroup = 'groupCommando',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Commando/gear{sex}CommandoPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'CommandoGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
            { 'display_value', name = 'dEntityDamage', value = '.05,.1,.15,.2,.25,.5', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'HoldingItemHasTags', tags = 'ranged' },
            { 'passive_effect', name = 'EntityDamage', operation = 'perc_add', value = '.05,.1,.15,.2,.25,.5', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCommandoBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorCommandoBonus',
    properties = {
        DescriptionKey = 'armorCommandoBootsDesc',
        DisplayType = 'armorCommandoBoots',
        ArmorGroup = 'groupCommando',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Commando/gear{sex}CommandoPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'CommandoBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.1' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.1' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'RunSpeed', operation = 'perc_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dRunSpeed', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorAssassinHelmet', {
    tags = 'head,armor,armorHead,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorAssassinBonus,assassin',
    properties = {
        DescriptionKey = 'armorAssassinHelmetDesc',
        DisplayType = 'armorAssassinHelmet',
        ArmorGroup = 'groupAssassin',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Assassin/gear{sex}AssassinPrefab.prefab',
            TransformName = 'head',
            Excludes = 'head',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    effects = {
        { 'effect_group', name = 'AssassinHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.049' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
        },
        { 'effect_group', name = 'sneak damage bonus',
            { 'requirement', name = 'CVarCompare', cvar = '_crouching', operation = 'Equals', value = '1' },
            { 'requirement', name = 'CVarCompare', cvar = '_notAlerted', operation = 'GT', value = '0', target = 'other' },
            { 'passive_effect', name = 'DamageBonus', operation = 'base_add', value = '.1,.2,.3,.4,.5,.6', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'EntityDamage', operation = 'perc_add', value = '.1,.2,.3,.4,.5,.6', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dEntityDamageSneak', value = '.1,.2,.3,.4,.5,.6', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorAssassinOutfit', {
    tags = 'upperbody,chest,armor,armorChest,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorAssassinBonus,assassin',
    properties = {
        DescriptionKey = 'armorAssassinOutfitDesc',
        DisplayType = 'armorAssassinOutfit',
        ArmorGroup = 'groupAssassin',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_clothmetal_grab',
        SoundPlace = 'outfit_clothmetal_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Assassin/gear{sex}AssassinPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'AssassinOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'display_value', name = 'dSneakEffectiveness', value = '.05,.1,.14,.18,.22,.3', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'CVarCompare', cvar = '_crouching', operation = 'Equals', value = '1' },
            { 'passive_effect', name = 'LightMultiplier', operation = 'perc_add', value = '-.05,-.1,-.14,-.18,-.22,-.3', tier = '1,2,3,4,5,6',
                { 'requirement', name = 'CVarCompare', cvar = '_lightlevel', operation = 'LTE', value = '65' },
            },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '-.03,-.05,-.07,-.1,-.13,-.2', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'CrouchSpeed', operation = 'perc_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'EnemySearchDuration', operation = 'perc_add', value = '.05,.1,.14,.18,.22,.3', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorAssassinGloves', {
    tags = 'upperbody,hands,armor,armorHands,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorAssassinBonus,assassin',
    properties = {
        DescriptionKey = 'armorAssassinGlovesDesc',
        DisplayType = 'armorAssassinGloves',
        ArmorGroup = 'groupAssassin',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Assassin/gear{sex}AssassinPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'AssassinGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'display_value', name = 'dAttackSpeed', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'HoldingItemHasTags', tags = 'attAgility,bladeSkill' },
            { 'passive_effect', name = 'AttacksPerMinute', operation = 'perc_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'HoldingItemHasTags', tags = 'attAgility,gun' },
            { 'passive_effect', name = 'RoundsPerMinute', operation = 'perc_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorAssassinBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,mediumArmor,mediumArmorPenalty,mediumArmorDeg,armorMediumSkill,biomeChallenge,armorAssassinBonus,assassin',
    properties = {
        DescriptionKey = 'armorAssassinBootsDesc',
        DisplayType = 'armorAssassinBoots',
        ArmorGroup = 'groupAssassin',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Assassin/gear{sex}AssassinPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'AssassinBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '13,17.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.043,0.053', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'mediumArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.05' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0281', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.0562', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.56' },
            { 'display_value', name = 'dNoiseMultiplier', value = '-100', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'CVarCompare', cvar = '_crouching', operation = 'Equals', value = '1' },
            { 'requirement', name = 'EntityHasMovementTag', tags = 'running' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '-.999' },
            { 'passive_effect', name = 'SilenceBlockSteps', operation = 'base_set', value = '1', tags = 'trashPile' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorMediumMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorHeavyMaster', {
    properties = {
        CreativeMode = 'None',
        Class = 'ItemClassArmor',
        CustomIcon = 'armorRaiderHelmet',
        DisplayType = 'armorHeavy',
        Material = 'MarmorHeavy',
        SoundImpactHit = 'hitarmormetal',
        SoundImpactGraze = 'grazearmormetal',
        Weight = '1',
        ScrapTimeOverride = '10.0',
        RepairTools = 'resourceRepairKit',
        DegradationBreaksAfter = 'false',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        DescriptionKey = 'armorMilitaryGroupDesc',
        Group = 'Clothing,Armor,TCArmor',
        RepairExpMultiplier = '12.8',
        EconomicValue = '1000',
        TraderStageTemplate = 'armorTier1',
        UnlockedBy = 'craftingArmor',
        ShowQuality = 'true',
    },
})

ReplaceItem('armorMinerHelmet', {
    tags = 'head,armor,armorHead,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorMinerHelmetDesc',
        DisplayType = 'armorMinerHelmet',
        ArmorGroup = 'groupMiner',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metalplastic_grab',
        SoundPlace = 'headwear_metalplastic_place',
        SoundImpactHit = 'hitarmyhelmet',
        SoundImpactGraze = 'hitarmyhelmet',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Miner/HeadgearMorphMatrix/{race}{variant}/gearMiner{hair}Head.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    effects = {
        { 'effect_group', name = 'MinerHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'display_value', name = 'dHarvestCount', value = '.05,.1,.15,.20,.25,.30', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'HoldingItemHasTags', tags = 'miningTool' },
            { 'passive_effect', name = 'HarvestCount', operation = 'perc_add', value = '.05,.1,.15,.20,.25,.30', tier = '1,2,3,4,5,6', tags = 'oreWoodHarvest' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMinerOutfit', {
    tags = 'upperbody,chest,armor,armorChest,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorMinerOutfitDesc',
        DisplayType = 'armorMinerOutfit',
        ArmorGroup = 'groupMiner',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Miner/gear{sex}MinerPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'MinerOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'display_value', name = 'dStaminaLoss', value = '-.05,-.1,-.149,-.2,-.25,-.299', tier = '1,2,3,4,5,6', tags = '' },
        },
        { 'effect_group',
            { 'requirement', name = 'HoldingItemHasTags', tags = 'miningTool' },
            { 'passive_effect', name = 'StaminaLoss', operation = 'perc_add', value = '-.05,-.1,-.15,-.2,-.25,-.3', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMinerGloves', {
    tags = 'upperbody,hands,armor,armorHands,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorMinerGlovesDesc',
        DisplayType = 'armorMinerGloves',
        ArmorGroup = 'groupMiner',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Miner/gear{sex}MinerPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'MinerGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'display_value', name = 'dBlockDamage', value = '.05,.1,.15,.20,.25,.5', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'HoldingItemHasTags', tags = 'miningTool' },
            { 'passive_effect', name = 'BlockDamage', operation = 'perc_add', value = '.05,.1,.15,.20,.25,.5', tier = '1,2,3,4,5,6', tags = 'ore' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMinerBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorMinerBootsDesc',
        DisplayType = 'armorMinerBoots',
        ArmorGroup = 'groupMiner',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Miner/gear{sex}MinerPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'MinerBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'display_value', name = 'dFallDamage', value = '1,2,3,4,5,6', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$minerBootFallDMG', operation = 'set', value = '.01414',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$minerBootFallDMG', operation = 'set', value = '.02828',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '2' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$minerBootFallDMG', operation = 'set', value = '.044',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '3' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$minerBootFallDMG', operation = 'set', value = '.05656',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '4' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$minerBootFallDMG', operation = 'set', value = '.0707',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '5' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$minerBootFallDMG', operation = 'set', value = '.08484',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '6' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$minerBootFallDMG', operation = 'set', value = '0' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AddBuff', buff = 'buffMinerBoots' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemoveBuff', buff = 'buffMinerBoots' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorNomadHelmet', {
    tags = 'head,armor,armorHead,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorNomadHelmetDesc',
        DisplayType = 'armorNomadHelmet',
        ArmorGroup = 'groupNomad',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Nomad/gear{sex}NomadPrefab.prefab',
            TransformName = 'head',
            Excludes = 'head',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    effects = {
        { 'effect_group', name = 'NomadHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'display_value', name = 'dFoodWaterUse', value = '-.1,-.2,-.299,-.4,-.5,-.599', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'FoodLossPerStaminaPointGained', operation = 'perc_add', value = '-.1,-.2,-.3,-.4,-.5,-.6', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'WaterLossPerStaminaPointGained', operation = 'perc_add', value = '-.1,-.2,-.3,-.4,-.5,-.6', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorNomadOutfit', {
    tags = 'upperbody,chest,armor,armorChest,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorNomadOutfitDesc',
        DisplayType = 'armorNomadOutfit',
        ArmorGroup = 'groupNomad',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Nomad/gear{sex}NomadPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'NomadOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'passive_effect', name = 'CarryCapacity', operation = 'base_add', value = '1,2,3,4,5,10', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dCarryCapacity', value = '1,2,3,4,5,10', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorNomadGloves', {
    tags = 'upperbody,hands,armor,armorHands,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorNomadGlovesDesc',
        DisplayType = 'armorNomadGloves',
        ArmorGroup = 'groupNomad',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Nomad/gear{sex}NomadPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'NomadGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'display_value', name = 'dEntityDamage', value = '.05,.1,.15,.2,.25,.5', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'EntityTagCompare', target = 'other', tags = 'radiated,charged,infernal' },
            { 'passive_effect', name = 'EntityDamage', operation = 'perc_add', value = '.05,.1,.15,.2,.25,.5', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorNomadBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorNomadBootsDesc',
        DisplayType = 'armorNomadBoots',
        ArmorGroup = 'groupNomad',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Nomad/gear{sex}NomadPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'NomadBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'RunSpeed', operation = 'perc_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dRunSpeed', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorNerdHelmet', {
    tags = 'head,armor,armorHead,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorNerdHelmetDesc',
        DisplayType = 'armorNerdHelmet',
        ArmorGroup = 'groupNerd',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Nerd/HeadgearMorphMatrix/{race}{variant}/gearNerd{hair}Head.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    effects = {
        { 'effect_group', name = 'NerdHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'passive_effect', name = 'PlayerExpGain', operation = 'perc_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dPlayerExpGain', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorNerdOutfit', {
    tags = 'upperbody,chest,armor,armorChest,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorNerdOutfitDesc',
        DisplayType = 'armorNerdOutfit',
        ArmorGroup = 'groupNerd',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Nerd/gear{sex}NerdPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'NerdOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'display_value', name = 'dAttributeLevel', value = '.05,.1,.15,.2,.25,.5', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$nerdOutfitSkillPointChance', operation = 'set', value = '5',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '1' },
                { 'requirement', name = 'IsEquipped' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$nerdOutfitSkillPointChance', operation = 'set', value = '10',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '2' },
                { 'requirement', name = 'IsEquipped' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$nerdOutfitSkillPointChance', operation = 'set', value = '15',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '3' },
                { 'requirement', name = 'IsEquipped' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$nerdOutfitSkillPointChance', operation = 'set', value = '20',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '4' },
                { 'requirement', name = 'IsEquipped' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$nerdOutfitSkillPointChance', operation = 'set', value = '25',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '5' },
                { 'requirement', name = 'IsEquipped' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$nerdOutfitSkillPointChance', operation = 'set', value = '50',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '6' },
                { 'requirement', name = 'IsEquipped' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$nerdOutfitSkillPointChance', operation = 'add', value = '@$perkIntellectMasteryPointChance',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'IsEquipped' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipUpdate', action = 'ModifyCVar', cvar = '$nerdOutfitSkillPointChance', operation = 'set', value = '5',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '1' },
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'LTE', value = '0' },
                { 'requirement', name = 'IsEquipped' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipUpdate', action = 'ModifyCVar', cvar = '$nerdOutfitSkillPointChance', operation = 'set', value = '10',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '2' },
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'LTE', value = '0' },
                { 'requirement', name = 'IsEquipped' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipUpdate', action = 'ModifyCVar', cvar = '$nerdOutfitSkillPointChance', operation = 'set', value = '15',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '3' },
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'LTE', value = '0' },
                { 'requirement', name = 'IsEquipped' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipUpdate', action = 'ModifyCVar', cvar = '$nerdOutfitSkillPointChance', operation = 'set', value = '20',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '4' },
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'LTE', value = '0' },
                { 'requirement', name = 'IsEquipped' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipUpdate', action = 'ModifyCVar', cvar = '$nerdOutfitSkillPointChance', operation = 'set', value = '25',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '5' },
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'LTE', value = '0' },
                { 'requirement', name = 'IsEquipped' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipUpdate', action = 'ModifyCVar', cvar = '$nerdOutfitSkillPointChance', operation = 'set', value = '50',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '6' },
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'LTE', value = '0' },
                { 'requirement', name = 'IsEquipped' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemoveCVar', cvar = '$nerdOutfitSkillPointChance' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$nerdOutfitSkillPointChance', operation = 'add', value = '@$perkIntellectMasteryPointChance',
                { 'requirement', name = 'ProgressionLevel', progression_name = 'perkIntellectMastery', operation = 'GTE', value = '3' },
                { 'requirement', name = 'IsEquipped' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AddBuff', buff = 'buffNerdOutfit' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemoveBuff', buff = 'buffNerdOutfit' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorNerdGloves', {
    tags = 'upperbody,hands,armor,armorHands,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorNerdGlovesDesc',
        DisplayType = 'armorNerdGloves',
        ArmorGroup = 'groupNerd',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Nerd/gear{sex}NerdPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'NerdGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'display_value', name = 'dNerdDamage', value = '.1,.2,.3,.4,.5,.6', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'HoldingItemHasTags', tags = 'meleeIntellect' },
            { 'passive_effect', name = 'EntityDamage', operation = 'perc_add', value = '.1,.2,.3,.4,.5,.6', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorNerdBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorNerdBootsDesc',
        DisplayType = 'armorNerdBoots',
        ArmorGroup = 'groupNerd',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_nerd_grab',
        SoundPlace = 'footwear_nerd_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Nerd/gear{sex}NerdPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'NerdBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'display_value', name = 'dFallDamage', value = '1,2,3,4,5,6', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$nerdBootFallDMG', operation = 'set', value = '.01414',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$nerdBootFallDMG', operation = 'set', value = '.02828',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '2' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$nerdBootFallDMG', operation = 'set', value = '.044',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '3' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$nerdBootFallDMG', operation = 'set', value = '.05656',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '4' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$nerdBootFallDMG', operation = 'set', value = '.0707',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '5' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$nerdBootFallDMG', operation = 'set', value = '.08484',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '6' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$nerdBootFallDMG', operation = 'set', value = '0' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AddBuff', buff = 'buffNerdBoots' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemoveBuff', buff = 'buffNerdBoots' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRaiderHelmet', {
    tags = 'head,armor,armorHead,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorRaiderHelmetDesc',
        DisplayType = 'armorRaiderHelmet',
        ArmorGroup = 'groupRaider',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SoundImpactHit = 'hitarmyhelmet',
        SoundImpactGraze = 'hitarmyhelmet',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Raider/gear{sex}RaiderPrefab.prefab',
            TransformName = 'head',
            Excludes = 'head',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    effects = {
        { 'effect_group', name = 'RaiderHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '.1,.2,.3,.4,.5,1', tier = '1,2,3,4,5,6', tags = 'buffInjuryStunned01' },
            { 'display_value', name = 'dStunResist', value = '.1,.2,.3,.4,.5,1', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRaiderOutfit', {
    tags = 'upperbody,chest,armor,armorChest,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorRaiderOutfitDesc',
        DisplayType = 'armorRaiderOutfit',
        ArmorGroup = 'groupRaider',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Raider/gear{sex}RaiderPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    effects = {
        { 'effect_group', name = 'RaiderOutfit',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'triggered_effect', trigger = 'onSelfEquipUpdate', action = 'ModifyCVar', cvar = '$raiderCritNaturalHealing', operation = 'set', value = '.05,.1,.15,.2,.25,.5',
                { 'requirement', name = 'IsEquipped' },
            },
            { 'display_value', name = 'dNaturalCritHealing', value = '.05,.1,.15,.2,.25,.5', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$raiderCritNaturalHealing', operation = 'set', value = '0' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRaiderGloves', {
    tags = 'upperbody,hands,armor,armorHands,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorRaiderGlovesDesc',
        DisplayType = 'armorRaiderGloves',
        ArmorGroup = 'groupRaider',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Raider/gear{sex}RaiderPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    effects = {
        { 'effect_group', name = 'RaiderGloves',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'display_value', name = 'dEntityDamage', value = '.1,.2,.3,.4,.5,.6', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'requirement', name = 'HoldingItemHasTags', tags = 'meleeWeapon,knuckleSkill' },
            { 'passive_effect', name = 'EntityDamage', operation = 'perc_add', value = '.1,.2,.3,.4,.5,.6', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRaiderBoots', {
    tags = 'lowerbody,feet,armor,armorFeet,heavyArmor,heavyArmorPenalty,heavyArmorDeg,armorHeavySkill,biomeChallenge',
    properties = {
        DescriptionKey = 'armorRaiderBootsDesc',
        DisplayType = 'armorRaiderBoots',
        ArmorGroup = 'groupRaider',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/Raider/gear{sex}RaiderPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    effects = {
        { 'effect_group', name = 'RaiderBoots',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '18,21', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.061,0.076', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'heavyArmorDeg' },
            { 'passive_effect', name = 'Mobility', operation = 'perc_add', value = '-.075' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.045', tags = 'walking' },
            { 'passive_effect', name = 'StaminaChangeOT', operation = 'perc_add', value = '-.09', tags = 'running' },
            { 'display_value', name = 'dStaminaChangeOT', value = '-.9' },
            { 'passive_effect', name = 'NoiseMultiplier', operation = 'perc_add', value = '.2' },
            { 'display_value', name = 'dNoiseMultiplier', value = '.2' },
            { 'display_value', name = 'dFallDamage', value = '1,2,3,4,5,6', tier = '1,2,3,4,5,6' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$raiderBootFallDMG', operation = 'set', value = '.01414',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '1' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$raiderBootFallDMG', operation = 'set', value = '.02828',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '2' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$raiderBootFallDMG', operation = 'set', value = '.044',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '3' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$raiderBootFallDMG', operation = 'set', value = '.05656',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '4' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$raiderBootFallDMG', operation = 'set', value = '.0707',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '5' },
            },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'ModifyCVar', cvar = '$raiderBootFallDMG', operation = 'set', value = '.08484',
                { 'requirement', name = 'RequirementItemTier', operation = 'Equals', value = '6' },
            },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'ModifyCVar', cvar = '$raiderBootFallDMG', operation = 'set', value = '0' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AddBuff', buff = 'buffRaiderBoots' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemoveBuff', buff = 'buffRaiderBoots' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorHeavyMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorSantaHatHelmet', {
    tags = 'head,armor,armorHead,lightArmor,lightArmorDeg',
    properties = {
        DescriptionKey = 'armorSantaHatHelmetDesc',
        DisplayType = 'armorRogueHelmet',
        ArmorGroup = 'groupSantaHat',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/SantaHat/gear{sex}SantaHat{hair}Prefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    effects = {
        { 'effect_group', name = 'LumberjackHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2,2,3,3,4,5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
            { 'passive_effect', name = 'ScavengingTime', operation = 'perc_add', value = '-.02,-.04,-.06,-.08,-.1,-.2', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'LootStage', operation = 'perc_add', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
            { 'display_value', name = 'dLootStage', value = '.02,.04,.06,.08,.1,.2', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorDLCMaster', {
    properties = {
        CreativeMode = 'None',
        Class = 'ItemClassArmor',
        CustomIcon = 'armorRaiderHelmet',
        DisplayType = 'armorHeavy',
        Material = 'MarmorHeavy',
        Weight = '1',
        ScrapTimeOverride = '10.0',
        RepairTools = 'resourceRepairKit',
        DegradationBreaksAfter = 'false',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        DescriptionKey = 'armorMilitaryGroupDesc',
        Group = 'Clothing,Armor,TCArmor',
        RepairExpMultiplier = '12.8',
        EconomicValue = '1000',
        UnlockedBy = 'craftingArmor',
        ShowQuality = 'true',
    },
})

ReplaceItem('armorDesertHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorDesertHelmetDesc',
        DisplayType = 'armorDesertHelmet',
        ArmorGroup = 'groupDesert',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/DesertCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}DesertPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorDesertOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorDesertOutfitDesc',
        DisplayType = 'armorDesertOutfit',
        ArmorGroup = 'groupDesert',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/DesertCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}DesertPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorDesertGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorDesertGlovesDesc',
        DisplayType = 'armorDesertGloves',
        ArmorGroup = 'groupDesert',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:DLC/DesertCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}DesertPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorDesertBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorDesertBootsDesc',
        DisplayType = 'armorDesertBoots',
        ArmorGroup = 'groupDesert',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:DLC/DesertCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}DesertPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorHoarderHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorHoarderHelmetDesc',
        DisplayType = 'armorHoarderHelmet',
        ArmorGroup = 'groupHoarder',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HoarderCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}HoarderPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorHoarderOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorHoarderOutfitDesc',
        DisplayType = 'armorHoarderOutfit',
        ArmorGroup = 'groupHoarder',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HoarderCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}HoarderPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorHoarderGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorHoarderGlovesDesc',
        DisplayType = 'armorHoarderGloves',
        ArmorGroup = 'groupHoarder',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:DLC/HoarderCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}HoarderPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorHoarderBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorHoarderBootsDesc',
        DisplayType = 'armorHoarderBoots',
        ArmorGroup = 'groupHoarder',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:DLC/HoarderCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}HoarderPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMarauderHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorMarauderHelmetDesc',
        DisplayType = 'armorMarauderHelmet',
        ArmorGroup = 'groupMarauder',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:DLC/MarauderCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}MarauderPrefab.prefab',
            TransformName = 'head',
            Excludes = 'None',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMarauderOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorMarauderOutfitDesc',
        DisplayType = 'armorMarauderOutfit',
        ArmorGroup = 'groupMarauder',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:DLC/MarauderCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}MarauderPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMarauderGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorMarauderGlovesDesc',
        DisplayType = 'armorMarauderGloves',
        ArmorGroup = 'groupMarauder',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:DLC/MarauderCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}MarauderPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMarauderBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorMarauderBootsDesc',
        DisplayType = 'armorMarauderBoots',
        ArmorGroup = 'groupMarauder',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:DLC/MarauderCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}MarauderPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPirateHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupPirate',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/PirateCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}PiratePrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPirateOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupPirate',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/PirateCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}PiratePrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPirateGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupPirate',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:DLC/PirateCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}PiratePrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPirateBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupPirate',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:DLC/PirateCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}PiratePrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorHellreaverHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorHellreaverHelmetDesc',
        DisplayType = 'armorHellreaverHelmet',
        ArmorGroup = 'groupHellreaver',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:DLC/HellreaverCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}HellreaverPrefab.prefab',
            TransformName = 'head',
            Excludes = 'head',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorHellreaverOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorHellreaverOutfitDesc',
        DisplayType = 'armorHellreaverOutfit',
        ArmorGroup = 'groupHellreaver',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:DLC/HellreaverCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}HellreaverPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorHellreaverGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorHellreaverGlovesDesc',
        DisplayType = 'armorHellreaverGloves',
        ArmorGroup = 'groupHellreaver',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:DLC/HellreaverCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}HellreaverPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorHellreaverBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorHellreaverBootsDesc',
        DisplayType = 'armorHellreaverBoots',
        ArmorGroup = 'groupHellreaver',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:DLC/HellreaverCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}HellreaverPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorButcherHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorButcherHelmetDesc',
        DisplayType = 'armorButcherHelmet',
        ArmorGroup = 'groupButcher',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:DLC/ButcherCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ButcherPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorButcherOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorButcherOutfitDesc',
        DisplayType = 'armorButcherOutfit',
        ArmorGroup = 'groupButcher',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:DLC/ButcherCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ButcherPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorButcherGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorButcherGlovesDesc',
        DisplayType = 'armorButcherGloves',
        ArmorGroup = 'groupButcher',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:DLC/ButcherCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ButcherPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorButcherBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorButcherBootsDesc',
        DisplayType = 'armorButcherBoots',
        ArmorGroup = 'groupButcher',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:DLC/ButcherCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ButcherPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorClassicSurvivorHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorClassicSurvivorHelmetDesc',
        DisplayType = 'armorClassicSurvivorHelmet',
        ArmorGroup = 'groupClassicSurvivor',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_sunglasses_grab',
        SoundPlace = 'headwear_sunglasses_place',
        SDCS = {
            Prefab = '@:DLC/ClassicSurvivorCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ClassicSurvivorPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Full',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorClassicSurvivorOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorClassicSurvivorOutfitDesc',
        DisplayType = 'armorClassicSurvivorOutfit',
        ArmorGroup = 'groupClassicSurvivor',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ClassicSurvivorCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ClassicSurvivorPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorClassicSurvivorBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorClassicSurvivorBootsDesc',
        DisplayType = 'armorClassicSurvivorBoots',
        ArmorGroup = 'groupClassicSurvivor',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:DLC/ClassicSurvivorCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ClassicSurvivorPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWinterHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorWinterHelmetDesc',
        DisplayType = 'armorWinterHelmet',
        ArmorGroup = 'groupWinter',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_sunglasses_grab',
        SoundPlace = 'headwear_sunglasses_place',
        SDCS = {
            Prefab = '@:DLC/WinterCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WinterPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWinterOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorWinterOutfitDesc',
        DisplayType = 'armorWinterOutfit',
        ArmorGroup = 'groupWinter',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/WinterCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WinterPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWinterGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorWinterGlovesDesc',
        DisplayType = 'armorWinterGloves',
        ArmorGroup = 'groupWinter',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:DLC/WinterCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WinterPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWinterBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorWinterBootsDesc',
        DisplayType = 'armorWinterBoots',
        ArmorGroup = 'groupWinter',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:DLC/WinterCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WinterPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWorkingStiffHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorWorkingStiffHelmetDesc',
        DisplayType = 'armorWorkingStiffHelmet',
        ArmorGroup = 'groupWorkingStiff',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/WorkingStiffCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WorkingStiffPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWorkingStiffOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorWorkingStiffOutfitDesc',
        DisplayType = 'armorWorkingStiffOutfit',
        ArmorGroup = 'groupWorkingStiff',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/WorkingStiffCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WorkingStiffPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWorkingStiffGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorWorkingStiffGlovesDesc',
        DisplayType = 'armorWorkingStiffGloves',
        ArmorGroup = 'groupWorkingStiff',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:DLC/WorkingStiffCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WorkingStiffPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWorkingStiffBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorWorkingStiffBootsDesc',
        DisplayType = 'armorWorkingStiffBoots',
        ArmorGroup = 'groupWorkingStiff',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:DLC/WorkingStiffCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WorkingStiffPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCasualOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorCasualOutfitDesc',
        DisplayType = 'armorCasualOutfit',
        ArmorGroup = 'groupCasual',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/CasualCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}CasualPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCasualGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorCasualGlovesDesc',
        DisplayType = 'armorCasualGloves',
        ArmorGroup = 'groupCasual',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:DLC/CasualCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}CasualPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCasualBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorCasualBootsDesc',
        DisplayType = 'armorCasualBoots',
        ArmorGroup = 'groupCasual',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:DLC/CasualCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}CasualPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorBeachHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorBeachHelmetDesc',
        DisplayType = 'armorBeachHelmet',
        ArmorGroup = 'groupBeach',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_sunglasses_grab',
        SoundPlace = 'headwear_sunglasses_place',
        SDCS = {
            Prefab = '@:DLC/BeachCosmetic/VisorVariant/Entities/Player/{sex}/Gear/Prefabs/gear{sex}BeachPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorBeachHelmet02', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorBeachHelmetDesc',
        DisplayType = 'armorBeachHelmet',
        ArmorGroup = 'groupBeach',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_sunglasses_grab',
        SoundPlace = 'headwear_sunglasses_place',
        SDCS = {
            Prefab = '@:DLC/BeachCosmetic/HatVariant/Entities/Player/{sex}/Gear/HeadgearMorphMatrix/{race}{variant}/gear{sex}Beach{hair}Hat.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorBeachOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorBeachOutfitDesc',
        DisplayType = 'armorBeachOutfit',
        ArmorGroup = 'groupBeach',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/BeachCosmetic/VisorVariant/Entities/Player/{sex}/Gear/Prefabs/gear{sex}BeachPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorBeachGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorBeachGlovesDesc',
        DisplayType = 'armorBeachGloves',
        ArmorGroup = 'groupBeach',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:DLC/BeachCosmetic/VisorVariant/Entities/Player/{sex}/Gear/Prefabs/gear{sex}BeachPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorBeachBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorBeachBootsDesc',
        DisplayType = 'armorBeachBoots',
        ArmorGroup = 'groupBeach',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:DLC/BeachCosmetic/VisorVariant/Entities/Player/{sex}/Gear/Prefabs/gear{sex}BeachPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorElfHatHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorElfHatHelmetDesc',
        DisplayType = 'armorElfHatHelmet',
        ArmorGroup = 'groupElfHat',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/ElfHat/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ElfHat{hair}Prefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorReindeerHatHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorReindeerHatHelmetDesc',
        DisplayType = 'armorReindeerHatHelmet',
        ArmorGroup = 'groupReindeerHat',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/ReindeerHat/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ReindeerHat{hair}Prefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorSnowmanHatHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorSnowmanHatHelmetDesc',
        DisplayType = 'armorSnowmanHatHelmet',
        ArmorGroup = 'groupSnowmanHat',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/SnowmanHat/Entities/Player/{sex}/Gear/Prefabs/gear{sex}SnowmanHatPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorTreeHatHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorTreeHatHelmetDesc',
        DisplayType = 'armorTreeHatHelmet',
        ArmorGroup = 'groupTreeHat',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/TreeHat/Entities/Player/{sex}/Gear/Prefabs/gear{sex}TreeHatPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCrimsonWarlordHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupCrimsonWarlord',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:DLC/CrimsonWarlordCosmetic/Entities/Player/{sex}/Gear/HeadgearMorphMatrix/{race}{variant}/gearCrimsonWarlord{hair}Head.asset',
            TransformName = 'head',
            Excludes = 'None',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCrimsonWarlordOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupCrimsonWarlord',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:DLC/CrimsonWarlordCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}CrimsonWarlordPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCrimsonWarlordGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupCrimsonWarlord',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:DLC/CrimsonWarlordCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}CrimsonWarlordPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCrimsonWarlordBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupCrimsonWarlord',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:DLC/CrimsonWarlordCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}CrimsonWarlordPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorSamuraiHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupSamurai',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:DLC/SamuraiCosmetic/Entities/Player/{sex}/Gear/HeadgearMorphMatrix/{race}{variant}/gearSamurai{hair}Head.asset',
            TransformName = 'head',
            Excludes = 'None',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorSamuraiOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupSamurai',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:DLC/SamuraiCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}SamuraiPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorSamuraiGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupSamurai',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:DLC/SamuraiCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}SamuraiPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorSamuraiBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupSamurai',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:DLC/SamuraiCosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}SamuraiPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorKegBreakerHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DisplayType = 'armorKegBreakerHelmet',
        ArmorGroup = 'groupKegBreaker',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/OktoberfestCosmetic/KegBreaker/Entities/Player/{sex}/Gear/Prefabs/gear{sex}KegBreakerPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorKegBreakerOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupKegBreaker',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/OktoberfestCosmetic/KegBreaker/Entities/Player/{sex}/Gear/Prefabs/gear{sex}KegBreakerPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorKegBreakerGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupKegBreaker',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_cloth_grab',
        SoundPlace = 'gloves_cloth_place',
        SDCS = {
            Prefab = '@:DLC/OktoberfestCosmetic/KegBreaker/Entities/Player/{sex}/Gear/Prefabs/gear{sex}KegBreakerPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorKegBreakerBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupKegBreaker',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_cloth_grab',
        SoundPlace = 'footwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/OktoberfestCosmetic/KegBreaker/Entities/Player/{sex}/Gear/Prefabs/gear{sex}KegBreakerPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWraithWoodWitchHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DisplayType = 'armorWraithWoodWitchHelmet',
        ArmorGroup = 'groupWraithWoodWitch',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HalloweenCosmetic/WraithWoodWitch/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WraithWoodWitchPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWraithWoodWitchOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupWraithWoodWitch',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HalloweenCosmetic/WraithWoodWitch/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WraithWoodWitchPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWraithWoodWitchGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupWraithWoodWitch',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_cloth_grab',
        SoundPlace = 'gloves_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HalloweenCosmetic/WraithWoodWitch/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WraithWoodWitchPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWraithWoodWitchBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupWraithWoodWitch',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_cloth_grab',
        SoundPlace = 'footwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HalloweenCosmetic/WraithWoodWitch/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WraithWoodWitchPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorScarletScoundrelHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DisplayType = 'armorScarletScoundrelHelmet',
        ArmorGroup = 'groupScarletScoundrel',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HalloweenCosmetic/ScarletScoundrel/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ScarletScoundrelPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Full',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorScarletScoundrelOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupScarletScoundrel',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HalloweenCosmetic/ScarletScoundrel/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ScarletScoundrelPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorScarletScoundrelGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupScarletScoundrel',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_cloth_grab',
        SoundPlace = 'gloves_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HalloweenCosmetic/ScarletScoundrel/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ScarletScoundrelPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorScarletScoundrelBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupScarletScoundrel',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_cloth_grab',
        SoundPlace = 'footwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HalloweenCosmetic/ScarletScoundrel/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ScarletScoundrelPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRedRidingRogueHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DisplayType = 'armorRedRidingRogueHelmet',
        ArmorGroup = 'groupRedRidingRogue',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HalloweenCosmetic/RedRidingRogue/Entities/Player/{sex}/Gear/Prefabs/gear{sex}RedRidingRoguePrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRedRidingRogueOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupRedRidingRogue',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HalloweenCosmetic/RedRidingRogue/Entities/Player/{sex}/Gear/Prefabs/gear{sex}RedRidingRoguePrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRedRidingRogueGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupRedRidingRogue',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_cloth_grab',
        SoundPlace = 'gloves_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HalloweenCosmetic/RedRidingRogue/Entities/Player/{sex}/Gear/Prefabs/gear{sex}RedRidingRoguePrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorRedRidingRogueBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupRedRidingRogue',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_cloth_grab',
        SoundPlace = 'footwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HalloweenCosmetic/RedRidingRogue/Entities/Player/{sex}/Gear/Prefabs/gear{sex}RedRidingRoguePrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorNaughtyListHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DisplayType = 'armorNaughtyListHelmet',
        ArmorGroup = 'groupNaughtyList',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metalplastic_grab',
        SoundPlace = 'headwear_metalplastic_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/NaughtyList/Entities/Player/{sex}/Gear/Prefabs/gear{sex}NaughtyListPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorNaughtyListOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupNaughtyList',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/NaughtyList/Entities/Player/{sex}/Gear/Prefabs/gear{sex}NaughtyListPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorNaughtyListGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupNaughtyList',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_cloth_grab',
        SoundPlace = 'gloves_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/NaughtyList/Entities/Player/{sex}/Gear/Prefabs/gear{sex}NaughtyListPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorNaughtyListBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupNaughtyList',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_cloth_grab',
        SoundPlace = 'footwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/NaughtyList/Entities/Player/{sex}/Gear/Prefabs/gear{sex}NaughtyListPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMolassesMarauderHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DisplayType = 'armorMolassesMarauderHelmet',
        ArmorGroup = 'groupMolassesMarauder',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/MolassesMarauder/Entities/Player/{sex}/Gear/Prefabs/gear{sex}MolassesMarauderPrefab.prefab',
            TransformName = 'head',
            Excludes = 'head',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMolassesMarauderOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupMolassesMarauder',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/MolassesMarauder/Entities/Player/{sex}/Gear/Prefabs/gear{sex}MolassesMarauderPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMolassesMarauderGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupMolassesMarauder',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_cloth_grab',
        SoundPlace = 'gloves_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/MolassesMarauder/Entities/Player/{sex}/Gear/Prefabs/gear{sex}MolassesMarauderPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMolassesMarauderBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupMolassesMarauder',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_cloth_grab',
        SoundPlace = 'footwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/MolassesMarauder/Entities/Player/{sex}/Gear/Prefabs/gear{sex}MolassesMarauderPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMolassesMarauder02Helmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DisplayType = 'armorMolassesMarauder02Helmet',
        ArmorGroup = 'groupMolassesMarauder',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/MolassesMarauder/Entities/Player/{sex}/Gear/Prefabs/gear{sex}MolassesMarauder02Prefab.prefab',
            TransformName = 'head',
            Excludes = 'head',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMolassesMarauder03Helmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DisplayType = 'armorMolassesMarauder03Helmet',
        ArmorGroup = 'groupMolassesMarauder',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/MolassesMarauder/Entities/Player/{sex}/Gear/Prefabs/gear{sex}MolassesMarauder03Prefab.prefab',
            TransformName = 'head',
            Excludes = 'head',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCreepyTheSnowmanHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DisplayType = 'armorCreepyTheSnowmanHelmet',
        ArmorGroup = 'groupCreepyTheSnowman',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/CreepyTheSnowman/Entities/Player/{sex}/Gear/Prefabs/gear{sex}CreepyTheSnowmanPrefab.prefab',
            TransformName = 'head',
            Excludes = 'head',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCreepyTheSnowmanOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupCreepyTheSnowman',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/CreepyTheSnowman/Entities/Player/{sex}/Gear/Prefabs/gear{sex}CreepyTheSnowmanPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCreepyTheSnowmanGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupCreepyTheSnowman',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_cloth_grab',
        SoundPlace = 'gloves_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/CreepyTheSnowman/Entities/Player/{sex}/Gear/Prefabs/gear{sex}CreepyTheSnowmanPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCreepyTheSnowmanBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupCreepyTheSnowman',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_cloth_grab',
        SoundPlace = 'footwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/CreepyTheSnowman/Entities/Player/{sex}/Gear/Prefabs/gear{sex}CreepyTheSnowmanPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCreepyTheSnowman02Helmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DisplayType = 'armorCreepyTheSnowman02Helmet',
        ArmorGroup = 'groupCreepyTheSnowman',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/ChristmasCosmetics/CreepyTheSnowman/Entities/Player/{sex}/Gear/Prefabs/gear{sex}CreepyTheSnowman02Prefab.prefab',
            TransformName = 'head',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorBigbeakHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DisplayType = 'armorBigbeakHelmet',
        ArmorGroup = 'groupBigbeak',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HenpocalypseCosmetic/Bigbeak/Entities/Player/{sex}/Gear/Prefabs/gear{sex}BigbeakPrefab.prefab',
            TransformName = 'head',
            Excludes = 'head',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorBigbeakOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupBigbeak',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_cloth_grab',
        SoundPlace = 'outfit_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HenpocalypseCosmetic/Bigbeak/Entities/Player/{sex}/Gear/Prefabs/gear{sex}BigbeakPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorBigbeakGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupBigbeak',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_cloth_grab',
        SoundPlace = 'gloves_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HenpocalypseCosmetic/Bigbeak/Entities/Player/{sex}/Gear/Prefabs/gear{sex}BigbeakPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorBigbeakBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupBigbeak',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_cloth_grab',
        SoundPlace = 'footwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/HenpocalypseCosmetic/Bigbeak/Entities/Player/{sex}/Gear/Prefabs/gear{sex}BigbeakPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMonsterMaskHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorMonsterMaskHelmetDesc',
        DisplayType = 'armorMonsterMaskHelmet',
        ArmorGroup = 'groupMonsterMask',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/MonsterMaskCosmetics/MonsterMask/Entities/Player/{sex}/Gear/Prefabs/gear{sex}MonsterMaskPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Full',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorVampireMaskHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorVampireMaskHelmetDesc',
        DisplayType = 'armorVampireMaskHelmet',
        ArmorGroup = 'groupVampireMask',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/MonsterMaskCosmetics/VampireMask/Entities/Player/{sex}/Gear/Prefabs/gear{sex}VampireMaskPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Full',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWerewolfMaskHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorWerewolfMaskHelmetDesc',
        DisplayType = 'armorWerewolfMaskHelmet',
        ArmorGroup = 'groupWerewolfMask',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/MonsterMaskCosmetics/WerewolfMask/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WerewolfMaskPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Full',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorZombieMaskHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorZombieMaskHelmetDesc',
        DisplayType = 'armorZombieMaskHelmet',
        ArmorGroup = 'groupZombieMask',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/MonsterMaskCosmetics/ZombieMask/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ZombieMaskPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Full',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorInspectorMaskHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorInspectorMaskHelmetDesc',
        DisplayType = 'armorInspectorMaskHelmet',
        ArmorGroup = 'groupInspectorMask',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/StoryMaskCosmetics/InspectorMask/Entities/Player/{sex}/Gear/Prefabs/gear{sex}InspectorMaskPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Full',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorNobleThiefMaskHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorNobleThiefMaskHelmetDesc',
        DisplayType = 'armorNobleThiefMaskHelmet',
        ArmorGroup = 'groupNobleThiefMask',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/StoryMaskCosmetics/NobleThiefMask/Entities/Player/{sex}/Gear/Prefabs/gear{sex}NobleThiefMaskPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Full',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPennyPincherMaskHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorPennyPincherMaskHelmetDesc',
        DisplayType = 'armorPennyPincherMaskHelmet',
        ArmorGroup = 'groupPennyPincherMask',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/StoryMaskCosmetics/PennyPincherMask/Entities/Player/{sex}/Gear/Prefabs/gear{sex}PennyPincherMaskPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Full',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorTheHatterMaskHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorTheHatterMaskHelmetDesc',
        DisplayType = 'armorTheHatterMaskHelmet',
        ArmorGroup = 'groupTheHatterMask',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:DLC/StoryMaskCosmetics/TheHatterMask/Entities/Player/{sex}/Gear/Prefabs/gear{sex}TheHatterMaskPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Full',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPimpHatBlueHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorPimpHatBlueHelmetDesc',
        DisplayType = 'armorPimpHatBlueHelmet',
        ArmorGroup = 'groupPimpHatBlue',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:TwitchDrops/PimpHatBlue/Entities/Player/{sex}/Gear/HeadgearMorphMatrix/{race}{variant}/gearPimpHatBlueHead.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPimpHatPurpleHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'armorPimpHatPurpleHelmetDesc',
        DisplayType = 'armorPimpHatPurpleHelmet',
        ArmorGroup = 'groupPimpHatPurple',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_cloth_grab',
        SoundPlace = 'headwear_cloth_place',
        SDCS = {
            Prefab = '@:TwitchDrops/PimpHatPurple/Entities/Player/{sex}/Gear/HeadgearMorphMatrix/{race}{variant}/gearPimpHatPurpleHead.asset',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWatcherHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupWatcher',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/Watcher/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WatcherPrefab.prefab',
            TransformName = 'head',
            Excludes = 'head',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWatcher02Helmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupWatcher',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:DLC/Watcher02Cosmetic/Entities/Player/{sex}/Gear/Prefabs/gear{sex}Watcher02Prefab.prefab',
            TransformName = 'head',
            Excludes = 'head',
            HairMaskType = 'None',
            FacialHairMaskType = 'None',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWatcherOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupWatcher',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/Watcher/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WatcherPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWatcherGloves', {
    tags = 'upperbody,hands,armor,armorHands',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupWatcher',
        EquipSlot = 'Hands',
        SoundPickup = 'gloves_leather_grab',
        SoundPlace = 'gloves_leather_place',
        SDCS = {
            Prefab = '@:TwitchDrops/Watcher/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WatcherPrefab.prefab',
            TransformName = 'hands',
            Excludes = 'hands',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWatcherBoots', {
    tags = 'lowerbody,feet,armor,armorFeet',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupWatcher',
        EquipSlot = 'Feet',
        SoundPickup = 'footwear_leather_grab',
        SoundPlace = 'footwear_leather_place',
        SDCS = {
            Prefab = '@:TwitchDrops/Watcher/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WatcherPrefab.prefab',
            TransformName = 'feet',
            Excludes = 'feet',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCrackABookHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupCrackABook',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/CrackABookStoreGearHat/Entities/Player/{sex}/Gear/Prefabs/gear{sex}CrackABookHead{hair}Prefab.prefab',
            TransformName = 'head',
            Excludes = 'None',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorCrackABookOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupCrackABook',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/CrackABookStoreGearOutfit/Entities/Player/{sex}/Gear/Prefabs/gear{sex}CrackABookOutfitPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMoPowerHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupMoPower',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/MoPowerStoreGearHat/Entities/Player/{sex}/Gear/Prefabs/gear{sex}MoPowerHead{hair}Prefab.prefab',
            TransformName = 'head',
            Excludes = 'None',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorMoPowerOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupMoPower',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/MoPowerStoreGearOutfit/Entities/Player/{sex}/Gear/Prefabs/gear{sex}MoPowerOutfitPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPassNGasHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupPassNGas',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/PassNGasStoreGearHat/Entities/Player/{sex}/Gear/Prefabs/gear{sex}PassNGasHead{hair}Prefab.prefab',
            TransformName = 'head',
            Excludes = 'None',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPassNGasOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupPassNGas',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/PassNGasStoreGearOutfit/Entities/Player/{sex}/Gear/Prefabs/gear{sex}PassNGasOutfitPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPopNPillsHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupPopNPills',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/PopNPillsStoreGearHat/Entities/Player/{sex}/Gear/Prefabs/gear{sex}PopNPillsHead{hair}Prefab.prefab',
            TransformName = 'head',
            Excludes = 'None',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorPopNPillsOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupPopNPills',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/PopNPillsStoreGearOutfit/Entities/Player/{sex}/Gear/Prefabs/gear{sex}PopNPillsOutfitPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorSavageCountryHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupSavageCountry',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/SavageCountryStoreGearHat/Entities/Player/{sex}/Gear/Prefabs/gear{sex}SavageCountryHead{hair}Prefab.prefab',
            TransformName = 'head',
            Excludes = 'None',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorSavageCountryOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupSavageCountry',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/SavageCountryStoreGearOutfit/Entities/Player/{sex}/Gear/Prefabs/gear{sex}SavageCountryOutfitPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorShamwayHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupShamway',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/ShamwayStoreGearHat/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ShamwayHead{hair}Prefab.prefab',
            TransformName = 'head',
            Excludes = 'None',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorShamwayOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupShamway',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/ShamwayStoreGearOutfit/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ShamwayOutfitPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorShotgunMessiahHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupShotgunMessiah',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/ShotgunMessiahStoreGearHat/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ShotgunMessiahHead{hair}Prefab.prefab',
            TransformName = 'head',
            Excludes = 'None',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorShotgunMessiahOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupShotgunMessiah',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/ShotgunMessiahStoreGearOutfit/Entities/Player/{sex}/Gear/Prefabs/gear{sex}ShotgunMessiahOutfitPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWorkingStiffsHelmet', {
    tags = 'head,armor,armorHead',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupWorkingStiffs',
        EquipSlot = 'Head',
        SoundPickup = 'headwear_metal_grab',
        SoundPlace = 'headwear_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/WorkingStiffsStoreGearHat/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WorkingStiffsHead{hair}Prefab.prefab',
            TransformName = 'head',
            Excludes = 'None',
            HairMaskType = 'Hat',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorWorkingStiffsOutfit', {
    tags = 'upperbody,chest,armor,armorChest',
    properties = {
        CreativeMode = 'None',
        ArmorGroup = 'groupWorkingStiffs',
        EquipSlot = 'Chest',
        SoundPickup = 'outfit_metal_grab',
        SoundPlace = 'outfit_metal_place',
        SDCS = {
            Prefab = '@:TwitchDrops/WorkingStiffsStoreGearOutfit/Entities/Player/{sex}/Gear/Prefabs/gear{sex}WorkingStiffsOutfitPrefab.prefab',
            TransformName = 'body',
            Excludes = 'body',
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorDLCMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('armorSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'armorCSM,csm',
    properties = {
        CustomIcon = 'bookArmoredUp',
        DescriptionKey = 'armorSkillMagazineDesc',
        Unlocks = 'craftingArmor',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingArmor', level = '1' },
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
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingArmor', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})

ReplaceItem('armorLumberjackHelmetDemo', {
    tags = 'head,armor,armorHead,lightArmor,lightArmorDeg',
    properties = {
        CreativeMode = 'None',
        IsCosmetic = 'false',
        DescriptionKey = 'armorLumberjackHelmetDesc',
        DisplayType = 'armorLumberjackHelmetDemo',
        ArmorGroup = 'groupLumberjack',
        CustomIcon = 'armorLumberjackHelmet',
        ItemTypeIcon = 'computer',
        Group = 'Special Items',
        EquipSlot = 'Head',
        SDCS = {
            Prefab = '@:Entities/Player/{sex}/Gear/LumberJack/gear{sex}LumberJackPrefab.prefab',
            TransformName = 'head',
            Excludes = '',
            HairMaskType = 'Hat',
        },
    },
    effects = {
        { 'effect_group', name = 'LumberjackHelmet',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6' },
            { 'passive_effect', name = 'PhysicalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '8,12.3', tier = '1,6', tags = 'heat,electrical' },
            { 'passive_effect', name = 'ElementalDamageResist', operation = 'base_add', value = '-.2,.2' },
            { 'passive_effect', name = 'BuffResistance', operation = 'base_add', value = '0.041', tags = 'buffFatiguedTrigger,buffArmSprainedCHTrigger,buffLegSprainedCHTrigger,buffAbrasionCatch,buffLaceration,buffInfectionCatch,buffInjuryStunned01CHTrigger,buffInjuryBleedingTwo,buffInjuryBleedingBarbedWire' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '250,500', tier = '1,6' },
            { 'passive_effect', name = 'DegradationPerUse', operation = 'base_set', value = '1', tags = 'lightArmorDeg' },
        },
        { 'effect_group',
            { 'passive_effect', name = 'TraderStage', operation = 'base_add', level = '1,2,3,4,5,6', value = '1,30,50,70,150,300' },
            { 'display_value', name = 'dTraderStage', operation = 'base_add', level = '1,2,3,4,5,6', value = '1,30,50,70,150,300' },
        },
        { 'effect_group',
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AddPart', part = 'HeadLight', prefab = '@:Entities/Lighting/miningHelmetLightSource.prefab', parentTransform = 'Spotlight', localPos = '0.2,0.125,-0.055', localRot = '90,0,0' },
            { 'triggered_effect', trigger = 'onSelfEquipStart', action = 'AddPart', part = 'HeadLightCam', prefab = '@:Entities/Lighting/miningHelmetLightSource.prefab', parentTransform = 'CameraNode', localPos = '0,0.1,0', localRot = '-90,180,0' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemovePart', part = 'HeadLight' },
            { 'triggered_effect', trigger = 'onSelfEquipStop', action = 'RemovePart', part = 'HeadLightCam' },
            { 'triggered_effect', trigger = 'onSelfItemActivate', action = 'SetPartActive', part = 'HeadLight', active = '@!.IsFPV' },
            { 'triggered_effect', trigger = 'onSelfItemActivate', action = 'SetPartActive', part = 'HeadLightCam', active = '@.IsFPV' },
            { 'triggered_effect', trigger = 'onSelfItemDeactivate', action = 'SetPartActive', part = 'HeadLight', active = 'false' },
            { 'triggered_effect', trigger = 'onSelfItemDeactivate', action = 'SetPartActive', part = 'HeadLightCam', active = 'false' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'armorLightMaster', param1 = 'CustomIcon' },
    },
})
