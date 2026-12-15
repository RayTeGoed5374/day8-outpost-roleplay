-- orp-trader settings. Shops are Navezgane POIs; on another map, put your own positions here.
-- pos = where to stand (the "Press E" point once Day8 has interaction prompts, day8-core#45);
-- radius = the area where the chat commands work until then.
local function at(x, y, z) return { x = x, y = y, z = z } end

Config = {
    -- The vanilla traders are switched off while orp-trader runs (Day8 turns them back on when it stops)
    DisableVanillaTraders = true,

    -- Catalogs: { item, price, stock = the most a shop keeps (default DefaultStock) }
    Catalogs = {
        food = {
            { item = 'foodCanChili', price = 40 }, { item = 'foodCanBeef', price = 40 }, { item = 'foodCanTuna', price = 35 },
            { item = 'foodCanPasta', price = 35 }, { item = 'foodCanSoup', price = 30 }, { item = 'foodCornBread', price = 45 },
            { item = 'foodBaconAndEggs', price = 90 }, { item = 'foodSteakAndPotato', price = 110 }, { item = 'foodBlueberryPie', price = 120 },
        },
        drinks = {
            { item = 'drinkJarBoiledWater', price = 25 }, { item = 'drinkJarPureMineralWater', price = 35 }, { item = 'drinkJarRedTea', price = 45 },
            { item = 'drinkJarCoffee', price = 50 }, { item = 'drinkCanMegaCrush', price = 90 }, { item = 'drinkJarBeer', price = 60 },
        },
        medical = {
            { item = 'medicalBandage', price = 25 }, { item = 'medicalFirstAidBandage', price = 60 }, { item = 'medicalFirstAidKit', price = 160 },
            { item = 'medicalSplint', price = 40 }, { item = 'drugPainkillers', price = 120 }, { item = 'drugAntibiotics', price = 150 },
            { item = 'drugVitamins', price = 90 }, { item = 'medicalAloeCream', price = 45 },
        },
        tools = {
            { item = 'meleeToolAxeT1IronFireaxe', price = 450, stock = 5 }, { item = 'meleeToolPickT1IronPickaxe', price = 450, stock = 5 },
            { item = 'meleeToolShovelT1IronShovel', price = 350, stock = 5 }, { item = 'meleeToolRepairT1ClawHammer', price = 300, stock = 5 },
            { item = 'meleeToolSalvageT1Wrench', price = 300, stock = 5 }, { item = 'toolCookingPot', price = 150, stock = 5 },
        },
        building = {
            { item = 'resourceWood', price = 3, stock = 2000 }, { item = 'resourceForgedIron', price = 12, stock = 500 },
            { item = 'resourceNail', price = 2, stock = 1000 }, { item = 'resourceDuctTape', price = 30, stock = 50 },
            { item = 'resourceCement', price = 8, stock = 500 }, { item = 'resourceConcreteMix', price = 15, stock = 500 },
            { item = 'resourceClayLump', price = 2, stock = 1000 },
        },
        parts = {
            { item = 'resourceMechanicalParts', price = 40, stock = 50 }, { item = 'resourceElectricParts', price = 50, stock = 50 },
            { item = 'resourceSpring', price = 25, stock = 50 }, { item = 'resourceRepairKit', price = 150, stock = 20 },
            { item = 'ammoGasCan', price = 5, stock = 1000 }, { item = 'resourceOil', price = 8, stock = 200 },
        },
        ammo = {
            { item = 'ammo9mmBulletBall', price = 6, stock = 500 }, { item = 'ammo44MagnumBulletBall', price = 9, stock = 300 },
            { item = 'ammo762mmBulletBall', price = 9, stock = 300 }, { item = 'ammoShotgunShell', price = 7, stock = 300 },
            { item = 'ammoArrowStone', price = 2, stock = 300 }, { item = 'ammoArrowIron', price = 4, stock = 300 },
        },
        hunting = {
            { item = 'gunBowT1WoodenBow', price = 400, stock = 5 }, { item = 'gunBowT1IronCrossbow', price = 900, stock = 3 },
        },
        weapons = {
            { item = 'gunHandgunT1Pistol', price = 1800, stock = 3 }, { item = 'gunHandgunT2Magnum44', price = 3500, stock = 2 },
            { item = 'gunShotgunT1DoubleBarrel', price = 2800, stock = 2 }, { item = 'gunShotgunT2PumpShotgun', price = 5000, stock = 1 },
            { item = 'gunRifleT1HuntingRifle', price = 3800, stock = 2 }, { item = 'gunRifleT2LeverActionRifle', price = 6500, stock = 1 },
        },
        blackmarket = {
            { item = 'gunHandgunT1Pistol', price = 4000, stock = 2 }, { item = 'gunShotgunT2PumpShotgun', price = 9000, stock = 1 },
            { item = 'ammo9mmBulletBall', price = 15, stock = 300 }, { item = 'ammoShotgunShell', price = 15, stock = 200 },
            { item = 'drugSteroids', price = 400, stock = 10 }, { item = 'drugRecog', price = 350, stock = 10 },
        },
        -- job buyers: fixed prices per piece, paid into the bank, with the daily cap
        wood = { { item = 'resourceWood', price = 1 } },
        ore = {
            { item = 'resourceScrapIron', price = 1 }, { item = 'resourceScrapLead', price = 2 }, { item = 'resourceCoal', price = 1 },
            { item = 'resourcePotassiumNitratePowder', price = 1 }, { item = 'resourceSilverNugget', price = 20 },
            { item = 'resourceGoldNugget', price = 40 }, { item = 'resourceRawDiamond', price = 150 },
        },
        stone = { { item = 'resourceScrapIron', price = 1 }, { item = 'resourceScrapLead', price = 2 }, { item = 'resourceCoal', price = 1 }, { item = 'resourceClayLump', price = 1 } },
        crops = { { item = 'foodCropCorn', price = 3 }, { item = 'foodCropPotato', price = 3 }, { item = 'foodCropBlueberries', price = 3 }, { item = 'resourceCropCottonPlant', price = 2 } },
    },

    -- kind 'trader' and 'store': sell their catalogs and buy back what they sell at SellPercent.
    -- 'blackmarket': black money only, no licence asked, no blip. 'buyer': only buys (from `job`).
    -- license = an orp-core licence needed to buy; jobDiscounts = percent for members on duty;
    -- robbable = /robstore works (stores, not traders); blip = map icon (day8-core#45).
    Shops = {
        { id = 'trader_bob',  label = "Bob's Trading Post",  kind = 'trader', pos = at(971, 67, -1536), radius = 30,
          sells = { 'tools', 'building', 'food', 'drinks' }, blip = { icon = 'ui_game_symbol_shopping_cart' } },
        { id = 'trader_hugh', label = "Hugh's Outfitters",   kind = 'trader', pos = at(-927, 77, 1747), radius = 30,
          sells = { 'ammo', 'hunting', 'food', 'drinks' }, license = { hunting = 'hunting' }, jobDiscounts = { police = 10 },
          blip = { icon = 'ui_game_symbol_shopping_cart' } },
        { id = 'trader_jen',  label = "Jen's Supplies",      kind = 'trader', pos = at(220, 75, -114), radius = 30,
          sells = { 'medical', 'food', 'drinks' }, jobDiscounts = { ambulance = 15 }, blip = { icon = 'ui_game_symbol_shopping_cart' } },
        { id = 'trader_joel', label = "Joel's Workshop",     kind = 'trader', pos = at(-1556, 67, -1185), radius = 30,
          sells = { 'parts', 'tools', 'building' }, jobDiscounts = { mechanic = 15 }, blip = { icon = 'ui_game_symbol_shopping_cart' } },
        { id = 'trader_rekt', label = "Rekt's Pawn & Trade", kind = 'trader', pos = at(458, 62, 674), radius = 30,
          sells = { 'food', 'drinks', 'parts' }, buysAlso = { 'tools', 'medical', 'ammo', 'weapons' }, blip = { icon = 'ui_game_symbol_shopping_cart' } },

        { id = 'store_bakery',   label = 'Station Street Bakery', kind = 'store', pos = at(-462, 77, 1800), radius = 18,
          sells = { 'food', 'drinks' }, jobDiscounts = { police = 20 }, robbable = true, blip = { icon = 'ui_game_symbol_fork' } },
        { id = 'store_pharmacy', label = 'Northside Pharmacy',    kind = 'store', pos = at(632, 62, 1293), radius = 18,
          sells = { 'medical' }, jobDiscounts = { ambulance = 20 }, robbable = true, blip = { icon = 'ui_game_symbol_medical' } },
        { id = 'store_guns',     label = 'Liberty Arms',          kind = 'store', pos = at(-1064, 82, 1658), radius = 35,
          sells = { 'weapons', 'ammo' }, license = { weapons = 'weapon' }, jobDiscounts = { police = 20 }, robbable = true,
          blip = { icon = 'ui_game_symbol_gun' } },
        { id = 'store_hardware', label = 'East End Hardware',     kind = 'store', pos = at(724, 62, 657), radius = 22,
          sells = { 'tools', 'building', 'parts' }, jobDiscounts = { mechanic = 15 }, robbable = true, blip = { icon = 'ui_game_symbol_wrench' } },
        { id = 'store_grocery',  label = 'Southside Grocery',     kind = 'store', pos = at(1338, 62, -1529), radius = 22,
          sells = { 'food', 'drinks' }, robbable = true, blip = { icon = 'ui_game_symbol_fork' } },

        { id = 'blackmarket', label = 'A man in the waterworks', kind = 'blackmarket', pos = at(-407, 62, -883), radius = 15,
          sells = { 'blackmarket' } },

        { id = 'lumberyard', label = 'Lumber yard (sawmill)',     kind = 'buyer', job = 'lumberjack', pos = at(1670, 82, 1612), radius = 50, buys = { 'wood' },
          blip = { icon = 'ui_game_symbol_wood' } },
        { id = 'mine',       label = 'Mine office (east)',        kind = 'buyer', job = 'miner', pos = at(1421, 64, -427), radius = 50, buys = { 'ore' },
          blip = { icon = 'ui_game_symbol_mining' } },
        { id = 'quarry',     label = 'Quarry office (west)',      kind = 'buyer', job = 'miner', pos = at(-1855, 73, 307), radius = 50, buys = { 'stone' },
          blip = { icon = 'ui_game_symbol_mining' } },
        { id = 'market',     label = 'Farmers market (big farm)', kind = 'buyer', job = 'farmer', pos = at(819, 62, 938), radius = 50, buys = { 'crops' },
          blip = { icon = 'ui_game_symbol_farming' } },
    },

    -- Stock: the most a shop keeps per item unless the catalog says otherwise, and how fast it refills
    DefaultStock = 25,
    RestockPercentPerHour = 10,
    -- Prices move with stock: full stock = PriceAtFull x the base price, empty = PriceAtEmpty;
    -- stock above full (players sold it) goes down to PriceFloor
    PriceAtFull = 0.9,
    PriceAtEmpty = 1.4,
    PriceFloor = 0.6,
    -- Traders buy back at this part of their current price; their stock goes up to MaxStockFactor x full
    SellPercent = 35,
    MaxStockFactor = 2,

    -- Daily deal: one item per shop per day at this discount
    DealPercent = 25,
    -- Reputation: money spent at one shop gives a lasting discount there
    Reputation = {
        { spent = 2000,  label = 'Regular', discount = 5 },
        { spent = 10000, label = 'Loyal',   discount = 10 },
        { spent = 50000, label = 'VIP',     discount = 15 },
    },
    -- The most all discounts together
    MaxDiscount = 40,

    -- Job buyers: the most money per player per day, the most pieces per sale
    BuyerDailyCap = 5000,
    MaxPerSale = 2000,
    -- The most of one item per purchase
    MaxPerPurchase = 500,

    -- Store robberies: /robstore inside a robbable store; stay inside for Seconds while the police get
    -- an alarm. The take is black money.
    Robbery = {
        MinPolice = 2,
        Seconds = 90,
        CooldownMinutes = 60,
        Take = { 800, 2500 },
    },
}
