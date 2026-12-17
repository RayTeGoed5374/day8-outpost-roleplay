Recipe('ammoGasCan', {
    count = '2',
    craft_area = 'chemistryStation',
    craft_time = '0.125',
    tags = 'learnable,chemStationCrafting',
    ingredients = {
        { 'resourceOilShale', '1' },
    },
})

Recipe('ammoGasCanBundle', {
    count = '1',
    craft_area = 'chemistryStation',
    craft_time = '625',
    tags = 'learnable,chemStationCrafting',
    ingredients = {
        { 'resourceOilShale', '2000' },
    },
})

Recipe('carBattery', {
    count = '1',
    craft_area = 'chemistryStation',
    tags = 'learnable,chemStationCrafting',
    ingredients = {
        { 'resourceScrapLead', '180' },
        { 'resourceAcid', '1' },
        { 'resourceScrapPolymers', '10' },
        { 'resourceLegendaryParts', '0' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '2,6', operation = 'perc_add', value = '1,5', tags = 'resourceScrapLead,resourceAcid,resourceScrapPolymers' },
            { 'passive_effect', name = 'CraftingIngredientCount', level = '6', operation = 'base_add', value = '1', tags = 'resourceLegendaryParts' },
        },
    },
})

Recipe('drinkJarBeer', {
    count = '1',
    craft_area = 'chemistryStation',
    tags = 'perkMasterChef,learnable,chemStationCrafting',
    ingredients = {
        { 'resourceCropHopsFlower', '4' },
        { 'drinkJarBoiledWater', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'base_add', value = '-1,-2', tags = 'resourceCropHopsFlower' },
        },
    },
})

Recipe('drugAntibiotics', {
    count = '1',
    craft_area = 'chemistryStation',
    tags = 'learnable,chemStationCrafting',
    ingredients = {
        { 'foodShamSandwich', '1' },
        { 'resourcePotassiumNitratePowder', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('drugFortBites', {
    count = '1',
    craft_area = 'chemistryStation',
    craft_time = '300',
    tags = 'learnable,chemStationCrafting',
    ingredients = {
        { 'medicalBloodBag', '2' },
        { 'drinkJarBeer', '1' },
        { 'foodRottingFlesh', '20' },
        { 'drugVitamins', '1' },
    },
})

Recipe('drugHerbalAntibiotics', {
    count = '1',
    craft_area = 'chemistryStation',
    tags = 'learnable,chemStationCrafting',
    ingredients = {
        { 'foodCropBlueberries', '2' },
        { 'foodCropMushrooms', '1' },
        { 'resourceCropChrysanthemumPlant', '1' },
        { 'resourcePotassiumNitratePowder', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('drugRecog', {
    count = '1',
    craft_area = 'chemistryStation',
    tags = 'learnable,chemStationCrafting',
    ingredients = {
        { 'resourceAcid', '2' },
        { 'drinkJarBeer', '1' },
        { 'resourceScrapPolymers', '5' },
        { 'drugVitamins', '1' },
    },
})

Recipe('drugSteroids', {
    count = '1',
    craft_area = 'chemistryStation',
    tags = 'learnable,chemStationCrafting',
    ingredients = {
        { 'resourceOil', '1' },
        { 'drinkJarBeer', '1' },
        { 'resourceTestosteroneExtract', '1' },
    },
})

Recipe('medicalFirstAidKit', {
    count = '1',
    craft_area = 'chemistryStation',
    tags = 'learnable,chemStationCrafting',
    ingredients = {
        { 'medicalBloodBag', '1' },
        { 'drinkJarBeer', '1' },
        { 'medicalBandage', '5' },
        { 'resourceSewingKit', '1' },
    },
})

Recipe('medicalPlasterCast', {
    count = '1',
    craft_area = 'chemistryStation',
    tags = 'learnable,chemStationCrafting',
    ingredients = {
        { 'resourceCloth', '25' },
        { 'foodCornMeal', '4' },
        { 'resourceCrushedSand', '2' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('resourceGlue', {
    count = '1',
    craft_area = 'chemistryStation',
    tags = 'perkAdvancedEngineering,chemStationCrafting',
    ingredients = {
        { 'resourceBone', '5' },
        { 'drinkJarBoiledWater', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,5', operation = 'base_add', value = '-1', tags = 'resourceBone' },
        },
    },
})

Recipe('resourceGlue', {
    count = '1',
    craft_area = 'chemistryStation',
    tags = 'perkAdvancedEngineering,chemStationCrafting',
    ingredients = {
        { 'foodCropGraceCorn', '3' },
        { 'drinkJarBoiledWater', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,5', operation = 'base_add', value = '-1', tags = 'foodCropGraceCorn' },
        },
    },
})

Recipe('resourceGunPowder', {
    count = '1',
    craft_area = 'chemistryStation',
    craft_time = '1',
    tags = 'chemStationCrafting',
    ingredients = {
        { 'resourceCoal', '1' },
        { 'resourcePotassiumNitratePowder', '1' },
    },
})

Recipe('resourceGunPowderBundle', {
    count = '1',
    craft_area = 'chemistryStation',
    craft_time = '1000',
    tags = 'learnable,chemStationCrafting',
    ingredients = {
        { 'resourceCoal', '800' },
        { 'resourcePotassiumNitratePowder', '800' },
    },
})

Recipe('resourceOil', {
    count = '1',
    craft_area = 'chemistryStation',
    tags = 'perkGreaseMonkey,learnable,chemStationCrafting',
    ingredients = {
        { 'resourceOilShale', '24' },
    },
})

Recipe('resourcePaint', {
    count = '500',
    craft_area = 'chemistryStation',
    tags = 'chemStationCrafting',
    ingredients = {
        { 'resourceCropChrysanthemumPlant', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('resourcePaper', {
    count = '10',
    craft_area = 'chemistryStation',
    tags = 'chemStationCrafting',
    ingredients = {
        { 'resourceWood', '10' },
        { 'resourceGlue', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})
