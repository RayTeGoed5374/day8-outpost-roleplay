local VALID_TABS = {
    lobby = true,
    blackjack = true,
    roulette = true,
    slots = true,
    poker = true,
    craps = true,
    vault = true,
}

local function normalizeTab(tab)
    local t = type(tab) == 'string' and tab:lower() or 'lobby'
    if not VALID_TABS[t] then return 'lobby' end
    return t
end

local function buildPayload(source, tab)
    local balances = Casino.getBalances(source)
    local limits = Config.Limits or {}
    return {
        casinoName = Config.CasinoName or 'Outpost Grand Casino',
        currency = Config.Currency or '$',
        chipRate = Casino.chipRate(),
        cashoutFeePercent = tonumber(limits.CashoutFeePercent) or 0,
        tab = normalizeTab(tab),
        playerName = Casino.playerName(source),
        balances = balances,
        jackpot = Casino.getJackpot(),
        recentWins = Casino.recentWins,
        limits = {
            minBet = limits.MinBet or 10,
            maxBet = limits.MaxBet or 5000,
            maxBuyChips = limits.MaxBuyChips or 250000,
            maxCashoutChips = limits.MaxCashoutChips or 250000,
        },
        games = {
            blackjack = Casino.games.blackjack.getState(source),
            roulette = Casino.games.roulette.getState(source),
            slots = Casino.games.slots.getState(source),
            poker = Casino.games.poker.getState(source),
            craps = Casino.games.craps.getState(source),
            vault = Casino.games.vault.getState(source),
        },
    }
end

local function openCasino(source, tab)
    if type(source) ~= 'number' or source <= 0 or not GetPlayer(source) then return end
    local cleanTab = normalizeTab(tab)
    Casino.openPlayers[source] = cleanTab
    TriggerClientEvent('orp-casino:open', source, buildPayload(source, cleanTab))
end

local function openCashierTargetMenu(source)
    local b = Casino.getBalances(source)
    local items = {
        { label = 'Enter Casino Floor', icon = 'C', description = 'Open all 6 games & cashier', command = 'casino lobby' },
        { label = 'Blackjack Table', icon = 'B', description = '6-deck shoe, 3:2 natural', command = 'casino blackjack' },
        { label = 'European Roulette', icon = 'R', description = 'Single zero 0-36 multi-bet', command = 'casino roulette' },
        { label = 'Outpost Slots', icon = 'S', description = ('Progressive Jackpot: %d chips'):format(Casino.getJackpot()), command = 'casino slots' },
        { label = '5-Card Draw Poker', icon = 'P', description = 'Jacks or Better video poker', command = 'casino poker' },
        { label = 'Craps Table', icon = 'D', description = 'Pass, Don\'t Pass, Come & Field', command = 'casino craps' },
        { label = 'The Vault', icon = 'V', description = 'High-stakes tumbler lock crack', command = 'casino vault' },
    }
    local ok, opened = pcall(function()
        return exports['orp-target']:OpenMenu(source, {
            title = Config.CasinoName or 'Outpost Grand Casino',
            subtitle = ('Chips: %d | Cash: %s | Bank: %s'):format(b.chips, Casino.moneyStr(b.cash), Casino.moneyStr(b.bank)),
            items = items,
            checkCommands = false,
        })
    end)
    return ok and opened == true
end

local function registerWorldPoints()
    local loc = Config.Location
    if loc and loc.id and loc.shape and rawget(_G, 'AddZone') then
        pcall(AddZone, loc.id, loc.shape)
    end
    if Config.Blips ~= false and loc and loc.pos and rawget(_G, 'AddBlip') then
        pcall(AddBlip, 'orp_casino_main', {
            pos = loc.pos,
            label = loc.label or Config.CasinoName or 'Outpost Grand Casino',
            icon = Config.BlipSprite or 'ui_game_symbol_coin',
            sprite = Config.BlipSprite or 'ui_game_symbol_coin',
        })
    end

    local addInt = rawget(_G, 'AddInteraction')
    local addMk = rawget(_G, 'AddMarker')
    if not addInt then return end

    for _, st in ipairs(Config.Stations or {}) do
        if st.id and st.pos then
            if addMk then
                pcall(addMk, 'casino_' .. st.id, {
                    pos = { x = st.pos.x, y = st.pos.y - 0.9, z = st.pos.z },
                    type = 'cylinder',
                    color = { r = 224, g = 178, b = 58, a = 95 },
                })
            end
            pcall(addInt, 'casino_' .. st.id, {
                pos = { x = st.pos.x, y = st.pos.y + 0.8, z = st.pos.z },
                radius = tonumber(st.radius) or 3.0,
                text = 'Press {key} for ' .. tostring(st.label or 'Casino'),
                cooldownMs = 700,
            })
        end
    end
end

AddEventHandler('interactionPressed', function(player, id)
    if type(id) ~= 'string' or not player or not player.source then return end
    local sid = id:match('^casino_(.+)$')
    if not sid then return end
    for _, st in ipairs(Config.Stations or {}) do
        if st.id == sid then
            if st.id == 'cashier' then
                if openCashierTargetMenu(player.source) then return end
            end
            openCasino(player.source, st.tab or 'lobby')
            return
        end
    end
end)

if Config.AllowCommand ~= false then
    RegisterCommand('casino', function(source, args)
        if type(source) ~= 'number' or source <= 0 then return end
        if Config.CommandRequireLocation == true and not Casino.isAtCasino(source) then
            Casino.notify(source, 'You must be at ' .. (Config.CasinoName or 'the casino') .. ' to play.', 'error')
            return
        end
        local tab = args and args[1] or 'lobby'
        openCasino(source, tab)
    end, {
        help = 'Open the Outpost Grand Casino interface',
        params = { { name = 'game', help = 'optional: lobby, blackjack, roulette, slots, poker, craps, vault' } },
    })
end

RegisterNetEvent('orp-casino:open', {
    rate = 3,
    burst = 5,
    maxBytes = 128,
    args = { 'string?' },
}, function(tab)
    local source = source
    if Config.CommandRequireLocation == true and not Casino.isAtCasino(source) then
        Casino.notify(source, 'You must be at ' .. (Config.CasinoName or 'the casino') .. ' to play.', 'error')
        return
    end
    openCasino(source, tab)
end)

RegisterNetEvent('orp-casino:close', {
    rate = 5,
    burst = 8,
    maxBytes = 64,
}, function()
    local source = source
    Casino.openPlayers[source] = nil
end)

RegisterNetEvent('orp-casino:targetOpen', {
    rate = 4,
    burst = 6,
    maxBytes = 128,
    args = { 'string?' },
}, function(tab)
    local source = source
    openCasino(source, tab)
end)

RegisterNetEvent('orp-casino:cashier', {
    rate = 4,
    burst = 6,
    maxBytes = 256,
    args = { 'string', 'number', 'string?' },
}, function(mode, amount, account)
    local source = source
    local ok, msg = false, 'Invalid cashier request.'
    if mode == 'buy' then
        ok, msg = Casino.buyChips(source, amount, account)
    elseif mode == 'cashout' then
        ok, msg = Casino.cashoutChips(source, amount, account)
    end
    TriggerClientEvent('orp-casino:result', source, {
        kind = 'cashier',
        ok = ok,
        message = msg,
        balances = Casino.getBalances(source),
        jackpot = Casino.getJackpot(),
        recentWins = Casino.recentWins,
    })
end)

RegisterNetEvent('orp-casino:gameAction', {
    rate = 8,
    burst = 12,
    maxBytes = 2048,
    args = { 'string', 'string', 'table?' },
}, function(gameName, subAction, data)
    local source = source
    local g = Casino.games[gameName]
    if not g then
        TriggerClientEvent('orp-casino:result', source, {
            kind = 'game',
            game = gameName,
            ok = false,
            message = 'Unknown game.',
            balances = Casino.getBalances(source),
        })
        return
    end

    local ok, msg, gameState = g.handle(source, subAction, type(data) == 'table' and data or {})
    TriggerClientEvent('orp-casino:result', source, {
        kind = 'game',
        game = gameName,
        subAction = subAction,
        ok = ok,
        message = msg,
        state = gameState or g.getState(source),
        balances = Casino.getBalances(source),
        jackpot = Casino.getJackpot(),
        recentWins = Casino.recentWins,
    })
end)

AddEventHandler('playerDropped', function(player)
    local src = player and player.source
    if not src then return end
    Casino.openPlayers[src] = nil
    for _, g in pairs(Casino.games) do
        if g.cleanup then g.cleanup(src) end
    end
end)

-- Rounds live in memory only. On an ensure the unfinished ones are called off and their chips go back, so nobody
-- loses a bet that was already taken; free spins are kept for the new instance.
AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    for _, src in ipairs(GetPlayers() or {}) do
        src = tonumber(src) or src
        local back = 0
        for _, g in pairs(Casino.games) do
            if g.openStake then back = back + math.floor(tonumber(g.openStake(src)) or 0) end
        end
        if back > 0 and Casino.addChips(src, back, 'round void (casino restart)') then
            Casino.notify(src, ('The casino restarted: %d chips from your open round are back on your balance.'):format(back), 'info')
        end
    end
    for _, g in pairs(Casino.games) do
        if g.saveForRestart then g.saveForRestart() end
    end
end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    Casino.seedRng()
    Casino.loadState()
    registerWorldPoints()
    for _, src in ipairs(GetPlayers() or {}) do
        for _, g in pairs(Casino.games) do
            if g.loadAfterRestart then g.loadAfterRestart(tonumber(src) or src) end
        end
    end
    -- whatever is left belongs to players who left during the restart; they would have lost it by leaving anyway
    for _, key in ipairs(GetResourceKvpKeys('orp_casino:freespins:') or {}) do DeleteResourceKvp(key) end
    print(('started %s (jackpot: %d chips)'):format(Config.CasinoName or 'Outpost Grand Casino', Casino.getJackpot()))
end)

exports('GetChips', function(source)
    return Casino.getChips(source)
end)

exports('AddChips', function(source, amount, reason)
    return Casino.addChips(source, amount, reason)
end)

exports('RemoveChips', function(source, amount, reason)
    return Casino.removeChips(source, amount, reason)
end)

exports('GetJackpot', function()
    return Casino.getJackpot()
end)
