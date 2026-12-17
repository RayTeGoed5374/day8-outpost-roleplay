ReplaceItem('questMaster', {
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
        Action0 = {
            Class = 'Quest',
            QuestGiven = 'q_basicSurvival',
            Delay = '0.5',
            UseAnimation = 'false',
        },
        Weight = '2',
        ScrapTimeOverride = '10.0',
        Group = 'Special Items',
    },
})

ReplaceItem('questItem', {
    properties = {
        Class = 'ItemClassQuest',
        CustomIcon = 'missingIcon',
        Meshfile = '@:Other/Items/Misc/sackPrefab.prefab',
        Material = 'Mmetal',
        Weight = '0',
        DegradationBreaksAfter = 'false',
        SellableToTrader = 'false',
        HoldType = '45',
        CreativeMode = 'None',
        Candrop = 'false',
        Stacknumber = '1',
        IsQuestItem = 'true',
    },
})

ReplaceItem('questRewardBundleMaster', {
    properties = {
        CreativeMode = 'None',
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
        SoundPickup = 'questbundle_grab',
        SoundPlace = 'questbundle_place',
        Action0 = {
            Class = 'OpenBundle',
            Delay = '0',
        },
    },
})

ReplaceItem('questRewardPipePistolBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleRevolver',
        CustomIconTint = 'CC9966',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardPipePistolBundleDesc',
        Action0 = {
            Create_item = 'gunHandgunT0PipePistol,ammo9mmBulletBall',
            Create_item_count = '1,15',
        },
    },
})

ReplaceItem('questRewardPipeShotgunBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleShotgun',
        CustomIconTint = 'cc9966',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardPipeShotgunBundleDesc',
        Action0 = {
            Create_item = 'gunShotgunT0PipeShotgun,ammoShotgunShell',
            Create_item_count = '1,15',
        },
    },
})

ReplaceItem('questRewardPipeRifleBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleRifle',
        CustomIconTint = 'cc9966',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardPipeRifleBundleDesc',
        Action0 = {
            Create_item = 'gunRifleT0PipeRifle,ammo762mmBulletBall',
            Create_item_count = '1,15',
        },
    },
})

ReplaceItem('questRewardPipeMachineGunBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleMachineGun',
        CustomIconTint = 'cc9966',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardPipeMachineGunBundleDesc',
        Action0 = {
            Create_item = 'gunMGT0PipeMachineGun,ammo762mmBulletBall',
            Create_item_count = '1,15',
        },
    },
})

ReplaceItem('questRewardPipeBatonBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleTurrets',
        CustomIconTint = 'cc9966',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardPipeBatonBundleDesc',
        Action0 = {
            Create_item = 'meleeWpnBatonT0PipeBaton,gunBotRoboticsParts,roboticsSkillMagazine',
            Create_item_count = '2,1,1',
        },
    },
})

ReplaceItem('questRewardSteelKnuckleCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleKnuckles',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'meleeWpnKnucklesT3SteelKnucklesParts,knucklesSkillMagazine',
            Create_item_count = '2,3',
        },
    },
})

ReplaceItem('questRewardMacheteCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleKnife',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'meleeWpnBladeT3MacheteParts,bladesSkillMagazine',
            Create_item_count = '2,3',
        },
    },
})

ReplaceItem('questRewardSteelClubCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleClub',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'meleeWpnClubT3SteelClubParts,clubsSkillMagazine',
            Create_item_count = '2,3',
        },
    },
})

ReplaceItem('questRewardSteelSledgehammerCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleSledge',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'meleeWpnSledgeT3SteelSledgehammerParts,sledgehammersSkillMagazine',
            Create_item_count = '2,3',
        },
    },
})

ReplaceItem('questRewardBowCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleBow',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'gunBowT1WoodenBowParts,ammoArrowIron,bowsSkillMagazine',
            Create_item_count = '2,100,3',
        },
    },
})

ReplaceItem('questRewardSteelSpearCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleSpear',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'meleeWpnSpearT3SteelSpearParts,spearsSkillMagazine',
            Create_item_count = '2,3',
        },
    },
})

ReplaceItem('questRewardHandgunCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundlePistol',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'gunHandgunT1PistolParts,ammo9mmBulletBall,handgunsSkillMagazine',
            Create_item_count = '2,100,3',
        },
    },
})

ReplaceItem('questRewardShotgunCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleShotgun',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'gunShotgunT1DoubleBarrelParts,ammoShotgunShell,shotgunsSkillMagazine',
            Create_item_count = '2,100,3',
        },
    },
})

ReplaceItem('questRewardRifleCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleRifle',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'gunRifleT1HuntingRifleParts,ammo762mmBulletBall,riflesSkillMagazine',
            Create_item_count = '2,100,3',
        },
    },
})

ReplaceItem('questRewardMachineGunCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleMachineGun',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'gunMGT1AK47Parts,ammo762mmBulletBall,machineGunsSkillMagazine',
            Create_item_count = '2,100,3',
        },
    },
})

ReplaceItem('questRewardRocketLauncherCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleExplosives',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'gunExplosivesT3RocketLauncherParts,ammoRocketFrag,explosivesSkillMagazine',
            Create_item_count = '2,20,3',
        },
    },
})

ReplaceItem('questRewardBatonCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleTurrets',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'meleeWpnBatonT2StunBatonParts,roboticsSkillMagazine',
            Create_item_count = '2,3',
        },
    },
})

ReplaceItem('questRewardRoboticsCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleTurrets',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'gunBotRoboticsParts,ammoJunkTurretRegular,roboticsSkillMagazine',
            Create_item_count = '2,100,3',
        },
    },
})

ReplaceItem('questRewardSteelToolsCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleTools',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'meleeToolAllSteelParts,harvestingToolsSkillMagazine',
            Create_item_count = '2,3',
        },
    },
})

ReplaceItem('questRewardMotorToolsCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleTools',
        CustomIconTint = 'B3E0FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'meleeToolAxeT3ChainsawParts,ammoGasCan,harvestingToolsSkillMagazine',
            Create_item_count = '2,1000,3',
        },
    },
})

ReplaceItem('questRewardLegendarySteelKnuckleCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleKnuckles',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,meleeWpnKnucklesT3SteelKnucklesParts,knucklesSkillMagazine',
            Create_item_count = '1,6,3',
        },
    },
})

ReplaceItem('questRewardLegendaryMacheteCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleKnife',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,meleeWpnBladeT3MacheteParts,bladesSkillMagazine',
            Create_item_count = '1,6,3',
        },
    },
})

ReplaceItem('questRewardLegendarySteelClubCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleClub',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,meleeWpnClubT3SteelClubParts,clubsSkillMagazine',
            Create_item_count = '1,6,3',
        },
    },
})

ReplaceItem('questRewardLegendarySteelSledgehammerCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleSledge',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,meleeWpnSledgeT3SteelSledgehammerParts,sledgehammersSkillMagazine',
            Create_item_count = '1,6,3',
        },
    },
})

ReplaceItem('questRewardLegendaryBowCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleBow',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryRangedWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,gunBowT1WoodenBowParts,ammoArrowIron,bowsSkillMagazine',
            Create_item_count = '1,6,100,3',
        },
    },
})

ReplaceItem('questRewardLegendarySteelSpearCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleSpear',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,meleeWpnSpearT3SteelSpearParts,spearsSkillMagazine',
            Create_item_count = '1,6,3',
        },
    },
})

ReplaceItem('questRewardLegendaryHandgunCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundlePistol',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryRangedWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,gunHandgunT1PistolParts,ammo44MagnumBulletBall,handgunsSkillMagazine',
            Create_item_count = '1,6,100,3',
        },
    },
})

ReplaceItem('questRewardLegendaryShotgunCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleShotgun',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryRangedWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,gunShotgunT1DoubleBarrelParts,ammoShotgunShell,shotgunsSkillMagazine',
            Create_item_count = '1,6,100,3',
        },
    },
})

ReplaceItem('questRewardLegendaryRifleCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleRifle',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryRangedWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,gunRifleT1HuntingRifleParts,ammo762mmBulletBall,riflesSkillMagazine',
            Create_item_count = '1,6,100,3',
        },
    },
})

ReplaceItem('questRewardLegendaryMachineGunCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleMachineGun',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryRangedWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,gunMGT1AK47Parts,ammo762mmBulletBall,machineGunsSkillMagazine',
            Create_item_count = '1,6,100,3',
        },
    },
})

ReplaceItem('questRewardLegendaryRocketLauncherCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleExplosives',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryRangedWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,gunExplosivesT3RocketLauncherParts,ammoRocketFrag,explosivesSkillMagazine',
            Create_item_count = '1,6,20,3',
        },
    },
})

ReplaceItem('questRewardLegendaryBatonCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleTurrets',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,meleeWpnBatonT2StunBatonParts,roboticsSkillMagazine',
            Create_item_count = '1,6,3',
        },
    },
})

ReplaceItem('questRewardLegendaryRoboticsCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleTurrets',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryRangedWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,gunBotRoboticsParts,ammoJunkTurretRegular,roboticsSkillMagazine',
            Create_item_count = '1,6,100,3',
        },
    },
})

ReplaceItem('questRewardLegendarySteelToolsCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleTools',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,meleeToolAllSteelParts,harvestingToolsSkillMagazine',
            Create_item_count = '1,6,3',
        },
    },
})

ReplaceItem('questRewardLegendaryMotorToolsCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleTools',
        CustomIconTint = 'D580FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryMeleeWeaponCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceLegendaryParts,meleeToolAxeT3ChainsawParts,ammoGasCan,harvestingToolsSkillMagazine',
            Create_item_count = '1,6,1000,3',
        },
    },
})

ReplaceItem('questRewardAmmoCraftingBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleAmmo',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardAmmoCraftingBundleDesc',
        Action0 = {
            Create_item = 'resourceGunPowder,resourceBuckshot,resourceBulletTip,resourceBulletCasing,resourcePaper',
            Create_item_count = '100,100,100,100,100',
        },
    },
})

ReplaceItem('questRewardT0HandgunBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'handgunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleRevolver',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunHandgunT0PipePistol,ammo9mmBulletBall,handgunsSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT0RifleBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'rifleSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleRifle',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunRifleT0PipeRifle,ammo762mmBulletBall,riflesSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT0ShotgunBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'shotgunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleShotgun',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunShotgunT0PipeShotgun,ammoShotgunShell,shotgunsSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT0MachineGunBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'machinegunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleMachineGun',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunMGT0PipeMachineGun,ammo762mmBulletBall,machineGunsSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT1HandgunBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'handgunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundlePistol',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunHandgunT1Pistol,ammo9mmBulletBall,handgunsSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT1ShotgunBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'shotgunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleShotgun',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunShotgunT1DoubleBarrel,ammoShotgunShell,shotgunsSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT1RifleBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'rifleSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleRifle',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunRifleT1HuntingRifle,ammo762mmBulletBall,riflesSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT1MachineGunBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'machinegunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleMachineGun',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunMGT1AK47,ammo762mmBulletBall,machineGunsSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT2HandgunBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'handgunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleRevolver',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunHandgunT2Magnum44,ammo44MagnumBulletBall,handgunsSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT2ShotgunBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'shotgunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleShotgun',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunShotgunT2PumpShotgun,ammoShotgunShell,shotgunsSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT2RifleBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'rifleSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleRifle',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunRifleT2LeverActionRifle,ammo762mmBulletBall,riflesSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT2MachineGunBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'machinegunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleMachineGun',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunMGT2TacticalAR,ammo762mmBulletBall,machineGunsSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT3HandgunBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'handgunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundlePistol',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunHandgunT3DesertVulture,ammo44MagnumBulletBall,handgunsSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT3SMGBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'machinegunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundlePistol',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunHandgunT3SMG5,ammo9mmBulletBall,handgunsSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT3ShotgunBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'shotgunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleShotgun',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunShotgunT3AutoShotgun,ammoShotgunShell,shotgunsSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT3RifleBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'rifleSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleRifle',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunRifleT3SniperRifle,ammo762mmBulletBall,riflesSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT3MachineGunBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'machinegunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleMachineGun',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunMGT3M60,ammo762mmBulletBall,machineGunsSkillMagazine',
            Create_item_count = '2-3,100,3',
        },
    },
})

ReplaceItem('questRewardT3HandgunLegendaryBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'handgunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundlePistol',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunHandgunT3DesertVulture,ammo44MagnumBulletBall,handgunsSkillMagazine',
            Create_item_count = '6,100,3',
        },
    },
})

ReplaceItem('questRewardT3SMGLegendaryBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'machinegunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundlePistol',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunHandgunT3SMG5,ammo9mmBulletBall,handgunsSkillMagazine',
            Create_item_count = '6,100,3',
        },
    },
})

ReplaceItem('questRewardT3ShotgunLegendaryBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'shotgunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleShotgun',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunShotgunT3AutoShotgun,ammoShotgunShell,shotgunsSkillMagazine',
            Create_item_count = '6,100,3',
        },
    },
})

ReplaceItem('questRewardT3RifleLegendaryBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'rifleSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleRifle',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunRifleT3SniperRifle,ammo762mmBulletBall,riflesSkillMagazine',
            Create_item_count = '6,100,3',
        },
    },
})

ReplaceItem('questRewardT3MachineGunLegendaryBundle', {
    extends = 'questRewardBundleMaster',
    tags = 'machinegunSkill',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleMachineGun',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardLegendaryRangedWeaponBundleDesc',
        Action0 = {
            Create_item = 'gunMGT3M60,ammo762mmBulletBall,machineGunsSkillMagazine',
            Create_item_count = '6,100,3',
        },
    },
})

ReplaceItem('questRewardT1BookBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleBooks',
        CustomIconTint = 'FFFFFF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardBookBundleDesc',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'bookRangersArrowRecovery,bookRangersCripplingShot,bookRangersKnockdown,bookRangersFlamingArrows,bookRangersAPAmmo,bookRangersExplodingBolts,bookRangersForestGuide,bookSpearHunter1Damage,bookSpearHunter2Maintenance,bookSpearHunter3Bleed,bookSpearHunter4KillMove,bookSpearHunter5RapidStrike,bookSpearHunter6PenetratingShaft,bookSpearHunter7QuickStrike,bookHuntingJournalBears,bookHuntingJournalCoyotes,bookHuntingJournalDeer,bookHuntingJournalMountainLions,bookHuntingJournalVultures,bookHuntingJournalWolves,bookHuntingJournalSelfDefense,bookArtOfMiningLuckyStrike,bookArtOfMiningDiamondTools,bookArtOfMiningCoffee,bookArtOfMiningBlackStrap,bookArtOfMiningPallets,bookArtOfMiningAvalanche,bookArtOfMiningDamage,bookBatterUpFoulBalls,bookBatterUpBigHits,bookBatterUpStealingBases,bookBatterUpKnockdown,bookBatterUpSlowPitch,bookBatterUpMaintenance,bookBatterUpMetalChain,bookPistolPeteAPAmmo,bookPistolPeteDamage,bookPistolPeteHPAmmo,bookPistolPeteMaintenance,bookPistolPeteSteadyHand,bookPistolPeteSwissKnees,bookPistolPeteTakeAim,bookWasteTreasuresAcid,bookWasteTreasuresCloth,bookWasteTreasuresCoffins,bookWasteTreasuresDoors,bookWasteTreasuresHoney,bookWasteTreasuresSinks,bookWasteTreasuresWater,bookUrbanCombatAdrenalineRush,bookUrbanCombatCigar,bookUrbanCombatRoomClearing,bookUrbanCombatJumping,bookUrbanCombatLandMines,bookUrbanCombatLanding,bookUrbanCombatSneaking,bookNightStalkerArchery,bookNightStalkerBlades,bookNightStalkerSilentNight,bookNightStalkerSlumberParty,bookNightStalkerStealthDamage,bookNightStalkerThiefAdrenaline,bookNightStalkerTwilightThief,bookFiremansAlmanacSpeed,bookFiremansAlmanacAxes,bookFiremansAlmanacEquipment,bookFiremansAlmanacPrevention,bookFiremansAlmanacHarvest,bookFiremansAlmanacHeat,bookFiremansAlmanacMolotov,bookBarBrawling1BasicMoves,bookBarBrawling2DropABomb,bookBarBrawling3KillerInstinct,bookBarBrawling4FinishingMoves,bookBarBrawling5AdrenalineHealing,bookBarBrawling6RageMode,bookBarBrawling7BoozedUp,bookLuckyLooterAmmunition,bookLuckyLooterBooks,bookLuckyLooterBrass,bookLuckyLooterDukes,bookLuckyLooterFood,bookLuckyLooterLead,bookLuckyLooterMedical,bookEnforcerAPAmmo,bookEnforcerApparel,bookEnforcerCriminalPursuit,bookEnforcerHPAmmo,bookEnforcerDamage,bookEnforcerIntimidation,bookEnforcerPunks,bookShotgunMessiahBreachingSlugs,bookShotgunMessiahDamage,bookShotgunMessiahLimbShot,bookShotgunMessiahMaintenance,bookShotgunMessiahMagazine,bookShotgunMessiahPartyStarter,bookShotgunMessiahSlugs,bookGreatHeistAdrenalineFall,bookGreatHeistGoldRush,bookGreatHeistClaimed,bookGreatHeistGems,bookGreatHeistMotionDetection,bookGreatHeistSafes,bookGreatHeistSprintSneak,bookSniperAPAmmo,bookSniperControlledBreathing,bookSniperCripplingShot,bookSniperDamage,bookSniperHeadShot,bookSniperReload,bookSniperHPAmmo,bookAutoWeaponsDamage,bookAutoWeaponsRagdoll,bookAutoWeaponsMaintenance,bookAutoWeaponsRecoil,bookAutoWeaponsDrumMag,bookAutoWeaponsUncontrolledBurst,bookAutoWeaponsMachineGuns,bookTechJunkie1Damage,bookTechJunkie2Maintenance,bookTechJunkie3APAmmo,bookTechJunkie4Shells,bookTechJunkie5Repulsor,bookTechJunkie6BatonCharge,bookTechJunkie7Hydraulics',
            Random_item_count = '1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardT2BookBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleBooks',
        CustomIconTint = 'FFFFFF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardBookBundleDesc',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'bookRangersArrowRecovery,bookRangersCripplingShot,bookRangersKnockdown,bookRangersFlamingArrows,bookRangersAPAmmo,bookRangersExplodingBolts,bookRangersForestGuide,bookSpearHunter1Damage,bookSpearHunter2Maintenance,bookSpearHunter3Bleed,bookSpearHunter4KillMove,bookSpearHunter5RapidStrike,bookSpearHunter6PenetratingShaft,bookSpearHunter7QuickStrike,bookHuntingJournalBears,bookHuntingJournalCoyotes,bookHuntingJournalDeer,bookHuntingJournalMountainLions,bookHuntingJournalVultures,bookHuntingJournalWolves,bookHuntingJournalSelfDefense,bookArtOfMiningLuckyStrike,bookArtOfMiningDiamondTools,bookArtOfMiningCoffee,bookArtOfMiningBlackStrap,bookArtOfMiningPallets,bookArtOfMiningAvalanche,bookArtOfMiningDamage,bookBatterUpFoulBalls,bookBatterUpBigHits,bookBatterUpStealingBases,bookBatterUpKnockdown,bookBatterUpSlowPitch,bookBatterUpMaintenance,bookBatterUpMetalChain,bookPistolPeteAPAmmo,bookPistolPeteDamage,bookPistolPeteHPAmmo,bookPistolPeteMaintenance,bookPistolPeteSteadyHand,bookPistolPeteSwissKnees,bookPistolPeteTakeAim,bookWasteTreasuresAcid,bookWasteTreasuresCloth,bookWasteTreasuresCoffins,bookWasteTreasuresDoors,bookWasteTreasuresHoney,bookWasteTreasuresSinks,bookWasteTreasuresWater,bookUrbanCombatAdrenalineRush,bookUrbanCombatCigar,bookUrbanCombatRoomClearing,bookUrbanCombatJumping,bookUrbanCombatLandMines,bookUrbanCombatLanding,bookUrbanCombatSneaking,bookNightStalkerArchery,bookNightStalkerBlades,bookNightStalkerSilentNight,bookNightStalkerSlumberParty,bookNightStalkerStealthDamage,bookNightStalkerThiefAdrenaline,bookNightStalkerTwilightThief,bookFiremansAlmanacSpeed,bookFiremansAlmanacAxes,bookFiremansAlmanacEquipment,bookFiremansAlmanacPrevention,bookFiremansAlmanacHarvest,bookFiremansAlmanacHeat,bookFiremansAlmanacMolotov,bookBarBrawling1BasicMoves,bookBarBrawling2DropABomb,bookBarBrawling3KillerInstinct,bookBarBrawling4FinishingMoves,bookBarBrawling5AdrenalineHealing,bookBarBrawling6RageMode,bookBarBrawling7BoozedUp,bookLuckyLooterAmmunition,bookLuckyLooterBooks,bookLuckyLooterBrass,bookLuckyLooterDukes,bookLuckyLooterFood,bookLuckyLooterLead,bookLuckyLooterMedical,bookEnforcerAPAmmo,bookEnforcerApparel,bookEnforcerCriminalPursuit,bookEnforcerHPAmmo,bookEnforcerDamage,bookEnforcerIntimidation,bookEnforcerPunks,bookShotgunMessiahBreachingSlugs,bookShotgunMessiahDamage,bookShotgunMessiahLimbShot,bookShotgunMessiahMaintenance,bookShotgunMessiahMagazine,bookShotgunMessiahPartyStarter,bookShotgunMessiahSlugs,bookGreatHeistAdrenalineFall,bookGreatHeistGoldRush,bookGreatHeistClaimed,bookGreatHeistGems,bookGreatHeistMotionDetection,bookGreatHeistSafes,bookGreatHeistSprintSneak,bookSniperAPAmmo,bookSniperControlledBreathing,bookSniperCripplingShot,bookSniperDamage,bookSniperHeadShot,bookSniperReload,bookSniperHPAmmo,bookAutoWeaponsDamage,bookAutoWeaponsRagdoll,bookAutoWeaponsMaintenance,bookAutoWeaponsRecoil,bookAutoWeaponsDrumMag,bookAutoWeaponsUncontrolledBurst,bookAutoWeaponsMachineGuns,bookTechJunkie1Damage,bookTechJunkie2Maintenance,bookTechJunkie3APAmmo,bookTechJunkie4Shells,bookTechJunkie5Repulsor,bookTechJunkie6BatonCharge,bookTechJunkie7Hydraulics',
            Random_item_count = '1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardT3BookBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleBooks',
        CustomIconTint = 'FFFFFF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardBookBundleDesc',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'bookRangersArrowRecovery,bookRangersCripplingShot,bookRangersKnockdown,bookRangersFlamingArrows,bookRangersAPAmmo,bookRangersExplodingBolts,bookRangersForestGuide,bookSpearHunter1Damage,bookSpearHunter2Maintenance,bookSpearHunter3Bleed,bookSpearHunter4KillMove,bookSpearHunter5RapidStrike,bookSpearHunter6PenetratingShaft,bookSpearHunter7QuickStrike,bookHuntingJournalBears,bookHuntingJournalCoyotes,bookHuntingJournalDeer,bookHuntingJournalMountainLions,bookHuntingJournalVultures,bookHuntingJournalWolves,bookHuntingJournalSelfDefense,bookArtOfMiningLuckyStrike,bookArtOfMiningDiamondTools,bookArtOfMiningCoffee,bookArtOfMiningBlackStrap,bookArtOfMiningPallets,bookArtOfMiningAvalanche,bookArtOfMiningDamage,bookBatterUpFoulBalls,bookBatterUpBigHits,bookBatterUpStealingBases,bookBatterUpKnockdown,bookBatterUpSlowPitch,bookBatterUpMaintenance,bookBatterUpMetalChain,bookPistolPeteAPAmmo,bookPistolPeteDamage,bookPistolPeteHPAmmo,bookPistolPeteMaintenance,bookPistolPeteSteadyHand,bookPistolPeteSwissKnees,bookPistolPeteTakeAim,bookWasteTreasuresAcid,bookWasteTreasuresCloth,bookWasteTreasuresCoffins,bookWasteTreasuresDoors,bookWasteTreasuresHoney,bookWasteTreasuresSinks,bookWasteTreasuresWater,bookUrbanCombatAdrenalineRush,bookUrbanCombatCigar,bookUrbanCombatRoomClearing,bookUrbanCombatJumping,bookUrbanCombatLandMines,bookUrbanCombatLanding,bookUrbanCombatSneaking,bookNightStalkerArchery,bookNightStalkerBlades,bookNightStalkerSilentNight,bookNightStalkerSlumberParty,bookNightStalkerStealthDamage,bookNightStalkerThiefAdrenaline,bookNightStalkerTwilightThief,bookFiremansAlmanacSpeed,bookFiremansAlmanacAxes,bookFiremansAlmanacEquipment,bookFiremansAlmanacPrevention,bookFiremansAlmanacHarvest,bookFiremansAlmanacHeat,bookFiremansAlmanacMolotov,bookBarBrawling1BasicMoves,bookBarBrawling2DropABomb,bookBarBrawling3KillerInstinct,bookBarBrawling4FinishingMoves,bookBarBrawling5AdrenalineHealing,bookBarBrawling6RageMode,bookBarBrawling7BoozedUp,bookLuckyLooterAmmunition,bookLuckyLooterBooks,bookLuckyLooterBrass,bookLuckyLooterDukes,bookLuckyLooterFood,bookLuckyLooterLead,bookLuckyLooterMedical,bookEnforcerAPAmmo,bookEnforcerApparel,bookEnforcerCriminalPursuit,bookEnforcerHPAmmo,bookEnforcerDamage,bookEnforcerIntimidation,bookEnforcerPunks,bookShotgunMessiahBreachingSlugs,bookShotgunMessiahDamage,bookShotgunMessiahLimbShot,bookShotgunMessiahMaintenance,bookShotgunMessiahMagazine,bookShotgunMessiahPartyStarter,bookShotgunMessiahSlugs,bookGreatHeistAdrenalineFall,bookGreatHeistGoldRush,bookGreatHeistClaimed,bookGreatHeistGems,bookGreatHeistMotionDetection,bookGreatHeistSafes,bookGreatHeistSprintSneak,bookSniperAPAmmo,bookSniperControlledBreathing,bookSniperCripplingShot,bookSniperDamage,bookSniperHeadShot,bookSniperReload,bookSniperHPAmmo,bookAutoWeaponsDamage,bookAutoWeaponsRagdoll,bookAutoWeaponsMaintenance,bookAutoWeaponsRecoil,bookAutoWeaponsDrumMag,bookAutoWeaponsUncontrolledBurst,bookAutoWeaponsMachineGuns,bookTechJunkie1Damage,bookTechJunkie2Maintenance,bookTechJunkie3APAmmo,bookTechJunkie4Shells,bookTechJunkie5Repulsor,bookTechJunkie6BatonCharge,bookTechJunkie7Hydraulics',
            Random_item_count = '1,1,1,1,1',
            Random_count = '5',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardT4BookBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleBooks',
        CustomIconTint = 'FFFFFF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardBookBundleDesc',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'bookRangersArrowRecovery,bookRangersCripplingShot,bookRangersKnockdown,bookRangersFlamingArrows,bookRangersAPAmmo,bookRangersExplodingBolts,bookRangersForestGuide,bookSpearHunter1Damage,bookSpearHunter2Maintenance,bookSpearHunter3Bleed,bookSpearHunter4KillMove,bookSpearHunter5RapidStrike,bookSpearHunter6PenetratingShaft,bookSpearHunter7QuickStrike,bookHuntingJournalBears,bookHuntingJournalCoyotes,bookHuntingJournalDeer,bookHuntingJournalMountainLions,bookHuntingJournalVultures,bookHuntingJournalWolves,bookHuntingJournalSelfDefense,bookArtOfMiningLuckyStrike,bookArtOfMiningDiamondTools,bookArtOfMiningCoffee,bookArtOfMiningBlackStrap,bookArtOfMiningPallets,bookArtOfMiningAvalanche,bookArtOfMiningDamage,bookBatterUpFoulBalls,bookBatterUpBigHits,bookBatterUpStealingBases,bookBatterUpKnockdown,bookBatterUpSlowPitch,bookBatterUpMaintenance,bookBatterUpMetalChain,bookPistolPeteAPAmmo,bookPistolPeteDamage,bookPistolPeteHPAmmo,bookPistolPeteMaintenance,bookPistolPeteSteadyHand,bookPistolPeteSwissKnees,bookPistolPeteTakeAim,bookWasteTreasuresAcid,bookWasteTreasuresCloth,bookWasteTreasuresCoffins,bookWasteTreasuresDoors,bookWasteTreasuresHoney,bookWasteTreasuresSinks,bookWasteTreasuresWater,bookUrbanCombatAdrenalineRush,bookUrbanCombatCigar,bookUrbanCombatRoomClearing,bookUrbanCombatJumping,bookUrbanCombatLandMines,bookUrbanCombatLanding,bookUrbanCombatSneaking,bookNightStalkerArchery,bookNightStalkerBlades,bookNightStalkerSilentNight,bookNightStalkerSlumberParty,bookNightStalkerStealthDamage,bookNightStalkerThiefAdrenaline,bookNightStalkerTwilightThief,bookFiremansAlmanacSpeed,bookFiremansAlmanacAxes,bookFiremansAlmanacEquipment,bookFiremansAlmanacPrevention,bookFiremansAlmanacHarvest,bookFiremansAlmanacHeat,bookFiremansAlmanacMolotov,bookBarBrawling1BasicMoves,bookBarBrawling2DropABomb,bookBarBrawling3KillerInstinct,bookBarBrawling4FinishingMoves,bookBarBrawling5AdrenalineHealing,bookBarBrawling6RageMode,bookBarBrawling7BoozedUp,bookLuckyLooterAmmunition,bookLuckyLooterBooks,bookLuckyLooterBrass,bookLuckyLooterDukes,bookLuckyLooterFood,bookLuckyLooterLead,bookLuckyLooterMedical,bookEnforcerAPAmmo,bookEnforcerApparel,bookEnforcerCriminalPursuit,bookEnforcerHPAmmo,bookEnforcerDamage,bookEnforcerIntimidation,bookEnforcerPunks,bookShotgunMessiahBreachingSlugs,bookShotgunMessiahDamage,bookShotgunMessiahLimbShot,bookShotgunMessiahMaintenance,bookShotgunMessiahMagazine,bookShotgunMessiahPartyStarter,bookShotgunMessiahSlugs,bookGreatHeistAdrenalineFall,bookGreatHeistGoldRush,bookGreatHeistClaimed,bookGreatHeistGems,bookGreatHeistMotionDetection,bookGreatHeistSafes,bookGreatHeistSprintSneak,bookSniperAPAmmo,bookSniperControlledBreathing,bookSniperCripplingShot,bookSniperDamage,bookSniperHeadShot,bookSniperReload,bookSniperHPAmmo,bookAutoWeaponsDamage,bookAutoWeaponsRagdoll,bookAutoWeaponsMaintenance,bookAutoWeaponsRecoil,bookAutoWeaponsDrumMag,bookAutoWeaponsUncontrolledBurst,bookAutoWeaponsMachineGuns,bookTechJunkie1Damage,bookTechJunkie2Maintenance,bookTechJunkie3APAmmo,bookTechJunkie4Shells,bookTechJunkie5Repulsor,bookTechJunkie6BatonCharge,bookTechJunkie7Hydraulics',
            Random_item_count = '1,1,1,1,1,1',
            Random_count = '6',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardT5BookBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleBooks',
        CustomIconTint = 'FFFFFF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardBookBundleDesc',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'bookRangersArrowRecovery,bookRangersCripplingShot,bookRangersKnockdown,bookRangersFlamingArrows,bookRangersAPAmmo,bookRangersExplodingBolts,bookRangersForestGuide,bookSpearHunter1Damage,bookSpearHunter2Maintenance,bookSpearHunter3Bleed,bookSpearHunter4KillMove,bookSpearHunter5RapidStrike,bookSpearHunter6PenetratingShaft,bookSpearHunter7QuickStrike,bookHuntingJournalBears,bookHuntingJournalCoyotes,bookHuntingJournalDeer,bookHuntingJournalMountainLions,bookHuntingJournalVultures,bookHuntingJournalWolves,bookHuntingJournalSelfDefense,bookArtOfMiningLuckyStrike,bookArtOfMiningDiamondTools,bookArtOfMiningCoffee,bookArtOfMiningBlackStrap,bookArtOfMiningPallets,bookArtOfMiningAvalanche,bookArtOfMiningDamage,bookBatterUpFoulBalls,bookBatterUpBigHits,bookBatterUpStealingBases,bookBatterUpKnockdown,bookBatterUpSlowPitch,bookBatterUpMaintenance,bookBatterUpMetalChain,bookPistolPeteAPAmmo,bookPistolPeteDamage,bookPistolPeteHPAmmo,bookPistolPeteMaintenance,bookPistolPeteSteadyHand,bookPistolPeteSwissKnees,bookPistolPeteTakeAim,bookWasteTreasuresAcid,bookWasteTreasuresCloth,bookWasteTreasuresCoffins,bookWasteTreasuresDoors,bookWasteTreasuresHoney,bookWasteTreasuresSinks,bookWasteTreasuresWater,bookUrbanCombatAdrenalineRush,bookUrbanCombatCigar,bookUrbanCombatRoomClearing,bookUrbanCombatJumping,bookUrbanCombatLandMines,bookUrbanCombatLanding,bookUrbanCombatSneaking,bookNightStalkerArchery,bookNightStalkerBlades,bookNightStalkerSilentNight,bookNightStalkerSlumberParty,bookNightStalkerStealthDamage,bookNightStalkerThiefAdrenaline,bookNightStalkerTwilightThief,bookFiremansAlmanacSpeed,bookFiremansAlmanacAxes,bookFiremansAlmanacEquipment,bookFiremansAlmanacPrevention,bookFiremansAlmanacHarvest,bookFiremansAlmanacHeat,bookFiremansAlmanacMolotov,bookBarBrawling1BasicMoves,bookBarBrawling2DropABomb,bookBarBrawling3KillerInstinct,bookBarBrawling4FinishingMoves,bookBarBrawling5AdrenalineHealing,bookBarBrawling6RageMode,bookBarBrawling7BoozedUp,bookLuckyLooterAmmunition,bookLuckyLooterBooks,bookLuckyLooterBrass,bookLuckyLooterDukes,bookLuckyLooterFood,bookLuckyLooterLead,bookLuckyLooterMedical,bookEnforcerAPAmmo,bookEnforcerApparel,bookEnforcerCriminalPursuit,bookEnforcerHPAmmo,bookEnforcerDamage,bookEnforcerIntimidation,bookEnforcerPunks,bookShotgunMessiahBreachingSlugs,bookShotgunMessiahDamage,bookShotgunMessiahLimbShot,bookShotgunMessiahMaintenance,bookShotgunMessiahMagazine,bookShotgunMessiahPartyStarter,bookShotgunMessiahSlugs,bookGreatHeistAdrenalineFall,bookGreatHeistGoldRush,bookGreatHeistClaimed,bookGreatHeistGems,bookGreatHeistMotionDetection,bookGreatHeistSafes,bookGreatHeistSprintSneak,bookSniperAPAmmo,bookSniperControlledBreathing,bookSniperCripplingShot,bookSniperDamage,bookSniperHeadShot,bookSniperReload,bookSniperHPAmmo,bookAutoWeaponsDamage,bookAutoWeaponsRagdoll,bookAutoWeaponsMaintenance,bookAutoWeaponsRecoil,bookAutoWeaponsDrumMag,bookAutoWeaponsUncontrolledBurst,bookAutoWeaponsMachineGuns,bookTechJunkie1Damage,bookTechJunkie2Maintenance,bookTechJunkie3APAmmo,bookTechJunkie4Shells,bookTechJunkie5Repulsor,bookTechJunkie6BatonCharge,bookTechJunkie7Hydraulics',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '7',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardT1SkillMagazineBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleBooks',
        CustomIconTint = 'FFFF00',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardMagazineBundleDesc',
        Action0 = {
            Class = 'OpenLootBundle',
            Delay = '0',
            Sound_start = 'close_garbage',
            LootList = 'questRewardSkillMagazines',
        },
    },
})

ReplaceItem('questRewardT1TrapsBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleTraps',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardT1TrapsBundleDesc',
        Action0 = {
            Create_item = 'trapSpikesWoodDmg0,barbedFence,mineCandyTin,mineCookingPot,trapsSkillMagazine',
            Create_item_count = '5,5,5,5,3',
        },
    },
})

ReplaceItem('questRewardT2TrapsBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleTraps',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardT2TrapsBundleDesc',
        Action0 = {
            Create_item = 'trapSpikesIronDmg0,barbedFence,mineHubcap,mineAirFilter,trapsSkillMagazine',
            Create_item_count = '5,5,5,5,3',
        },
    },
})

ReplaceItem('questRewardDartTrapBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleDartTrap',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardActiveTrapsBundleDesc',
        Action0 = {
            Create_item = 'dartTrap,ammoDartIron,ammoDartIron,ammoDartIron,pressureplate,switch,trapsSkillMagazine',
            Create_item_count = '3,500,500,500,3,3,3',
        },
    },
})

ReplaceItem('questRewardBladeTrapBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleBladeTrap',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardActiveTrapsBundleDesc',
        Action0 = {
            Create_item = 'bladeTrap,switch,electricwirerelay,trapsSkillMagazine',
            Create_item_count = '10,5,5,3',
        },
    },
})

ReplaceItem('questRewardShotgunTurretBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleTurrets',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardActiveTrapsBundleDesc',
        Action0 = {
            Create_item = 'shotgunTurret,ammoShotgunShell,ammoShotgunShell,trapsSkillMagazine',
            Create_item_count = '2,150,150,3',
        },
    },
})

ReplaceItem('questRewardAutoTurretBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleTurrets',
        CustomIconTint = 'FF6666',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardActiveTrapsBundleDesc',
        Action0 = {
            Create_item = 'autoTurret,ammo9mmBulletBall,ammo9mmBulletBall,trapsSkillMagazine',
            Create_item_count = '2,300,300,3',
        },
    },
})

ReplaceItem('questRewardSecuritySystemBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleSecurity',
        CustomIconTint = '66A3FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardSecuritySystemBundleDesc',
        Action0 = {
            Create_item = 'speaker,motionsensor,tripwirepost,electricwirerelay,meleeToolWireTool,electricianSkillMagazine',
            Create_item_count = '5,5,10,10,1,3',
        },
    },
})

ReplaceItem('questRewardGeneratorBankBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleGeneratorBank',
        CustomIconTint = '66A3FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardElectricalPowerBundleDesc',
        Action0 = {
            Create_item = 'generatorbank,smallEngine,ammoGasCan,meleeToolWireTool,electricianSkillMagazine',
            Create_item_count = '1,1,2000,1,3',
        },
    },
})

ReplaceItem('questRewardBatteryBankBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleBatteryBank',
        CustomIconTint = '66A3FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardElectricalPowerBundleDesc',
        Action0 = {
            Create_item = 'batterybank,carBattery,carBattery,switch,electricwirerelay,generatorbank,pressureplate,ceilingLight01_player,meleeToolWireTool,electricianSkillMagazine',
            Create_item_count = '1,2-6,2-6,2,10,1,5,10,1,3',
        },
    },
})

ReplaceItem('questRewardSolarBankBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleSolarBank',
        CustomIconTint = '66A3FF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardElectricalPowerBundleDesc',
        Action0 = {
            Create_item = 'solarbank,solarCell,solarCell,solarCell,electricwirerelay,meleeToolWireTool,electricianSkillMagazine',
            Create_item_count = '1,1-4,1-4,1-4,10,1,3',
        },
    },
})

ReplaceItem('questRewardT1MeleeModsBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleMeleeMods',
        CustomIconTint = 'B3B3B3',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardMeleeModsBundleDesc',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modMeleeGraveDigger,modMeleeSerratedBlade,modMeleeStructuralBrace,modMeleeWeightedHead,modMeleeWoodSplitter,modMeleeClubBurningShaft',
            Random_item_count = '1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardT2MeleeModsBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleMeleeMods',
        CustomIconTint = 'B3B3B3',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardMeleeModsBundleDesc',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modMeleeClubBurningShaft,modMeleeClubBarbedWire,modMeleeFortifyingGrip,modMeleeBunkerBuster',
            Random_item_count = '1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardT3MeleeModsBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleMeleeMods',
        CustomIconTint = 'B3B3B3',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardMeleeModsBundleDesc',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modMeleeClubMetalSpikes,modMeleeClubMetalChain,modMeleeErgonomicGrip,modMeleeTemperedBlade,modMeleeIronBreaker',
            Random_item_count = '1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardT1RangedModsBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleRangedMods',
        CustomIconTint = 'B3B3B3',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedModsBundleDesc',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modGunBipod,modGunChoke,modGunDuckbill,modGunFlashlight,modGunForegrip,modGunMagazineExtender,modGunMeleeTheHunter,modGunMuzzleBrake,modGunScopeSmall,modGunTriggerGroupSemi,modShotgunSawedOffBarrel',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardT2RangedModsBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleRangedMods',
        CustomIconTint = 'B3B3B3',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedModsBundleDesc',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modGunBarrelExtender,modGunCrippleEm,modGunBowArrowRest,modGunLaserSight,modGunReflexSight,modGunRetractingStock,modGunScopeMedium,modGunSoundSuppressorSilencer,modGunTriggerGroupBurst3,modGunShotgunTubeExtenderMagazine',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardT3RangedModsBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleRangedMods',
        CustomIconTint = 'B3B3B3',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardRangedModsBundleDesc',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modGunBowPolymerString,modGunScopeLarge,modGunTriggerGroupAutomatic,modGunDrumMagazineExtender',
            Random_item_count = '1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardT2FoodBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleFood',
        CustomIconTint = '99FF99',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardFoodBundleDesc',
        Action0 = {
            Create_item = 'foodSkillMagazine,drinkJarPureMineralWater',
            Create_item_count = '3,2',
            Random_item = 'foodVegetableStew,foodMeatStew,foodBlueberryPie,foodSteakAndPotato,foodPumpkinPie,foodPumpkinCheesecake,foodPumpkinBread',
            Random_item_count = '10,10,10,10,10,10,10',
            Random_count = '1',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardT3FoodBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleFood',
        CustomIconTint = '99FF99',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardFoodBundleDesc',
        Action0 = {
            Create_item = 'foodSkillMagazine,drinkJarPureMineralWater',
            Create_item_count = '3,2',
            Random_item = 'foodShamChowder,foodHoboStew,foodChiliDog,foodFishTacos',
            Random_item_count = '10,10,10,10',
            Random_count = '1',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardT4FoodBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleFood',
        CustomIconTint = '99FF99',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardFoodBundleDesc',
        Action0 = {
            Create_item = 'foodSkillMagazine,drinkJarPureMineralWater',
            Create_item_count = '3,2',
            Random_item = 'foodGumboStew,foodShepardsPie,foodSpaghetti,foodTunaFishGravyToast',
            Random_item_count = '10,10,10,10',
            Random_count = '1',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardFarmT1Bundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleFarm',
        CustomIconTint = '99FF99',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardFarmBundleDesc',
        Action0 = {
            Create_item = 'farmPlotBlockVariantHelper,seedSkillMagazine',
            Create_item_count = '3,3',
            Random_item = 'plantedMushroom1,plantedYucca1,plantedCotton1,plantedGoldenrod1,plantedChrysanthemum1,plantedCoffee1',
            Random_item_count = '1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardFarmT2Bundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleFarm',
        CustomIconTint = '99FF99',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardFarmBundleDesc',
        Action0 = {
            Create_item = 'farmPlotBlockVariantHelper,seedSkillMagazine',
            Create_item_count = '3,3',
            Random_item = 'plantedPotato1,plantedCorn1,plantedAloe1,plantedBlueberry1',
            Random_item_count = '1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardFarmT3Bundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleFarm',
        CustomIconTint = '99FF99',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardFarmBundleDesc',
        Action0 = {
            Create_item = 'farmPlotBlockVariantHelper,seedSkillMagazine',
            Create_item_count = '3,3',
            Random_item = 'plantedPumpkin1,plantedHop1,plantedGraceCorn1',
            Random_item_count = '1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardVehiclePartsBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleVehicleParts',
        CustomIconTint = 'FFFFFF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardVehiclePartsBundleDesc',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'smallEngine,carBattery',
            Random_item_count = '1,1',
            Random_count = '1',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardMinibikePartsBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleVehicleMiniBike',
        CustomIconTint = 'FFFFFF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardVehicleBundleDesc',
        Action0 = {
            Create_item = 'vehiclesSkillMagazine,vehicleWheels,questRewardVehiclePartsBundle',
            Create_item_count = '3,2,1',
            Random_item = 'vehicleMinibikeChassis,vehicleMinibikeHandlebars',
            Random_item_count = '1,1',
            Random_count = '1',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardMotorcyclePartsBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleVehicleMotorCycle',
        CustomIconTint = 'FFFFFF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardVehicleBundleDesc',
        Action0 = {
            Create_item = 'vehiclesSkillMagazine,vehicleWheels,questRewardVehiclePartsBundle',
            Create_item_count = '3,2,1',
            Random_item = 'vehicleMotorcycleChassis,vehicleMotorcycleHandlebars',
            Random_item_count = '1,1',
            Random_count = '1',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questReward4x4PartsBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleVehicle4x4',
        CustomIconTint = 'FFFFFF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardVehicleBundleDesc',
        Action0 = {
            Create_item = 'vehiclesSkillMagazine,vehicleWheels,questRewardVehiclePartsBundle',
            Create_item_count = '3,4,1',
            Random_item = 'vehicleTruck4x4Chassis,vehicleTruck4x4Accessories',
            Random_item_count = '1,1',
            Random_count = '1',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('questRewardGyrocopterPartsBundle', {
    extends = 'questRewardBundleMaster',
    properties = {
        CreativeMode = 'Player',
        CustomIcon = 'bundleVehicleGyro',
        CustomIconTint = 'FFFFFF',
        ItemTypeIcon = 'bundle',
        DescriptionKey = 'questRewardVehicleBundleDesc',
        Action0 = {
            Create_item = 'vehiclesSkillMagazine,vehicleWheels,questRewardVehiclePartsBundle',
            Create_item_count = '3,3,1',
            Random_item = 'vehicleGyroCopterChassis,vehicleGyroCopterAccessories',
            Random_item_count = '1,1',
            Random_count = '1',
            Unique_random_only = 'true',
        },
    },
})
