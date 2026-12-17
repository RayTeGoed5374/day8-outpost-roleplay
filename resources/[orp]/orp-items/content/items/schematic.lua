ReplaceItem('schematicMaster', {
    properties = {
        DescriptionKey = 'schematicGeneralGroupDesc',
        ItemTypeIcon = 'book',
        AltItemTypeIcon = 'book_read',
        CustomIcon = 'schematicMaster',
        CreativeMode = 'None',
        HoldType = '21',
        Meshfile = '@:Other/Items/Misc/bookPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mpaper',
        Weight = '5',
        ScrapTimeOverride = '10.0',
        Stacknumber = '5',
        EconomicValue = '800',
        Group = 'Books,SchematicsOnly,TCReading',
        SoundPickup = 'schematics_grab',
        SoundPlace = 'schematics_place',
        Action0 = {
            Class = 'Eat',
            Delay = '1.0',
            UseAnimation = 'false',
            Sound_start = 'read_mod',
            Sound_in_head = 'true',
        },
    },
})

ReplaceItem('schematicNoQualityMaster', {
    extends = 'schematicMaster',
    tags = 'books',
    properties = {
        DescriptionKey = 'schematicNoQualityGroupDesc',
        CreativeMode = 'None',
        CustomIcon = 'schematicMaster',
    },
})

ReplaceItem('schematicNoQualityRecipeMaster', {
    extends = 'schematicMaster',
    tags = 'books',
    properties = {
        DescriptionKey = 'schematicNoQualityRecipeGroupDesc',
        CreativeMode = 'None',
        CustomIcon = 'schematicMaster',
        Action0 = {
            Sound_start = 'read_recipe',
        },
    },
})
