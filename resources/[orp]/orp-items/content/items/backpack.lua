ReplaceItem('backpackMaster', {
    properties = {
        CreativeMode = 'None',
        Class = 'ItemClassArmor',
        CustomIcon = 'cntBackpack01',
        DisplayType = 'armorBackpack',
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

ReplaceItem('backpackSmall', {
    tags = 'backpackT1',
    properties = {
        DescriptionKey = 'backpackSmallDesc',
        EquipSlot = 'Backpack',
        SoundPickup = 'backpack_sm_grab',
        SoundPlace = 'backpack_sm_place',
        UnlockedBy = 'craftingBackpack',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'BagSize', operation = 'base_add', level = '1,2,3,4,5,6', value = '2,4,6,8,12,16' },
            { 'display_value', name = 'dSlotCount', value = '2,4,6,8,12,16', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'backpackMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('backpackMedium', {
    tags = 'backpackT2',
    properties = {
        DescriptionKey = 'backpackMediumDesc',
        EquipSlot = 'Backpack',
        SoundPickup = 'backpack_md_grab',
        SoundPlace = 'backpack_md_place',
        UnlockedBy = 'craftingBackpack',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'BagSize', operation = 'base_add', level = '1,2,3,4,5,6', value = '18,20,22,24,28,32' },
            { 'display_value', name = 'dSlotCount', value = '18,20,22,24,28,32', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'backpackMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('backpackLarge', {
    tags = 'backpackT3',
    properties = {
        DescriptionKey = 'backpackLargeDesc',
        EquipSlot = 'Backpack',
        SoundPickup = 'backpack_lrg_grab',
        SoundPlace = 'backpack_lrg_place',
        UnlockedBy = 'craftingBackpack',
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '0' },
            { 'passive_effect', name = 'BagSize', operation = 'base_add', level = '1,2,3,4,5,6', value = '34,36,38,40,44,48' },
            { 'display_value', name = 'dSlotCount', value = '34,36,38,40,44,48', tier = '1,2,3,4,5,6' },
        },
    },
    raw = {
        { 'property', name = 'Extends', value = 'backpackMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('backpackSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'backpackCSM,csm',
    properties = {
        CustomIcon = 'bookPackRat',
        DescriptionKey = 'backpackSkillMagazineDesc',
        Unlocks = 'craftingBackpack',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingBackpack', level = '1' },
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
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingBackpack', level = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'nerd_outfit_perk', play_in_head = 'true' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveCVar', cvar = 'nerdPointChance' },
        },
    },
})
