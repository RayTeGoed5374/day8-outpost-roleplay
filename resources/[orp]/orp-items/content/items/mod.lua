Item('modGunBarrelExtenderSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunBarrelExtender',
        Unlocks = 'modGunBarrelExtender',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunBarrelExtender', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunMuzzleBrakeSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunMuzzleBrake',
        Unlocks = 'modGunMuzzleBrake',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunMuzzleBrake', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunSoundSuppressorSilencerSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunSoundSuppressorSilencer',
        Unlocks = 'modGunSoundSuppressorSilencer',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunSoundSuppressorSilencer', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunLaserSightSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunLaserSight',
        Unlocks = 'modGunLaserSight',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunLaserSight', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunFlashlightSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunFlashlight',
        Unlocks = 'modGunFlashlight',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunFlashlight', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunScopeSmallSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunScopeSmall',
        Unlocks = 'modGunScopeSmall',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunScopeSmall', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunScopeMediumSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunScopeMedium',
        Unlocks = 'modGunScopeMedium',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunScopeMedium', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunScopeLargeSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunScopeLarge',
        Unlocks = 'modGunScopeLarge',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunScopeLarge', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunReflexSightSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunReflexSight',
        Unlocks = 'modGunReflexSight',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunReflexSight', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunTriggerGroupSemiSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunTriggerGroupSemi',
        Unlocks = 'modGunTriggerGroupSemi',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunTriggerGroupSemi', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunTriggerGroupBurst3Schematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunTriggerGroupBurst',
        Unlocks = 'modGunTriggerGroupBurst3',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunTriggerGroupBurst3', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunTriggerGroupAutomaticSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunTriggerGroupAutomatic',
        Unlocks = 'modGunTriggerGroupAutomatic',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunTriggerGroupAutomatic', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunBipodSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunBipod',
        Unlocks = 'modGunBipod',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunBipod', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunForegripSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunForegrip',
        Unlocks = 'modGunForegrip',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunForegrip', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunRetractingStockSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunRetractingStock',
        Unlocks = 'modGunRetractingStock',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunRetractingStock', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunDuckbillSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunDuckbill',
        Unlocks = 'modGunDuckbill',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunDuckbill', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunChokeSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunChoke',
        Unlocks = 'modGunChoke',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunChoke', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunMagazineExtenderSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunMagazineExtender',
        Unlocks = 'modGunMagazineExtender',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunMagazineExtender', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modShotgunSawedOffBarrelSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modShotgunSawedOffBarrel',
        Unlocks = 'modShotgunSawedOffBarrel',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modShotgunSawedOffBarrel', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunCrippleEmSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunCrippleEm',
        Unlocks = 'modGunCrippleEm',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunCrippleEm', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunBowPolymerStringSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunBowPolymerString',
        Unlocks = 'modGunBowPolymerString',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunBowPolymerString', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunBowArrowRestSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunBowArrowRest',
        Unlocks = 'modGunBowArrowRest',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunBowArrowRest', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunMeleeTheHunterSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunMeleeTheHunter',
        Unlocks = 'modGunMeleeTheHunter',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunMeleeTheHunter', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modGunMeleeRadRemoverSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modGunMeleeRadRemover',
        Unlocks = 'modGunMeleeRadRemover',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunMeleeRadRemover', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modMeleeTemperedBladeSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modMeleeTemperedBlade',
        Unlocks = 'modMeleeTemperedBlade',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeTemperedBlade', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modMeleeSerratedBladeSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modMeleeSerratedBlade',
        Unlocks = 'modMeleeSerratedBlade',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeSerratedBlade', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modMeleeWeightedHeadSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modMeleeWeightedHead',
        Unlocks = 'modMeleeWeightedHead',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeWeightedHead', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modMeleeStructuralBraceSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modMeleeStructuralBrace',
        Unlocks = 'modMeleeStructuralBrace',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeStructuralBrace', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modMeleeErgonomicGripSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modMeleeErgonomicGrip',
        Unlocks = 'modMeleeErgonomicGrip',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeErgonomicGrip', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modMeleeFortifyingGripSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modMeleeFortifyingGrip',
        Unlocks = 'modMeleeFortifyingGrip',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeFortifyingGrip', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modMeleeClubBarbedWireSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modMeleeClubBarbedWire',
        Unlocks = 'modMeleeClubBarbedWire',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeClubBarbedWire', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modMeleeClubMetalSpikesSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modMeleeClubMetalSpikes',
        Unlocks = 'modMeleeClubMetalSpikes',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeClubMetalSpikes', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modMeleeGraveDiggerSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modMeleeGraveDigger',
        Unlocks = 'modMeleeGraveDigger',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeGraveDigger', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modMeleeBunkerBusterSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modMeleeBunkerBuster',
        Unlocks = 'modMeleeBunkerBuster',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeBunkerBuster', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modMeleeIronBreakerSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modMeleeIronBreaker',
        Unlocks = 'modMeleeIronBreaker',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeIronBreaker', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modMeleeWoodSplitterSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modMeleeWoodSplitter',
        Unlocks = 'modMeleeWoodSplitter',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeWoodSplitter', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modMeleeClubBurningShaftSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modMeleeClubBurningShaft',
        Unlocks = 'modMeleeClubBurningShaft',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeClubBurningShaft', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modArmorImprovedFittingsSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modArmorImprovedFittings',
        Unlocks = 'modArmorImprovedFittings',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorImprovedFittings', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modArmorCustomizedFittingsSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modArmorCustomizedFittings',
        Unlocks = 'modArmorCustomizedFittings',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorCustomizedFittings', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modArmorPlatingBasicSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modArmorPlatingBasic',
        Unlocks = 'modArmorPlatingBasic',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorPlatingBasic', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modArmorPlatingReinforcedSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modArmorPlatingReinforced',
        Unlocks = 'modArmorPlatingReinforced',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorPlatingReinforced', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modArmorStoragePocketSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modArmorStoragePocket',
        Unlocks = 'modArmorStoragePocket',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorStoragePocket', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modArmorDoubleStoragePocketSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modArmorDoubleStoragePocket',
        Unlocks = 'modArmorDoubleStoragePocket',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorDoubleStoragePocket', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modArmorTripleStoragePocketSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modArmorTripleStoragePocket',
        Unlocks = 'modArmorTripleStoragePocket',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorTripleStoragePocket', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modArmorQuadStoragePocketSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modArmorQuadStoragePocket',
        Unlocks = 'modArmorQuadStoragePocket',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorQuadStoragePocket', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modArmorMuffledConnectorsSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modArmorMuffledConnectors',
        Unlocks = 'modArmorMuffledConnectors',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorMuffledConnectors', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modArmorAdvancedMuffledConnectorsSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modArmorAdvancedMuffledConnectors',
        Unlocks = 'modArmorAdvancedMuffledConnectors',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorAdvancedMuffledConnectors', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modArmorImpactBracingSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modArmorImpactBracing',
        Unlocks = 'modArmorImpactBracing',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorImpactBracing', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modArmorBandolierSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modArmorBandolier',
        Unlocks = 'modArmorBandolier',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorBandolier', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modArmorWaterPurifierSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modArmorWaterPurifier',
        Unlocks = 'modArmorWaterPurifier',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorWaterPurifier', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modArmorHelmetLightSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modArmorHelmetLight',
        Unlocks = 'modArmorHelmetLight',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorHelmetLight', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modFuelTankSmallSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modFuelTankSmall',
        Unlocks = 'modFuelTankSmall',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modFuelTankSmall', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modFuelTankLargeSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modFuelTankLarge',
        Unlocks = 'modFuelTankLarge',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modFuelTankLarge', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modRoboticDroneCargoModSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modRoboticDroneCargoMod',
        Unlocks = 'modRoboticDroneCargoMod',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modRoboticDroneCargoMod', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modRoboticDroneMedicModSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modRoboticDroneMedicMod',
        Unlocks = 'modRoboticDroneMedicMod',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modRoboticDroneMedicMod', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modRoboticDroneHeadlampModSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modRoboticDroneHeadlampMod',
        Unlocks = 'modRoboticDroneHeadlampMod',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modRoboticDroneHeadlampMod', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modRoboticDroneArmorPlatingModSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modRoboticDroneArmorPlatingMod',
        Unlocks = 'modRoboticDroneArmorPlatingMod',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modRoboticDroneArmorPlatingMod', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modRoboticDroneMoraleBoosterModSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modRoboticDroneMoraleBoosterMod',
        Unlocks = 'modRoboticDroneMoraleBoosterMod',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modRoboticDroneMoraleBoosterMod', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modRoboticDroneStunWeaponModSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modRoboticDroneStunWeaponMod',
        Unlocks = 'modRoboticDroneStunWeaponMod',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modRoboticDroneStunWeaponMod', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modVehicleFuelSaverSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modVehicleFuelSaver',
        Unlocks = 'modVehicleFuelSaver',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehicleFuelSaver', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modVehicleOffRoadHeadlightsSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modVehicleOffRoadHeadlights',
        Unlocks = 'modVehicleOffRoadHeadlights',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehicleOffRoadHeadlights', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modVehicleSuperChargerSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modVehicleSuperCharger',
        Unlocks = 'modVehicleSuperCharger',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehicleSuperCharger', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modVehicleExpandedSeatSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modVehicleExpandedSeat',
        Unlocks = 'modVehicleExpandedSeat',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehicleExpandedSeat', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modVehicleReserveFuelTankSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modVehicleReserveFuelTank',
        Unlocks = 'modVehicleReserveFuelTank',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehicleReserveFuelTank', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modVehiclePlowSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modVehiclePlow',
        Unlocks = 'modVehiclePlow',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehiclePlow', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modVehicleArmorSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modVehicleArmor',
        Unlocks = 'modVehicleArmor',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehicleArmor', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

Item('modVehicleStorageSchematic', {
    extends = 'schematicNoQualityMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'modVehicleStorage',
        Unlocks = 'modVehicleStorage',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehicleStorage', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})
