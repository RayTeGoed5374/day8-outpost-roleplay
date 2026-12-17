Recipe('drinkJarBoiledWater', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,perkChefBoiledWater,cookingPotFood',
    ingredients = {
        { 'drinkJarRiverWater', '1' },
    },
})

Recipe('drinkJarPureMineralWater', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'drinkJarBoiledWater', '1' },
        { 'resourceCoal', '1' },
        { 'resourceCropGoldenrodPlant', '1' },
        { 'resourceCropChrysanthemumPlant', '1' },
    },
})

Recipe('drinkJarCoffee', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'resourceCropCoffeeBeans', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('drinkJarBlackStrapCoffee', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'resourceCropCoffeeBeans', '1' },
        { 'drinkJarBoiledWater', '1' },
        { 'resourceGunPowder', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'base_add', value = '-1,-2', tags = 'resourceGunPowder' },
        },
    },
})

Recipe('drinkJarGoldenRodTea', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'resourceCropGoldenrodPlant', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('drinkJarHoneyTea', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'resourceCropGoldenrodPlant', '1' },
        { 'foodHoney', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('drinkJarGrandpasAwesomeSauce', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'casinoCoin', '50' },
        { 'foodHoney', '5' },
        { 'foodCropMushrooms', '5' },
        { 'ammoGasCan', '10' },
        { 'foodCropGraceCorn', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'perc_add', value = '-.2,-.4', tags = 'casinoCoin,foodHoney,foodCropMushrooms,ammoGasCan' },
        },
    },
})

Recipe('drinkJarGrandpasLearningElixir', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCanDogfood', '2' },
        { 'drinkJarRedTea', '2' },
        { 'resourceAcid', '1' },
        { 'drinkJarBeer', '1' },
        { 'foodCropGraceCorn', '1' },
    },
})

Recipe('drinkJarGrandpasMoonshine', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCornMeal', '5' },
        { 'drinkJarBeer', '1' },
        { 'foodCropBlueberries', '5' },
        { 'resourceAcid', '1' },
        { 'foodCropGraceCorn', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'base_add', value = '-1,-2', tags = 'foodCornMeal,foodCropBlueberries' },
        },
    },
})

Recipe('drinkJarRedTea', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'resourceCropChrysanthemumPlant', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('drinkJarYuccaJuice', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCropYuccaFruit', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('drugAntibiotics', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolBeaker',
    tags = 'learnable',
    ingredients = {
        { 'foodShamSandwich', '4' },
        { 'resourcePotassiumNitratePowder', '3' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('drugFortBites', {
    count = '1',
    craft_area = 'campfire',
    craft_time = '600',
    craft_tool = 'toolBeaker',
    tags = 'learnable',
    ingredients = {
        { 'medicalBloodBag', '4' },
        { 'drinkJarBeer', '2' },
        { 'foodRottingFlesh', '40' },
        { 'drugVitamins', '2' },
    },
})

Recipe('drugHerbalAntibiotics', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'learnable,cookingPotChem',
    ingredients = {
        { 'foodCropBlueberries', '5' },
        { 'foodCropMushrooms', '3' },
        { 'resourceCropChrysanthemumPlant', '3' },
        { 'resourcePotassiumNitratePowder', '3' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('drugRecog', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolBeaker',
    tags = 'learnable',
    ingredients = {
        { 'resourceAcid', '4' },
        { 'drinkJarBeer', '2' },
        { 'resourceScrapPolymers', '10' },
        { 'drugVitamins', '2' },
    },
})

Recipe('foodBaconAndEggs', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodRawMeat', '5' },
        { 'foodEgg', '2' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'base_add', value = '-1,-2', tags = 'foodRawMeat' },
        },
    },
})

Recipe('foodBakedPotato', {
    count = '1',
    craft_area = 'campfire',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCropPotato', '1' },
    },
})

Recipe('foodBlueberryPie', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCropBlueberries', '5' },
        { 'foodEgg', '1' },
        { 'foodCornMeal', '1' },
        { 'resourceAnimalFat', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'base_add', value = '-1,-2', tags = 'foodCropBlueberries' },
        },
    },
})

Recipe('foodPumpkinPie', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCropPumpkin', '2' },
        { 'foodEgg', '1' },
        { 'foodCornMeal', '1' },
        { 'resourceAnimalFat', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('foodPumpkinCheesecake', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCropPumpkin', '1' },
        { 'foodEgg', '1' },
        { 'foodCornMeal', '1' },
        { 'resourceAnimalFat', '1' },
        { 'drinkJarBeer', '1' },
    },
})

Recipe('foodPumpkinBread', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCropPumpkin', '1' },
        { 'foodCornMeal', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('foodBoiledMeat', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodRawMeat', '5' },
        { 'drinkJarBoiledWater', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'base_add', value = '-1,-2', tags = 'foodRawMeat' },
        },
    },
})

Recipe('foodCanSham', {
    count = '1',
    craft_area = 'campfire',
    craft_time = '15',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodRottingFlesh', '5' },
        { 'resourceBone', '5' },
        { 'resourceAnimalFat', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'base_add', value = '-1,-2', tags = 'foodRottingFlesh,resourceBone,resourceAnimalFat' },
        },
    },
})

Recipe('foodCharredMeat', {
    count = '1',
    craft_area = 'campfire',
    tags = 'perkMasterChef,cookingPotFood',
    ingredients = {
        { 'foodRawMeat', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'base_add', value = '-1,-2', tags = 'foodRawMeat' },
        },
    },
})

Recipe('foodChiliDog', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCanChili', '1' },
        { 'foodGrilledMeat', '1' },
        { 'foodCornBread', '1' },
    },
})

Recipe('foodCornBread', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCornMeal', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('foodCornOnTheCob', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingGrill',
    tags = 'perkMasterChef,learnable,grill',
    ingredients = {
        { 'foodCropCorn', '1' },
    },
})

Recipe('foodEggBoiled', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,cookingPotFood',
    ingredients = {
        { 'foodEgg', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('foodFishTacos', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingGrill',
    tags = 'perkMasterChef,learnable,grill',
    ingredients = {
        { 'foodCanSalmon', '1' },
        { 'foodCornMeal', '2' },
    },
})

Recipe('foodGrilledMeat', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingGrill',
    tags = 'perkMasterChef,learnable,grill',
    ingredients = {
        { 'foodRawMeat', '5' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'base_add', value = '-1,-2', tags = 'foodRawMeat' },
        },
    },
})

Recipe('foodChickenWings', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingGrill',
    tags = 'perkMasterChef,learnable,grill',
    ingredients = {
        { 'domesticatedChicken', '1' },
        { 'foodCornMeal', '1' },
        { 'foodEgg', '1' },
        { 'resourceOil', '1' },
        { 'foodHoney', '1' },
    },
})

Recipe('foodChickenNuggets', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodGrilledMeat', '1' },
        { 'resourceFeather', '2' },
        { 'foodCornMeal', '1' },
        { 'resourceAnimalFat', '1' },
    },
})

Recipe('foodAshChickenStew', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'domesticatedChicken', '1' },
        { 'foodCropMushrooms', '2' },
        { 'foodCropCorn', '3' },
        { 'resourceCoal', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('foodRoadrunnerChickenJerky', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingGrill',
    tags = 'perkMasterChef,learnable,grill',
    ingredients = {
        { 'domesticatedChicken', '1' },
        { 'foodCropYuccaFruit', '2' },
        { 'resourcePotassiumNitratePowder', '1' },
        { 'drinkJarBeer', '1' },
    },
})

Recipe('foodHoboStew', {
    count = '1',
    craft_area = 'campfire',
    craft_time = '65',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodRottingFlesh', '10' },
        { 'foodCropPotato', '2' },
        { 'foodCropCorn', '2' },
        { 'resourceAnimalFat', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'base_add', value = '-2,-4', tags = 'foodRottingFlesh' },
        },
    },
})

Recipe('foodMeatStew', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodGrilledMeat', '1' },
        { 'foodCropPotato', '2' },
        { 'foodCropCorn', '2' },
        { 'resourceAnimalFat', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('foodHoneyGlazedSham', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCanSham', '1' },
        { 'foodCropCorn', '4' },
        { 'foodCropPotato', '1' },
        { 'resourceAnimalFat', '1' },
        { 'foodHoney', '1' },
    },
})

Recipe('foodHoneyBrisket', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodGrilledMeat', '3' },
        { 'foodCornMeal', '1' },
        { 'foodCropMushrooms', '1' },
        { 'resourceAnimalFat', '1' },
        { 'foodHoney', '1' },
    },
})

Recipe('foodGumboStew', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCanBeef', '1' },
        { 'foodCanPeas', '1' },
        { 'foodCanStock', '1' },
        { 'resourceAnimalFat', '3' },
        { 'drinkJarBoiledWater', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'base_add', value = '-1,-2', tags = 'resourceAnimalFat' },
        },
    },
})

Recipe('foodShepardsPie', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCanLamb', '1' },
        { 'foodCanPeas', '1' },
        { 'foodCropCorn', '1' },
        { 'resourceAnimalFat', '3' },
        { 'foodCropPotato', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'base_add', value = '-1,-2', tags = 'resourceAnimalFat' },
        },
    },
})

Recipe('foodSpaghetti', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCanBeef', '1' },
        { 'foodCanPasta', '1' },
        { 'foodCropMushrooms', '1' },
        { 'resourceAnimalFat', '3' },
        { 'drinkJarBoiledWater', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'base_add', value = '-1,-2', tags = 'resourceAnimalFat' },
        },
    },
})

Recipe('foodTunaFishGravyToast', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCanTuna', '1' },
        { 'foodCornMeal', '1' },
        { 'foodCornBread', '2' },
        { 'resourceAnimalFat', '3' },
        { 'foodCanPeas', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,3', operation = 'base_add', value = '-1,-2', tags = 'resourceAnimalFat' },
        },
    },
})

Recipe('foodShamChowder', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCanSham', '1' },
        { 'foodCropPotato', '2' },
        { 'foodCropCorn', '2' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('foodSteakAndPotato', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingGrill',
    tags = 'perkMasterChef,learnable,grill',
    ingredients = {
        { 'foodGrilledMeat', '1' },
        { 'foodCropPotato', '2' },
        { 'foodCropMushrooms', '2' },
        { 'resourceAnimalFat', '1' },
    },
})

Recipe('foodVegetableStew', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkMasterChef,learnable,cookingPotFood',
    ingredients = {
        { 'foodCropPotato', '2' },
        { 'foodCropCorn', '2' },
        { 'foodCropMushrooms', '2' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('medicalPlasterCast', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolBeaker',
    tags = 'learnable',
    ingredients = {
        { 'resourceCloth', '50' },
        { 'foodCornMeal', '8' },
        { 'resourceCrushedSand', '4' },
        { 'drinkJarBoiledWater', '2' },
    },
})

Recipe('resourceGlue', {
    count = '1',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'perkAdvancedEngineering,cookingPotChem',
    ingredients = {
        { 'resourceBone', '7' },
        { 'drinkJarBoiledWater', '1' },
    },
    effects = {
        { 'effect_group',
            { 'passive_effect', name = 'CraftingIngredientCount', level = '1,5', operation = 'base_add', value = '-1', tags = 'resourceBone' },
        },
    },
})

Recipe('resourcePaint', {
    count = '250',
    craft_area = 'campfire',
    craft_tool = 'toolCookingPot',
    tags = 'cookingPotChem',
    ingredients = {
        { 'resourceCropChrysanthemumPlant', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})

Recipe('resourcePaper', {
    count = '10',
    craft_area = 'campfire',
    craft_tool = 'toolBeaker',
    ingredients = {
        { 'resourceWood', '20' },
        { 'resourceGlue', '1' },
        { 'drinkJarBoiledWater', '1' },
    },
})
