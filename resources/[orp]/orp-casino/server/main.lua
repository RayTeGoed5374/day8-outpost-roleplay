local core = exports['orp-core']
local casinos, openAt, lastSpin, hands = {}, {}, {}, {}

local RED = { [1] = true, [3] = true, [5] = true, [7] = true, [9] = true, [12] = true, [14] = true, [16] = true, [18] = true,
    [19] = true, [21] = true, [23] = true, [25] = true, [27] = true, [30] = true, [32] = true, [34] = true, [36] = true }
local RANKS = { 'A', '2', '3', '4', '5', '6', '7', '8', '9', '10', 'J', 'Q', 'K' }
local SUITS = { 'h', 'd', 'c', 's' }

local function reply(s, t) if type(s) == 'number' and s > 0 then SendChatMessage(s, t) end end
local function notify(s, t, kind)
    if type(s) ~= 'number' or s <= 0 then return end
    local n = rawget(_G, 'Notify')
    if n then n(s, t, { type = kind or 'info' }) else SendChatMessage(s, t) end
end
local function cur(n) return '$' .. tostring(math.floor(n)) end
local function log(message) TriggerEvent('orp:log', 'casino', message, {}) end
local function native(name) return rawget(_G, name) end

local function charId(player)
    if type(player) ~= 'number' or player <= 0 then return nil end
    local byChar = rawget(_G, 'GetPlayerCharacterId')
    if byChar then return byChar(player) end
    local s = GetPlayerSteamId(player)
    return s and (s:gsub('^Steam_', '')) or nil
end

local function nameOf(source)
    local c = core:GetCharacter(source)
    return c and c.name or ('#' .. tostring(source))
end

local function today()
    local t = os.date('*t')
    local day = math.floor(os.time({ year = t.year, month = t.month, day = t.day, hour = 12 }) / 86400)
    if t.hour < (Config.ResetHour or 0) then day = day - 1 end
    return day
end

local function account() return Config.Account == 'bank' and 'bank' or 'cash' end

local function lossToday(id)
    local d = GetPlayerData(id, 'casino')
    if not d or d.day ~= today() then return 0 end
    return math.max(0, (d.wagered or 0) - (d.won or 0))
end

local function lossLeft(id)
    local limit = Config.DailyLossLimit or 0
    if limit <= 0 then return nil end
    return math.max(0, limit - lossToday(id))
end

local function record(id, wagered, won, spin)
    local day = today()
    UpdatePlayerData(id, 'casino', function(d)
        if not d or d.day ~= day then d = { day = day, wagered = 0, won = 0, spins = 0 } end
        d.wagered, d.won, d.spins = d.wagered + wagered, d.won + won, d.spins + (spin and 1 or 0)
        return d
    end)
end

local function wheelOn() return type(Config.Wheel) == 'table' and #Config.Wheel > 0 end
local function diceOn() return type(Config.Dice) == 'table' end

local function payload(source, casinoId)
    local c, id = casinos[casinoId], charId(source)
    local symbols, wheel = {}, {}
    for _, s in ipairs(Config.Slots or {}) do symbols[#symbols + 1] = { id = s.id, pay = s.pay } end
    if wheelOn() then for _, s in ipairs(Config.Wheel) do wheel[#wheel + 1] = { mult = s.mult, count = s.count } end end
    return { id = casinoId, label = c.label, balance = core:GetMoney(source, account()), account = account(),
             minBet = Config.MinBet or 1, maxBet = Config.MaxBet or 1000, symbols = symbols,
             twoCherries = Config.TwoCherries or 0, roulette = Config.Roulette ~= false, lossLeft = lossLeft(id),
             blackjack = Config.Blackjack ~= false, blackjackPays = Config.BlackjackPays or 1.5,
             dice = diceOn() and Config.Dice or nil, wheel = wheelOn() and wheel or nil }
end

local function reel()
    local sum = 0
    for _, s in ipairs(Config.Slots) do sum = sum + s.weight end
    local r = math.random() * sum
    for _, s in ipairs(Config.Slots) do
        r = r - s.weight
        if r < 0 then return s end
    end
    return Config.Slots[#Config.Slots]
end

local function spinSlots(bet)
    local a, b, c = reel(), reel(), reel()
    local mult = 0
    if a.id == b.id and b.id == c.id then
        mult = a.pay
    else
        local cherries = (a.id == 'cherry' and 1 or 0) + (b.id == 'cherry' and 1 or 0) + (c.id == 'cherry' and 1 or 0)
        if cherries == 2 then mult = Config.TwoCherries or 0 end
    end
    return { reels = { a.id, b.id, c.id } }, math.floor(bet * mult)
end

local function spinRoulette(bet, kind, value)
    local n = math.random(0, 36)
    local win = false
    if kind == 'number' then win = n == value
    elseif kind == 'red' then win = RED[n] == true
    elseif kind == 'black' then win = n ~= 0 and not RED[n]
    elseif kind == 'odd' then win = n ~= 0 and n % 2 == 1
    elseif kind == 'even' then win = n ~= 0 and n % 2 == 0
    elseif kind == 'low' then win = n >= 1 and n <= 18
    elseif kind == 'high' then win = n >= 19 end
    local mult = win and (kind == 'number' and 36 or 2) or 0
    return { number = n, color = n == 0 and 'green' or (RED[n] and 'red' or 'black') }, bet * mult
end

local function rollDice(bet, kind)
    local a, b = math.random(1, 6), math.random(1, 6)
    local sum = a + b
    local win = (kind == 'under' and sum < 7) or (kind == 'seven' and sum == 7) or (kind == 'over' and sum > 7)
    return { dice = { a, b }, sum = sum }, win and math.floor(bet * (Config.Dice[kind] or 0)) or 0
end

local function spinWheel(bet)
    local sum = 0
    for _, s in ipairs(Config.Wheel) do sum = sum + s.count end
    local r, at = math.random(1, sum), 0
    for i, s in ipairs(Config.Wheel) do
        at = at + s.count
        if r <= at then return { segment = i, mult = s.mult }, math.floor(bet * s.mult) end
    end
end

local function card() return { r = RANKS[math.random(1, 13)], s = SUITS[math.random(1, 4)] } end

local function total(cards)
    local sum, aces = 0, 0
    for _, c in ipairs(cards) do
        if c.r == 'A' then sum, aces = sum + 11, aces + 1
        elseif c.r == 'J' or c.r == 'Q' or c.r == 'K' then sum = sum + 10
        else sum = sum + tonumber(c.r) end
    end
    while sum > 21 and aces > 0 do sum, aces = sum - 10, aces - 1 end
    return sum
end

local function handView(source, h, payout, outcome)
    local dealer = h.dealer
    if not outcome then dealer = { h.dealer[1], { r = '?', s = '?' } } end
    return { game = 'blackjack', bet = h.bet, player = h.player, dealer = dealer, playerTotal = total(h.player),
             dealerTotal = outcome and total(h.dealer) or total({ h.dealer[1] }), state = outcome and 'done' or 'playing',
             outcome = outcome, payout = payout or 0, canDouble = not outcome and #h.player == 2 and not h.doubled,
             balance = core:GetMoney(source, account()), lossLeft = lossLeft(h.id) }
end

local function settle(source, h, outcome)
    hands[source] = nil
    local payout = 0
    if outcome == 'blackjack' then payout = h.bet + math.floor(h.bet * (Config.BlackjackPays or 1.5))
    elseif outcome == 'win' then payout = h.bet * 2
    elseif outcome == 'push' then payout = h.bet end
    if payout > 0 then core:AddMoney(source, account(), payout, 'casino win blackjack') end
    record(h.id, 0, payout, false)
    if payout >= h.bet * 3 then log(('%s won %s at blackjack'):format(nameOf(source), cur(payout))) end
    TriggerEvent('orp:casinoSpin', h.id, 'blackjack', h.bet, payout)
    return handView(source, h, payout, outcome)
end

local function dealerPlays(source, h)
    local mine = total(h.player)
    if mine > 21 then return settle(source, h, 'bust') end
    while total(h.dealer) < 17 do h.dealer[#h.dealer + 1] = card() end
    local theirs = total(h.dealer)
    if theirs > 21 or mine > theirs then return settle(source, h, 'win') end
    if mine == theirs then return settle(source, h, 'push') end
    return settle(source, h, 'lose')
end

local function deal(source, id, bet)
    local h = { id = id, bet = bet, player = { card(), card() }, dealer = { card(), card() } }
    hands[source] = h
    local p, d = total(h.player) == 21, total(h.dealer) == 21
    if p and d then return settle(source, h, 'push') end
    if p then return settle(source, h, 'blackjack') end
    if d then return settle(source, h, 'lose') end
    return handView(source, h)
end

local function blackjackAction(source, action)
    local h = hands[source]
    if not h then return false, 'deal a hand first' end
    if action == 'hit' then
        h.player[#h.player + 1] = card()
        local t = total(h.player)
        if t > 21 then return true, settle(source, h, 'bust') end
        if t == 21 then return true, dealerPlays(source, h) end
        return true, handView(source, h)
    elseif action == 'stand' then
        return true, dealerPlays(source, h)
    elseif action == 'double' then
        if #h.player ~= 2 or h.doubled then return false, 'you can only double on your first two cards' end
        local left = lossLeft(h.id)
        if left and h.bet > left then return false, ('your daily limit is reached (%s left)'):format(cur(left)) end
        local ok, err = core:RemoveMoney(source, account(), h.bet, 'casino bet blackjack')
        if not ok then return false, err or 'not enough money' end
        record(h.id, h.bet, 0, false)
        h.bet, h.doubled = h.bet * 2, true
        h.player[#h.player + 1] = card()
        return true, dealerPlays(source, h)
    end
    return false, 'unknown move'
end

local KINDS = { number = true, red = true, black = true, odd = true, even = true, low = true, high = true }
local DICE = { under = true, seven = true, over = true }

local function play(source, game, bet, kind, value)
    local id, casinoId = charId(source), openAt[source]
    if not id or not core:GetCharacter(source) then return false, 'no character loaded' end
    if not casinoId or not casinos[casinoId] then return false, 'open a casino table first' end
    if not IsPlayerInZone(source, 'casino_' .. casinoId) then return false, 'you walked away from the table' end
    if game == 'blackjack' then
        if Config.Blackjack == false then return false, 'no blackjack here' end
        if kind ~= 'deal' then return blackjackAction(source, kind) end
        if hands[source] then return false, 'finish your hand first' end
    end
    bet = math.floor(tonumber(bet) or 0)
    if bet < (Config.MinBet or 1) or bet > (Config.MaxBet or 1000) then
        return false, ('bets are %s to %s'):format(cur(Config.MinBet or 1), cur(Config.MaxBet or 1000))
    end
    if game == 'roulette' then
        if Config.Roulette == false then return false, 'no roulette here' end
        if not KINDS[kind] then return false, 'unknown bet' end
        if kind == 'number' then
            value = math.floor(tonumber(value) or -1)
            if value < 0 or value > 36 then return false, 'pick a number from 0 to 36' end
        end
    elseif game == 'dice' then
        if not diceOn() then return false, 'no dice here' end
        if not DICE[kind] then return false, 'unknown bet' end
    elseif game == 'wheel' then
        if not wheelOn() then return false, 'no wheel here' end
    elseif game ~= 'slots' and game ~= 'blackjack' then
        return false, 'unknown game'
    end
    local now = os.time()
    if lastSpin[source] and now - lastSpin[source] < (Config.SpinCooldownSeconds or 0) then return false, 'wait a moment' end
    local left = lossLeft(id)
    if left and bet > left then return false, ('your daily limit is reached (%s left)'):format(cur(left)) end
    local ok, err = core:RemoveMoney(source, account(), bet, 'casino bet ' .. game)
    if not ok then return false, err or 'not enough money' end
    lastSpin[source] = now
    if game == 'blackjack' then
        record(id, bet, 0, true)
        return true, deal(source, id, bet)
    end
    local result, payout
    if game == 'slots' then result, payout = spinSlots(bet)
    elseif game == 'roulette' then result, payout = spinRoulette(bet, kind, value)
    elseif game == 'dice' then result, payout = rollDice(bet, kind)
    else result, payout = spinWheel(bet) end
    if payout > 0 then core:AddMoney(source, account(), payout, 'casino win ' .. game) end
    record(id, bet, payout, true)
    if payout >= bet * 20 then log(('%s won %s on %s with a bet of %s'):format(nameOf(source), cur(payout), game, cur(bet))) end
    TriggerEvent('orp:casinoSpin', id, game, bet, payout)
    result.game, result.bet, result.payout = game, bet, payout
    result.balance, result.lossLeft = core:GetMoney(source, account()), lossLeft(id)
    return true, result
end

RegisterNetEvent('orp-casino:play', function(game, bet, kind, value)
    local source = source
    if type(source) ~= 'number' or source <= 0 then return end
    local ok, res = play(source, game, bet, kind, value)
    if ok then
        TriggerClientEvent('orp-casino:result', source, res)
    else
        TriggerClientEvent('orp-casino:error', source, res)
    end
end)

local function standOnLeave(source)
    local h = hands[source]
    if not h then return end
    local res = dealerPlays(source, h)
    reply(source, ('Blackjack: you stood on %d, the dealer has %d. %s'):format(res.playerTotal, res.dealerTotal,
        res.payout > 0 and ('You get ' .. cur(res.payout) .. '.') or 'You lose.'))
end

RegisterNetEvent('orp-casino:closed', function()
    local source = source
    if type(source) ~= 'number' then return end
    standOnLeave(source)
    openAt[source] = nil
end)

local function open(source, casinoId)
    if not casinos[casinoId] then return end
    if not core:GetCharacter(source) then return notify(source, 'Casino: no character loaded', 'error') end
    openAt[source] = casinoId
    TriggerClientEvent('orp-casino:open', source, payload(source, casinoId))
end

AddEventHandler('interactionPressed', function(player, id)
    local casinoId = type(id) == 'string' and id:match('^casino_(.+)$')
    if casinoId then open(player.source, casinoId) end
end)

local function setup(c)
    casinos[c.id] = c
    AddZone('casino_' .. c.id, { type = 'sphere', center = c.pos, radius = 8 })
    local add, mk, bl = native('AddInteraction'), native('AddMarker'), native('AddBlip')
    if add then add('casino_' .. c.id, { pos = c.pos, radius = 2.5, text = ('Press {key} to play at %s'):format(c.label) }) end
    if mk then mk('casino_' .. c.id, { pos = { x = c.pos.x, y = c.pos.y - 0.95, z = c.pos.z }, type = 'cylinder', color = { r = 198, g = 43, b = 47, a = 80 } }) end
    if bl and Config.Blips ~= false then pcall(bl, 'casino_' .. c.id, { pos = c.pos, label = c.label }) end
end

local function remove(id)
    local ri, rm, rb, rz = native('RemoveInteraction'), native('RemoveMarker'), native('RemoveBlip'), native('RemoveZone')
    for _, f in ipairs({ ri, rm, rb, rz }) do if f then pcall(f, 'casino_' .. id) end end
    casinos[id] = nil
end

local function save()
    local list = {}
    for _, c in pairs(casinos) do if not c.fromConfig then list[#list + 1] = c end end
    SetResourceKvp('casinos', list)
end

RegisterCommand('casino', function(source, args)
    args = args or {}
    if type(source) == 'number' and source > 0 and not IsPlayerAceAllowed(source, 'orp.admin') then return reply(source, 'Only for staff.') end
    local sub = args[1]
    if sub == 'add' then
        local id = args[2] and args[2]:lower():gsub('[^%w_]', '')
        local p = GetPlayer(source)
        if not id or id == '' or not p then return reply(source, '/casino add <id> [label]') end
        if casinos[id] and casinos[id].fromConfig then return reply(source, 'That id is in config.lua') end
        if casinos[id] then remove(id) end
        local c = { id = id, label = #args > 2 and table.concat(args, ' ', 3) or id,
                    pos = { x = math.floor(p.position.x * 10 + 0.5) / 10, y = math.floor(p.position.y * 10 + 0.5) / 10, z = math.floor(p.position.z * 10 + 0.5) / 10 } }
        setup(c)
        save()
        log(('%s put casino table %s at %.0f %.0f %.0f'):format(nameOf(source), id, c.pos.x, c.pos.y, c.pos.z))
        return reply(source, ('Casino table %s is here.'):format(c.label))
    elseif sub == 'remove' then
        local c = args[2] and casinos[args[2]]
        if not c then return reply(source, '/casino remove <id>') end
        if c.fromConfig then return reply(source, 'That table is in config.lua') end
        remove(c.id)
        save()
        return reply(source, 'Removed ' .. c.label)
    elseif sub == 'list' then
        local any = false
        for _, c in pairs(casinos) do any = true; reply(source, ('%s (%s) at %.0f %.0f %.0f'):format(c.label, c.id, c.pos.x, c.pos.y, c.pos.z)) end
        if not any then reply(source, 'No casino tables.') end
        return
    end
    reply(source, '/casino add <id> [label], /casino remove <id>, /casino list')
end, { help = 'Staff: place casino tables' })

AddEventHandler('playerDropped', function(player)
    hands[player.source], openAt[player.source], lastSpin[player.source] = nil, nil, nil
end)

AddEventHandler('orp:characterDeleted', function(id) DeletePlayerData(id, 'casino') end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    for _, c in ipairs(Config.Casinos or {}) do c.fromConfig = true; setup(c) end
    for _, c in ipairs(GetResourceKvp('casinos') or {}) do if not casinos[c.id] then setup(c) end end
    local n = 0
    for _ in pairs(casinos) do n = n + 1 end
    print(('%d casino table(s), bets %s-%s, daily loss limit %s'):format(n, cur(Config.MinBet or 1), cur(Config.MaxBet or 1000),
        (Config.DailyLossLimit or 0) > 0 and cur(Config.DailyLossLimit) or 'none'))
end)

exports('Play', play)
exports('GetLossToday', function(player) local id = charId(player) or player; return lossToday(id) end)
exports('GetCasinos', function() return casinos end)
