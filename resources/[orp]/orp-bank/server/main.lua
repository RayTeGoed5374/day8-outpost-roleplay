-- orp-bank: zones from Config.Locations (Day8 AddZone); the commands only work inside one, checked
-- with IsPlayerInZone at the moment of the command. Money moves through orp-core (atomic).
-- Statement: player data 'statement' (this resource), the last Config.StatementLines lines.
local core = exports['orp-core']
local locations = {}      -- id -> location

local function reply(s, t) SendChatMessage(s, t) end
local function cur(n) return '$' .. tostring(math.floor(n)) end

local function here(source, needBank)
    for id, loc in pairs(locations) do
        if IsPlayerInZone(source, id) and (not needBank or loc.type == 'bank') then return loc end
    end
    return nil
end

local function nearest(source, needBank)
    local p = GetPlayer(source)
    if not p then return nil end
    local best, bestD
    for _, loc in pairs(locations) do
        if not needBank or loc.type == 'bank' then
            local c = loc.shape.center or { x = (loc.shape.min.x + loc.shape.max.x) / 2, z = (loc.shape.min.z + loc.shape.max.z) / 2 }
            local d = math.sqrt((p.position.x - c.x) ^ 2 + (p.position.z - c.z) ^ 2)
            if not bestD or d < bestD then best, bestD = loc, d end
        end
    end
    return best, bestD
end

local function notHere(source, needBank)
    local loc, d = nearest(source, needBank)
    reply(source, loc and ('Go to a %s. Nearest: %s, about %d m away.'):format(needBank and 'bank' or 'bank or ATM', loc.label, math.floor(d))
        or 'There is no bank on this map.')
end

local function statement(player, line)
    UpdatePlayerData(player, 'statement', function(s)
        s = s or {}
        table.insert(s, 1, line)
        while #s > Config.StatementLines do table.remove(s) end
        return s
    end)
end

local function steamId(player)
    if type(player) == 'string' then return player end
    local s = GetPlayerSteamId(player)
    return s and (s:gsub('^Steam_', '')) or nil
end

-- ------------------------------------------------------------ the logic

local function deposit(player, amount, where)
    local ok, res = core:MoveMoney(player, 'cash', 'bank', amount, 'deposit ' .. (where or ''))
    if ok then statement(steamId(player), { t = os.time(), kind = 'deposit', amount = tonumber(amount), balance = res.bank, where = where }) end
    return ok, res
end

local function withdraw(player, amount, where)
    local ok, res = core:MoveMoney(player, 'bank', 'cash', amount, 'withdraw ' .. (where or ''))
    if ok then statement(steamId(player), { t = os.time(), kind = 'withdraw', amount = tonumber(amount), balance = res.bank, where = where }) end
    return ok, res
end

local function transfer(from, to, amount, where)
    local n = tonumber(amount)
    if not n then return false, 'bad amount' end
    local fee = math.floor(n * Config.TransferFeePercent / 100)
    if fee > 0 and core:GetMoney(from, 'bank') < n + fee then return false, 'not enough money for the amount plus the fee' end
    local ok, err = core:TransferMoney(from, to, 'bank', n, 'bank transfer')
    if not ok then return false, err end
    if fee > 0 then core:RemoveMoney(from, 'bank', fee, 'transfer fee') end
    local fromId, toId = steamId(from), steamId(to)
    statement(fromId, { t = os.time(), kind = 'transfer out', amount = n, fee = fee, other = toId, balance = core:GetMoney(fromId, 'bank'), where = where })
    statement(toId, { t = os.time(), kind = 'transfer in', amount = n, other = fromId, balance = core:GetMoney(toId, 'bank'), where = where })
    return true, fee
end

-- ------------------------------------------------------------- commands

local function amountArg(source, arg, account)
    if arg == 'all' then return core:GetMoney(source, account) end
    return tonumber(arg)
end

RegisterCommand('deposit', function(source, args)
    local loc = here(source)
    if not loc then return notHere(source) end
    local n = amountArg(source, args[1], 'cash')
    if not n or n <= 0 then return reply(source, 'Usage: /deposit <amount|all>') end
    local ok, res = deposit(source, n, loc.id)
    reply(source, ok and ('Deposited %s. Bank %s, cash %s.'):format(cur(n), cur(res.bank), cur(res.cash)) or ('Not deposited: ' .. tostring(res)))
end, { help = 'Puts cash in the bank (at a bank or ATM)', params = { { name = 'amount', help = 'a number or all' } } })

RegisterCommand('withdraw', function(source, args)
    local loc = here(source)
    if not loc then return notHere(source) end
    local n = amountArg(source, args[1], 'bank')
    if not n or n <= 0 then return reply(source, 'Usage: /withdraw <amount|all>') end
    if loc.type == 'atm' and n > Config.AtmMaxWithdraw then
        return reply(source, ('An ATM gives at most %s at a time; the bank has no limit.'):format(cur(Config.AtmMaxWithdraw)))
    end
    local ok, res = withdraw(source, n, loc.id)
    reply(source, ok and ('Withdrew %s. Bank %s, cash %s.'):format(cur(n), cur(res.bank), cur(res.cash)) or ('Not withdrawn: ' .. tostring(res)))
end, { help = 'Takes cash from the bank (at a bank or ATM)', params = { { name = 'amount', help = 'a number or all' } } })

RegisterCommand('transfer', function(source, args)
    local loc = here(source, true)
    if not loc then return notHere(source, true) end
    local target, n = tonumber(args[1]), tonumber(args[2])
    if not target or not GetPlayer(target) or target == source or not n then return reply(source, 'Usage: /transfer <player id> <amount>') end
    local ok, res = transfer(source, target, n, loc.id)
    if not ok then return reply(source, 'Not transferred: ' .. tostring(res)) end
    reply(source, ('Transferred %s%s.'):format(cur(n), res > 0 and (' (fee ' .. cur(res) .. ')') or ''))
    reply(target, ('You received %s on your bank account.'):format(cur(n)))
end, { help = 'Sends bank money to another player (at a bank)', params = { { name = 'id' }, { name = 'amount' } } })

RegisterCommand('statement', function(source)
    if not here(source, true) then return notHere(source, true) end
    local s = GetPlayerData(source, 'statement') or {}
    if #s == 0 then return reply(source, 'Your statement is empty.') end
    for i = 1, math.min(8, #s) do
        local l = s[i]
        reply(source, ('%s %s %s -> %s'):format(os.date('%d-%m %H:%M', l.t), l.kind, cur(l.amount), cur(l.balance or 0)))
    end
end, { help = 'Your last bank transactions (at a bank)' })

-- ---------------------------------------------------------------- zones

AddEventHandler('zoneEnter', function(player, zone)
    local loc = locations[zone]
    if not loc or rawget(_G, 'AddInteraction') then return end
    reply(player.source, loc.type == 'bank'
        and ('[ffd200]%s[-]: /deposit, /withdraw, /transfer, /statement'):format(loc.label)
        or ('[ffd200]%s[-]: /deposit, /withdraw (max %s)'):format(loc.label, cur(Config.AtmMaxWithdraw)))
end)

local function notify(s, t, kind)
    local n = rawget(_G, 'Notify')
    if n then n(s, t, { type = kind or 'info' }) else SendChatMessage(s, t) end
end

AddEventHandler('interactionPressed', function(player, id)
    local loc = type(id) == 'string' and locations[id:match('^bank_(.+)$') or '']
    if not loc then return end
    local s = player.source
    notify(s, ('%s: cash %s, bank %s'):format(loc.label, cur(core:GetMoney(s, 'cash')), cur(core:GetMoney(s, 'bank'))))
    reply(s, loc.type == 'bank' and '/deposit <amount|all>, /withdraw <amount|all>, /transfer <id> <amount>, /statement'
        or ('/deposit <amount|all>, /withdraw <amount|all> (max %s)'):format(cur(Config.AtmMaxWithdraw)))
end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    local n = 0
    local add = rawget(_G, 'AddInteraction')
    for _, loc in ipairs(Config.Locations) do
        AddZone(loc.id, loc.shape)
        locations[loc.id] = loc
        n = n + 1
        local pos = loc.point or loc.shape.center
        if add and pos then
            add('bank_' .. loc.id, { pos = pos, radius = loc.type == 'bank' and 3 or 2.5, text = loc.type == 'bank' and 'Press {key} to use the bank' or 'Press {key} to use the ATM' })
        end
    end
    print(('%d bank locations'):format(n))
end)

exports('Deposit', deposit)
exports('Withdraw', withdraw)
exports('Transfer', transfer)
exports('GetStatement', function(player) return GetPlayerData(steamId(player), 'statement') or {} end)
exports('GetLocations', function() return Config.Locations end)
exports('ClearStatement', function(player)
    local id = steamId(player)
    if not id then return false end
    DeletePlayerData(id, 'statement')
    return true
end)

-- a deleted character's statement goes with it
AddEventHandler('orp:characterDeleted', function(id) DeletePlayerData(id, 'statement') end)
