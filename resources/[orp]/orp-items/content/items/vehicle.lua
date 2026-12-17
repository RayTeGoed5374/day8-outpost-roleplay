ReplaceItem('vehicleWheels', {
    tags = 'vehiclesSkill',
    properties = {
        DescriptionKey = 'vehiclePartsGroupDesc',
        EconomicValue = '300',
        Weight = '0',
        Group = 'Science,TCScience',
        UnlockedBy = 'craftingVehicles',
        SoundPickup = 'wheel_grab',
        SoundPlace = 'wheel_place',
    },
    raw = {
        { 'property', name = 'Extends', value = 'partsMaster', param1 = 'CustomIcon' },
    },
})

ReplaceItem('vehicleMinibikeChassis', {
    extends = 'vehicleWheels',
    tags = 'vehiclesSkill',
    properties = {
        EconomicValue = '1800',
        TraderStageTemplate = 'vehicleTier1',
        UnlockedBy = 'craftingVehicles',
        SoundPickup = 'chassis_grab',
        SoundPlace = 'chassis_place',
    },
})

ReplaceItem('vehicleMinibikeHandlebars', {
    extends = 'vehicleWheels',
    tags = 'vehiclesSkill',
    properties = {
        EconomicValue = '1800',
        TraderStageTemplate = 'vehicleTier1',
        UnlockedBy = 'craftingVehicles',
        SoundPickup = 'handlebars_grab',
        SoundPlace = 'handlebars_place',
    },
})

ReplaceItem('vehicleMinibikePlaceable', {
    tags = 'T1,vehicle,vengine,vfuel,vlight,vseat,vstorage,canHaveCosmetic',
    properties = {
        DescriptionKey = 'vehiclePlaceableGroupDesc',
        HoldType = '7',
        HoldingItemHidden = 'true',
        Meshfile = '@:Entities/Vehicles/VBikeMini/VBikeMiniP.prefab',
        DropMeshfile = '@:Other/Items/Misc/sack_droppedPrefab.prefab',
        Material = 'Mmetal',
        Weight = '0',
        Stacknumber = '1',
        EconomicValue = '6000',
        TraderStageTemplate = 'vehicleTier2',
        SellableToTrader = 'true',
        Group = 'Science,TCScience',
        SoundPickup = 'minibike_grab',
        SoundPlace = 'minibike_place',
        Action1 = {
            Class = 'SpawnVehicle',
            Vehicle = 'vehicleMinibike',
        },
    },
    effects = {
        { 'effect_group', name = 'vehicleMinibikePlaceable', tiered = 'false',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '3' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '2000' },
        },
    },
})

ReplaceItem('vehicleBicycleChassis', {
    extends = 'vehicleWheels',
    tags = 'vehiclesSkill',
    properties = {
        EconomicValue = '750',
        TraderStageTemplate = 'vehicleTier0',
        UnlockedBy = 'craftingVehicles',
        SoundPickup = 'chassis_grab',
        SoundPlace = 'chassis_place',
    },
})

ReplaceItem('vehicleBicycleHandlebars', {
    extends = 'vehicleWheels',
    tags = 'vehiclesSkill',
    properties = {
        EconomicValue = '750',
        TraderStageTemplate = 'vehicleTier0',
        UnlockedBy = 'craftingVehicles',
        SoundPickup = 'handlebars_grab',
        SoundPlace = 'handlebars_place',
    },
})

ReplaceItem('vehicleBicyclePlaceable', {
    extends = 'vehicleMinibikePlaceable',
    tags = 'T0,vehicle,vlight,vstorage,canHaveCosmetic',
    properties = {
        DescriptionKey = 'vehiclePlaceableBicycleDesc',
        Meshfile = '@:Entities/Vehicles/VBikeMountain/VBikeMountainP.prefab',
        EconomicValue = '2500',
        TraderStageTemplate = 'vehicleTier1',
        SoundPickup = 'bike_grab',
        SoundPlace = 'bike_place',
        Action1 = {
            Vehicle = 'vehicleBicycle',
        },
    },
    effects = {
        { 'effect_group', name = 'vehicleBicyclePlaceable', tiered = 'false',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '2' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '1500' },
        },
    },
})

ReplaceItem('vehicleMotorcycleChassis', {
    extends = 'vehicleWheels',
    tags = 'vehiclesSkill',
    properties = {
        EconomicValue = '3000',
        TraderStageTemplate = 'vehicleTier2',
        UnlockedBy = 'craftingVehicles',
        SoundPickup = 'chassis_grab',
        SoundPlace = 'chassis_place',
    },
})

ReplaceItem('vehicleMotorcycleHandlebars', {
    extends = 'vehicleWheels',
    tags = 'vehiclesSkill',
    properties = {
        EconomicValue = '3000',
        TraderStageTemplate = 'vehicleTier2',
        UnlockedBy = 'craftingVehicles',
        SoundPickup = 'handlebars_grab',
        SoundPlace = 'handlebars_place',
    },
})

ReplaceItem('vehicleMotorcyclePlaceable', {
    extends = 'vehicleMinibikePlaceable',
    tags = 'T2,vehicle,varmor,vengine,vfuel,vlight,vseat,vstorage,canHaveCosmetic',
    properties = {
        Meshfile = '@:Entities/Vehicles/VMotorcycle/VMotorcycleP.prefab',
        EconomicValue = '10000',
        TraderStageTemplate = 'vehicleTier3',
        SoundPickup = 'motorcycle_grab',
        SoundPlace = 'motorcycle_place',
        Action1 = {
            Vehicle = 'vehicleMotorcycle',
            VehicleSize = '1.3, 1.9, 3',
        },
    },
    effects = {
        { 'effect_group', name = 'vehicleMotorcyclePlaceable', tiered = 'false',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '4' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '4000' },
        },
    },
})

ReplaceItem('vehicleTruck4x4Chassis', {
    extends = 'vehicleWheels',
    tags = 'vehiclesSkill',
    properties = {
        EconomicValue = '9000',
        TraderStageTemplate = 'vehicleTier3',
        UnlockedBy = 'craftingVehicles',
        SoundPickup = 'chassis_grab',
        SoundPlace = 'chassis_place',
    },
})

ReplaceItem('vehicleTruck4x4Accessories', {
    extends = 'vehicleBicycleHandlebars',
    tags = 'vehiclesSkill',
    properties = {
        EconomicValue = '9000',
        TraderStageTemplate = 'vehicleTier3',
        UnlockedBy = 'craftingVehicles',
    },
})

ReplaceItem('vehicleTruck4x4Placeable', {
    extends = 'vehicleMinibikePlaceable',
    tags = 'T3,vehicle,vengine,vfuel,vlight,vplow,vseat,vstorage,canHaveCosmetic',
    properties = {
        Meshfile = '@:Entities/Vehicles/VTruck4x4/VTruck4x4P.prefab',
        EconomicValue = '30000',
        TraderStageTemplate = 'vehicleTier4',
        Action1 = {
            Vehicle = 'vehicleTruck4x4',
            VehicleSize = '4.5, 3.1, 7',
        },
    },
    effects = {
        { 'effect_group', name = 'main', tiered = 'false',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '5' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '8000' },
        },
    },
})

ReplaceItem('vehicleGyroCopterChassis', {
    extends = 'vehicleWheels',
    tags = 'vehiclesSkill',
    properties = {
        EconomicValue = '15000',
        TraderStageTemplate = 'vehicleTier4',
        UnlockedBy = 'craftingVehicles',
        SoundPickup = 'chassis_grab',
        SoundPlace = 'chassis_place',
    },
})

ReplaceItem('vehicleGyroCopterAccessories', {
    extends = 'vehicleBicycleHandlebars',
    tags = 'vehiclesSkill',
    properties = {
        EconomicValue = '15000',
        TraderStageTemplate = 'vehicleTier4',
        UnlockedBy = 'craftingVehicles',
    },
})

ReplaceItem('vehicleGyrocopterPlaceable', {
    extends = 'vehicleMinibikePlaceable',
    tags = 'T4,vehicle,varmor,vengine,vfuel,vlight,vstorage,canHaveCosmetic',
    properties = {
        Meshfile = '@:Entities/Vehicles/VGyrocopter/VGyrocopterP.prefab',
        EconomicValue = '50000',
        TraderStageTemplate = 'vehicleTier5',
        Action1 = {
            Vehicle = 'vehicleGyrocopter',
            VehicleSize = '2.5, 2.5, 5.5',
        },
    },
    effects = {
        { 'effect_group', name = 'vehicleGyrocopterPlaceable', tiered = 'false',
            { 'passive_effect', name = 'ModSlots', operation = 'base_set', value = '5' },
            { 'passive_effect', name = 'ModPowerBonus', operation = 'base_add', value = '300', tags = 'EconomicValue' },
            { 'passive_effect', name = 'DegradationMax', operation = 'base_set', value = '3500' },
        },
    },
})
