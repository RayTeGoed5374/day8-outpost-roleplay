local core = exports['orp-core']
local kiosks = {}

local function reply(s, t) if type(s) == 'number' and s > 0 then SendChatMessage(s, t) end end
local function notify(s, t, kind)
    if type(s) ~= 'number' or s <= 0 then return end
    local n = rawget(_G, 'Notify')
    if n then n(s, t, { type = kind or 'info' }) else SendChatMessage(s, t) end
end
local function cur(n) return '$' .. tostring(math.floor(n)) end
local function log(message) TriggerEvent('orp:log', 'lottery', message, {}) end
local function native(name) return rawget(_G, name) end
local function account() return Config.Account == 'cash' and 'cash' or 'bank' end

local function steamOf(source)
    local s = GetPlayerSteamId(source)
    return s and (s:gsub('^Steam_', '')) or nil
end

local function charId(player)
    if type(player) ~= 'number' or player <= 0 then return nil end
    local byChar = rawget(_G, 'GetPlayerCharacterId')
    if byChar then return byChar(player) end
    return steamOf(player)
end

local function nameOf(source)
    local c = core:GetCharacter(source)
    return c and c.name or ('#' .. tostring(source))
end

local function nextDrawAfter(now)
    local t = os.date('*t', now)
    local at = os.time({ year = t.year, month = t.month, day = t.day, hour = Config.DrawHour or 20, min = 0, sec = 0 })
    if at <= now then
        at = os.time({ year = t.year, month = t.month, day = t.day + 1, hour = Config.DrawHour or 20, min = 0, sec = 0 })
    end
    return at
end

local function round()
    return GetResourceKvp('round') or { number = 1, pot = Config.SeedPot or 0, tickets = {}, nextDraw = nextDrawAfter(os.time()) }
end

local function ticketCount(r)
    local total, players = 0, 0
    for _, t in pairs(r.tickets) do total, players = total + t.count, players + 1 end
    return total, players
end

local function atKiosk(source)
    for id, k in pairs(kiosks) do
        if IsPlayerInZone(source, 'lottery_' .. id) then return k end
    end
    return nil
end

local function whenText(at)
    local left = math.max(0, at - os.time())
    return ('%s (in %dh %02dm)'):format(os.date('%H:%M', at), math.floor(left / 3600), math.floor(left % 3600 / 60))
end

local function info(source)
    local r, id = round(), charId(source)
    local total, players = ticketCount(r)
    local mine = id and r.tickets[id] and r.tickets[id].count or 0
    reply(source, ('Lottery draw #%d: pot %s, %d ticket(s) from %d player(s), draw at %s.'):format(r.number, cur(r.pot), total, players, whenText(r.nextDraw)))
    reply(source, ('You have %d of at most %d ticket(s). A ticket costs %s: /lottery buy <count> at a kiosk.'):format(mine, Config.MaxTickets or 10, cur(Config.TicketPrice or 100)))
end

local function buy(source, count)
    count = math.floor(tonumber(count) or 0)
    local id = charId(source)
    if not id or not core:GetCharacter(source) then return false, 'no character loaded' end
    if count < 1 then return false, 'buy at least one ticket' end
    if not atKiosk(source) then return false, 'buy tickets at a lottery kiosk' end
    local price, max = Config.TicketPrice or 100, Config.MaxTickets or 10
    local have = 0
    local r = round()
    if r.tickets[id] then have = r.tickets[id].count end
    count = math.min(count, max - have)
    if count < 1 then return false, ('you already hold %d ticket(s), the most for one draw'):format(have) end
    local cost = count * price
    local ok, err = core:RemoveMoney(source, account(), cost, 'lottery tickets')
    if not ok then return false, err or 'not enough money' end
    local house = math.floor(cost * (Config.HousePercent or 0) / 100)
    local granted = 0
    UpdateResourceKvp('round', function(r2)
        r2 = r2 or round()
        local t = r2.tickets[id] or { count = 0, steam = steamOf(source), name = nameOf(source) }
        granted = math.max(0, math.min(count, max - t.count))
        t.count = t.count + granted
        if granted > 0 then r2.tickets[id] = t end
        r2.pot = r2.pot + math.floor(granted * price * (100 - (Config.HousePercent or 0)) / 100)
        return r2
    end)
    if granted < count then core:AddMoney(source, account(), (count - granted) * price, 'lottery refund') end
    if granted > 0 and house > 0 and Config.HouseSociety then
        core:AddSocietyMoney(Config.HouseSociety, math.floor(granted * price * (Config.HousePercent or 0) / 100), 'lottery tickets')
    end
    log(('%s bought %d lottery ticket(s)'):format(nameOf(source), granted))
    return granted > 0, granted
end

local function sourceOfChar(id)
    for _, s in ipairs(GetPlayers() or {}) do
        if charId(s) == id then return s end
    end
    return nil
end

local function draw()
    local r = round()
    local total, players = ticketCount(r)
    if total < (Config.MinTickets or 1) or players < (Config.MinPlayers or 1) then
        UpdateResourceKvp('round', function(r2)
            r2 = r2 or r
            r2.nextDraw = nextDrawAfter(os.time())
            return r2
        end)
        SendChatMessage(-1, ('Lottery: too few tickets for draw #%d. The pot of %s rolls over to tomorrow.'):format(r.number, cur(r.pot)))
        log(('draw #%d rolled over: %d ticket(s), pot %d'):format(r.number, total, r.pot))
        return nil
    end
    local pick, winnerId = math.random(1, total), nil
    for id, t in pairs(r.tickets) do
        pick = pick - t.count
        if pick <= 0 then winnerId = id break end
    end
    local w = r.tickets[winnerId]
    UpdateResourceKvp('round', function()
        return { number = r.number + 1, pot = Config.SeedPot or 0, tickets = {}, nextDraw = nextDrawAfter(os.time()) }
    end)
    local online = sourceOfChar(winnerId)
    if online then
        core:AddMoney(online, account(), r.pot, 'lottery win')
        notify(online, ('You won the lottery: %s!'):format(cur(r.pot)), 'success')
    else
        core:AddMoney(w.steam or winnerId, account(), r.pot, 'lottery win')
    end
    UpdateResourceKvp('history', function(list)
        list = list or {}
        table.insert(list, 1, { number = r.number, time = os.time(), pot = r.pot, tickets = total, winner = w.name })
        while #list > 10 do table.remove(list) end
        return list
    end)
    SendChatMessage(-1, ('Lottery draw #%d: %s wins %s with %d of %d ticket(s)!'):format(r.number, w.name, cur(r.pot), w.count, total))
    log(('draw #%d: %s won %d (%d ticket(s) sold)'):format(r.number, w.name, r.pot, total))
    TriggerEvent('orp-lottery:drawn', winnerId, r.pot, r.number)
    return winnerId, r.pot
end

local function tick()
    if os.time() >= round().nextDraw then draw() end
    SetTimeout(60000, tick)
end

RegisterCommand('lottery', function(source, args)
    args = args or {}
    if type(source) ~= 'number' or source <= 0 then
        if args[1] == 'draw' then draw() end
        return
    end
    local sub = args[1]
    if sub == 'buy' then
        local ok, res = buy(source, args[2])
        if not ok then return notify(source, 'Lottery: ' .. tostring(res), 'error') end
        notify(source, ('You bought %d lottery ticket(s).'):format(res), 'success')
        return info(source)
    elseif sub == 'history' then
        local list = GetResourceKvp('history') or {}
        if #list == 0 then return reply(source, 'No draws yet.') end
        for _, h in ipairs(list) do
            reply(source, ('#%d %s: %s won %s (%d tickets)'):format(h.number, os.date('%d-%m %H:%M', h.time), h.winner, cur(h.pot), h.tickets))
        end
        return
    elseif sub == 'draw' then
        if not IsPlayerAceAllowed(source, 'orp.admin') then return reply(source, 'Only for staff.') end
        log(('%s started the draw by hand'):format(nameOf(source)))
        if not draw() then reply(source, 'No winner: too few tickets or players.') end
        return
    end
    info(source)
end, { help = 'Lottery: pot, tickets and the draw' })

AddEventHandler('interactionPressed', function(player, id)
    local kioskId = type(id) == 'string' and id:match('^lottery_(.+)$')
    if kioskId and kiosks[kioskId] then info(player.source) end
end)

local function setup(k)
    kiosks[k.id] = k
    AddZone('lottery_' .. k.id, { type = 'sphere', center = k.pos, radius = 5 })
    local add, mk, bl = native('AddInteraction'), native('AddMarker'), native('AddBlip')
    if add then add('lottery_' .. k.id, { pos = k.pos, radius = 2.5, text = ('Press {key} for the lottery at %s'):format(k.label) }) end
    if mk then mk('lottery_' .. k.id, { pos = { x = k.pos.x, y = k.pos.y - 0.95, z = k.pos.z }, type = 'cylinder', color = { r = 227, g = 84, b = 26, a = 90 } }) end
    if bl and Config.Blips ~= false then
        local ok, err = pcall(bl, 'lottery_' .. k.id, { pos = k.pos, icon = Config.BlipIcon or 'ui_game_symbol_coin', label = k.label })
        if not ok then print(('blip %s: %s'):format(k.id, tostring(err))) end
    end
end

local function remove(id)
    for _, f in ipairs({ native('RemoveInteraction'), native('RemoveMarker'), native('RemoveBlip'), native('RemoveZone') }) do
        pcall(f, 'lottery_' .. id)
    end
    kiosks[id] = nil
end

local function save()
    local list = {}
    for _, k in pairs(kiosks) do if not k.fromConfig then list[#list + 1] = k end end
    SetResourceKvp('kiosks', list)
end

RegisterCommand('lotterykiosk', function(source, args)
    args = args or {}
    if type(source) == 'number' and source > 0 and not IsPlayerAceAllowed(source, 'orp.admin') then return reply(source, 'Only for staff.') end
    local sub = args[1]
    if sub == 'add' then
        local id = args[2] and args[2]:lower():gsub('[^%w_]', '')
        local p = GetPlayer(source)
        if not id or id == '' or not p then return reply(source, '/lotterykiosk add <id> [label]') end
        if kiosks[id] and kiosks[id].fromConfig then return reply(source, 'That id is in config.lua') end
        if kiosks[id] then remove(id) end
        local k = { id = id, label = #args > 2 and table.concat(args, ' ', 3) or 'Lottery kiosk',
                    pos = { x = math.floor(p.position.x * 10 + 0.5) / 10, y = math.floor(p.position.y * 10 + 0.5) / 10, z = math.floor(p.position.z * 10 + 0.5) / 10 } }
        setup(k)
        save()
        log(('%s put lottery kiosk %s at %.0f %.0f %.0f'):format(nameOf(source), id, k.pos.x, k.pos.y, k.pos.z))
        return reply(source, ('%s is here.'):format(k.label))
    elseif sub == 'remove' then
        local k = args[2] and kiosks[args[2]]
        if not k then return reply(source, '/lotterykiosk remove <id>') end
        if k.fromConfig then return reply(source, 'That kiosk is in config.lua') end
        remove(k.id)
        save()
        return reply(source, 'Removed ' .. k.label)
    elseif sub == 'list' then
        local any = false
        for _, k in pairs(kiosks) do any = true; reply(source, ('%s (%s) at %.0f %.0f %.0f'):format(k.label, k.id, k.pos.x, k.pos.y, k.pos.z)) end
        if not any then reply(source, 'No lottery kiosks.') end
        return
    end
    reply(source, '/lotterykiosk add <id> [label], /lotterykiosk remove <id>, /lotterykiosk list')
end, { help = 'Staff: place lottery kiosks' })

AddEventHandler('orp:characterDeleted', function(id)
    UpdateResourceKvp('round', function(r)
        if r and r.tickets then r.tickets[id] = nil end
        return r
    end)
end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    for _, k in ipairs(Config.Kiosks or {}) do k.fromConfig = true; setup(k) end
    for _, k in ipairs(GetResourceKvp('kiosks') or {}) do if not kiosks[k.id] then setup(k) end end
    if not GetResourceKvp('round') then SetResourceKvp('round', round()) end
    local n = 0
    for _ in pairs(kiosks) do n = n + 1 end
    local r = round()
    print(('%d lottery kiosk(s), draw #%d at %s, pot %s'):format(n, r.number, os.date('%Y-%m-%d %H:%M', r.nextDraw), cur(r.pot)))
    tick()
end)

exports('GetPot', function() return round().pot end)
exports('GetRound', function()
    local r = round()
    local total, players = ticketCount(r)
    return { number = r.number, pot = r.pot, tickets = total, players = players, nextDraw = r.nextDraw }
end)
exports('GetTickets', function(player)
    local id = charId(player)
    local t = id and round().tickets[id]
    return t and t.count or 0
end)
exports('BuyTickets', buy)
exports('Draw', draw)
