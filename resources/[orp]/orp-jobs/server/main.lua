-- orp-jobs: deliveries live in memory (a restart cancels routes; the crates are then worthless).
-- Player data 'sales' = { day, total } for the daily cap; 'lastRoute' for the route cooldown.
-- Items move through Day8's GiveItem (drops at the feet) and TakeItem (all or nothing, async).
local core = exports['orp-core']
local routes = {}         -- SteamID64 -> { dest, startedAt, distance, pay, deadline }
local zones = {}          -- zone id -> { kind = 'depot'|'dest'|'buyer'|'locker', def }
local lockerUsed = {}     -- lockerId .. SteamID64 -> time

local D = Config.Deliveries
local function reply(s, t) if type(s) == 'number' and s > 0 then SendChatMessage(s, t) end end
local function cur(n) return '$' .. tostring(math.floor(n)) end

local function steamId(player)
    if type(player) == 'string' then return player:match('^%d+$') and player or nil end
    if type(player) ~= 'number' or player <= 0 then return nil end
    local s = GetPlayerSteamId(player)
    return s and (s:gsub('^Steam_', '')) or nil
end

local function sourceOf(id)
    for _, p in ipairs(core:GetOnlinePlayers()) do if p.id == id then return p.source end end
    return nil
end

local function nameOf(id)
    local c = id and core:GetCharacter(id)
    return c and c.name or tostring(id)
end

local function log(message) TriggerEvent('orp:log', 'jobs', message, {}) end

local function centre(shape)
    return shape.center or { x = (shape.min.x + shape.max.x) / 2, y = shape.min.y, z = (shape.min.z + shape.max.z) / 2 }
end

local function dist2d(a, b) return math.sqrt((a.x - b.x) ^ 2 + (a.z - b.z) ^ 2) end

local function hasJob(id, job) return core:GetCharacter(id) ~= nil and core:GetJob(id).name == job end

local function find(list, id) for _, x in ipairs(list) do if x.id == id then return x end end return nil end

-- -------------------------------------------------------------- deliveries

local function routeFor(destId)
    local dest = find(D.Destinations, destId)
    if not dest then return nil end
    local d = dist2d(centre(D.Depot.shape), centre(dest.shape))
    local km = d / 1000
    return {
        dest = dest.id, label = dest.label, distance = math.floor(d),
        pay = math.floor(D.BasePay + D.PayPerKm * km),
        minSeconds = math.floor(d / D.MaxSpeed),
        limit = math.floor(D.SecondsPerKm * km + D.ExtraSeconds),
    }
end

local function startDelivery(player, destId)
    local id = steamId(player)
    if not id or not hasJob(id, D.Job) then return false, 'only for truckers (/jobs)' end
    if routes[id] then return false, 'you already have a route (/route)' end
    local last = GetPlayerData(id, 'lastRoute')
    if last and os.time() - last < D.CooldownMinutes * 60 then return false, 'wait a moment before the next route' end
    if not destId then
        local pick = D.Destinations[math.random(#D.Destinations)]
        destId = pick.id
    end
    local r = routeFor(destId)
    if not r then return false, 'unknown destination' end
    local src = sourceOf(id)
    if not src then return false, 'the trucker must be online to load the cargo' end
    local given, err = GiveItem(src, D.CargoItem, D.CargoCount)
    if not given then return false, 'could not load the cargo: ' .. tostring(err) end
    r.startedAt = os.time()
    routes[id] = r
    SetPlayerData(id, 'lastRoute', r.startedAt)
    return true, r
end

-- Checks the time of a delivery and pays it. Used by /deliver after the crates were taken.
local function settle(player, r, now)
    local id = steamId(player)
    if not id or not r then return false, 'no route' end
    now = now or os.time()
    local took = now - r.startedAt
    if took < r.minSeconds then
        log(('%s delivered %s in %d s, faster than possible (%d s)'):format(nameOf(id), r.dest, took, r.minSeconds))
        return false, 'that was faster than any vehicle; the delivery is refused'
    end
    if took > r.limit then return false, ('too late (limit %d min)'):format(math.floor(r.limit / 60)) end
    core:AddMoney(id, 'bank', r.pay, 'delivery ' .. r.dest)
    local share = math.floor(r.pay * D.SocietyPercent / 100)
    if share > 0 then core:AddSocietyMoney(D.Job, share, 'delivery ' .. r.dest) end
    log(('%s delivered to %s: %d m in %d s, %s'):format(nameOf(id), r.dest, r.distance, took, cur(r.pay)))
    TriggerEvent('orp:deliveryDone', id, r.dest, r.distance, took, r.pay)
    return true, r.pay
end

-- ----------------------------------------------------------------- buyers

local function today() return os.date('%Y-%m-%d') end

local function quote(player, buyerId, item, count)
    local id = steamId(player)
    local b = find(Config.Buyers, buyerId)
    if not id or not core:GetCharacter(id) then return false, 'unknown player' end
    if not b then return false, 'unknown buyer' end
    if b.job and not hasJob(id, b.job) then return false, ('only %s sell here (/jobs)'):format(b.job) end
    local price = b.items[item]
    if not price then return false, 'not bought here (/prices)' end
    local n = tonumber(count)
    if not n or n < 1 or n ~= math.floor(n) then return false, 'a whole number' end
    n = math.min(n, Config.MaxPerSale)
    local s = GetPlayerData(id, 'sales')
    local done = (s and s.day == today()) and s.total or 0
    local room = Config.DailyCap - done
    if room <= 0 then return false, 'you sold the most for today' end
    n = math.min(n, math.floor(room / price))
    if n < 1 then return false, 'you sold the most for today' end
    return true, n, n * price
end

-- Pays a sale after the items were taken
local function payout(player, buyerId, item, n, amount)
    local id = steamId(player)
    core:AddMoney(id, 'bank', amount, ('sold %s x%d'):format(item, n))
    UpdatePlayerData(id, 'sales', function(s)
        if not s or s.day ~= today() then s = { day = today(), total = 0 } end
        s.total = s.total + amount
        return s
    end)
    log(('%s sold %s x%d at %s for %s'):format(nameOf(id), item, n, buyerId, cur(amount)))
    return true
end

-- ---------------------------------------------------------------- lockers

local function takeFromLocker(player, lockerId, index)
    local id = steamId(player)
    local l = find(Config.Lockers, lockerId)
    if not l then return false, 'unknown locker' end
    if not id or not hasJob(id, l.job) or not core:IsOnDuty(id) then return false, ('only for %s on duty'):format(l.job) end
    local s = l.items[tonumber(index)]
    if not s then return false, 'no such item (/locker)' end
    local k = lockerId .. id
    if lockerUsed[k] and os.time() - lockerUsed[k] < Config.LockerCooldownMinutes * 60 then return false, 'wait a few minutes' end
    local src = sourceOf(id)
    if not src then return false, 'must be online' end
    local ok, err = core:RemoveSocietyMoney(l.job, s.cost, 'locker ' .. s.item)
    if not ok then return false, 'the job account cannot pay (' .. tostring(err) .. ')' end
    local given, gerr = GiveItem(src, s.item, s.count)
    if not given then
        core:AddSocietyMoney(l.job, s.cost, 'locker refund')
        return false, tostring(gerr)
    end
    lockerUsed[k] = os.time()
    log(('%s took %s x%d from %s'):format(nameOf(id), s.item, s.count, lockerId))
    return true, s
end

-- --------------------------------------------------------------- commands

local function zoneOf(source, kind)
    for zid, z in pairs(zones) do
        if z.kind == kind and IsPlayerInZone(source, zid) then return z.def end
    end
    return nil
end

local function bearingText(source, shape)
    local p = GetPlayer(source)
    if not p then return '' end
    local c = centre(shape)
    local dx, dz = c.x - p.position.x, c.z - p.position.z
    local names = { 'N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW' }
    local a = math.deg((math.atan2 or math.atan)(dx, dz)) % 360
    return ('%d m %s'):format(math.floor(math.sqrt(dx * dx + dz * dz)), names[math.floor((a + 22.5) / 45) % 8 + 1])
end

RegisterCommand('startdelivery', function(source)
    if not zoneOf(source, 'depot') then return reply(source, ('Routes start at the %s, %s.'):format(D.Depot.label, bearingText(source, D.Depot.shape))) end
    local ok, r = startDelivery(source)
    if not ok then return reply(source, 'No route: ' .. tostring(r)) end
    reply(source, ('[ffd200]Route:[-] %d cargo crates to %s, %d m. Pay %s. Time limit %d min. /route'):format(
        D.CargoCount, r.label, r.distance, cur(r.pay), math.floor(r.limit / 60)))
end, { help = 'Starts a delivery (truckers, at the depot)' })

RegisterCommand('route', function(source)
    local r = routes[steamId(source)]
    if not r then return reply(source, 'No route. /startdelivery at the depot.') end
    local dest = find(D.Destinations, r.dest)
    local left = r.startedAt + r.limit - os.time()
    reply(source, ('%s: %s, %d min left, pay %s.'):format(r.label, bearingText(source, dest.shape), math.max(0, math.floor(left / 60)), cur(r.pay)))
end, { help = 'Where your delivery goes' })

RegisterCommand('deliver', function(source)
    local id = steamId(source)
    local r = id and routes[id]
    if not r then return reply(source, 'No route. /startdelivery at the depot.') end
    local here = zoneOf(source, 'dest')
    if not here or here.id ~= r.dest then return reply(source, ('This is not %s (%s).'):format(r.label, bearingText(source, find(D.Destinations, r.dest).shape))) end
    TakeItem(source, D.CargoItem, D.CargoCount, function(taken, why)
        if not taken then return reply(source, ('Bring all %d cargo crates (%s).'):format(D.CargoCount, tostring(why))) end
        routes[id] = nil
        local ok, res = settle(id, r)
        reply(source, ok and ('Delivered. %s on your bank.'):format(cur(res)) or ('Not paid: ' .. tostring(res)))
    end)
end, { help = 'Hands in the cargo at the destination' })

RegisterCommand('canceldelivery', function(source)
    local id = steamId(source)
    if not routes[id] then return reply(source, 'No route.') end
    routes[id] = nil
    reply(source, 'Route cancelled. The crates are worthless now.')
end, { help = 'Cancels your delivery' })

RegisterCommand('prices', function(source)
    local b = zoneOf(source, 'buyer')
    local list = b and { b } or Config.Buyers
    for _, x in ipairs(list) do
        local items = {}
        for item, price in pairs(x.items) do items[#items + 1] = ('%s %s'):format(item, cur(price)) end
        table.sort(items)
        reply(source, ('[ffd200]%s[-]%s: %s'):format(x.label, x.job and (' (' .. x.job .. ')') or '', table.concat(items, ', ')))
    end
end, { help = 'What the buyers pay per piece' })

RegisterCommand('sell', function(source, args)
    local b = zoneOf(source, 'buyer')
    if not b then return reply(source, 'Sell at a buyer (/prices).') end
    local item = args[1]
    if not item then return reply(source, 'Usage: /sell <item> <count|all>') end
    local function sellCount(count)
        local ok, n, amount = quote(source, b.id, item, count)
        if not ok then return reply(source, 'Not sold: ' .. tostring(n)) end
        TakeItem(source, item, n, function(taken, why)
            if not taken then return reply(source, 'Not sold: ' .. tostring(why)) end
            payout(source, b.id, item, n, amount)
            reply(source, ('Sold %s x%d for %s.'):format(item, n, cur(amount)))
        end)
    end
    if args[2] == 'all' or not args[2] then
        if not b.items[item] then return reply(source, 'Not bought here (/prices).') end
        GetItemCount(source, item, function(c)
            if not c or c < 1 then return reply(source, 'You carry none.') end
            sellCount(c)
        end)
    else
        sellCount(args[2])
    end
end, { help = 'Sells to the buyer you stand at', params = { { name = 'item' }, { name = 'count', help = 'a number or all' } } })

RegisterCommand('locker', function(source, args)
    local l = zoneOf(source, 'locker')
    if not l then return reply(source, 'Not at a job locker.') end
    if not args[1] then
        reply(source, ('[ffd200]%s[-] (%s on duty, paid by the job account): /locker <number>'):format(l.label, l.job))
        for i, s in ipairs(l.items) do reply(source, ('%d. %s x%d, %s'):format(i, s.item, s.count, cur(s.cost))) end
        return
    end
    local ok, res = takeFromLocker(source, l.id, args[1])
    reply(source, ok and ('%s x%d is at your feet.'):format(res.item, res.count) or ('Not taken: ' .. tostring(res)))
end, { help = 'A job locker: list or take supplies', params = { { name = 'number', help = 'optional' } } })

-- ----------------------------------------------------------------- events

AddEventHandler('zoneEnter', function(player, zone)
    local z = zones[zone]
    if not z then return end
    local s = player.source
    if z.kind == 'depot' and hasJob(steamId(s), D.Job) then
        reply(s, ('[ffd200]%s[-]: /startdelivery'):format(z.def.label))
    elseif z.kind == 'dest' then
        local r = routes[steamId(s)]
        if r and r.dest == z.def.id then reply(s, ('[ffd200]%s[-]: /deliver'):format(z.def.label)) end
    elseif z.kind == 'buyer' then
        reply(s, ('[ffd200]%s[-]: /prices, /sell <item> <count|all>'):format(z.def.label))
    elseif z.kind == 'locker' and hasJob(steamId(s), z.def.job) then
        reply(s, ('[ffd200]%s[-]: /locker'):format(z.def.label))
    end
end)

AddEventHandler('playerDropped', function(player)
    local id = steamId(player.source)
    if id then routes[id] = nil end
end)

AddEventHandler('orp:characterDeleted', function(id)
    routes[id] = nil
    DeletePlayerData(id, 'sales')
    DeletePlayerData(id, 'lastRoute')
end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    local function add(zid, kind, def) AddZone(zid, def.shape) zones[zid] = { kind = kind, def = def } end
    add('jobs_' .. D.Depot.id, 'depot', D.Depot)
    for _, d in ipairs(D.Destinations) do add('jobs_' .. d.id, 'dest', d) end
    for _, b in ipairs(Config.Buyers) do add('jobs_buyer_' .. b.id, 'buyer', b) end
    for _, l in ipairs(Config.Lockers) do add('jobs_locker_' .. l.id, 'locker', l) end
    local jobs, missing = core:GetJobs(), {}
    for _, j in ipairs({ D.Job }) do if not jobs[j] then missing[#missing + 1] = j end end
    for _, b in ipairs(Config.Buyers) do if b.job and not jobs[b.job] then missing[#missing + 1] = b.job end end
    for _, l in ipairs(Config.Lockers) do if not jobs[l.job] then missing[#missing + 1] = l.job end end
    print(('%d destinations, %d buyers, %d lockers%s'):format(#D.Destinations, #Config.Buyers, #Config.Lockers,
        #missing > 0 and ('; jobs missing in orp-core: ' .. table.concat(missing, ', ')) or ''))
end)

-- ---------------------------------------------------------------- exports
-- No location checks; a player is a source or a SteamID64.

exports('GetRoute', function(destId) return routeFor(destId) end)
exports('StartDelivery', startDelivery)
exports('GetActiveRoute', function(player) local id = steamId(player) return id and routes[id] or nil end)
-- Pays a delivery as if the crates were handed in at `now` (for tests and other resources)
exports('SettleDelivery', function(player, destId, startedAt, now)
    local r = routeFor(destId)
    if not r then return false, 'unknown destination' end
    r.startedAt = startedAt
    return settle(player, r, now)
end)
exports('Quote', quote)
exports('Payout', payout)
exports('TakeFromLocker', takeFromLocker)
