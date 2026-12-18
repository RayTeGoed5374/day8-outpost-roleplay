local core = exports['orp-core']
local meters, rideOf = {}, {}
local tokens = 0

local function reply(s, t) if type(s) == 'number' and s > 0 then SendChatMessage(s, t) end end
local function notify(s, t, kind)
    if type(s) ~= 'number' or s <= 0 then return end
    local n = rawget(_G, 'Notify')
    if n then n(s, t, { type = kind or 'info' }) else SendChatMessage(s, t) end
end
local function cur(n) return '$' .. tostring(math.floor(n)) end
local function log(message) TriggerEvent('orp:log', 'taxi', message, {}) end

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

local function fareFor(metres)
    local f = (Config.BaseFare or 0) + (Config.PerKm or 0) * metres / 1000
    return math.min(Config.MaxFare or f, math.floor(f + 0.5))
end

local function km(metres) return ('%.1f km'):format(metres / 1000) end

local function canDrive(source)
    local job = core:GetJob(source)
    if not job or job.name ~= (Config.Job or 'taxi') then return false, 'only for taxi drivers' end
    if Config.RequireDuty ~= false and not core:IsOnDuty(source) then return false, 'go on duty first' end
    local v, seat = GetPlayerVehicle(source)
    if not v or seat ~= 0 then return false, 'sit behind the wheel of your taxi' end
    return true, v
end

local function shareOf(fare, n)
    if Config.SplitFare ~= false and n > 1 then return math.ceil(fare / n) end
    return fare
end

local function stop(driver, why)
    local m = meters[driver]
    if not m then return end
    meters[driver] = nil
    local riders = {}
    for p in pairs(m.passengers) do
        riders[#riders + 1] = p
        rideOf[p] = nil
    end
    for _, p in ipairs(m.left) do
        if GetPlayer(p) then riders[#riders + 1] = p end
    end
    local fare = fareFor(m.metres)
    local each = shareOf(fare, #riders)
    local billed = 0
    for _, p in ipairs(riders) do
        local ok, res = pcall(function()
            return exports['orp-billing']:SendBill(driver, p, each, ('Taxi fare, %s'):format(km(m.metres)))
        end)
        if ok and res then
            billed = billed + each
            notify(p, ('Taxi fare %s for %s: see /bills.'):format(cur(each), km(m.metres)))
        else
            notify(driver, ('No invoice for %s; use /bill.'):format(nameOf(p)), 'error')
        end
    end
    local id = charId(driver)
    if id then
        UpdatePlayerData(id, 'taximeter', function(d)
            d = d or { fares = 0, metres = 0, billed = 0 }
            d.fares, d.metres, d.billed = d.fares + 1, d.metres + math.floor(m.metres), d.billed + billed
            return d
        end)
    end
    notify(driver, ('Meter stopped (%s): %s, %s billed to %d passenger(s).'):format(why, km(m.metres), cur(billed), #riders), 'success')
    log(('%s: fare %s for %s, %d passenger(s), billed %d (%s)'):format(nameOf(driver), cur(fare), km(m.metres), #riders, billed, why))
end

local function sample(driver, token)
    local m = meters[driver]
    if not m or m.token ~= token then return end
    local v, seat = GetPlayerVehicle(driver)
    if not v or seat ~= 0 or v.entityId ~= m.vehicle then return stop(driver, 'driver left the taxi') end
    local aboard = {}
    for _, p in ipairs(v.passengers or {}) do aboard[p] = true end
    for p in pairs(m.passengers) do
        if not aboard[p] then
            m.passengers[p] = nil
            rideOf[p] = nil
            notify(p, 'You left the taxi; the driver bills the ride when the meter stops.')
            m.left[#m.left + 1] = p
        end
    end
    local pos = v.position
    if pos and m.last then
        local dx, dy, dz = pos.x - m.last.x, pos.y - m.last.y, pos.z - m.last.z
        local d = math.sqrt(dx * dx + dy * dy + dz * dz)
        local secs = Config.SampleSeconds or 5
        if d <= (Config.MaxSpeed or 60) * secs then m.metres = m.metres + d end
    end
    m.last = pos or m.last
    if next(m.passengers) == nil then
        return stop(driver, 'no passengers aboard')
    end
    SetTimeout((Config.SampleSeconds or 5) * 1000, function() sample(driver, token) end)
end

local function start(driver)
    if meters[driver] then return false, 'the meter is already running (/meter stop)' end
    local ok, v = canDrive(driver)
    if not ok then return false, v end
    local passengers, n = {}, 0
    for _, p in ipairs(v.passengers or {}) do
        if p ~= driver and core:GetCharacter(p) and not rideOf[p] then passengers[p] = true; n = n + 1 end
    end
    if n == 0 then return false, 'no passengers aboard' end
    tokens = tokens + 1
    meters[driver] = { vehicle = v.entityId, passengers = passengers, left = {}, metres = 0, last = v.position, token = tokens, started = os.time() }
    for p in pairs(passengers) do
        rideOf[p] = driver
        notify(p, ('Taxi meter on: %s plus %s per km%s.'):format(cur(Config.BaseFare or 0), cur(Config.PerKm or 0),
            (Config.MaxFare and (', at most ' .. cur(Config.MaxFare)) or '')))
    end
    local token = tokens
    SetTimeout((Config.SampleSeconds or 5) * 1000, function() sample(driver, token) end)
    log(('%s started the meter with %d passenger(s)'):format(nameOf(driver), n))
    return true, n
end

local function status(m)
    local n = 0
    for _ in pairs(m.passengers) do n = n + 1 end
    local fare = fareFor(m.metres)
    return ('Meter: %s, fare %s%s.'):format(km(m.metres), cur(fare), n > 1 and Config.SplitFare ~= false and (' (' .. cur(shareOf(fare, n)) .. ' each)') or '')
end

RegisterCommand('meter', function(source, args)
    if type(source) ~= 'number' or source <= 0 then return end
    local sub = (args or {})[1]
    if sub == 'start' then
        local ok, res = start(source)
        if not ok then return notify(source, 'Meter: ' .. res, 'error') end
        return notify(source, ('Meter on with %d passenger(s).'):format(res), 'success')
    elseif sub == 'stop' then
        if not meters[source] then return reply(source, 'The meter is not running.') end
        return stop(source, 'stopped')
    end
    local m = meters[source]
    if m then return reply(source, status(m)) end
    reply(source, ('/meter start, /meter stop. Fare: %s plus %s per km.'):format(cur(Config.BaseFare or 0), cur(Config.PerKm or 0)))
end, { help = 'Taxi drivers: the meter' })

RegisterCommand('fare', function(source)
    if type(source) ~= 'number' or source <= 0 then return end
    local driver = rideOf[source]
    local m = driver and meters[driver]
    if not m then return reply(source, 'No taxi meter is running for you.') end
    reply(source, status(m))
end, { help = 'Passengers: the running taxi fare' })

AddEventHandler('playerDropped', function(player)
    local s = player.source
    if meters[s] then stop(s, 'driver left the server') end
    local driver = rideOf[s]
    if driver and meters[driver] then
        meters[driver].passengers[s] = nil
        rideOf[s] = nil
        notify(driver, ('%s left the server; no fare for them.'):format(nameOf(s)))
    end
end)

AddEventHandler('orp:characterDeleted', function(id) DeletePlayerData(id, 'taximeter') end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    print(('fare %s plus %s per km, at most %s'):format(cur(Config.BaseFare or 0), cur(Config.PerKm or 0), cur(Config.MaxFare or 0)))
end)

exports('StartMeter', start)
exports('StopMeter', function(driver) if meters[driver] then stop(driver, 'stopped') return true end return false end)
exports('GetMeter', function(driver)
    local m = meters[driver]
    if not m then return nil end
    return { metres = m.metres, fare = fareFor(m.metres), started = m.started }
end)
exports('GetStats', function(player)
    local id = charId(player)
    return id and GetPlayerData(id, 'taximeter') or nil
end)
