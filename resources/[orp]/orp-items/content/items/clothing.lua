ReplaceItem('clothingMaster', {
    properties = {
        CreativeMode = 'None',
        Class = 'ItemClassArmor',
        CustomIcon = 'clothingHeadT1',
        DisplayType = 'clothingDisplay',
        DescriptionKey = 'clothingMasterDesc',
        EquipSlot = 'ClothingHead',
        IsCosmetic = 'false',
        KeepOnDeath = 'false',
        Material = 'Mcloth',
        Weight = '1',
        ScrapTimeOverride = '10.0',
        DegradationBreaksAfter = 'false',
        HoldType = '45',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Group = 'Clothing,Armor,TCArmor',
        EconomicValue = '100',
        TraderStageTemplate = 'clothingTier1',
        ShowQuality = 'true',
        SoundPickup = 'liners_cloth_grab',
        SoundPlace = 'liners_cloth_place',
    },
})

ReplaceItem('clothingHeadT1', {
    tags = 'clothingT1',
    properties = {
        DescriptionKey = 'clothingT1Desc',
        EquipSlot = 'ClothingHead',
        TraderStageTemplate = 'clothingTier1',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'HypothermalResist', operation = 'base_add', value = '1,1.3,1.6,1.9,2.2,2.5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'HyperthermalResist', operation = 'base_add', value = '1,1.3,1.6,1.9,2.2,2.5', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'clothingMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('clothingOutfitT1', {
    tags = 'clothingT1',
    properties = {
        DescriptionKey = 'clothingT1Desc',
        EquipSlot = 'ClothingChest',
        TraderStageTemplate = 'clothingTier1',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'HypothermalResist', operation = 'base_add', value = '1,1.3,1.6,1.9,2.2,2.5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'HyperthermalResist', operation = 'base_add', value = '1,1.3,1.6,1.9,2.2,2.5', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'clothingMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('clothingHandsT1', {
    tags = 'clothingT1',
    properties = {
        DescriptionKey = 'clothingT1Desc',
        EquipSlot = 'ClothingHands',
        TraderStageTemplate = 'clothingTier1',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'HypothermalResist', operation = 'base_add', value = '1,1.3,1.6,1.9,2.2,2.5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'HyperthermalResist', operation = 'base_add', value = '1,1.3,1.6,1.9,2.2,2.5', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'clothingMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('clothingFeetT1', {
    tags = 'clothingT1',
    properties = {
        DescriptionKey = 'clothingT1Desc',
        EquipSlot = 'ClothingFeet',
        TraderStageTemplate = 'clothingTier1',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'HypothermalResist', operation = 'base_add', value = '1,1.3,1.6,1.9,2.2,2.5', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'HyperthermalResist', operation = 'base_add', value = '1,1.3,1.6,1.9,2.2,2.5', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'clothingMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('clothingHeadT2', {
    tags = 'clothingT2',
    properties = {
        DescriptionKey = 'clothingT2Desc',
        EquipSlot = 'ClothingHead',
        TraderStageTemplate = 'clothingTier2',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'HypothermalResist', operation = 'base_add', value = '2.8,3.1,3.4,3.7,4,4.3', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'HyperthermalResist', operation = 'base_add', value = '2.8,3.1,3.4,3.7,4,4.3', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'clothingMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('clothingOutfitT2', {
    tags = 'clothingT2',
    properties = {
        DescriptionKey = 'clothingT2Desc',
        EquipSlot = 'ClothingChest',
        TraderStageTemplate = 'clothingTier2',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'HypothermalResist', operation = 'base_add', value = '2.8,3.1,3.4,3.7,4,4.3', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'HyperthermalResist', operation = 'base_add', value = '2.8,3.1,3.4,3.7,4,4.3', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'clothingMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('clothingHandsT2', {
    tags = 'clothingT2',
    properties = {
        DescriptionKey = 'clothingT2Desc',
        EquipSlot = 'ClothingHands',
        TraderStageTemplate = 'clothingTier2',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'HypothermalResist', operation = 'base_add', value = '2.8,3.1,3.4,3.7,4,4.3', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'HyperthermalResist', operation = 'base_add', value = '2.8,3.1,3.4,3.7,4,4.3', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'clothingMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('clothingFeetT2', {
    tags = 'clothingT2',
    properties = {
        DescriptionKey = 'clothingT2Desc',
        EquipSlot = 'ClothingFeet',
        TraderStageTemplate = 'clothingTier2',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'HypothermalResist', operation = 'base_add', value = '2.8,3.1,3.4,3.7,4,4.3', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'HyperthermalResist', operation = 'base_add', value = '2.8,3.1,3.4,3.7,4,4.3', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'clothingMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('clothingHeadT3', {
    tags = 'clothingT3',
    properties = {
        DescriptionKey = 'clothingT3Desc',
        EquipSlot = 'ClothingHead',
        TraderStageTemplate = 'clothingTier3',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'HypothermalResist', operation = 'base_add', value = '4.6,4.9,5.2,5.5,5.8,6', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'HyperthermalResist', operation = 'base_add', value = '4.6,4.9,5.2,5.5,5.8,6', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'clothingMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('clothingOutfitT3', {
    tags = 'clothingT3',
    properties = {
        DescriptionKey = 'clothingT3Desc',
        EquipSlot = 'ClothingChest',
        TraderStageTemplate = 'clothingTier3',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'HypothermalResist', operation = 'base_add', value = '4.6,4.9,5.2,5.5,5.8,6', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'HyperthermalResist', operation = 'base_add', value = '4.6,4.9,5.2,5.5,5.8,6', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'clothingMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('clothingHandsT3', {
    tags = 'clothingT3',
    properties = {
        DescriptionKey = 'clothingT3Desc',
        EquipSlot = 'ClothingHands',
        TraderStageTemplate = 'clothingTier3',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'HypothermalResist', operation = 'base_add', value = '4.6,4.9,5.2,5.5,5.8,6', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'HyperthermalResist', operation = 'base_add', value = '4.6,4.9,5.2,5.5,5.8,6', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'clothingMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('clothingFeetT3', {
    tags = 'clothingT3',
    properties = {
        DescriptionKey = 'clothingT3Desc',
        EquipSlot = 'ClothingFeet',
        TraderStageTemplate = 'clothingTier3',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'HypothermalResist', operation = 'base_add', value = '4.6,4.9,5.2,5.5,5.8,6', tier = '1,2,3,4,5,6' },
            { 'passive_effect', name = 'HyperthermalResist', operation = 'base_add', value = '4.6,4.9,5.2,5.5,5.8,6', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'clothingMaster', param1 = 'CustomIcon' },
    },
})
