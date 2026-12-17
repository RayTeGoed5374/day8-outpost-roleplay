ReplaceItem('modGunBarrelExtenderSchematic', {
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

ReplaceItem('modGunMuzzleBrakeSchematic', {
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

ReplaceItem('modGunSoundSuppressorSilencerSchematic', {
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

ReplaceItem('modGunLaserSightSchematic', {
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

ReplaceItem('modGunFlashlightSchematic', {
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

ReplaceItem('modGunScopeSmallSchematic', {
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

ReplaceItem('modGunScopeMediumSchematic', {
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

ReplaceItem('modGunScopeLargeSchematic', {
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

ReplaceItem('modGunReflexSightSchematic', {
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

ReplaceItem('modGunTriggerGroupSemiSchematic', {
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

ReplaceItem('modGunTriggerGroupBurst3Schematic', {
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

ReplaceItem('modGunTriggerGroupAutomaticSchematic', {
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

ReplaceItem('modGunBipodSchematic', {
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

ReplaceItem('modGunForegripSchematic', {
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

ReplaceItem('modGunRetractingStockSchematic', {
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

ReplaceItem('modGunDuckbillSchematic', {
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

ReplaceItem('modGunChokeSchematic', {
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

ReplaceItem('modGunMagazineExtenderSchematic', {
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

ReplaceItem('modShotgunSawedOffBarrelSchematic', {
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

ReplaceItem('modGunCrippleEmSchematic', {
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

ReplaceItem('modGunBowPolymerStringSchematic', {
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

ReplaceItem('modGunBowArrowRestSchematic', {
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

ReplaceItem('modGunMeleeTheHunterSchematic', {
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

ReplaceItem('modGunMeleeRadRemoverSchematic', {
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

ReplaceItem('modMeleeTemperedBladeSchematic', {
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

ReplaceItem('modMeleeSerratedBladeSchematic', {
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

ReplaceItem('modMeleeWeightedHeadSchematic', {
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

ReplaceItem('modMeleeStructuralBraceSchematic', {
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

ReplaceItem('modMeleeErgonomicGripSchematic', {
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

ReplaceItem('modMeleeFortifyingGripSchematic', {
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

ReplaceItem('modMeleeClubBarbedWireSchematic', {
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

ReplaceItem('modMeleeClubMetalSpikesSchematic', {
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

ReplaceItem('modMeleeGraveDiggerSchematic', {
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

ReplaceItem('modMeleeBunkerBusterSchematic', {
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

ReplaceItem('modMeleeIronBreakerSchematic', {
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

ReplaceItem('modMeleeWoodSplitterSchematic', {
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

ReplaceItem('modMeleeClubBurningShaftSchematic', {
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

ReplaceItem('modArmorImprovedFittingsSchematic', {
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

ReplaceItem('modArmorCustomizedFittingsSchematic', {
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

ReplaceItem('modArmorPlatingBasicSchematic', {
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

ReplaceItem('modArmorPlatingReinforcedSchematic', {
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

ReplaceItem('modArmorStoragePocketSchematic', {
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

ReplaceItem('modArmorDoubleStoragePocketSchematic', {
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

ReplaceItem('modArmorTripleStoragePocketSchematic', {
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

ReplaceItem('modArmorQuadStoragePocketSchematic', {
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

ReplaceItem('modArmorMuffledConnectorsSchematic', {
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

ReplaceItem('modArmorAdvancedMuffledConnectorsSchematic', {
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

ReplaceItem('modArmorImpactBracingSchematic', {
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

ReplaceItem('modArmorBandolierSchematic', {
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

ReplaceItem('modArmorWaterPurifierSchematic', {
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

ReplaceItem('modArmorHelmetLightSchematic', {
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

ReplaceItem('modFuelTankSmallSchematic', {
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

ReplaceItem('modFuelTankLargeSchematic', {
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

ReplaceItem('modRoboticDroneCargoModSchematic', {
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

ReplaceItem('modRoboticDroneMedicModSchematic', {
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

ReplaceItem('modRoboticDroneHeadlampModSchematic', {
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

ReplaceItem('modRoboticDroneArmorPlatingModSchematic', {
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

ReplaceItem('modRoboticDroneMoraleBoosterModSchematic', {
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

ReplaceItem('modRoboticDroneStunWeaponModSchematic', {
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

ReplaceItem('modVehicleFuelSaverSchematic', {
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

ReplaceItem('modVehicleOffRoadHeadlightsSchematic', {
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

ReplaceItem('modVehicleSuperChargerSchematic', {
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

ReplaceItem('modVehicleExpandedSeatSchematic', {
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

ReplaceItem('modVehicleReserveFuelTankSchematic', {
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

ReplaceItem('modVehiclePlowSchematic', {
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

ReplaceItem('modVehicleArmorSchematic', {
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

ReplaceItem('modVehicleStorageSchematic', {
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
