ReplaceItem('drugVitamins', {
    tags = 'medical,medicalSkill,fitness',
    properties = {
        DisplayType = 'medicalVitamins',
        HoldType = '16',
        Meshfile = '@:Other/Items/Health/pillBottlePrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Morganic',
        EconomicValue = '80',
        Stacknumber = '10',
        Group = 'Science,CFChemicals,Medical,TCMedical',
        SoundPickup = 'drug_antibiotics_grab',
        SoundPlace = 'drug_antibiotics_place',
        Action0 = {
            Class = 'Eat',
            Delay = '1.0',
            Sound_start = 'player_painkillers',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveBuff', buff = 'buffFatiguedTrigger' },
            { 'display_value', name = 'dStopsWeakness', value = '1' },
            { 'display_value', name = 'dDiseaseResist', value = '1' },
            { 'display_value', name = 'dDuration', value = '720' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugVitaminsDuration', operation = 'add', value = '723' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugVitaminsDuration', operation = 'set', value = '2163',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugVitaminsDuration', operation = 'GT', value = '2163' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugVitamins' },
        },
    },
})

ReplaceItem('drugPainkillers', {
    tags = 'medical,medicalSkill,fitness',
    properties = {
        DisplayType = 'medicalPainkillers',
        HoldType = '16',
        Meshfile = '@:Other/Items/Health/pillBottlePrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Morganic',
        EconomicValue = '80',
        Stacknumber = '10',
        Group = 'Science,CFChemicals,Medical,TCMedical',
        SoundPickup = 'drug_painkillers_grab',
        SoundPlace = 'drug_painkillers_place',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'RemoveBuff', buff = 'buffInjuryConcussion' },
            { 'display_value', name = 'dStopsConcussion', value = '1' },
            { 'display_value', name = 'dInstantHealth', value = '40' },
            { 'display_value', name = '$waterAmountAdd', value = '-40' },
            { 'display_value', name = 'dStunResist', value = '1' },
            { 'display_value', name = 'dDuration', value = '180' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugPainkillersDuration', operation = 'add', value = '183' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugPainkillersDuration', operation = 'set', value = '543',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugPainkillersDuration', operation = 'GT', value = '543' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugPainkillers' },
        },
    },
    raw = {
        { 'property', class = 'Action0',
            { 'property', name = 'Class', value = 'Eat' },
            { 'property', name = 'Delay', value = '1.0' },
            { 'property', name = 'Sound_start', value = 'player_painkillers' },
            { 'requirement', name = '!HasBuff', buff = 'buffDrugPainkillers' },
        },
    },
})

ReplaceItem('drugHerbalAntibiotics', {
    tags = 'medical,medicalSkill,fitness',
    properties = {
        HoldType = '16',
        Meshfile = '@:Other/Items/Health/pillBottlePrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Morganic',
        EconomicValue = '120',
        Stacknumber = '10',
        UnlockedBy = 'craftingMedical',
        DisplayType = 'cureInfection',
        TintColor = '120,255,120',
        Group = 'Science,CFMedical,Medical,TCMedical',
        SoundPickup = 'drug_painkillers_grab',
        SoundPlace = 'drug_painkillers_place',
        Action0 = {
            Class = 'Eat',
            Delay = '1.0',
            Sound_start = 'player_painkillers',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'display_value', name = 'dCureInfection', value = '.1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffInfectionAddCurePerc', operation = 'add', value = '10' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffInfectionAddCure' },
        },
    },
})

ReplaceItem('drugAntibiotics', {
    tags = 'medical,medicalSkill,fitness',
    properties = {
        HoldType = '16',
        Meshfile = '@:Other/Items/Health/pillBottlePrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Morganic',
        EconomicValue = '240',
        Stacknumber = '10',
        UnlockedBy = 'craftingMedical',
        DisplayType = 'cureInfection',
        Group = 'Science,CFMedical,Medical,TCMedical',
        SoundPickup = 'drug_antibiotics_grab',
        SoundPlace = 'drug_antibiotics_place',
        Action0 = {
            Class = 'Eat',
            Delay = '1.0',
            Sound_start = 'player_painkillers',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'display_value', name = 'dCureInfection', value = '.25' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffInfectionAddCurePerc', operation = 'add', value = '25' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffInfectionAddCure' },
        },
    },
})

ReplaceItem('drugSteroids', {
    extends = 'drugPainkillers',
    properties = {
        DisplayType = 'drugSteroids',
        HoldType = '86',
        Meshfile = '@:Other/Items/Health/syringeMedical_01Prefab.prefab',
        EconomicValue = '250',
        UnlockedBy = 'craftingMedical',
        Group = 'Science,Medical,TCMedical',
        SoundPickup = 'steroids_grab',
        SoundPlace = 'steroids_place',
        Action0 = {
            Class = 'Eat',
            Delay = '3',
            Sound_start = 'player_syringe',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false', name = 'Drug Tier 3',
            { 'display_value', name = 'dCarryCapacity', value = '96' },
            { 'display_value', name = 'dRunSpeed', value = '.1' },
            { 'display_value', name = '$waterAmountAdd', value = '-30' },
            { 'display_value', name = 'dDuration', value = '720' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugSteroidsDuration', operation = 'add', value = '723' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugSteroidsDuration', operation = 'set', value = '2163',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugSteroidsDuration', operation = 'GT', value = '2163' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugSteroids' },
        },
    },
})

ReplaceItem('drugRecog', {
    tags = 'medical,medicalSkill,fitness',
    properties = {
        DisplayType = 'drugRecog',
        HoldType = '16',
        Meshfile = '@:Other/Items/Health/pillBottlePrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Morganic',
        EconomicValue = '250',
        Stacknumber = '10',
        UnlockedBy = 'craftingMedical',
        Group = 'Science,CFMedical,Medical,TCMedical',
        SoundPickup = 'recog_grab',
        SoundPlace = 'recog_place',
        Action0 = {
            Class = 'Eat',
            Delay = '1.0',
            Sound_start = 'player_painkillers',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false', name = 'Drug Tier 4',
            { 'display_value', name = 'dEntityDamage', value = '.5' },
            { 'display_value', name = '$waterAmountAdd', value = '-30' },
            { 'display_value', name = 'dDuration', value = '360' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugRecogDuration', operation = 'add', value = '363' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugRecogDuration', operation = 'set', value = '1083',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugRecogDuration', operation = 'GT', value = '1083' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugRecog' },
        },
    },
})

ReplaceItem('drugFortBites', {
    extends = 'drugRecog',
    properties = {
        DisplayType = 'drugFortBites',
        Group = 'Science,CFMedical,Medical,TCMedical',
        SoundPickup = 'drug_fortbites_grab',
        SoundPlace = 'drug_fortbites_place',
    },
    effects = {
        { 'effect_group', tiered = 'false', name = 'Drug Tier 4',
            { 'display_value', name = 'dHealthLoss', value = '.4' },
            { 'display_value', name = '$waterAmountAdd', value = '-20' },
            { 'display_value', name = 'dDuration', value = '360' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugFortBitesDuration', operation = 'add', value = '363' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugFortBitesDuration', operation = 'set', value = '1083',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugFortBitesDuration', operation = 'GT', value = '1083' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugFortBites' },
        },
    },
})

ReplaceItem('drugAtomJunkies', {
    tags = 'medical,fitness',
    properties = {
        DisplayType = 'drugAtomJunkies',
        HoldType = '31',
        Meshfile = '@:Other/Items/Food/parcelGenericPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Morganic',
        EconomicValue = '100',
        Stacknumber = '10',
        Group = 'Science,Medical',
        SoundPickup = 'drug_atomjunkies_grab',
        SoundPlace = 'drug_atomjunkies_place',
        Action0 = {
            Class = 'Eat',
            Delay = '1.0',
            Sound_start = 'player_eating',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false', name = 'Candy Tier 1',
            { 'display_value', name = 'dExBlockDamage', value = '.5' },
            { 'display_value', name = 'dExEntityDamage', value = '.5' },
            { 'display_value', name = 'dDuration', value = '360' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugAtomJunkiesDuration', operation = 'add', value = '363' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugAtomJunkiesDuration', operation = 'set', value = '1083',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugAtomJunkiesDuration', operation = 'GT', value = '1083' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugAtomJunkies' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$foodAmountAdd', operation = 'add', value = '5' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffProcessConsumables' },
        },
    },
})

ReplaceItem('drugCovertCats', {
    extends = 'drugAtomJunkies',
    properties = {
        DisplayType = 'drugCovertCats',
        SoundPickup = 'drug_covertcats_grab',
        SoundPlace = 'drug_covertcats_place',
    },
    effects = {
        { 'effect_group', tiered = 'false', name = 'Candy Tier 1',
            { 'display_value', name = 'dEntityDamageSneak', value = '.5' },
            { 'display_value', name = 'dDuration', value = '360' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugCovertCatsDuration', operation = 'add', value = '363' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugCovertCatsDuration', operation = 'set', value = '1083',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugCovertCatsDuration', operation = 'GT', value = '1083' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugCovertCats' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$foodAmountAdd', operation = 'add', value = '5' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffProcessConsumables' },
        },
    },
})

ReplaceItem('drugEyeKandy', {
    extends = 'drugAtomJunkies',
    properties = {
        DisplayType = 'drugEyeKandy',
        SoundPickup = 'drug_eyecandy_grab',
        SoundPlace = 'drug_eyecandy_place',
    },
    effects = {
        { 'effect_group', tiered = 'false', name = 'Candy Tier 1',
            { 'display_value', name = 'dLootStageFlat', value = '5' },
            { 'display_value', name = 'dLootStagePerc', value = '.1' },
            { 'display_value', name = 'dDuration', value = '360' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugEyeKandyDuration', operation = 'add', value = '363' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugEyeKandyDuration', operation = 'set', value = '1083',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugEyeKandyDuration', operation = 'GT', value = '1083' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugEyeKandy' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$foodAmountAdd', operation = 'add', value = '5' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffProcessConsumables' },
        },
    },
})

ReplaceItem('drugHackers', {
    extends = 'drugAtomJunkies',
    properties = {
        DisplayType = 'drugHackers',
        SoundPickup = 'drug_hackers_grab',
        SoundPlace = 'drug_hackers_place',
    },
    effects = {
        { 'effect_group', tiered = 'false', name = 'Candy Tier 1',
            { 'display_value', name = 'dHarvestSalvage', value = '.2' },
            { 'display_value', name = 'dDuration', value = '360' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugHackersDuration', operation = 'add', value = '363' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugHackersDuration', operation = 'set', value = '1083',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugHackersDuration', operation = 'GT', value = '1083' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugHackers' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$foodAmountAdd', operation = 'add', value = '5' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffProcessConsumables' },
        },
    },
})

ReplaceItem('drugHealthBar', {
    extends = 'drugAtomJunkies',
    properties = {
        DisplayType = 'drugHealthBar',
        SoundPickup = 'drug_healthbar_grab',
        SoundPlace = 'drug_healthbar_place',
    },
    effects = {
        { 'effect_group', tiered = 'false', name = 'Candy Tier 1',
            { 'display_value', name = 'dMaxHealthBonus', value = '10' },
            { 'display_value', name = 'dBuffResistance', value = '.25' },
            { 'display_value', name = 'dNaturalCritHealing', value = '2' },
            { 'display_value', name = 'dDuration', value = '360' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugHealthBarDuration', operation = 'add', value = '363' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugHealthBarDuration', operation = 'set', value = '1083',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugHealthBarDuration', operation = 'GT', value = '1083' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugHealthBar' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$foodAmountAdd', operation = 'add', value = '5' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffProcessConsumables' },
        },
    },
})

ReplaceItem('drugJailBreakers', {
    extends = 'drugAtomJunkies',
    properties = {
        DisplayType = 'drugJailBreakers',
        SoundPickup = 'drug_jailbreakers_grab',
        SoundPlace = 'drug_jailbreakers_place',
    },
    effects = {
        { 'effect_group', tiered = 'false', name = 'Candy Tier 1',
            { 'display_value', name = 'dLockpickSuccess', value = '1' },
            { 'display_value', name = 'dDuration', value = '360' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugJailBreakersDuration', operation = 'add', value = '363' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugJailBreakersDuration', operation = 'set', value = '1083',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugJailBreakersDuration', operation = 'GT', value = '1083' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugJailBreakers' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$foodAmountAdd', operation = 'add', value = '5' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffProcessConsumables' },
        },
    },
})

ReplaceItem('drugNerdTats', {
    extends = 'drugAtomJunkies',
    properties = {
        DisplayType = 'drugNerdTats',
        SoundPickup = 'drug_nerdtats_grab',
        SoundPlace = 'drug_nerdtats_place',
    },
    effects = {
        { 'effect_group', tiered = 'false', name = 'Candy Tier 1',
            { 'display_value', name = 'dShockAOERadius', value = '1.2' },
            { 'display_value', name = 'dDuration', value = '360' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugNerdTatsDuration', operation = 'add', value = '363' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugNerdTatsDuration', operation = 'set', value = '1083',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugNerdTatsDuration', operation = 'GT', value = '1083' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugNerdTats' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$foodAmountAdd', operation = 'add', value = '5' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffProcessConsumables' },
        },
    },
})

ReplaceItem('drugOhShitzDrops', {
    extends = 'drugAtomJunkies',
    properties = {
        DisplayType = 'drugOhShitzDrops',
        SoundPickup = 'drug_ohshitz_grab',
        SoundPlace = 'drug_ohshitz_place',
    },
    effects = {
        { 'effect_group', tiered = 'false', name = 'Candy Tier 1',
            { 'display_value', name = 'dFallDamage', value = '-1' },
            { 'display_value', name = 'dDuration', value = '360' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugOhShitzDropsDuration', operation = 'add', value = '363' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugOhShitzDropsDuration', operation = 'set', value = '1083',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugOhShitzDropsDuration', operation = 'GT', value = '1083' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugOhShitzDrops' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$foodAmountAdd', operation = 'add', value = '5' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffProcessConsumables' },
        },
    },
})

ReplaceItem('drugRockBusters', {
    extends = 'drugAtomJunkies',
    properties = {
        DisplayType = 'drugRockBusters',
        SoundPickup = 'drug_rockbusters_grab',
        SoundPlace = 'drug_rockbusters_place',
    },
    effects = {
        { 'effect_group', tiered = 'false', name = 'Candy Tier 1',
            { 'display_value', name = 'dHarvestMining', value = '.2' },
            { 'display_value', name = 'dDuration', value = '360' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugRockBustersDuration', operation = 'add', value = '363' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugRockBustersDuration', operation = 'set', value = '1083',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugRockBustersDuration', operation = 'GT', value = '1083' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugRockBusters' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$foodAmountAdd', operation = 'add', value = '5' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffProcessConsumables' },
        },
    },
})

ReplaceItem('drugSkullCrushers', {
    extends = 'drugAtomJunkies',
    properties = {
        DisplayType = 'drugSkullCrushers',
        SoundPickup = 'drug_skullcrushers_grab',
        SoundPlace = 'drug_skullcrushers_place',
    },
    effects = {
        { 'effect_group', tiered = 'false', name = 'Candy Tier 1',
            { 'display_value', name = 'dEntityDamage', value = '.5' },
            { 'display_value', name = 'dDuration', value = '360' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugSkullCrushersDuration', operation = 'add', value = '363' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugSkullCrushersDuration', operation = 'set', value = '1083',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugSkullCrushersDuration', operation = 'GT', value = '1083' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugSkullCrushers' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$foodAmountAdd', operation = 'add', value = '5' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffProcessConsumables' },
        },
    },
})

ReplaceItem('drugSugarButts', {
    extends = 'drugAtomJunkies',
    properties = {
        DisplayType = 'drugSugarButts',
        SoundPickup = 'drug_sugarbutts_grab',
        SoundPlace = 'drug_sugarbutts_place',
    },
    effects = {
        { 'effect_group', tiered = 'false', name = 'Candy Tier 1',
            { 'display_value', name = 'dBarteringSellBuy', value = '.1' },
            { 'display_value', name = 'dDuration', value = '360' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugSugarButtsDuration', operation = 'add', value = '363' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$buffDrugSugarButtsDuration', operation = 'set', value = '1083',
                { 'requirement', name = 'CVarCompare', cvar = '$buffDrugSugarButtsDuration', operation = 'GT', value = '1083' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDrugSugarButts' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = '$foodAmountAdd', operation = 'add', value = '5' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffProcessConsumables' },
        },
    },
})
