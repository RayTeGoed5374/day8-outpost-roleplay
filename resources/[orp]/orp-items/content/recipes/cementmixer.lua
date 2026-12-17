Recipe('resourceConcreteMix', {
    count = '1',
    craft_area = 'cementMixer',
    tags = 'cementMixerCrafting',
    ingredients = {
        { 'resourceCrushedSand', '1' },
        { 'resourceRockSmall', '1' },
        { 'resourceCement', '1' },
    },
})

Recipe('resourceCrushedSand', {
    count = '1',
    craft_area = 'cementMixer',
    tags = 'cementMixerCrafting',
    ingredients = {
        { 'resourceRockSmall', '1' },
    },
})

Recipe('terrGravel', {
    count = '1',
    craft_area = 'cementMixer',
    tags = 'cementMixerCrafting',
    ingredients = {
        { 'resourceCrushedSand', '10' },
        { 'resourceRockSmall', '10' },
    },
})

Recipe('terrAsphalt', {
    count = '1',
    craft_area = 'cementMixer',
    tags = 'cementMixerCrafting',
    ingredients = {
        { 'resourceCrushedSand', '8' },
        { 'resourceRockSmall', '17' },
        { 'resourceOilShale', '5' },
    },
})

Recipe('terrStone', {
    count = '1',
    craft_area = 'cementMixer',
    tags = 'cementMixerCrafting',
    ingredients = {
        { 'resourceCrushedSand', '10' },
        { 'resourceRockSmall', '18' },
        { 'resourceCement', '4' },
    },
})
