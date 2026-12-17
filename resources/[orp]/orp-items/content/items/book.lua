ReplaceItem('bookFiremansAlmanacHeat', {
    extends = 'schematicMaster',
    tags = 'books,firemansProb',
    properties = {
        CustomIcon = 'bookFiremansAlmanacHeat',
        DescriptionKey = 'perkFiremansAlmanacHeatLongDesc',
        Stacknumber = '20',
        EconomicValue = '500',
        Unlocks = 'perkFiremansAlmanacHeat',
        Group = 'Books,BooksOnly,TCReading',
        SoundPickup = 'book_grab',
        SoundPlace = 'book_place',
        Action0 = {
            Class = 'Eat',
            Delay = '1.0',
            Sound_start = 'read_skillbook',
        },
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkFiremansAlmanacHeat', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacHeat', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillFiremansAlmanac', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillFiremansAlmanac', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookFiremansAlmanacAxes', {
    extends = 'bookFiremansAlmanacHeat',
    properties = {
        DescriptionKey = 'perkFiremansAlmanacAxesLongDesc',
        Unlocks = 'perkFiremansAlmanacAxes',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkFiremansAlmanacAxes', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacAxes', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillFiremansAlmanac', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillFiremansAlmanac', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookFiremansAlmanacSpeed', {
    extends = 'bookFiremansAlmanacHeat',
    properties = {
        DescriptionKey = 'perkFiremansAlmanacSpeedLongDesc',
        Unlocks = 'perkFiremansAlmanacSpeed',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkFiremansAlmanacSpeed', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacSpeed', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillFiremansAlmanac', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillFiremansAlmanac', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookFiremansAlmanacMolotov', {
    extends = 'bookFiremansAlmanacHeat',
    properties = {
        DescriptionKey = 'perkFiremansAlmanacMolotovLongDesc',
        Unlocks = 'perkFiremansAlmanacMolotov',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkFiremansAlmanacMolotov', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacMolotov', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillFiremansAlmanac', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillFiremansAlmanac', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookFiremansAlmanacPrevention', {
    extends = 'bookFiremansAlmanacHeat',
    properties = {
        DescriptionKey = 'perkFiremansAlmanacPreventionLongDesc',
        Unlocks = 'perkFiremansAlmanacPrevention',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkFiremansAlmanacPrevention', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacPrevention', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillFiremansAlmanac', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillFiremansAlmanac', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookFiremansAlmanacHarvest', {
    extends = 'bookFiremansAlmanacHeat',
    properties = {
        DescriptionKey = 'perkFiremansAlmanacHarvestLongDesc',
        Unlocks = 'perkFiremansAlmanacHarvest',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkFiremansAlmanacHarvest', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacHarvest', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillFiremansAlmanac', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillFiremansAlmanac', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookFiremansAlmanacEquipment', {
    extends = 'bookFiremansAlmanacHeat',
    properties = {
        DescriptionKey = 'perkFiremansAlmanacEquipmentLongDesc',
        Unlocks = 'perkFiremansAlmanacEquipment',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkFiremansAlmanacEquipment', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacEquipment', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkFiremansAlmanacComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillFiremansAlmanac', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillFiremansAlmanac', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookNightStalkerStealthDamage', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,nightStalkerProb',
    properties = {
        CustomIcon = 'bookNightStalkerStealthDamage',
        DescriptionKey = 'perkNightStalkerStealthDamageLongDesc',
        Unlocks = 'perkNightStalkerStealthDamage',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkNightStalkerStealthDamage', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerStealthDamage', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillNightStalker', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillNightStalker', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookNightStalkerSilentNight', {
    extends = 'bookNightStalkerStealthDamage',
    properties = {
        DescriptionKey = 'perkNightStalkerSilentNightLongDesc',
        Unlocks = 'perkNightStalkerSilentNight',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkNightStalkerSilentNight', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerSilentNight', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillNightStalker', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillNightStalker', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookNightStalkerBlades', {
    extends = 'bookNightStalkerStealthDamage',
    properties = {
        DescriptionKey = 'perkNightStalkerBladesLongDesc',
        Unlocks = 'perkNightStalkerBlades',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkNightStalkerBlades', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerBlades', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillNightStalker', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillNightStalker', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookNightStalkerThiefAdrenaline', {
    extends = 'bookNightStalkerStealthDamage',
    properties = {
        DescriptionKey = 'perkNightStalkerThiefAdrenalineLongDesc',
        Unlocks = 'perkNightStalkerThiefAdrenaline',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkNightStalkerThiefAdrenaline', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerThiefAdrenaline', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillNightStalker', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillNightStalker', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookNightStalkerArchery', {
    extends = 'bookNightStalkerStealthDamage',
    properties = {
        DescriptionKey = 'perkNightStalkerArcheryLongDesc',
        Unlocks = 'perkNightStalkerArchery',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkNightStalkerArchery', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerArchery', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillNightStalker', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillNightStalker', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookNightStalkerTwilightThief', {
    extends = 'bookNightStalkerStealthDamage',
    properties = {
        DescriptionKey = 'perkNightStalkerTwilightThiefLongDesc',
        Unlocks = 'perkNightStalkerTwilightThief',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkNightStalkerTwilightThief', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerTwilightThief', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillNightStalker', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillNightStalker', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookNightStalkerSlumberParty', {
    extends = 'bookNightStalkerStealthDamage',
    properties = {
        DescriptionKey = 'perkNightStalkerSlumberPartyLongDesc',
        Unlocks = 'perkNightStalkerSlumberParty',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkNightStalkerSlumberParty', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerSlumberParty', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkNightStalkerComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillNightStalker', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillNightStalker', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookLuckyLooterDukes', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,luckyProb',
    properties = {
        CustomIcon = 'bookLuckyLooterDukes',
        DescriptionKey = 'perkLuckyLooterDukesLongDesc',
        Unlocks = 'perkLuckyLooterDukes',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkLuckyLooterDukes', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterDukes', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillLuckyLooter', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillLuckyLooter', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookLuckyLooterAmmunition', {
    extends = 'bookLuckyLooterDukes',
    properties = {
        DescriptionKey = 'perkLuckyLooterAmmoLongDesc',
        Unlocks = 'perkLuckyLooterAmmunition',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkLuckyLooterAmmunition', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterAmmunition', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillLuckyLooter', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillLuckyLooter', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookLuckyLooterBrass', {
    extends = 'bookLuckyLooterDukes',
    properties = {
        DescriptionKey = 'perkLuckyLooterBrassLongDesc',
        Unlocks = 'perkLuckyLooterBrass',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkLuckyLooterBrass', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterBrass', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillLuckyLooter', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillLuckyLooter', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookLuckyLooterLead', {
    extends = 'bookLuckyLooterDukes',
    properties = {
        DescriptionKey = 'perkLuckyLooterLeadLongDesc',
        Unlocks = 'perkLuckyLooterLead',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkLuckyLooterLead', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterLead', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillLuckyLooter', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillLuckyLooter', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookLuckyLooterBooks', {
    extends = 'bookLuckyLooterDukes',
    properties = {
        DescriptionKey = 'perkLuckyLooterBooksLongDesc',
        Unlocks = 'perkLuckyLooterBooks',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkLuckyLooterBooks', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterBooks', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillLuckyLooter', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillLuckyLooter', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookLuckyLooterFood', {
    extends = 'bookLuckyLooterDukes',
    properties = {
        DescriptionKey = 'perkLuckyLooterFoodLongDesc',
        Unlocks = 'perkLuckyLooterFood',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkLuckyLooterFood', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterFood', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillLuckyLooter', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillLuckyLooter', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookLuckyLooterMedical', {
    extends = 'bookLuckyLooterDukes',
    properties = {
        DescriptionKey = 'perkLuckyLooterMedicalLongDesc',
        Unlocks = 'perkLuckyLooterMedical',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkLuckyLooterMedical', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterMedical', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkLuckyLooterComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillLuckyLooter', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillLuckyLooter', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookEnforcerDamage', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,enforcerProb',
    properties = {
        CustomIcon = 'bookEnforcerDamage',
        DescriptionKey = 'perkEnforcerDamageLongDesc',
        Unlocks = 'perkEnforcerDamage',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkEnforcerDamage', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerDamage', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillEnforcer', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillEnforcer', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookEnforcerApparel', {
    extends = 'bookEnforcerDamage',
    properties = {
        DescriptionKey = 'perkEnforcerApparelLongDesc',
        Unlocks = 'perkEnforcerApparel',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkEnforcerApparel', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerApparel', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillEnforcer', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillEnforcer', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookEnforcerPunks', {
    extends = 'bookEnforcerDamage',
    properties = {
        DescriptionKey = 'perkEnforcerPunksLongDesc',
        Unlocks = 'perkEnforcerPunks',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkEnforcerPunks', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerPunks', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillEnforcer', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillEnforcer', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookEnforcerIntimidation', {
    extends = 'bookEnforcerDamage',
    properties = {
        DescriptionKey = 'perkEnforcerIntimidationLongDesc',
        Unlocks = 'perkEnforcerIntimidation',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkEnforcerIntimidation', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerIntimidation', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillEnforcer', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillEnforcer', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookEnforcerAPAmmo', {
    extends = 'bookEnforcerDamage',
    properties = {
        DescriptionKey = 'perkEnforcerAPAmmoLongDesc',
        Unlocks = 'perkEnforcerAPAmmo',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkEnforcerAPAmmo', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerAPAmmo', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillEnforcer', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillEnforcer', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookEnforcerHPAmmo', {
    extends = 'bookEnforcerDamage',
    properties = {
        DescriptionKey = 'perkEnforcerHPAmmoLongDesc',
        Unlocks = 'perkEnforcerHPAmmo',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkEnforcerHPAmmo', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerHPAmmo', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillEnforcer', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillEnforcer', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookEnforcerCriminalPursuit', {
    extends = 'bookEnforcerDamage',
    properties = {
        DescriptionKey = 'perkEnforcerCriminalPursuitLongDesc',
        Unlocks = 'perkEnforcerCriminalPursuit',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkEnforcerCriminalPursuit', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerCriminalPursuit', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkEnforcerComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillEnforcer', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillEnforcer', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookBatterUpBigHits', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,batterUpProb',
    properties = {
        DescriptionKey = 'perkBatterUpBigHitsLongDesc',
        CustomIcon = 'bookBatterUpBigHits',
        Unlocks = 'perkBatterUpBigHits',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkBatterUpBigHits', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpBigHits', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBatterUp', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBatterUp', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookBatterUpStealingBases', {
    extends = 'bookBatterUpBigHits',
    properties = {
        DescriptionKey = 'perkBatterUpStealingBasesLongDesc',
        Unlocks = 'perkBatterUpStealingBases',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkBatterUpStealingBases', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpStealingBases', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBatterUp', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBatterUp', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookBatterUpSlowPitch', {
    extends = 'bookBatterUpBigHits',
    properties = {
        DescriptionKey = 'perkBatterUpSlowPitchLongDesc',
        Unlocks = 'perkBatterUpSlowPitch',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkBatterUpSlowPitch', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpSlowPitch', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBatterUp', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBatterUp', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookBatterUpKnockdown', {
    extends = 'bookBatterUpBigHits',
    properties = {
        DescriptionKey = 'perkBatterUpKnockdownLongDesc',
        Unlocks = 'perkBatterUpKnockdown',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkBatterUpKnockdown', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpKnockdown', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBatterUp', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBatterUp', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookBatterUpMaintenance', {
    extends = 'bookBatterUpBigHits',
    properties = {
        DescriptionKey = 'perkBatterUpMaintenanceLongDesc',
        Unlocks = 'perkBatterUpMaintenance',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkBatterUpMaintenance', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpMaintenance', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBatterUp', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBatterUp', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookBatterUpFoulBalls', {
    extends = 'bookBatterUpBigHits',
    properties = {
        DescriptionKey = 'perkBatterUpFoulBallsLongDesc',
        Unlocks = 'perkBatterUpFoulBalls',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkBatterUpFoulBalls', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpFoulBalls', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBatterUp', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBatterUp', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookBatterUpMetalChain', {
    extends = 'bookBatterUpBigHits',
    properties = {
        DescriptionKey = 'perkBatterUpMetalChainLongDesc',
        Unlocks = 'perkBatterUpMetalChain',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkBatterUpMetalChain', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpMetalChain', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBatterUpComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBatterUp', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBatterUp', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSledgeSagaKnockdown', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,sledgeSagaProb',
    properties = {
        DescriptionKey = 'perkSledgeSagaKnockdownLongDesc',
        CustomIcon = 'bookSledgeSagaKnockdown',
        Unlocks = 'perkSledgeSagaKnockdown',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSledgeSagaKnockdown', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaKnockdown', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSledgeSaga', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSledgeSaga', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSledgeSagaDegradation', {
    extends = 'bookSledgeSagaKnockdown',
    properties = {
        DescriptionKey = 'perkSledgeSagaDegradationLongDesc',
        Unlocks = 'perkSledgeSagaDegradation',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSledgeSagaDegradation', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaDegradation', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSledgeSaga', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSledgeSaga', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSledgeSagaCrippledMorale', {
    extends = 'bookSledgeSagaKnockdown',
    properties = {
        DescriptionKey = 'perkSledgeSagaCrippledMoraleLongDesc',
        Unlocks = 'perkSledgeSagaCrippledMorale',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSledgeSagaCrippledMorale', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaCrippledMorale', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSledgeSaga', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSledgeSaga', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSledgeSagaPulverizingFinishers', {
    extends = 'bookSledgeSagaKnockdown',
    properties = {
        DescriptionKey = 'perkSledgeSagaPulverizingFinishersLongDesc',
        Unlocks = 'perkSledgeSagaPulverizingFinishers',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSledgeSagaPulverizingFinishers', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaPulverizingFinishers', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSledgeSaga', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSledgeSaga', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSledgeSagaSavageReaper', {
    extends = 'bookSledgeSagaKnockdown',
    properties = {
        DescriptionKey = 'perkSledgeSagaSavageReaperLongDesc',
        Unlocks = 'perkSledgeSagaSavageReaper',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSledgeSagaSavageReaper', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaSavageReaper', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSledgeSaga', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSledgeSaga', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSledgeSagaConcussiveStrike', {
    extends = 'bookSledgeSagaKnockdown',
    properties = {
        DescriptionKey = 'perkSledgeSagaConcussiveStrikeLongDesc',
        Unlocks = 'perkSledgeSagaConcussiveStrike',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSledgeSagaConcussiveStrike', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaConcussiveStrike', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSledgeSaga', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSledgeSaga', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSledgeSagaArmorCrusher', {
    extends = 'bookSledgeSagaKnockdown',
    properties = {
        DescriptionKey = 'perkSledgeSagaArmorCrusherLongDesc',
        Unlocks = 'perkSledgeSagaArmorCrusher',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSledgeSagaArmorCrusher', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaArmorCrusher', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSledgeSagaComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSledgeSaga', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSledgeSaga', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookGreatHeistSafes', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,greatHeistProb',
    properties = {
        CustomIcon = 'bookTheGreatHeistSafes',
        DescriptionKey = 'perkGreatHeistSafesLongDesc',
        Unlocks = 'perkGreatHeistSafes',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkGreatHeistSafes', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistSafes', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillGreatHeist', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillGreatHeist', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookGreatHeistGems', {
    extends = 'bookGreatHeistSafes',
    properties = {
        DescriptionKey = 'perkGreatHeistGemsLongDesc',
        Unlocks = 'perkGreatHeistGems',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkGreatHeistGems', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistGems', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillGreatHeist', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillGreatHeist', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookGreatHeistGoldRush', {
    extends = 'bookGreatHeistSafes',
    properties = {
        DescriptionKey = 'perkGreatHeistGoldRushLongDesc',
        Unlocks = 'perkGreatHeistGoldRush',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkGreatHeistGoldRush', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistGoldRush', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillGreatHeist', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillGreatHeist', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookGreatHeistClaimed', {
    extends = 'bookGreatHeistSafes',
    properties = {
        DescriptionKey = 'perkGreatHeistClaimedLongDesc',
        Unlocks = 'perkGreatHeistClaimed',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkGreatHeistClaimed', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistClaimed', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillGreatHeist', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillGreatHeist', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookGreatHeistAdrenalineFall', {
    extends = 'bookGreatHeistSafes',
    properties = {
        DescriptionKey = 'perkGreatHeistAdrenalineFallLongDesc',
        Unlocks = 'perkGreatHeistAdrenalineFall',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkGreatHeistAdrenalineFall', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistAdrenalineFall', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillGreatHeist', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillGreatHeist', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookGreatHeistSprintSneak', {
    extends = 'bookGreatHeistSafes',
    properties = {
        DescriptionKey = 'perkGreatHeistSprintSneakLongDesc',
        Unlocks = 'perkGreatHeistSprintSneak',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkGreatHeistSprintSneak', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistSprintSneak', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillGreatHeist', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillGreatHeist', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookGreatHeistMotionDetection', {
    extends = 'bookGreatHeistSafes',
    properties = {
        DescriptionKey = 'perkGreatHeistMotionDetectionLongDesc',
        Unlocks = 'perkGreatHeistMotionDetection',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkGreatHeistMotionDetection', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistMotionDetection', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkGreatHeistComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillGreatHeist', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillGreatHeist', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookWasteTreasuresHoney', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,wastelandProb',
    properties = {
        DescriptionKey = 'perkWasteTreasuresHoneyLongDesc',
        CustomIcon = 'bookWasteTreasuresHoney',
        Unlocks = 'perkWasteTreasuresHoney',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkWasteTreasuresHoney', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresHoney', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillWasteTreasures', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillWasteTreasures', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookWasteTreasuresCoffins', {
    extends = 'bookWasteTreasuresHoney',
    properties = {
        DescriptionKey = 'perkWasteTreasuresCoffinsLongDesc',
        Unlocks = 'perkWasteTreasuresCoffins',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkWasteTreasuresCoffins', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresCoffins', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillWasteTreasures', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillWasteTreasures', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookWasteTreasuresAcid', {
    extends = 'bookWasteTreasuresHoney',
    properties = {
        DescriptionKey = 'perkWasteTreasuresAcidLongDesc',
        Unlocks = 'perkWasteTreasuresAcid',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkWasteTreasuresAcid', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresAcid', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillWasteTreasures', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillWasteTreasures', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookWasteTreasuresWater', {
    extends = 'bookWasteTreasuresHoney',
    properties = {
        DescriptionKey = 'perkWasteTreasuresWaterLongDesc',
        Unlocks = 'perkWasteTreasuresWater',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkWasteTreasuresWater', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresWater', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillWasteTreasures', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillWasteTreasures', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookWasteTreasuresDoors', {
    extends = 'bookWasteTreasuresHoney',
    properties = {
        DescriptionKey = 'perkWasteTreasuresDoorsLongDesc',
        Unlocks = 'perkWasteTreasuresDoors',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkWasteTreasuresDoors', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresDoors', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillWasteTreasures', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillWasteTreasures', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookWasteTreasuresCloth', {
    extends = 'bookWasteTreasuresHoney',
    properties = {
        DescriptionKey = 'perkWasteTreasuresClothLongDesc',
        Unlocks = 'perkWasteTreasuresCloth',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkWasteTreasuresCloth', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresCloth', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillWasteTreasures', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillWasteTreasures', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookWasteTreasuresSinks', {
    extends = 'bookWasteTreasuresHoney',
    properties = {
        DescriptionKey = 'perkWasteTreasuresSinksLongDesc',
        Unlocks = 'perkWasteTreasuresSinks',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkWasteTreasuresSinks', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresSinks', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkWasteTreasuresComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillWasteTreasures', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillWasteTreasures', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookHuntingJournalBears', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,huntingProb',
    properties = {
        CustomIcon = 'bookHuntingJournalBears',
        DescriptionKey = 'perkHuntingJournalBearsLongDesc',
        Unlocks = 'perkHuntingJournalBears',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkHuntingJournalBears', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalBears', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillHuntingJournal', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillHuntingJournal', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookHuntingJournalWolves', {
    extends = 'bookHuntingJournalBears',
    properties = {
        DescriptionKey = 'perkHuntingJournalWolvesLongDesc',
        Unlocks = 'perkHuntingJournalWolves',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkHuntingJournalWolves', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalWolves', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillHuntingJournal', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillHuntingJournal', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookHuntingJournalCoyotes', {
    extends = 'bookHuntingJournalBears',
    properties = {
        DescriptionKey = 'perkHuntingJournalCoyotesLongDesc',
        Unlocks = 'perkHuntingJournalCoyotes',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkHuntingJournalCoyotes', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalCoyotes', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillHuntingJournal', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillHuntingJournal', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookHuntingJournalMountainLions', {
    extends = 'bookHuntingJournalBears',
    properties = {
        DescriptionKey = 'perkHuntingJournalMountainLionsLongDesc',
        Unlocks = 'perkHuntingJournalMountainLions',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkHuntingJournalMountainLions', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalMountainLions', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillHuntingJournal', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillHuntingJournal', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookHuntingJournalDeer', {
    extends = 'bookHuntingJournalBears',
    properties = {
        DescriptionKey = 'perkHuntingJournalDeerLongDesc',
        Unlocks = 'perkHuntingJournalDeer',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkHuntingJournalDeer', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalDeer', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillHuntingJournal', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillHuntingJournal', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookHuntingJournalVultures', {
    extends = 'bookHuntingJournalBears',
    properties = {
        DescriptionKey = 'perkHuntingJournalVulturesLongDesc',
        Unlocks = 'perkHuntingJournalVultures',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkHuntingJournalVultures', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalVultures', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillHuntingJournal', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillHuntingJournal', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookHuntingJournalSelfDefense', {
    extends = 'bookHuntingJournalBears',
    properties = {
        DescriptionKey = 'perkHuntingJournalSelfDefenseLongDesc',
        Unlocks = 'perkHuntingJournalSelfDefense',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkHuntingJournalSelfDefense', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalSelfDefense', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkHuntingJournalComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillHuntingJournal', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillHuntingJournal', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookArtOfMiningLuckyStrike', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,artOfMiningProb',
    properties = {
        CustomIcon = 'bookArtOfMiningLuckyStrike',
        DescriptionKey = 'perkArtOfMiningLuckyStrikeLongDesc',
        Unlocks = 'perkArtOfMiningLuckyStrike',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkArtOfMiningLuckyStrike', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningLuckyStrike', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArtOfMining', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArtOfMining', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookArtOfMiningDiamondTools', {
    extends = 'bookArtOfMiningLuckyStrike',
    properties = {
        DescriptionKey = 'perkArtOfMiningDiamondToolsLongDesc',
        Unlocks = 'perkArtOfMiningDiamondTools',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkArtOfMiningDiamondTools', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningDiamondTools', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArtOfMining', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArtOfMining', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookArtOfMiningCoffee', {
    extends = 'bookArtOfMiningLuckyStrike',
    properties = {
        DescriptionKey = 'perkArtOfMiningCoffeeLongDesc',
        Unlocks = 'perkArtOfMiningCoffee',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkArtOfMiningCoffee', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningCoffee', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArtOfMining', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArtOfMining', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookArtOfMiningBlackStrap', {
    extends = 'bookArtOfMiningLuckyStrike',
    properties = {
        DescriptionKey = 'perkArtOfMiningBlackStrapLongDesc',
        Unlocks = 'perkArtOfMiningBlackStrap',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkArtOfMiningBlackStrap', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningBlackStrap', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArtOfMining', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArtOfMining', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookArtOfMiningPallets', {
    extends = 'bookArtOfMiningLuckyStrike',
    properties = {
        DescriptionKey = 'perkArtOfMiningPalletsLongDesc',
        Unlocks = 'perkArtOfMiningPallets',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkArtOfMiningPallets', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningPallets', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArtOfMining', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArtOfMining', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookArtOfMiningAvalanche', {
    extends = 'bookArtOfMiningLuckyStrike',
    properties = {
        DescriptionKey = 'perkArtOfMiningAvalancheLongDesc',
        Unlocks = 'perkArtOfMiningAvalanche',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkArtOfMiningAvalanche', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningAvalanche', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArtOfMining', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArtOfMining', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookArtOfMiningDamage', {
    extends = 'bookArtOfMiningLuckyStrike',
    properties = {
        DescriptionKey = 'perkArtOfMiningDamageLongDesc',
        Unlocks = 'perkArtOfMiningDamage',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkArtOfMiningDamage', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningDamage', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkArtOfMiningComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArtOfMining', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArtOfMining', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookRangersArrowRecovery', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,rangersProb',
    properties = {
        CustomIcon = 'bookRangersArrowRecovery',
        DescriptionKey = 'perkRangersArrowRecoveryLongDesc',
        Unlocks = 'perkRangersArrowRecovery',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkRangersArrowRecovery', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersArrowRecovery', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArchery', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArchery', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookRangersExplodingBolts', {
    extends = 'bookRangersArrowRecovery',
    properties = {
        DescriptionKey = 'perkRangersExplodingBoltsLongDesc',
        Unlocks = 'perkRangersExplodingBolts',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkRangersExplodingBolts', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersExplodingBolts', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArchery', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArchery', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookRangersCripplingShot', {
    extends = 'bookRangersArrowRecovery',
    properties = {
        DescriptionKey = 'perkRangersCripplingShotLongDesc',
        Unlocks = 'perkRangersCripplingShot',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkRangersCripplingShot', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersCripplingShot', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArchery', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArchery', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookRangersAPAmmo', {
    extends = 'bookRangersArrowRecovery',
    properties = {
        DescriptionKey = 'perkRangersAPAmmoLongDesc',
        Unlocks = 'perkRangersAPAmmo',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkRangersAPAmmo', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersAPAmmo', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArchery', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArchery', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookRangersFlamingArrows', {
    extends = 'bookRangersArrowRecovery',
    properties = {
        DescriptionKey = 'perkRangersFlamingArrowsLongDesc',
        Unlocks = 'perkRangersFlamingArrows',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkRangersFlamingArrows', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersFlamingArrows', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArchery', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArchery', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookRangersForestGuide', {
    extends = 'bookRangersArrowRecovery',
    properties = {
        DescriptionKey = 'perkRangersForestGuideLongDesc',
        Unlocks = 'perkRangersForestGuide',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkRangersForestGuide', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersForestGuide', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArchery', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArchery', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookRangersKnockdown', {
    extends = 'bookRangersArrowRecovery',
    properties = {
        DescriptionKey = 'perkRangersKnockdownLongDesc',
        Unlocks = 'perkRangersKnockdown',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkRangersKnockdown', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersKnockdown', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkRangersComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArchery', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillArchery', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookPistolPeteTakeAim', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,pistolPeteProb',
    properties = {
        CustomIcon = 'bookPistolPeteTakeAim',
        DescriptionKey = 'perkPistolPeteTakeAimLongDesc',
        Unlocks = 'perkPistolPeteTakeAim',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkPistolPeteTakeAim', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteTakeAim', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillPistolPete', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillPistolPete', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookPistolPeteSwissKnees', {
    extends = 'bookPistolPeteTakeAim',
    properties = {
        DescriptionKey = 'perkPistolPeteSwissKneesLongDesc',
        Unlocks = 'perkPistolPeteSwissKnees',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkPistolPeteSwissKnees', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteSwissKnees', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillPistolPete', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillPistolPete', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookPistolPeteSteadyHand', {
    extends = 'bookPistolPeteTakeAim',
    properties = {
        DescriptionKey = 'perkPistolPeteSteadyHandLongDesc',
        Unlocks = 'perkPistolPeteSteadyHand',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkPistolPeteSteadyHand', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteSteadyHand', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillPistolPete', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillPistolPete', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookPistolPeteMaintenance', {
    extends = 'bookPistolPeteTakeAim',
    properties = {
        DescriptionKey = 'perkPistolPeteMaintenanceLongDesc',
        Unlocks = 'perkPistolPeteMaintenance',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkPistolPeteMaintenance', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteMaintenance', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillPistolPete', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillPistolPete', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookPistolPeteHPAmmo', {
    extends = 'bookPistolPeteTakeAim',
    properties = {
        DescriptionKey = 'perkPistolPeteHPAmmoLongDesc',
        Unlocks = 'perkPistolPeteHPAmmo',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkPistolPeteHPAmmo', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteHPAmmo', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillPistolPete', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillPistolPete', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookPistolPeteAPAmmo', {
    extends = 'bookPistolPeteTakeAim',
    properties = {
        DescriptionKey = 'perkPistolPeteAPAmmoLongDesc',
        Unlocks = 'perkPistolPeteAPAmmo',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkPistolPeteAPAmmo', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteAPAmmo', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillPistolPete', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillPistolPete', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookPistolPeteDamage', {
    extends = 'bookPistolPeteTakeAim',
    properties = {
        DescriptionKey = 'perkPistolPeteDamageLongDesc',
        Unlocks = 'perkPistolPeteDamage',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkPistolPeteDamage', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteDamage', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkPistolPeteComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillPistolPete', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillPistolPete', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookShotgunMessiahDamage', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,shotgunMessiahProb',
    properties = {
        CustomIcon = 'bookShotgunMessiahDamage',
        DescriptionKey = 'perkShotgunMessiahDamageLongDesc',
        Unlocks = 'perkShotgunMessiahDamage',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkShotgunMessiahDamage', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahDamage', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillShotguns', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillShotguns', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookShotgunMessiahBreachingSlugs', {
    extends = 'bookShotgunMessiahDamage',
    properties = {
        DescriptionKey = 'perkShotgunMessiahBreachingSlugsLongDesc',
        Unlocks = 'perkShotgunMessiahBreachingSlugs',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkShotgunMessiahBreachingSlugs', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahBreachingSlugs', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillShotguns', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillShotguns', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookShotgunMessiahLimbShot', {
    extends = 'bookShotgunMessiahDamage',
    properties = {
        DescriptionKey = 'perkShotgunMessiahLimbShotLongDesc',
        Unlocks = 'perkShotgunMessiahLimbShot',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkShotgunMessiahLimbShot', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahLimbShot', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillShotguns', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillShotguns', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookShotgunMessiahSlugs', {
    extends = 'bookShotgunMessiahDamage',
    properties = {
        DescriptionKey = 'perkShotgunMessiahSlugsLongDesc',
        Unlocks = 'perkShotgunMessiahSlugs',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkShotgunMessiahSlugs', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahSlugs', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillShotguns', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillShotguns', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookShotgunMessiahMaintenance', {
    extends = 'bookShotgunMessiahDamage',
    properties = {
        DescriptionKey = 'perkShotgunMessiahMaintenanceLongDesc',
        Unlocks = 'perkShotgunMessiahMaintenance',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkShotgunMessiahMaintenance', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahMaintenance', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillShotguns', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillShotguns', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookShotgunMessiahMagazine', {
    extends = 'bookShotgunMessiahDamage',
    properties = {
        DescriptionKey = 'perkShotgunMessiahMagazineLongDesc',
        Unlocks = 'perkShotgunMessiahMagazine',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkShotgunMessiahMagazine', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahMagazine', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillShotguns', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillShotguns', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookShotgunMessiahPartyStarter', {
    extends = 'bookShotgunMessiahDamage',
    properties = {
        DescriptionKey = 'perkShotgunMessiahPartyStarterLongDesc',
        Unlocks = 'perkShotgunMessiahPartyStarter',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkShotgunMessiahPartyStarter', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahPartyStarter', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkShotgunMessiahComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillShotguns', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillShotguns', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSniperDamage', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,sniperProb',
    properties = {
        DescriptionKey = 'perkSniperDamageLongDesc',
        CustomIcon = 'bookSniperDamage',
        Unlocks = 'perkSniperDamage',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSniperDamage', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperDamage', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSniper', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSniper', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSniperCripplingShot', {
    extends = 'bookSniperDamage',
    properties = {
        DescriptionKey = 'perkSniperCripplingShotLongDesc',
        Unlocks = 'perkSniperCripplingShot',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSniperCripplingShot', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperCripplingShot', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSniper', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSniper', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSniperHeadShot', {
    extends = 'bookSniperDamage',
    properties = {
        DescriptionKey = 'perkSniperHeadShotLongDesc',
        Unlocks = 'perkSniperHeadShot',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSniperHeadShot', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperHeadShot', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSniper', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSniper', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSniperReload', {
    extends = 'bookSniperDamage',
    properties = {
        DescriptionKey = 'perkSniperReloadLongDesc',
        Unlocks = 'perkSniperReload',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSniperReload', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperReload', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSniper', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSniper', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSniperControlledBreathing', {
    extends = 'bookSniperDamage',
    properties = {
        DescriptionKey = 'perkSniperControlledBreathingLongDesc',
        Unlocks = 'perkSniperControlledBreathing',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSniperControlledBreathing', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperControlledBreathing', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSniper', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSniper', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSniperAPAmmo', {
    extends = 'bookSniperDamage',
    properties = {
        DescriptionKey = 'perkSniperAPAmmoLongDesc',
        Unlocks = 'perkSniperAPAmmo',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSniperAPAmmo', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperAPAmmo', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSniper', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSniper', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSniperHPAmmo', {
    extends = 'bookSniperDamage',
    properties = {
        DescriptionKey = 'perkSniperHPAmmoLongDesc',
        Unlocks = 'perkSniperHPAmmo',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSniperHPAmmo', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperHPAmmo', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSniperComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSniper', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSniper', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookAutoWeaponsDamage', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,autoWeaponsProb',
    properties = {
        CustomIcon = 'bookAutoWeaponsDamage',
        DescriptionKey = 'perkAutoWeaponsDamageLongDesc',
        Unlocks = 'perkAutoWeaponsDamage',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkAutoWeaponsDamage', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsDamage', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillAutoWeapons', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillAutoWeapons', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookAutoWeaponsUncontrolledBurst', {
    extends = 'bookAutoWeaponsDamage',
    properties = {
        DescriptionKey = 'perkAutoWeaponsUncontrolledBurstLongDesc',
        Unlocks = 'perkAutoWeaponsUncontrolledBurst',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkAutoWeaponsUncontrolledBurst', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsUncontrolledBurst', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillAutoWeapons', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillAutoWeapons', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookAutoWeaponsMaintenance', {
    extends = 'bookAutoWeaponsDamage',
    properties = {
        DescriptionKey = 'perkAutoWeaponsMaintenanceLongDesc',
        Unlocks = 'perkAutoWeaponsMaintenance',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkAutoWeaponsMaintenance', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsMaintenance', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillAutoWeapons', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillAutoWeapons', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookAutoWeaponsDrumMag', {
    extends = 'bookAutoWeaponsDamage',
    properties = {
        DescriptionKey = 'perkAutoWeaponsDrumMagLongDesc',
        Unlocks = 'perkAutoWeaponsDrumMag',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkAutoWeaponsDrumMag', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsDrumMag', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillAutoWeapons', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillAutoWeapons', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookAutoWeaponsRecoil', {
    extends = 'bookAutoWeaponsDamage',
    properties = {
        DescriptionKey = 'perkAutoWeaponsRecoilLongDesc',
        Unlocks = 'perkAutoWeaponsRecoil',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkAutoWeaponsRecoil', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsRecoil', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillAutoWeapons', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillAutoWeapons', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookAutoWeaponsRagdoll', {
    extends = 'bookAutoWeaponsDamage',
    properties = {
        DescriptionKey = 'perkAutoWeaponsRagdollLongDesc',
        Unlocks = 'perkAutoWeaponsRagdoll',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkAutoWeaponsRagdoll', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsRagdoll', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillAutoWeapons', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillAutoWeapons', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookAutoWeaponsMachineGuns', {
    extends = 'bookAutoWeaponsDamage',
    properties = {
        DescriptionKey = 'perkAutoWeaponsMachineGunsLongDesc',
        Unlocks = 'perkAutoWeaponsMachineGuns',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkAutoWeaponsMachineGuns', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsMachineGuns', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkAutoWeaponsComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillAutoWeapons', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillAutoWeapons', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookUrbanCombatLanding', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,urbanProb',
    properties = {
        CustomIcon = 'bookUrbanCombatLanding',
        DescriptionKey = 'perkUrbanCombatLandingLongDesc',
        Unlocks = 'perkUrbanCombatLanding',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkUrbanCombatLanding', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatLanding', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillUrbanCombat', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillUrbanCombat', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookUrbanCombatCigar', {
    extends = 'bookUrbanCombatLanding',
    properties = {
        DescriptionKey = 'perkUrbanCombatCigarLongDesc',
        Unlocks = 'perkUrbanCombatCigar',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkUrbanCombatCigar', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatCigar', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillUrbanCombat', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillUrbanCombat', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookUrbanCombatSneaking', {
    extends = 'bookUrbanCombatLanding',
    properties = {
        DescriptionKey = 'perkUrbanCombatSneakingLongDesc',
        Unlocks = 'perkUrbanCombatSneaking',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkUrbanCombatSneaking', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatSneaking', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillUrbanCombat', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillUrbanCombat', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookUrbanCombatJumping', {
    extends = 'bookUrbanCombatLanding',
    properties = {
        DescriptionKey = 'perkUrbanCombatJumpingLongDesc',
        Unlocks = 'perkUrbanCombatJumping',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkUrbanCombatJumping', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatJumping', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillUrbanCombat', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillUrbanCombat', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookUrbanCombatLandMines', {
    extends = 'bookUrbanCombatLanding',
    properties = {
        DescriptionKey = 'perkUrbanCombatLandMinesLongDesc',
        Unlocks = 'perkUrbanCombatLandMines',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkUrbanCombatLandMines', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatLandMines', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillUrbanCombat', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillUrbanCombat', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookUrbanCombatAdrenalineRush', {
    extends = 'bookUrbanCombatLanding',
    properties = {
        DescriptionKey = 'perkUrbanCombatAdrenalineRushLongDesc',
        Unlocks = 'perkUrbanCombatAdrenalineRush',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkUrbanCombatAdrenalineRush', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatAdrenalineRush', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillUrbanCombat', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillUrbanCombat', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookUrbanCombatRoomClearing', {
    extends = 'bookUrbanCombatLanding',
    properties = {
        DescriptionKey = 'perkUrbanCombatRoomClearingLongDesc',
        Unlocks = 'perkUrbanCombatRoomClearing',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkUrbanCombatRoomClearing', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatRoomClearing', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkUrbanCombatComplete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillUrbanCombat', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillUrbanCombat', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookTechJunkie1Damage', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,techJunkieProb',
    properties = {
        CustomIcon = 'bookTechJunkie1Damage',
        DescriptionKey = 'perkTechJunkie1DamageLongDesc',
        Unlocks = 'perkTechJunkie1Damage',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkTechJunkie1Damage', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie1Damage', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillTechJunkie', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillTechJunkie', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookTechJunkie2Maintenance', {
    extends = 'bookTechJunkie1Damage',
    properties = {
        DescriptionKey = 'perkTechJunkie2MaintenanceLongDesc',
        Unlocks = 'perkTechJunkie2Maintenance',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkTechJunkie2Maintenance', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie2Maintenance', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillTechJunkie', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillTechJunkie', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookTechJunkie3APAmmo', {
    extends = 'bookTechJunkie1Damage',
    properties = {
        DescriptionKey = 'perkTechJunkie3APAmmoLongDesc',
        Unlocks = 'perkTechJunkie3APAmmo',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkTechJunkie3APAmmo', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie3APAmmo', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillTechJunkie', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillTechJunkie', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookTechJunkie4Shells', {
    extends = 'bookTechJunkie1Damage',
    properties = {
        DescriptionKey = 'perkTechJunkie4ShellsLongDesc',
        Unlocks = 'perkTechJunkie4Shells',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkTechJunkie4Shells', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie4Shells', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillTechJunkie', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillTechJunkie', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookTechJunkie5Repulsor', {
    extends = 'bookTechJunkie1Damage',
    properties = {
        DescriptionKey = 'perkTechJunkie5RepulsorLongDesc',
        Unlocks = 'perkTechJunkie5Repulsor',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkTechJunkie5Repulsor', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie5Repulsor', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillTechJunkie', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillTechJunkie', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookTechJunkie6BatonCharge', {
    extends = 'bookTechJunkie1Damage',
    properties = {
        DescriptionKey = 'perkTechJunkie6BatonChargeLongDesc',
        Unlocks = 'perkTechJunkie6BatonCharge',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkTechJunkie6BatonCharge', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie6BatonCharge', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillTechJunkie', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillTechJunkie', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookTechJunkie7Hydraulics', {
    extends = 'bookTechJunkie1Damage',
    properties = {
        DescriptionKey = 'perkTechJunkie7HydraulicsLongDesc',
        Unlocks = 'perkTechJunkie7Hydraulics',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkTechJunkie7Hydraulics', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie7Hydraulics', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkTechJunkie8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillTechJunkie', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillTechJunkie', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookBarBrawling1BasicMoves', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,barBrawlingProb',
    properties = {
        CustomIcon = 'bookBarBrawling1BasicMoves',
        DescriptionKey = 'perkBarBrawling1BasicMovesLongDesc',
        Unlocks = 'perkBarBrawling1BasicMoves',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkBarBrawling1BasicMoves', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling1BasicMoves', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBarBrawling', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBarBrawling', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookBarBrawling2DropABomb', {
    extends = 'bookBarBrawling1BasicMoves',
    properties = {
        DescriptionKey = 'perkBarBrawling2DropABombLongDesc',
        Unlocks = 'perkBarBrawling2DropABomb',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkBarBrawling2DropABomb', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling2DropABomb', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBarBrawling', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBarBrawling', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookBarBrawling3KillerInstinct', {
    extends = 'bookBarBrawling1BasicMoves',
    properties = {
        DescriptionKey = 'perkBarBrawling3KillerInstinctLongDesc',
        Unlocks = 'perkBarBrawling3KillerInstinct',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkBarBrawling3KillerInstinct', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling3KillerInstinct', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBarBrawling', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBarBrawling', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookBarBrawling4FinishingMoves', {
    extends = 'bookBarBrawling1BasicMoves',
    properties = {
        DescriptionKey = 'perkBarBrawling4FinishingMovesLongDesc',
        Unlocks = 'perkBarBrawling4FinishingMoves',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkBarBrawling4FinishingMoves', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling4FinishingMoves', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBarBrawling', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBarBrawling', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookBarBrawling5AdrenalineHealing', {
    extends = 'bookBarBrawling1BasicMoves',
    properties = {
        DescriptionKey = 'perkBarBrawling5AdrenalineHealingLongDesc',
        Unlocks = 'perkBarBrawling5AdrenalineHealing',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkBarBrawling5AdrenalineHealing', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling5AdrenalineHealing', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBarBrawling', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBarBrawling', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookBarBrawling6RageMode', {
    extends = 'bookBarBrawling1BasicMoves',
    properties = {
        DescriptionKey = 'perkBarBrawling6RageModeLongDesc',
        Unlocks = 'perkBarBrawling6RageMode',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkBarBrawling6RageMode', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling6RageMode', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBarBrawling', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBarBrawling', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookBarBrawling7BoozedUp', {
    extends = 'bookBarBrawling1BasicMoves',
    properties = {
        DescriptionKey = 'perkBarBrawling7BoozedUpLongDesc',
        Unlocks = 'perkBarBrawling7BoozedUp',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkBarBrawling7BoozedUp', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling7BoozedUp', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkBarBrawling8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBarBrawling', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillBarBrawling', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSpearHunter1Damage', {
    extends = 'bookFiremansAlmanacHeat',
    tags = 'books,spearHunterProb',
    properties = {
        CustomIcon = 'bookSpearHunter1Damage',
        DescriptionKey = 'perkSpearHunter1DamageLongDesc',
        Unlocks = 'perkSpearHunter1Damage',
        Group = 'Books,BooksOnly,TCReading',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSpearHunter1Damage', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter1Damage', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSpearHunter', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSpearHunter', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSpearHunter2Maintenance', {
    extends = 'bookSpearHunter1Damage',
    properties = {
        DescriptionKey = 'perkSpearHunter2MaintenanceLongDesc',
        Unlocks = 'perkSpearHunter2Maintenance',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSpearHunter2Maintenance', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter2Maintenance', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSpearHunter', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSpearHunter', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSpearHunter3Bleed', {
    extends = 'bookSpearHunter1Damage',
    properties = {
        DescriptionKey = 'perkSpearHunter3BleedLongDesc',
        Unlocks = 'perkSpearHunter3Bleed',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSpearHunter3Bleed', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter3Bleed', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSpearHunter', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSpearHunter', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSpearHunter4KillMove', {
    extends = 'bookSpearHunter1Damage',
    properties = {
        DescriptionKey = 'perkSpearHunter4KillMoveLongDesc',
        Unlocks = 'perkSpearHunter4KillMove',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSpearHunter4KillMove', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter4KillMove', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSpearHunter', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSpearHunter', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSpearHunter5RapidStrike', {
    extends = 'bookSpearHunter1Damage',
    properties = {
        DescriptionKey = 'perkSpearHunter5RapidStrikeLongDesc',
        Unlocks = 'perkSpearHunter5RapidStrike',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSpearHunter5RapidStrike', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter5RapidStrike', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSpearHunter', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSpearHunter', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSpearHunter6PenetratingShaft', {
    extends = 'bookSpearHunter1Damage',
    properties = {
        DescriptionKey = 'perkSpearHunter6PenetratingShaftLongDesc',
        Unlocks = 'perkSpearHunter6PenetratingShaft',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSpearHunter6PenetratingShaft', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter6PenetratingShaft', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSpearHunter', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSpearHunter', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})

ReplaceItem('bookSpearHunter7QuickStrike', {
    extends = 'bookSpearHunter1Damage',
    properties = {
        DescriptionKey = 'perkSpearHunter7QuickStrikeLongDesc',
        Unlocks = 'perkSpearHunter7QuickStrike',
    },
    effects = {
        { 'effect_group', tiered = 'false',
            { 'requirement', name = 'ProgressionLevel', progression_name = 'perkSpearHunter7QuickStrike', operation = 'Equals', value = '0' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter7QuickStrike', level = '-1' },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'SetProgressionLevel', progression_name = 'perkSpearHunter8Complete', level = '-1',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSpearHunter', operation = 'GTE', value = '7' },
            },
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'PlaySound', sound = 'read_skillbook_final', play_in_head = 'true',
                { 'requirement', name = 'PerksUnlocked', skill_name = 'skillSpearHunter', operation = 'GTE', value = '7' },
            },
        },
        { 'effect_group', tiered = 'false',
            { 'triggered_effect', trigger = 'onSelfPrimaryActionEnd', action = 'GiveExp', exp = '50' },
        },
    },
})
