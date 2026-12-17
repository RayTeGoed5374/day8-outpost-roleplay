ReplaceItem('adminQuestTicketMaster', {
    properties = {
        CreativeMode = 'None',
        DescriptionKey = 'adminQuestTicketDesc',
        HoldType = '21',
        Meshfile = '@:Other/Items/Misc/bookPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mpaper',
        CustomIcon = 'adminQuestTicketMaster',
        Stacknumber = '10',
        EconomicValue = '1600',
        SellableToTrader = 'false',
        Action0 = {
            Class = 'Quest',
            QuestGiven = 'q_basicSurvival',
            Delay = '0.5',
            UseAnimation = 'false',
        },
        Weight = '2',
        Group = 'Special Items',
    },
})

ReplaceItem('adminT1QuestTicket', {
    extends = 'adminQuestTicketMaster',
    properties = {
        CreativeMode = 'Dev',
        CustomIconTint = '9C8867',
        Action0 = {
            QuestGiven = 'tier1_test_turnin',
        },
    },
})

ReplaceItem('adminT2QuestTicket', {
    extends = 'adminQuestTicketMaster',
    properties = {
        CreativeMode = 'Dev',
        CustomIconTint = 'CF7F29',
        Action0 = {
            QuestGiven = 'tier2_test_turnin',
        },
    },
})

ReplaceItem('adminT3QuestTicket', {
    extends = 'adminQuestTicketMaster',
    properties = {
        CreativeMode = 'Dev',
        CustomIconTint = 'A2A41B',
        Action0 = {
            QuestGiven = 'tier3_test_turnin',
        },
    },
})

ReplaceItem('adminT4QuestTicket', {
    extends = 'adminQuestTicketMaster',
    properties = {
        CreativeMode = 'Dev',
        CustomIconTint = '42C234',
        Action0 = {
            QuestGiven = 'tier4_test_turnin',
        },
    },
})

ReplaceItem('adminT5QuestTicket', {
    extends = 'adminQuestTicketMaster',
    properties = {
        CreativeMode = 'Dev',
        CustomIconTint = '315DCE',
        Action0 = {
            QuestGiven = 'tier5_test_turnin',
        },
    },
})

ReplaceItem('adminT6QuestTicket', {
    extends = 'adminQuestTicketMaster',
    properties = {
        CreativeMode = 'Dev',
        CustomIconTint = 'A42ACC',
        Action0 = {
            QuestGiven = 'tier6_test_turnin',
        },
    },
})

ReplaceItem('adminPerkBook', {
    extends = 'masterSkillMagazine',
    tags = 'admin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'bookLuckyLooterDukes',
        CustomIconTint = 'FF00FF',
        DescriptionKey = 'adminPerkBookDesc',
        Stacknumber = '20',
        Action0 = {
            Sound_start = 'read_skillbook_final',
            Sound_in_head = 'true',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacHeat', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacAxes', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacSpeed', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacMolotov', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacPrevention', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacHarvest', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacEquipment', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerStealthDamage', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerSilentNight', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerBlades', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerThiefAdrenaline', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerArchery', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerTwilightThief', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerSlumberParty', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterDukes', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterAmmunition', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterBrass', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterLead', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterBooks', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterFood', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterMedical', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerDamage', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerApparel', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerPunks', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerIntimidation', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerAPAmmo', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerHPAmmo', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerCriminalPursuit', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpBigHits', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpStealingBases', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpSlowPitch', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpKnockdown', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpMaintenance', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpFoulBalls', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpMetalChain', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaKnockdown', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaDegradation', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaCrippledMorale', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaPulverizingFinishers', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaSavageReaper', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaConcussiveStrike', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaArmorCrusher', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistSafes', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistGems', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistGoldRush', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistClaimed', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistAdrenalineFall', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistSprintSneak', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistMotionDetection', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresHoney', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresCoffins', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresAcid', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresWater', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresDoors', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresCloth', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresSinks', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNeedleAndThreadWinterWear', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNeedleAndThreadLegwear', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNeedleAndThreadFootwear', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNeedleAndThreadDesertWear', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNeedleAndThreadDusters', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNeedleAndThreadPufferCoats', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNeedleAndThreadPockets', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNeedleAndThreadComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalBears', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalWolves', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalCoyotes', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalMountainLions', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalDeer', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalVultures', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalSelfDefense', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningLuckyStrike', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningDiamondTools', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningCoffee', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningBlackStrap', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningPallets', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningAvalanche', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningDamage', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersArrowRecovery', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersExplodingBolts', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersCripplingShot', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersAPAmmo', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersFlamingArrows', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersForestGuide', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersKnockdown', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteTakeAim', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteSwissKnees', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteSteadyHand', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteMaintenance', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteHPAmmo', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteAPAmmo', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteDamage', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahDamage', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahBreachingSlugs', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahLimbShot', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahSlugs', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahMaintenance', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahMagazine', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahPartyStarter', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperDamage', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperCripplingShot', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperHeadShot', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperReload', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperControlledBreathing', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperAPAmmo', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperHPAmmo', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsDamage', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsUncontrolledBurst', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsMaintenance', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsDrumMag', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsRecoil', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsRagdoll', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsMachineGuns', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatLanding', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatCigar', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatSneaking', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatJumping', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatLandMines', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatAdrenalineRush', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatRoomClearing', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatComplete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie1Damage', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie2Maintenance', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie3APAmmo', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie4Shells', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie5Repulsor', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie6BatonCharge', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie7Hydraulics', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie8Complete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling1BasicMoves', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling2DropABomb', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling3KillerInstinct', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling4FinishingMoves', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling5AdrenalineHealing', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling6RageMode', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling7BoozedUp', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling8Complete', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter1Damage', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter2Maintenance', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter3Bleed', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter4KillMove', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter5RapidStrike', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter6PenetratingShaft', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter7QuickStrike', level = '-1', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter8Complete', level = '-1', show_message = 'false' },
        },
    },
})

ReplaceItem('adminSkillMagazine', {
    extends = 'masterSkillMagazine',
    tags = 'admin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'bookTechPlanet',
        CustomIconTint = 'FF00FF',
        DescriptionKey = 'adminSkillMagazineDesc',
        SoundPickup = 'magazine_grab',
        SoundPlace = 'magazine_place',
        Action0 = {
            Sound_start = 'read_skillbook_final',
            Sound_in_head = 'true',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingHarvestingTools', level = '100', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingRepairTools', level = '50', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingSalvageTools', level = '75', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingKnuckles', level = '75', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingBlades', level = '75', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingClubs', level = '75', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingSledgehammers', level = '75', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingBows', level = '100', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingSpears', level = '75', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingHandguns', level = '100', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingShotguns', level = '100', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingRifles', level = '100', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingMachineGuns', level = '100', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingExplosives', level = '100', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingRobotics', level = '100', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingArmor', level = '100', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingMedical', level = '75', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingFood', level = '100', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingSeeds', level = '20', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingElectrician', level = '100', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingTraps', level = '75', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingWorkstations', level = '75', show_message = 'false' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddProgressionLevel', progression_name = 'craftingVehicles', level = '100', show_message = 'false' },
        },
    },
})

ReplaceItem('adminModSchematic', {
    extends = 'masterSkillMagazine',
    tags = 'admin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'modRoboticDroneMoraleBoosterMod',
        CustomIconTint = 'FF00FF',
        DescriptionKey = 'adminModSchematicDesc',
        Action0 = {
            Sound_start = 'read_skillbook_final',
            Sound_in_head = 'true',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunBarrelExtender', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunMuzzleBrake', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunSoundSuppressorSilencer', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunLaserSight', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunFlashlight', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunScopeSmall', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunScopeMedium', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunScopeLarge', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunReflexSight', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunTriggerGroupSemi', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunTriggerGroupBurst3', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunTriggerGroupAutomatic', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunBipod', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunForegrip', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunRetractingStock', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunFoldingStock', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modShotgunSawedOffBarrel', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunDuckbill', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunChoke', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunMagazineExtender', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunCrippleEm', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunBowPolymerString', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunBowArrowRest', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunMeleeTheHunter', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modGunMeleeRadRemover', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeTemperedBlade', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeSerratedBlade', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeWeightedHead', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeStructuralBrace', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeErgonomicGrip', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeFortifyingGrip', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeClubBarbedWire', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeClubMetalSpikes', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeClubBurningShaft', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeGraveDigger', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeBunkerBuster', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeIronBreaker', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modMeleeWoodSplitter', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modFuelTankSmall', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modFuelTankLarge', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorBandolier', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorImprovedFittings', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorCustomizedFittings', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorPlatingBasic', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorPlatingReinforced', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorStoragePocket', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorDoubleStoragePocket', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorTripleStoragePocket', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorQuadStoragePocket', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorMuffledConnectors', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorAdvancedMuffledConnectors', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorImpactBracing', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorWaterPurifier', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modArmorHelmetLight', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehicleFuelSaver', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehicleOffRoadHeadlights', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehicleSuperCharger', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehicleExpandedSeat', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehicleReserveFuelTank', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehicleArmor', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehiclePlow', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modVehicleStorage', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modRoboticDroneArmorPlatingMod', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modRoboticDroneCargoMod', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modRoboticDroneMoraleBoosterMod', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modRoboticDroneHeadlampMod', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modRoboticDroneMedicMod', operation = 'set', value = '1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'modRoboticDroneStunWeaponMod', operation = 'set', value = '1' },
        },
    },
})

ReplaceItem('adminPrimitiveQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorPrimitiveHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorPrimitiveHelmet,armorPrimitiveHelmet,armorPrimitiveHelmet,armorPrimitiveHelmet,armorPrimitiveHelmet,armorPrimitiveHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorPrimitiveOutfit,armorPrimitiveOutfit,armorPrimitiveOutfit,armorPrimitiveOutfit,armorPrimitiveOutfit,armorPrimitiveOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorPrimitiveGloves,armorPrimitiveGloves,armorPrimitiveGloves,armorPrimitiveGloves,armorPrimitiveGloves,armorPrimitiveGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorPrimitiveBoots,armorPrimitiveBoots,armorPrimitiveBoots,armorPrimitiveBoots,armorPrimitiveBoots,armorPrimitiveBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminLumberjackQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorLumberjackHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorLumberjackHelmet,armorLumberjackHelmet,armorLumberjackHelmet,armorLumberjackHelmet,armorLumberjackHelmet,armorLumberjackHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorLumberjackOutfit,armorLumberjackOutfit,armorLumberjackOutfit,armorLumberjackOutfit,armorLumberjackOutfit,armorLumberjackOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorLumberjackGloves,armorLumberjackGloves,armorLumberjackGloves,armorLumberjackGloves,armorLumberjackGloves,armorLumberjackGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorLumberjackBoots,armorLumberjackBoots,armorLumberjackBoots,armorLumberjackBoots,armorLumberjackBoots,armorLumberjackBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminPreacherQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorPreacherHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorPreacherHelmet,armorPreacherHelmet,armorPreacherHelmet,armorPreacherHelmet,armorPreacherHelmet,armorPreacherHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorPreacherOutfit,armorPreacherOutfit,armorPreacherOutfit,armorPreacherOutfit,armorPreacherOutfit,armorPreacherOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorPreacherGloves,armorPreacherGloves,armorPreacherGloves,armorPreacherGloves,armorPreacherGloves,armorPreacherGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorPreacherBoots,armorPreacherBoots,armorPreacherBoots,armorPreacherBoots,armorPreacherBoots,armorPreacherBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminRogueQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorRogueHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorRogueHelmet,armorRogueHelmet,armorRogueHelmet,armorRogueHelmet,armorRogueHelmet,armorRogueHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorRogueOutfit,armorRogueOutfit,armorRogueOutfit,armorRogueOutfit,armorRogueOutfit,armorRogueOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorRogueGloves,armorRogueGloves,armorRogueGloves,armorRogueGloves,armorRogueGloves,armorRogueGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorRogueBoots,armorRogueBoots,armorRogueBoots,armorRogueBoots,armorRogueBoots,armorRogueBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminAthleticQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorAthleticHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorAthleticHelmet,armorAthleticHelmet,armorAthleticHelmet,armorAthleticHelmet,armorAthleticHelmet,armorAthleticHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorAthleticOutfit,armorAthleticOutfit,armorAthleticOutfit,armorAthleticOutfit,armorAthleticOutfit,armorAthleticOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorAthleticGloves,armorAthleticGloves,armorAthleticGloves,armorAthleticGloves,armorAthleticGloves,armorAthleticGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorAthleticBoots,armorAthleticBoots,armorAthleticBoots,armorAthleticBoots,armorAthleticBoots,armorAthleticBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminEnforcerQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorEnforcerHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorEnforcerHelmet,armorEnforcerHelmet,armorEnforcerHelmet,armorEnforcerHelmet,armorEnforcerHelmet,armorEnforcerHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorEnforcerOutfit,armorEnforcerOutfit,armorEnforcerOutfit,armorEnforcerOutfit,armorEnforcerOutfit,armorEnforcerOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorEnforcerGloves,armorEnforcerGloves,armorEnforcerGloves,armorEnforcerGloves,armorEnforcerGloves,armorEnforcerGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorEnforcerBoots,armorEnforcerBoots,armorEnforcerBoots,armorEnforcerBoots,armorEnforcerBoots,armorEnforcerBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminFarmerQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorFarmerHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorFarmerHelmet,armorFarmerHelmet,armorFarmerHelmet,armorFarmerHelmet,armorFarmerHelmet,armorFarmerHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorFarmerOutfit,armorFarmerOutfit,armorFarmerOutfit,armorFarmerOutfit,armorFarmerOutfit,armorFarmerOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorFarmerGloves,armorFarmerGloves,armorFarmerGloves,armorFarmerGloves,armorFarmerGloves,armorFarmerGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorFarmerBoots,armorFarmerBoots,armorFarmerBoots,armorFarmerBoots,armorFarmerBoots,armorFarmerBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminBikerQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorBikerHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorBikerHelmet,armorBikerHelmet,armorBikerHelmet,armorBikerHelmet,armorBikerHelmet,armorBikerHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorBikerOutfit,armorBikerOutfit,armorBikerOutfit,armorBikerOutfit,armorBikerOutfit,armorBikerOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorBikerGloves,armorBikerGloves,armorBikerGloves,armorBikerGloves,armorBikerGloves,armorBikerGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorBikerBoots,armorBikerBoots,armorBikerBoots,armorBikerBoots,armorBikerBoots,armorBikerBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminScavengerQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorScavengerHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorScavengerHelmet,armorScavengerHelmet,armorScavengerHelmet,armorScavengerHelmet,armorScavengerHelmet,armorScavengerHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorScavengerOutfit,armorScavengerOutfit,armorScavengerOutfit,armorScavengerOutfit,armorScavengerOutfit,armorScavengerOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorScavengerGloves,armorScavengerGloves,armorScavengerGloves,armorScavengerGloves,armorScavengerGloves,armorScavengerGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorScavengerBoots,armorScavengerBoots,armorScavengerBoots,armorScavengerBoots,armorScavengerBoots,armorScavengerBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminRangerQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorRangerHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorRangerHelmet,armorRangerHelmet,armorRangerHelmet,armorRangerHelmet,armorRangerHelmet,armorRangerHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorRangerOutfit,armorRangerOutfit,armorRangerOutfit,armorRangerOutfit,armorRangerOutfit,armorRangerOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorRangerGloves,armorRangerGloves,armorRangerGloves,armorRangerGloves,armorRangerGloves,armorRangerGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorRangerBoots,armorRangerBoots,armorRangerBoots,armorRangerBoots,armorRangerBoots,armorRangerBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminCommandoQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorCommandoHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorCommandoHelmet,armorCommandoHelmet,armorCommandoHelmet,armorCommandoHelmet,armorCommandoHelmet,armorCommandoHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorCommandoOutfit,armorCommandoOutfit,armorCommandoOutfit,armorCommandoOutfit,armorCommandoOutfit,armorCommandoOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorCommandoGloves,armorCommandoGloves,armorCommandoGloves,armorCommandoGloves,armorCommandoGloves,armorCommandoGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorCommandoBoots,armorCommandoBoots,armorCommandoBoots,armorCommandoBoots,armorCommandoBoots,armorCommandoBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminAssassinQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorAssassinHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorAssassinHelmet,armorAssassinHelmet,armorAssassinHelmet,armorAssassinHelmet,armorAssassinHelmet,armorAssassinHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorAssassinOutfit,armorAssassinOutfit,armorAssassinOutfit,armorAssassinOutfit,armorAssassinOutfit,armorAssassinOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorAssassinGloves,armorAssassinGloves,armorAssassinGloves,armorAssassinGloves,armorAssassinGloves,armorAssassinGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorAssassinBoots,armorAssassinBoots,armorAssassinBoots,armorAssassinBoots,armorAssassinBoots,armorAssassinBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminMinerQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorMinerHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorMinerHelmet,armorMinerHelmet,armorMinerHelmet,armorMinerHelmet,armorMinerHelmet,armorMinerHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorMinerOutfit,armorMinerOutfit,armorMinerOutfit,armorMinerOutfit,armorMinerOutfit,armorMinerOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorMinerGloves,armorMinerGloves,armorMinerGloves,armorMinerGloves,armorMinerGloves,armorMinerGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorMinerBoots,armorMinerBoots,armorMinerBoots,armorMinerBoots,armorMinerBoots,armorMinerBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminNomadQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorNomadHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorNomadHelmet,armorNomadHelmet,armorNomadHelmet,armorNomadHelmet,armorNomadHelmet,armorNomadHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorNomadOutfit,armorNomadOutfit,armorNomadOutfit,armorNomadOutfit,armorNomadOutfit,armorNomadOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorNomadGloves,armorNomadGloves,armorNomadGloves,armorNomadGloves,armorNomadGloves,armorNomadGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorNomadBoots,armorNomadBoots,armorNomadBoots,armorNomadBoots,armorNomadBoots,armorNomadBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminNerdQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorNerdHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorNerdHelmet,armorNerdHelmet,armorNerdHelmet,armorNerdHelmet,armorNerdHelmet,armorNerdHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorNerdOutfit,armorNerdOutfit,armorNerdOutfit,armorNerdOutfit,armorNerdOutfit,armorNerdOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorNerdGloves,armorNerdGloves,armorNerdGloves,armorNerdGloves,armorNerdGloves,armorNerdGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorNerdBoots,armorNerdBoots,armorNerdBoots,armorNerdBoots,armorNerdBoots,armorNerdBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminRaiderQualityArmorBundle', {
    extends = 'noteTestersDelightAdmin',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorRaiderHelmet',
        CustomIconTint = 'FF00FF',
        Action0 = {
            Create_item = 'armorRaiderHelmet,armorRaiderHelmet,armorRaiderHelmet,armorRaiderHelmet,armorRaiderHelmet,armorRaiderHelmet,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorRaiderOutfit,armorRaiderOutfit,armorRaiderOutfit,armorRaiderOutfit,armorRaiderOutfit,armorRaiderOutfit,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorRaiderGloves,armorRaiderGloves,armorRaiderGloves,armorRaiderGloves,armorRaiderGloves,armorRaiderGloves,modArmorTripleStoragePocket,modArmorTripleStoragePocket,modArmorTripleStoragePocket,armorRaiderBoots,armorRaiderBoots,armorRaiderBoots,armorRaiderBoots,armorRaiderBoots,armorRaiderBoots',
            Create_item_count = '1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1,1,2,3,4,5,6,1,1,1',
        },
    },
})

ReplaceItem('adminGiveBuffInfection', {
    properties = {
        CreativeMode = 'Dev',
        DescriptionKey = 'adminGiveBuffDesc',
        CustomIcon = 'drinkJarGrandpasForgettingElixir',
        CustomIconTint = '255,0,0',
        TintColor = '255,0,0',
        HoldType = '3',
        ItemTypeIcon = 'computer',
        Meshfile = '@:Other/Items/Food/masonJarFPVFullPrefab.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mglass',
        Weight = '10',
        Stacknumber = '1',
        SellableToTrader = 'false',
        Group = 'Special Items',
        ShowQuality = 'false',
        Action0 = {
            Class = 'Eat',
            Consume = 'false',
            Delay = '4',
            Sound_start = 'player_drinking',
            UseAnimation = 'false',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'triggerInfection' },
        },
    },
})

ReplaceItem('adminGiveBuffAbrasion', {
    extends = 'adminGiveBuffInfection',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'medicalFirstAidKit',
        CustomIconTint = '100,255,100',
        TintColor = '100,255,100',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'triggerAbrasion' },
        },
    },
})

ReplaceItem('adminGiveBuffAbrasion1800', {
    extends = 'adminGiveBuffInfection',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'medicalFirstAidKit',
        CustomIconTint = '255,255,100',
        TintColor = '255,255,100',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'triggerAbrasion' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'abrasionZombieHit', operation = 'set', value = '1800' },
        },
    },
})

ReplaceItem('adminGiveBuffAbrasion2400', {
    extends = 'adminGiveBuffInfection',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'medicalFirstAidKit',
        CustomIconTint = '255,150,0',
        TintColor = '255,190,100',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'triggerAbrasion' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'abrasionZombieHit', operation = 'set', value = '2400' },
        },
    },
})

ReplaceItem('adminGiveBuffAbrasion3200', {
    extends = 'adminGiveBuffInfection',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'medicalFirstAidKit',
        CustomIconTint = '255,0,0',
        TintColor = '255,0,0',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'triggerAbrasion' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'ModifyCVar', cvar = 'abrasionZombieHit', operation = 'set', value = '3200' },
        },
    },
})

ReplaceItem('adminGiveBuffFatigued', {
    extends = 'adminGiveBuffInfection',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'drinkJarGrandpasForgettingElixir',
        CustomIconTint = '255,255,0',
        TintColor = '255,255,0',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'triggerFatigued' },
        },
    },
})

ReplaceItem('adminGiveBuffLaceration', {
    extends = 'adminGiveBuffInfection',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'drinkJarGrandpasForgettingElixir',
        CustomIconTint = '0,255,0',
        TintColor = '0,255,0',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'triggerLaceration' },
        },
    },
})

ReplaceItem('adminGiveBuffConcussion', {
    extends = 'adminGiveBuffInfection',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'drinkJarGrandpasForgettingElixir',
        CustomIconTint = '0,0,255',
        TintColor = '0,0,255',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'triggerConcussion' },
        },
    },
})

ReplaceItem('adminGiveBuffDysentery', {
    extends = 'adminGiveBuffInfection',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'drinkJarGrandpasForgettingElixir',
        CustomIconTint = '102,0,255',
        TintColor = '102,0,255',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'buffDysenteryCatchDrink' },
        },
    },
})

ReplaceItem('adminGiveBuffSprainedLeg', {
    extends = 'adminGiveBuffInfection',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorAssassinBoots',
        CustomIconTint = '255,153,0',
        TintColor = '255,153,0',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'triggerSprainedLeg' },
        },
    },
})

ReplaceItem('adminGiveBuffBrokenLeg', {
    extends = 'adminGiveBuffInfection',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorAssassinBoots',
        CustomIconTint = '255,0,0',
        TintColor = '255,0,0',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'triggerBrokenLeg' },
        },
    },
})

ReplaceItem('adminGiveBuffSprainedArm', {
    extends = 'adminGiveBuffInfection',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorAssassinGloves',
        CustomIconTint = '255,153,0',
        TintColor = '255,153,0',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'triggerSprainedArm' },
        },
    },
})

ReplaceItem('adminGiveBuffBrokenArm', {
    extends = 'adminGiveBuffInfection',
    properties = {
        CreativeMode = 'Dev',
        CustomIcon = 'armorAssassinGloves',
        CustomIconTint = '255,0,0',
        TintColor = '255,0,0',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'AddBuff', buff = 'triggerBrokenArm' },
        },
    },
})
