ReplaceItem('tier01Bow01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '725E51',
        Action0 = {
            Create_item = 'ammoArrowStone,gunBowT0PrimitiveBow',
            Create_item_count = '50,1-2',
        },
    },
})

ReplaceItem('tier01PerceptionWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '725E51',
        Action0 = {
            Create_item = 'ammo762mmBulletBall,gunRifleT0PipeRifle,meleeWpnSpearT0StoneSpear,tier01Bow01',
            Create_item_count = '40,1-2,2-3,1',
        },
    },
})

ReplaceItem('tier01StrengthWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '725E51',
        Action0 = {
            Create_item = 'ammoShotgunShell,gunShotgunT0PipeShotgun,meleeWpnClubT0WoodenClub,meleeWpnSledgeT0StoneSledgehammer,tier01Bow01',
            Create_item_count = '15,1-2,2-3,2-3,1',
        },
    },
})

ReplaceItem('tier01FortitudeWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '725E51',
        Action0 = {
            Create_item = 'ammo762mmBulletBall,gunMGT0PipeMachineGun,meleeWpnKnucklesT0LeatherKnuckles,tier01Bow01',
            Create_item_count = '40,1-2,2-3,1',
        },
    },
})

ReplaceItem('tier01AgilityWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '725E51',
        Action0 = {
            Create_item = 'ammoArrowStone,gunBowT0PrimitiveBow,ammo9mmBulletBall,gunHandgunT0PipePistol,meleeWpnBladeT0BoneKnife',
            Create_item_count = '50,2-3,20,1-2,2-3',
        },
    },
})

ReplaceItem('tier01IntellectWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '725E51',
        Action0 = {
            Create_item = 'ammo9mmBulletBall,gunHandgunT0PipePistol,meleeWpnBatonT0PipeBaton,tier01Bow01',
            Create_item_count = '20,1-2,2-3,1',
        },
    },
})

ReplaceItem('tier01Weapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '725E51',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier01PerceptionWeapons,tier01StrengthWeapons,tier01FortitudeWeapons,tier01AgilityWeapons,tier01IntellectWeapons',
            Random_item_count = '1,1,1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier01Armor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '725E51',
        Action0 = {
            Create_item = 'armorPrimitiveHelmet,armorPrimitiveOutfit,armorPrimitiveGloves,armorPrimitiveBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier01Loadout', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '725E51',
        Action0 = {
            Create_item = 'giveXP_T1_admin,medicalBandage,medicalFirstAidBandage,drugPainkillers,drugVitamins,resourceMetalPipe,resourceRockSmall,resourceWood,resourceYuccaFibers,meleeToolTorch,meleeToolRepairT0StoneAxe,tier01Armor,tier01Weapons',
            Create_item_count = '1,5,1,1,1,2,50,50,50,1,1-2,1,1',
        },
    },
})

ReplaceItem('tier02Lumberjack01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorLumberjackHelmet,armorLumberjackOutfit,armorLumberjackGloves,armorLumberjackBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02Preacher01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorPreacherHelmet,armorPreacherOutfit,armorPreacherGloves,armorPreacherBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02Rogue01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorRogueHelmet,armorRogueOutfit,armorRogueGloves,armorRogueBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02Athletic01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorAthleticHelmet,armorAthleticOutfit,armorAthleticGloves,armorAthleticBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02Enforcer01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorEnforcerHelmet,armorEnforcerOutfit,armorEnforcerGloves,armorEnforcerBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02Farmer01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorFarmerHelmet,armorFarmerOutfit,armorFarmerGloves,armorFarmerBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02Biker01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorBikerHelmet,armorBikerOutfit,armorBikerGloves,armorBikerBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02Scavenger01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorScavengerHelmet,armorScavengerOutfit,armorScavengerGloves,armorScavengerBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02Ranger01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorRangerHelmet,armorRangerOutfit,armorRangerGloves,armorRangerBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02Commando01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorCommandoHelmet,armorCommandoOutfit,armorCommandoGloves,armorCommandoBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02Assassin01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorAssassinHelmet,armorAssassinOutfit,armorAssassinGloves,armorAssassinBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02Miner01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorMinerHelmet,armorMinerOutfit,armorMinerGloves,armorMinerBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02Nomad01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorNomadHelmet,armorNomadOutfit,armorNomadGloves,armorNomadBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02Nerd01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorNerdHelmet,armorNerdOutfit,armorNerdGloves,armorNerdBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02Raider01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'armorRaiderHelmet,armorRaiderOutfit,armorRaiderGloves,armorRaiderBoots',
            Create_item_count = '1-2,1-2,1-2,1-2',
        },
    },
})

ReplaceItem('tier02LightPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Preacher01,tier02Rogue01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02MediumPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Scavenger01,tier02Ranger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02HeavyPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Raider01,tier02Nomad01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02PerceptionArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02LightPerception01,tier02MediumPerception01,tier02HeavyPerception01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02LightStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Lumberjack01,tier02Athletic01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02MediumStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Farmer01,tier02Commando01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02HeavyStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Miner01,tier02Nomad01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02StrengthArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02LightStrength01,tier02MediumStrength01,tier02HeavyStrength01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02LightFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Preacher01,tier02Enforcer01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02MediumFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Farmer01,tier02Commando01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02HeavyFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Nomad01,tier02Nerd01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02FortitudeArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02LightFortitude01,tier02MediumFortitude01,tier02HeavyFortitude01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02LightAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Rogue01,tier02Athletic01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02MediumAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Assassin01,tier02Ranger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02HeavyAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Raider01,tier02Nerd01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02AgilityArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02LightAgility01,tier02MediumAgility01,tier02HeavyAgility01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02LightIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Lumberjack01,tier02Enforcer01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02MediumIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Biker01,tier02Scavenger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02HeavyIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02Nerd01,tier02Miner01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02IntellectArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier02LightIntellect01,tier02MediumIntellect01,tier02HeavyIntellect01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02PerceptionMeleeMods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modMeleeStructuralBrace,modMeleeSerratedBlade,modMeleeWeightedHead',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02PerceptionMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02PerceptionMeleeMods',
            Create_item_count = '1',
            Random_item = 'meleeWpnSpearT0StoneSpear,meleeWpnSpearT1IronSpear',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02PerceptionRangedMods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modGunForegrip,modGunBipod,modGunMeleeTheHunter,modGunFlashlight,modGunScopeSmall',
            Random_item_count = '1,1,1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02PerceptionRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02PerceptionRangedMods',
            Create_item_count = '1',
            Random_item = 'gunRifleT0PipeRifle,gunRifleT1HuntingRifle',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02PerceptionWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'ammo762mmBulletBall,ammoArrowStone,gunBowT0PrimitiveBow,tier02PerceptionMelee,tier02PerceptionRanged',
            Create_item_count = '60,50,2-3,1,1',
            Random_item = 'modMeleeStructuralBrace,modGunMeleeTheHunter',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02StrengthMeleeMods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modMeleeStructuralBrace,modMeleeWeightedHead',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02StrengthMelee01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02StrengthMeleeMods',
            Create_item_count = '1',
            Random_item = 'meleeWpnClubT0WoodenClub,meleeWpnClubT1BaseballBat',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02StrengthMelee02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02StrengthMeleeMods',
            Create_item_count = '1',
            Random_item = 'meleeWpnSledgeT0StoneSledgehammer,meleeWpnSledgeT1IronSledgehammer',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02StrengthMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02StrengthMelee01,tier02StrengthMelee02',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier02StrengthRangedMods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modGunForegrip,modGunMeleeTheHunter,modGunFlashlight,modGunChoke,modGunDuckbill',
            Random_item_count = '1,1,1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02StrengthRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02StrengthRangedMods',
            Create_item_count = '1',
            Random_item = 'gunShotgunT0PipeShotgun,gunShotgunT1DoubleBarrel',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02StrengthWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'ammoShotgunShell,ammoArrowStone,gunBowT0PrimitiveBow,tier02StrengthMelee,tier02StrengthRanged',
            Create_item_count = '25,50,2-3,1,1',
            Random_item = 'modMeleeStructuralBrace,modGunMeleeTheHunter',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02FortitudeMeleeMods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modMeleeStructuralBrace,modMeleeWeightedHead',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02FortitudeMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02FortitudeMeleeMods',
            Create_item_count = '1',
            Random_item = 'meleeWpnKnucklesT0LeatherKnuckles,meleeWpnKnucklesT1IronKnuckles',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02FortitudeRangedMods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modGunMuzzleBrake,modGunForegrip,modGunBipod,modGunMeleeTheHunter,modGunMagazineExtender,modGunTriggerGroupSemi,modGunScopeSmall',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02FortitudeRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02FortitudeRangedMods',
            Create_item_count = '1',
            Random_item = 'gunMGT0PipeMachineGun,gunMGT1AK47',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02FortitudeWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'ammo762mmBulletBall,ammoArrowStone,gunBowT0PrimitiveBow,tier02FortitudeMelee,tier02FortitudeRanged',
            Create_item_count = '60,50,1-3,1,1',
            Random_item = 'modMeleeStructuralBrace,modGunMeleeTheHunter',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02AgilityMeleeMods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modMeleeStructuralBrace,modMeleeSerratedBlade',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02AgilityMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02AgilityMeleeMods',
            Create_item_count = '1',
            Random_item = 'meleeWpnBladeT0BoneKnife,meleeWpnBladeT1HuntingKnife',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02AgilityRanged01Mods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modGunMuzzleBrake,modGunMeleeTheHunter,modGunFlashlight,modGunScopeSmall',
            Random_item_count = '1,1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02AgilityRanged01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02AgilityRanged01Mods',
            Create_item_count = '1',
            Random_item = 'gunHandgunT0PipePistol,gunHandgunT1Pistol',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02AgilityRanged02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'ammoArrowStone,gunBowT0PrimitiveBow',
            Create_item_count = '50,3-5',
            Random_item = 'modMeleeStructuralBrace,modGunMeleeTheHunter',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02AgilityRanged03', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'ammoArrowStone,gunBowT1WoodenBow',
            Create_item_count = '50,1-2',
            Random_item = 'modMeleeStructuralBrace,modGunMeleeTheHunter',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02AgilityRanged04', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'ammoCrossbowBoltStone,gunBowT1IronCrossbow',
            Create_item_count = '50,1-2',
            Random_item = 'modMeleeStructuralBrace,modGunForegrip,modGunBipod,modGunMeleeTheHunter,modGunFlashlight,modGunScopeSmall',
            Random_item_count = '1,1,1,1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02AgilityRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02AgilityRanged01',
            Create_item_count = '1',
            Random_item = 'tier02AgilityRanged02,tier02AgilityRanged03,tier02AgilityRanged04',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02AgilityWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'ammo9mmBulletBall,tier02AgilityMelee,tier02AgilityRanged',
            Create_item_count = '50,1,1',
        },
    },
})

ReplaceItem('tier02IntellectMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'meleeWpnBatonT0PipeBaton,gunBotT1JunkSledge',
            Create_item_count = '3-5,1-2',
            Random_item = 'modMeleeStructuralBrace,modMeleeWeightedHead',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02IntellectRangedMods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modGunMuzzleBrake,modGunMeleeTheHunter,modGunFlashlight,modGunScopeSmall',
            Random_item_count = '1,1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02IntellectRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02IntellectRangedMods',
            Create_item_count = '1',
            Random_item = 'gunHandgunT0PipePistol,gunHandgunT1Pistol',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02IntellectWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'ammo9mmBulletBall,ammoArrowStone,gunBowT0PrimitiveBow,tier02IntellectMelee,tier02IntellectRanged',
            Create_item_count = '50,50,3-5,1,1',
            Random_item = 'modMeleeStructuralBrace,modGunMeleeTheHunter',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier02Perception', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02PerceptionArmor,tier02PerceptionWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier02Strength', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02StrengthArmor,tier02StrengthWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier02Fortitude', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02FortitudeArmor,tier02FortitudeWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier02Agility', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02AgilityArmor,tier02AgilityWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier02Intellect', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'tier02IntellectArmor,tier02IntellectWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier02Loadout', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'E7821A',
        Action0 = {
            Create_item = 'giveXP_T2_admin,meleeToolTorch,meleeToolRepairT0StoneAxe,medicalBandage,medicalFirstAidBandage,drugPainkillers,drugVitamins,resourceRepairKit,resourceRockSmall',
            Create_item_count = '1,1,2-3,5,2,1,1,1,50',
            Random_item = 'tier02Perception,tier02Strength,tier02Fortitude,tier02Agility,tier02Intellect',
            Random_item_count = '1,1,1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03Lumberjack01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorLumberjackHelmet,armorLumberjackOutfit,armorLumberjackGloves,armorLumberjackBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03Preacher01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorPreacherHelmet,armorPreacherOutfit,armorPreacherGloves,armorPreacherBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03Rogue01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorRogueHelmet,armorRogueOutfit,armorRogueGloves,armorRogueBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03Athletic01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorAthleticHelmet,armorAthleticOutfit,armorAthleticGloves,armorAthleticBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03Enforcer01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorEnforcerHelmet,armorEnforcerOutfit,armorEnforcerGloves,armorEnforcerBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03Farmer01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorFarmerHelmet,armorFarmerOutfit,armorFarmerGloves,armorFarmerBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03Biker01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorBikerHelmet,armorBikerOutfit,armorBikerGloves,armorBikerBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03Scavenger01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorScavengerHelmet,armorScavengerOutfit,armorScavengerGloves,armorScavengerBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03Ranger01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorRangerHelmet,armorRangerOutfit,armorRangerGloves,armorRangerBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03Commando01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorCommandoHelmet,armorCommandoOutfit,armorCommandoGloves,armorCommandoBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03Assassin01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorAssassinHelmet,armorAssassinOutfit,armorAssassinGloves,armorAssassinBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03Miner01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorMinerHelmet,armorMinerOutfit,armorMinerGloves,armorMinerBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03Nomad01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorNomadHelmet,armorNomadOutfit,armorNomadGloves,armorNomadBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03Nerd01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorNerdHelmet,armorNerdOutfit,armorNerdGloves,armorNerdBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03Raider01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'armorRaiderHelmet,armorRaiderOutfit,armorRaiderGloves,armorRaiderBoots',
            Create_item_count = '2-3,2-3,2-3,2-3',
        },
    },
})

ReplaceItem('tier03LightPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Preacher01,tier03Rogue01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03MediumPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Scavenger01,tier03Ranger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03HeavyPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Raider01,tier03Nomad01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03PerceptionArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03LightPerception01,tier03MediumPerception01,tier03HeavyPerception01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03LightStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Lumberjack01,tier03Athletic01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03MediumStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Farmer01,tier03Commando01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03HeavyStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Miner01,tier03Nomad01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03StrengthArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03LightStrength01,tier03MediumStrength01,tier03HeavyStrength01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03LightFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Preacher01,tier03Enforcer01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03MediumFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Farmer01,tier03Commando01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03HeavyFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Nomad01,tier03Nerd01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03FortitudeArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03LightFortitude01,tier03MediumFortitude01,tier03HeavyFortitude01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03LightAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Rogue01,tier03Athletic01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03MediumAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Assassin01,tier03Ranger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03HeavyAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Raider01,tier03Nerd01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03AgilityArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03LightAgility01,tier03MediumAgility01,tier03HeavyAgility01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03LightIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Lumberjack01,tier03Enforcer01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03MediumIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Biker01,tier03Scavenger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03HeavyIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03Nerd01,tier03Miner01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03IntellectArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03LightIntellect01,tier03MediumIntellect01,tier03HeavyIntellect01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03PerceptionMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'meleeWpnSpearT1IronSpear',
            Create_item_count = '3-5',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeWeightedHead,modMeleeSerratedBlade,modGunMeleeTheHunter',
            Random_item_count = '1,1,1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03PerceptionRangedMods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunBipod,modGunMeleeTheHunter,modGunFlashlight,modGunScopeSmall',
            Random_item_count = '1,1,1,1,1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03PerceptionRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'tier03PerceptionRangedMods',
            Create_item_count = '1',
            Random_item = 'gunRifleT1HuntingRifle,gunRifleT2LeverActionRifle',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03PerceptionWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'ammo762mmBulletBall,ammoArrowIron,gunBowT1WoodenBow,tier03PerceptionMelee,tier03PerceptionRanged',
            Create_item_count = '80,50,1-2,1,1',
            Random_item = 'modGunBowArrowRest,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter',
            Random_item_count = '1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03StrengthMelee01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'meleeWpnClubT1BaseballBat',
            Create_item_count = '3-5',
            Random_item = 'modMeleeClubBarbedWire,modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeWeightedHead,modGunMeleeTheHunter',
            Random_item_count = '1,1,1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03StrengthMelee02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'meleeWpnSledgeT1IronSledgehammer',
            Create_item_count = '3-5',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeWeightedHead,modGunMeleeTheHunter',
            Random_item_count = '1,1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03StrengthMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'tier03StrengthMelee01,tier03StrengthMelee02',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier03StrengthRanged01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'gunShotgunT1DoubleBarrel',
            Create_item_count = '3-5',
            Random_item = 'modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunRetractingStock,modGunCrippleEm,modGunMeleeTheHunter,modGunFlashlight,modGunChoke,modGunDuckbill',
            Random_item_count = '1,1,1,1,1,1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03StrengthRanged02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'gunShotgunT2PumpShotgun',
            Create_item_count = '1-2',
            Random_item = 'modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunRetractingStock,modGunCrippleEm,modGunMeleeTheHunter,modGunFlashlight,modGunChoke,modGunDuckbill,modGunShotgunTubeExtenderMagazine',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03StrengthRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03StrengthRanged01,tier03StrengthRanged02',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03StrengthWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'ammoShotgunShell,ammoArrowIron,gunBowT1WoodenBow,tier03StrengthMelee,tier03StrengthRanged',
            Create_item_count = '40,50,1-2,1,1',
            Random_item = 'modGunBowArrowRest,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter',
            Random_item_count = '1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03FortitudeMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'meleeWpnKnucklesT1IronKnuckles',
            Create_item_count = '3-5',
            Random_item = 'modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeWeightedHead,modGunMeleeTheHunter',
            Random_item_count = '1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03FortitudeRangedMods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunBipod,modGunRetractingStock,modGunCrippleEm,modGunMeleeTheHunter,modGunMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunScopeSmall',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03FortitudeRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'tier03FortitudeRangedMods',
            Create_item_count = '1',
            Random_item = 'gunMGT1AK47,gunMGT2TacticalAR',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03FortitudeWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'ammo762mmBulletBall,ammoArrowIron,gunBowT1WoodenBow,tier03FortitudeMelee,tier03FortitudeRanged',
            Create_item_count = '80,50,1-2,1,1',
            Random_item = 'modGunBowArrowRest,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter',
            Random_item_count = '1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03AgilityMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'meleeWpnBladeT1HuntingKnife',
            Create_item_count = '3-5',
            Random_item = 'modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeSerratedBlade,modGunMeleeTheHunter',
            Random_item_count = '1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03AgilityRanged01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'ammo9mmBulletBall,gunHandgunT1Pistol',
            Create_item_count = '60,3-5',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunCrippleEm,modGunMeleeTheHunter,modGunMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunScopeSmall,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03AgilityRanged02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'ammo44MagnumBulletBall,gunHandgunT2Magnum44',
            Create_item_count = '40,1-2',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunCrippleEm,modGunMeleeTheHunter,modGunFlashlight,modGunScopeSmall,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03AgilityRanged03', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'ammoArrowIron,gunBowT1WoodenBow',
            Create_item_count = '50,3-5',
            Random_item = 'modGunBowArrowRest,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter',
            Random_item_count = '1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03AgilityRanged04', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'ammoCrossbowBoltIron,gunBowT1IronCrossbow',
            Create_item_count = '50,3-5',
            Random_item = 'modMeleeStructuralBrace,modGunForegrip,modGunBipod,modGunCrippleEm,modGunMeleeTheHunter,modGunFlashlight,modGunScopeSmall,modGunScopeMedium,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03AgilityRangedA', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03AgilityRanged01,tier03AgilityRanged02',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03AgilityRangedB', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier03AgilityRanged03,tier03AgilityRanged04',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier03AgilityRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'tier03AgilityRangedA,tier03AgilityRangedB',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier03AgilityWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'tier03AgilityMelee,tier03AgilityRanged',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier03IntellectMelee01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'meleeWpnBatonT2StunBaton',
            Create_item_count = '1-2',
            Random_item = 'modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeWeightedHead,modGunMeleeTheHunter',
            Random_item_count = '1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03IntellectMelee02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'gunBotT1JunkSledge',
            Create_item_count = '3-5',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeWeightedHead,modGunMeleeTheHunter',
            Random_item_count = '1,1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03IntellectRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'gunHandgunT1Pistol',
            Create_item_count = '3-5',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunCrippleEm,modGunMeleeTheHunter,modGunMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunScopeSmall,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03IntellectWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'ammo9mmBulletBall,ammoArrowIron,gunBowT1WoodenBow,tier03IntellectMelee01,tier03IntellectMelee02,tier03IntellectRanged',
            Create_item_count = '60,50,1-2,1,1,1',
            Random_item = 'modGunBowArrowRest,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter',
            Random_item_count = '1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier03Perception', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'tier03PerceptionArmor,tier03PerceptionWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier03Strength', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'tier03StrengthArmor,tier03StrengthWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier03Fortitude', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'tier03FortitudeArmor,tier03FortitudeWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier03Agility', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'tier03AgilityArmor,tier03AgilityWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier03Intellect', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'tier03IntellectArmor,tier03IntellectWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier03Loadout', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'D1E71A',
        Action0 = {
            Create_item = 'giveXP_T3_admin,medicalBandage,medicalFirstAidBandage,drugPainkillers,drugVitamins,resourceRepairKit,meleeToolAxeT1IronFireaxe,modArmorHelmetLight',
            Create_item_count = '1,5,3,2,1,2,2-3,1',
            Random_item = 'tier03Perception,tier03Strength,tier03Fortitude,tier03Agility,tier03Intellect',
            Random_item_count = '1,1,1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04Lumberjack01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorLumberjackHelmet,armorLumberjackOutfit,armorLumberjackGloves,armorLumberjackBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04Preacher01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorPreacherHelmet,armorPreacherOutfit,armorPreacherGloves,armorPreacherBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04Rogue01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorRogueHelmet,armorRogueOutfit,armorRogueGloves,armorRogueBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04Athletic01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorAthleticHelmet,armorAthleticOutfit,armorAthleticGloves,armorAthleticBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04Enforcer01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorEnforcerHelmet,armorEnforcerOutfit,armorEnforcerGloves,armorEnforcerBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04Farmer01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorFarmerHelmet,armorFarmerOutfit,armorFarmerGloves,armorFarmerBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04Biker01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorBikerHelmet,armorBikerOutfit,armorBikerGloves,armorBikerBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04Scavenger01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorScavengerHelmet,armorScavengerOutfit,armorScavengerGloves,armorScavengerBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04Ranger01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorRangerHelmet,armorRangerOutfit,armorRangerGloves,armorRangerBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04Commando01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorCommandoHelmet,armorCommandoOutfit,armorCommandoGloves,armorCommandoBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04Assassin01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorAssassinHelmet,armorAssassinOutfit,armorAssassinGloves,armorAssassinBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04Miner01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorMinerHelmet,armorMinerOutfit,armorMinerGloves,armorMinerBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04Nomad01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorNomadHelmet,armorNomadOutfit,armorNomadGloves,armorNomadBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04Nerd01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorNerdHelmet,armorNerdOutfit,armorNerdGloves,armorNerdBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04Raider01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'armorRaiderHelmet,armorRaiderOutfit,armorRaiderGloves,armorRaiderBoots',
            Create_item_count = '3-4,3-4,3-4,3-4',
        },
    },
})

ReplaceItem('tier04LightPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Preacher01,tier04Rogue01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04MediumPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Scavenger01,tier04Ranger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04HeavyPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Raider01,tier04Nomad01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04PerceptionArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04LightPerception01,tier04MediumPerception01,tier04HeavyPerception01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04LightStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Lumberjack01,tier04Athletic01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04MediumStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Farmer01,tier04Commando01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04HeavyStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Miner01,tier04Nomad01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04StrengthArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04LightStrength01,tier04MediumStrength01,tier04HeavyStrength01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04LightFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Preacher01,tier04Enforcer01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04MediumFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Farmer01,tier04Commando01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04HeavyFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Nomad01,tier04Nerd01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04FortitudeArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04LightFortitude01,tier04MediumFortitude01,tier04HeavyFortitude01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04LightAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Rogue01,tier04Athletic01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04MediumAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Assassin01,tier04Ranger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04HeavyAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Raider01,tier04Nerd01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04AgilityArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04LightAgility01,tier04MediumAgility01,tier04HeavyAgility01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04LightIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Lumberjack01,tier04Enforcer01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04MediumIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Biker01,tier04Scavenger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04HeavyIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04Nerd01,tier04Miner01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04IntellectArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04LightIntellect01,tier04MediumIntellect01,tier04HeavyIntellect01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04PerceptionMeleeMods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeTemperedBlade,modMeleeDiamondTip,modMeleeWeightedHead,modMeleeSerratedBlade,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04PerceptionMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'tier04PerceptionMeleeMods',
            Create_item_count = '1',
            Random_item = 'meleeWpnSpearT1IronSpear,meleeWpnSpearT3SteelSpear',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04PerceptionRanged01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'gunRifleT2LeverActionRifle',
            Create_item_count = '3-5',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunBipod,modGunRetractingStock,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunFlashlight,modGunScopeSmall,modGunScopeMedium,modGunScopeLarge,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04PerceptionRanged02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'gunRifleT3SniperRifle',
            Create_item_count = '1-2',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunBipod,modGunRetractingStock,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunScopeSmall,modGunScopeMedium,modGunScopeLarge,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04PerceptionRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04PerceptionRanged01,tier04PerceptionRanged02',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04PerceptionWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'ammo762mmBulletBall,ammoArrowSteelAP,gunBowT1WoodenBow,tier04PerceptionMelee,tier04PerceptionRanged',
            Create_item_count = '300,100,3-5,1,1',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace',
            Random_item_count = '1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04StrengthMelee01Mods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeWeightedHead,modGunMeleeTheHunter,modGunMeleeRadRemover,modMeleeClubBarbedWire,modMeleeClubMetalSpikes,modMeleeClubMetalChain',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04StrengthMelee01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'tier04StrengthMelee01Mods',
            Create_item_count = '1',
            Random_item = 'meleeWpnClubT1BaseballBat,meleeWpnClubT3SteelClub',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04StrengthMelee02Mods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeWeightedHead,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04StrengthMelee02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'tier04StrengthMelee02Mods',
            Create_item_count = '1',
            Random_item = 'meleeWpnSledgeT1IronSledgehammer,meleeWpnSledgeT3SteelSledgehammer',
            Random_item_count = '3-5,1-2',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04StrengthMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'tier04StrengthMelee01,tier04StrengthMelee02',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier04StrengthRanged01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'gunShotgunT2PumpShotgun',
            Create_item_count = '3-5',
            Random_item = 'modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunRetractingStock,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunFlashlight,modGunLaserSight,modGunReflexSight,modGunChoke,modGunDuckbill,modGunShotgunTubeExtenderMagazine,modShotgunSawedOffBarrel',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04StrengthRanged02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'gunShotgunT3AutoShotgun',
            Create_item_count = '1-2',
            Random_item = 'modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunRetractingStock,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunDrumMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunLaserSight,modGunReflexSight,modGunChoke,modGunDuckbill,modShotgunSawedOffBarrel',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04StrengthRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04StrengthRanged01,tier04StrengthRanged02',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04StrengthWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'ammoShotgunShell,ammoArrowSteelAP,gunBowT1WoodenBow,tier04StrengthMelee,tier04StrengthRanged',
            Create_item_count = '150,100,3-5,1,1',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace',
            Random_item_count = '1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04FortitudeMelee01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'meleeWpnKnucklesT1IronKnuckles',
            Create_item_count = '3-5',
            Random_item = 'modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeWeightedHead,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04FortitudeMelee02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'meleeWpnKnucklesT3SteelKnuckles',
            Create_item_count = '1-2',
            Random_item = 'modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeTemperedBlade,modMeleeDiamondTip,modMeleeWeightedHead,modMeleeSerratedBlade,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04FortitudeMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04FortitudeMelee01,tier04FortitudeMelee02',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04FortitudeRanged01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'gunMGT2TacticalAR',
            Create_item_count = '3-5',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunBipod,modGunRetractingStock,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunDrumMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunScopeSmall,modGunScopeMedium,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04FortitudeRanged02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'gunMGT3M60',
            Create_item_count = '1-2',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunBipod,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunDrumMagazineExtender,modGunFlashlight,modGunScopeSmall,modGunScopeMedium,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04FortitudeRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04FortitudeRanged01,tier04FortitudeRanged02',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04FortitudeWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'ammo762mmBulletBall,ammoArrowSteelAP,gunBowT1WoodenBow,tier04FortitudeMelee,tier04FortitudeRanged',
            Create_item_count = '300,100,3-5,1,1',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace',
            Random_item_count = '1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04AgilityMelee01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'meleeWpnBladeT1HuntingKnife',
            Create_item_count = '3-5',
            Random_item = 'modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeTemperedBlade,modMeleeDiamondTip,modMeleeSerratedBlade,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04AgilityMelee02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'meleeWpnBladeT3Machete',
            Create_item_count = '1-2',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeTemperedBlade,modMeleeDiamondTip,modMeleeSerratedBlade,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04AgilityMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04AgilityMelee01,tier04AgilityMelee02',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04AgilityRanged01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'ammo9mmBulletBall,gunHandgunT3SMG5',
            Create_item_count = '150,1-2',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunDrumMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunScopeSmall,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04AgilityRanged02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'ammo44MagnumBulletBall,gunHandgunT2Magnum44',
            Create_item_count = '150,3-5',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunFlashlight,modGunScopeSmall,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04AgilityRanged03', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'ammoArrowSteelAP,gunBowT1WoodenBow',
            Create_item_count = '100,3-5',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04AgilityRanged04', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'ammoCrossbowBoltSteelAP,gunBowT1IronCrossbow',
            Create_item_count = '100,3-5',
            Random_item = 'modGunBowPolymerString,modMeleeStructuralBrace,modGunForegrip,modGunBipod,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunFlashlight,modGunScopeSmall,modGunScopeMedium,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04AgilityRanged05', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'ammoArrowSteelAP,gunBowT3CompoundBow',
            Create_item_count = '100,1-2',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04AgilityRangedA', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04AgilityRanged01,tier04AgilityRanged02',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04AgilityRangedB', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier04AgilityRanged03,tier04AgilityRanged04,tier04AgilityRanged05',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier04AgilityRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'tier04AgilityRangedA,tier04AgilityRangedB',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier04AgilityWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'tier04AgilityMelee,tier04AgilityRanged',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier04IntellectMelee01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'meleeWpnBatonT2StunBaton',
            Create_item_count = '1-2',
            Random_item = 'modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeWeightedHead,modGunMeleeTheHunter,modGunMeleeRadRemover,modMeleeStunBatonRepulsor',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04IntellectMelee02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'gunBotT1JunkSledge',
            Create_item_count = '3-5',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeWeightedHead,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04IntellectMelee03', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'gunBotT2JunkTurret',
            Create_item_count = '1-2',
            Random_item = 'modGunMuzzleBrake,modGunBarrelExtender,modGunForegrip,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunDrumMagazineExtender,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunChoke,modGunDuckbill',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04IntellectMelee04', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'gunBotT3JunkDrone',
            Create_item_count = '1-2',
            Random_item = 'modRoboticDroneArmorPlatingMod,modRoboticDroneCargoMod,modRoboticDroneMedicMod,modRoboticDroneMoraleBoosterMod,modRoboticDroneHeadlampMod',
            Random_item_count = '1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04IntellectMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'tier04IntellectMelee01,tier04IntellectMelee02,tier04IntellectMelee03,tier04IntellectMelee04',
            Create_item_count = '1,1,1,1',
        },
    },
})

ReplaceItem('tier04IntellectRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'gunHandgunT1Pistol',
            Create_item_count = '3-5',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunCrippleEm,modGunMeleeTheHunter,modGunMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunScopeSmall,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '3',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04IntellectWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'ammo9mmBulletBall,ammoArrowSteelAP,ammoJunkTurretRegular,gunBowT1WoodenBow,tier04IntellectMelee,tier04IntellectRanged',
            Create_item_count = '150,100,500,3-5,1,1',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace',
            Random_item_count = '1,1,1,1',
            Random_count = '2',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier04Perception', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'tier04PerceptionArmor,tier04PerceptionWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier04Strength', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'tier04StrengthArmor,tier04StrengthWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier04Fortitude', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'tier04FortitudeArmor,tier04FortitudeWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier04Agility', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'tier04AgilityArmor,tier04AgilityWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier04Intellect', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'tier04IntellectArmor,tier04IntellectWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier04Loadout', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1AE73C',
        Action0 = {
            Create_item = 'giveXP_T4_admin,medicalBandage,medicalFirstAidBandage,drugPainkillers,drugVitamins,resourceRepairKit,meleeToolAxeT2SteelAxe,modArmorHelmetLight',
            Create_item_count = '1,5,4,2,2,2,1-2,1',
            Random_item = 'tier04Perception,tier04Strength,tier04Fortitude,tier04Agility,tier04Intellect',
            Random_item_count = '1,1,1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05Lumberjack01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorLumberjackHelmet,armorLumberjackOutfit,armorLumberjackGloves,armorLumberjackBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05Preacher01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorPreacherHelmet,armorPreacherOutfit,armorPreacherGloves,armorPreacherBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05Rogue01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorRogueHelmet,armorRogueOutfit,armorRogueGloves,armorRogueBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05Athletic01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorAthleticHelmet,armorAthleticOutfit,armorAthleticGloves,armorAthleticBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05Enforcer01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorEnforcerHelmet,armorEnforcerOutfit,armorEnforcerGloves,armorEnforcerBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05Farmer01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorFarmerHelmet,armorFarmerOutfit,armorFarmerGloves,armorFarmerBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05Biker01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorBikerHelmet,armorBikerOutfit,armorBikerGloves,armorBikerBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05Scavenger01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorScavengerHelmet,armorScavengerOutfit,armorScavengerGloves,armorScavengerBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05Ranger01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorRangerHelmet,armorRangerOutfit,armorRangerGloves,armorRangerBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05Commando01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorCommandoHelmet,armorCommandoOutfit,armorCommandoGloves,armorCommandoBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05Assassin01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorAssassinHelmet,armorAssassinOutfit,armorAssassinGloves,armorAssassinBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05Miner01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorMinerHelmet,armorMinerOutfit,armorMinerGloves,armorMinerBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05Nomad01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorNomadHelmet,armorNomadOutfit,armorNomadGloves,armorNomadBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05Nerd01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorNerdHelmet,armorNerdOutfit,armorNerdGloves,armorNerdBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05Raider01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'armorRaiderHelmet,armorRaiderOutfit,armorRaiderGloves,armorRaiderBoots',
            Create_item_count = '4-5,4-5,4-5,4-5',
        },
    },
})

ReplaceItem('tier05LightPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Preacher01,tier05Rogue01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05MediumPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Scavenger01,tier05Ranger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05HeavyPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Raider01,tier05Nomad01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05PerceptionArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05LightPerception01,tier05MediumPerception01,tier05HeavyPerception01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05LightStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Lumberjack01,tier05Athletic01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05MediumStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Farmer01,tier05Commando01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05HeavyStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Miner01,tier05Nomad01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05StrengthArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05LightStrength01,tier05MediumStrength01,tier05HeavyStrength01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05LightFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Preacher01,tier05Enforcer01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05MediumFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Farmer01,tier05Commando01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05HeavyFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Nomad01,tier05Nerd01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05FortitudeArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05LightFortitude01,tier05MediumFortitude01,tier05HeavyFortitude01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05LightAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Rogue01,tier05Athletic01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05MediumAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Assassin01,tier05Ranger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05HeavyAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Raider01,tier05Nerd01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05AgilityArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05LightAgility01,tier05MediumAgility01,tier05HeavyAgility01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05LightIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Lumberjack01,tier05Enforcer01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05MediumIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Biker01,tier05Scavenger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05HeavyIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05Nerd01,tier05Miner01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05IntellectArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05LightIntellect01,tier05MediumIntellect01,tier05HeavyIntellect01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05PerceptionMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'meleeWpnSpearT3SteelSpear',
            Create_item_count = '3-5',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeTemperedBlade,modMeleeDiamondTip,modMeleeWeightedHead,modMeleeSerratedBlade,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05PerceptionRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'ammo762mmBulletBall,gunRifleT3SniperRifle',
            Create_item_count = '450,3-5',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunBipod,modGunRetractingStock,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunScopeSmall,modGunScopeMedium,modGunScopeLarge,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05PerceptionWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'ammoArrowSteelAP,gunBowT3CompoundBow,tier05PerceptionMelee,tier05PerceptionRanged',
            Create_item_count = '100,1-2,1,1',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05StrengthMelee01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'meleeWpnClubT3SteelClub',
            Create_item_count = '3-5',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeWeightedHead,modGunMeleeTheHunter,modGunMeleeRadRemover,modMeleeClubBarbedWire,modMeleeClubMetalSpikes,modMeleeClubMetalChain',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05StrengthMelee02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'meleeWpnSledgeT3SteelSledgehammer',
            Create_item_count = '3-5',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeWeightedHead,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05StrengthRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'gunShotgunT3AutoShotgun',
            Create_item_count = '3-5',
            Random_item = 'modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunRetractingStock,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunDrumMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunLaserSight,modGunReflexSight,modGunChoke,modGunDuckbill,modShotgunSawedOffBarrel',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05StrengthWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'ammoShotgunShell,ammoArrowSteelAP,gunBowT3CompoundBow,tier05StrengthMelee01,tier05StrengthMelee02,tier05StrengthRanged',
            Create_item_count = '300,100,1-2,1,1,1',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05FortitudeMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'meleeWpnKnucklesT3SteelKnuckles',
            Create_item_count = '3-5',
            Random_item = 'modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeTemperedBlade,modMeleeDiamondTip,modMeleeWeightedHead,modMeleeSerratedBlade,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05FortitudeRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'gunMGT3M60',
            Create_item_count = '3-5',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunBipod,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunDrumMagazineExtender,modGunFlashlight,modGunScopeSmall,modGunScopeMedium,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05FortitudeWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'ammo762mmBulletBall,ammoArrowSteelAP,gunBowT3CompoundBow,tier05FortitudeMelee,tier05FortitudeRanged',
            Create_item_count = '450,100,1-2,1,1',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05AgilityMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'meleeWpnBladeT3Machete',
            Create_item_count = '3-5',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeTemperedBlade,modMeleeDiamondTip,modMeleeSerratedBlade,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05AgilityRanged01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'ammo9mmBulletBall,gunHandgunT3SMG5',
            Create_item_count = '450,3-5',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunDrumMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunScopeSmall,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05AgilityRanged02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'ammo44MagnumBulletBall,gunHandgunT3DesertVulture',
            Create_item_count = '300,1-2',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunScopeSmall,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05AgilityRanged03', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'ammoArrowSteelAP,gunBowT3CompoundBow',
            Create_item_count = '100,3-5',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05AgilityRanged04', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'ammoCrossbowBoltSteelAP,gunBowT3CompoundCrossbow',
            Create_item_count = '100,1-2',
            Random_item = 'modGunBowPolymerString,modMeleeStructuralBrace,modGunForegrip,modGunBipod,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunFlashlight,modGunScopeSmall,modGunScopeMedium,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05AgilityRangedA', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05AgilityRanged01,tier05AgilityRanged02',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05AgilityRangedB', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier05AgilityRanged03,tier05AgilityRanged04',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier05AgilityRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'tier05AgilityRangedA,tier05AgilityRangedB',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier05AgilityWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'tier05AgilityMelee,tier05AgilityRanged',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier05IntellectMelee01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'meleeWpnBatonT2StunBaton',
            Create_item_count = '3-5',
            Random_item = 'modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeWeightedHead,modGunMeleeTheHunter,modGunMeleeRadRemover,modMeleeStunBatonRepulsor',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05IntellectMelee02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'gunBotT1JunkSledge',
            Create_item_count = '3-5',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeWeightedHead,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05IntellectMelee03', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'gunBotT2JunkTurret',
            Create_item_count = '3-5',
            Random_item = 'modGunMuzzleBrake,modGunBarrelExtender,modGunForegrip,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunDrumMagazineExtender,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunChoke,modGunDuckbill',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05IntellectMelee04', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'gunBotT3JunkDrone',
            Create_item_count = '3-5',
            Random_item = 'modRoboticDroneArmorPlatingMod,modRoboticDroneCargoMod,modRoboticDroneMedicMod,modRoboticDroneMoraleBoosterMod,modRoboticDroneHeadlampMod',
            Random_item_count = '1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05IntellectMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'tier05IntellectMelee01,tier05IntellectMelee02,tier05IntellectMelee03,tier05IntellectMelee04',
            Create_item_count = '1,1,1,1',
        },
    },
})

ReplaceItem('tier05IntellectRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'gunHandgunT1Pistol',
            Create_item_count = '3-5',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunCrippleEm,modGunMeleeTheHunter,modGunMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunScopeSmall,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05IntellectWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'ammo9mmBulletBall,ammoArrowSteelAP,ammoJunkTurretRegular,gunBowT3CompoundBow,tier05IntellectMelee,tier05IntellectRanged',
            Create_item_count = '450,100,1000,1-2,1,1',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier05Perception', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'tier05PerceptionArmor,tier05PerceptionWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier05Strength', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'tier05StrengthArmor,tier05StrengthWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier05Fortitude', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'tier05FortitudeArmor,tier05FortitudeWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier05Agility', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'tier05AgilityArmor,tier05AgilityWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier05Intellect', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'tier05IntellectArmor,tier05IntellectWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier05Loadout', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = '1A1DE7',
        Action0 = {
            Create_item = 'giveXP_T5_admin,medicalFirstAidBandage,medicalBandage,drugPainkillers,drugVitamins,resourceRepairKit,meleeToolAxeT2SteelAxe,modArmorHelmetLight,modArmorTripleStoragePocket',
            Create_item_count = '1,5,5,2,2,2,3-5,1,4',
            Random_item = 'tier05Perception,tier05Strength,tier05Fortitude,tier05Agility,tier05Intellect',
            Random_item_count = '1,1,1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06Lumberjack01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorLumberjackHelmet,armorLumberjackOutfit,armorLumberjackGloves,armorLumberjackBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06Preacher01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorPreacherHelmet,armorPreacherOutfit,armorPreacherGloves,armorPreacherBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06Rogue01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorRogueHelmet,armorRogueOutfit,armorRogueGloves,armorRogueBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06Athletic01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorAthleticHelmet,armorAthleticOutfit,armorAthleticGloves,armorAthleticBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06Enforcer01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorEnforcerHelmet,armorEnforcerOutfit,armorEnforcerGloves,armorEnforcerBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06Farmer01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorFarmerHelmet,armorFarmerOutfit,armorFarmerGloves,armorFarmerBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06Biker01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorBikerHelmet,armorBikerOutfit,armorBikerGloves,armorBikerBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06Scavenger01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorScavengerHelmet,armorScavengerOutfit,armorScavengerGloves,armorScavengerBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06Ranger01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorRangerHelmet,armorRangerOutfit,armorRangerGloves,armorRangerBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06Commando01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorCommandoHelmet,armorCommandoOutfit,armorCommandoGloves,armorCommandoBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06Assassin01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorAssassinHelmet,armorAssassinOutfit,armorAssassinGloves,armorAssassinBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06Miner01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorMinerHelmet,armorMinerOutfit,armorMinerGloves,armorMinerBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06Nomad01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorNomadHelmet,armorNomadOutfit,armorNomadGloves,armorNomadBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06Nerd01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorNerdHelmet,armorNerdOutfit,armorNerdGloves,armorNerdBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06Raider01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'armorRaiderHelmet,armorRaiderOutfit,armorRaiderGloves,armorRaiderBoots',
            Create_item_count = '6,6,6,6',
        },
    },
})

ReplaceItem('tier06LightPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Preacher01,tier06Rogue01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06MediumPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Scavenger01,tier06Ranger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06HeavyPerception01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Raider01,tier06Nomad01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06PerceptionArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06LightPerception01,tier06MediumPerception01,tier06HeavyPerception01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06LightStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Lumberjack01,tier06Athletic01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06MediumStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Farmer01,tier06Commando01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06HeavyStrength01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Miner01,tier06Nomad01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06StrengthArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06LightStrength01,tier06MediumStrength01,tier06HeavyStrength01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06LightFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Preacher01,tier06Enforcer01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06MediumFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Farmer01,tier06Commando01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06HeavyFortitude01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Nomad01,tier06Nerd01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06FortitudeArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06LightFortitude01,tier06MediumFortitude01,tier06HeavyFortitude01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06LightAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Rogue01,tier06Athletic01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06MediumAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Assassin01,tier06Ranger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06HeavyAgility01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Raider01,tier06Nerd01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06AgilityArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06LightAgility01,tier06MediumAgility01,tier06HeavyAgility01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06LightIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Lumberjack01,tier06Enforcer01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06MediumIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Biker01,tier06Scavenger01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06HeavyIntellect01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06Nerd01,tier06Miner01',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06IntellectArmor', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06LightIntellect01,tier06MediumIntellect01,tier06HeavyIntellect01',
            Random_item_count = '1,1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06PerceptionMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'meleeWpnSpearT3SteelSpear',
            Create_item_count = '6',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeTemperedBlade,modMeleeDiamondTip,modMeleeWeightedHead,modMeleeSerratedBlade,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06PerceptionRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'ammo762mmBulletBall,gunRifleT3SniperRifle',
            Create_item_count = '450,6',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunBipod,modGunRetractingStock,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunScopeSmall,modGunScopeMedium,modGunScopeLarge,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06PerceptionWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'ammo762mmBulletBall,ammoArrowSteelAP,gunBowT3CompoundBow,tier06PerceptionMelee,tier06PerceptionRanged',
            Create_item_count = '1200,150,6,1,1',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06StrengthMelee01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'meleeWpnClubT3SteelClub',
            Create_item_count = '6',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeWeightedHead,modGunMeleeTheHunter,modGunMeleeRadRemover,modMeleeClubBarbedWire,modMeleeClubMetalSpikes,modMeleeClubMetalChain',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06StrengthMelee02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'meleeWpnSledgeT3SteelSledgehammer',
            Create_item_count = '6',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeWeightedHead,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06StrengthRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'gunShotgunT3AutoShotgun',
            Create_item_count = '6',
            Random_item = 'modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunRetractingStock,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunDrumMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunLaserSight,modGunReflexSight,modGunChoke,modGunDuckbill,modShotgunSawedOffBarrel',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06StrengthWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'ammoShotgunShell,ammoArrowSteelAP,gunBowT3CompoundBow,tier06StrengthMelee01,tier06StrengthMelee02,tier06StrengthRanged',
            Create_item_count = '1200,150,6,1,1,1',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06FortitudeMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'meleeWpnKnucklesT3SteelKnuckles',
            Create_item_count = '6',
            Random_item = 'modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeTemperedBlade,modMeleeDiamondTip,modMeleeWeightedHead,modMeleeSerratedBlade,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06FortitudeRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'gunMGT3M60',
            Create_item_count = '6',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunBipod,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunDrumMagazineExtender,modGunFlashlight,modGunScopeSmall,modGunScopeMedium,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06FortitudeWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'ammo762mmBulletBall,ammoArrowSteelAP,gunBowT3CompoundBow,tier06FortitudeMelee,tier06FortitudeRanged',
            Create_item_count = '1200,150,6,1,1',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06AgilityMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'meleeWpnBladeT3Machete',
            Create_item_count = '6',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeTemperedBlade,modMeleeDiamondTip,modMeleeSerratedBlade,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06AgilityRanged01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'ammo9mmBulletBall,gunHandgunT3SMG5',
            Create_item_count = '1200,6',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunForegrip,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunDrumMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunScopeSmall,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06AgilityRanged02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'ammo44MagnumBulletBall,gunHandgunT3DesertVulture',
            Create_item_count = '1200,6',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunScopeSmall,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06AgilityRanged03', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'ammoArrowSteelAP,gunBowT3CompoundBow',
            Create_item_count = '150,6',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06AgilityRanged04', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'ammoCrossbowBoltSteelAP,gunBowT3CompoundCrossbow',
            Create_item_count = '150,6',
            Random_item = 'modGunBowPolymerString,modMeleeStructuralBrace,modGunForegrip,modGunBipod,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunFlashlight,modGunScopeSmall,modGunScopeMedium,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06AgilityRangedA', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06AgilityRanged01,tier06AgilityRanged02',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06AgilityRangedB', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'tier06AgilityRanged03,tier06AgilityRanged04',
            Random_item_count = '1,1',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06AgilityRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'tier06AgilityRangedA,tier06AgilityRangedB',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier06AgilityWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'tier06AgilityMelee,tier06AgilityRanged',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier06IntellectMelee01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'meleeWpnBatonT2StunBaton',
            Create_item_count = '6',
            Random_item = 'modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeWeightedHead,modGunMeleeTheHunter,modGunMeleeRadRemover,modMeleeStunBatonRepulsor',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06IntellectMelee02', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'gunBotT1JunkSledge',
            Create_item_count = '6',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeWeightedHead,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06IntellectMelee03', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'gunBotT2JunkTurret',
            Create_item_count = '6',
            Random_item = 'modGunMuzzleBrake,modGunBarrelExtender,modGunForegrip,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover,modGunMagazineExtender,modGunDrumMagazineExtender,modGunTriggerGroupBurst3,modGunTriggerGroupAutomatic,modGunChoke,modGunDuckbill',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06IntellectMelee04', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'gunBotT3JunkDrone',
            Create_item_count = '6',
            Random_item = 'modRoboticDroneArmorPlatingMod,modRoboticDroneCargoMod,modRoboticDroneMedicMod,modRoboticDroneMoraleBoosterMod,modRoboticDroneHeadlampMod',
            Random_item_count = '1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06IntellectMelee', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'tier06IntellectMelee01,tier06IntellectMelee02,tier06IntellectMelee03,tier06IntellectMelee04',
            Create_item_count = '1,1,1,1',
        },
    },
})

ReplaceItem('tier06IntellectRanged', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'gunHandgunT1Pistol',
            Create_item_count = '6',
            Random_item = 'modGunMuzzleBrake,modGunSoundSuppressorSilencer,modGunBarrelExtender,modGunCrippleEm,modGunMeleeTheHunter,modGunMagazineExtender,modGunFlashlight,modGunTriggerGroupSemi,modGunTriggerGroupBurst3,modGunScopeSmall,modGunLaserSight,modGunReflexSight',
            Random_item_count = '1,1,1,1,1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06IntellectWeapons', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'ammo9mmBulletBall,ammoArrowSteelAP,ammoJunkTurretRegular,gunBowT3CompoundBow,tier06IntellectMelee,tier06IntellectRanged',
            Create_item_count = '1200,150,2000,6,1,1',
            Random_item = 'modGunBowArrowRest,modGunBowPolymerString,modMeleeErgonomicGrip,modMeleeStructuralBrace,modGunCrippleEm,modGunMeleeTheHunter,modGunMeleeRadRemover',
            Random_item_count = '1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06ToolMods', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'modMeleeClubBurningShaft,modMeleeStructuralBrace,modMeleeFortifyingGrip,modMeleeErgonomicGrip,modMeleeTemperedBlade,modMeleeDiamondTip,modMeleeGraveDigger,modMeleeWoodSplitter,modMeleeBunkerBuster,modMeleeIronBreaker',
            Random_item_count = '1,1,1,1,1,1,1,1',
            Random_count = '4',
            Unique_random_only = 'true',
        },
    },
})

ReplaceItem('tier06Throwables01', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'resourcePaper',
            Create_item_count = '0',
            Random_item = 'thrownAmmoMolotovCocktail,thrownGrenade',
            Random_item_count = '20,25',
            Random_count = '1',
        },
    },
})

ReplaceItem('tier06Perception', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'tier06PerceptionArmor,tier06PerceptionWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier06Strength', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'tier06StrengthArmor,tier06StrengthWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier06Fortitude', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'tier06FortitudeArmor,tier06FortitudeWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier06Agility', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'tier06AgilityArmor,tier06AgilityWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier06Intellect', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'None',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'tier06IntellectArmor,tier06IntellectWeapons',
            Create_item_count = '1,1',
        },
    },
})

ReplaceItem('tier06Loadout', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'mineCandyTin',
        CustomIconTint = 'A42ACC',
        Action0 = {
            Create_item = 'giveXP_T6_admin,foodMeatStew,medicalFirstAidKit,medicalFirstAidKit,drugPainkillers,drugVitamins,medicalPlasterCast,resourceRepairKit,meleeToolAxeT2SteelAxe,modArmorBandolier,modArmorHelmetLight,modArmorTripleStoragePocket,tier06Throwables01',
            Create_item_count = '1,10,5,5,5,5,5,5,6,1,1,4,1',
            Random_item = 'tier06Perception,tier06Strength,tier06Fortitude,tier06Agility,tier06Intellect',
            Random_item_count = '1,1,1,1,1',
            Random_count = '1',
        },
    },
})
