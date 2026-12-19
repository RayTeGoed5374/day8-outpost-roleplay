-- orp-fuel server: petrol stations with map blips, interaction prompts, server-authoritative
-- fuel calculation, cash/bank charge through orp-core, and SetVehicleFuel.

local core = exports['orp-core']
local stations = {}
local busy = {}

local function nearestVehicleNear(pos, maxDist)
    local getAll = rawget(_G, 'GetVehicles')
    if not getAll then return nil end
    local best, bestSq = nil, maxDist * maxDist
    for _, v in ipairs(getAll() or {}) do
        if v and v.position then
            local dx = v.position.x - pos.x
            local dz = v.position.z - pos.z
            local dSq = dx * dx + dz * dz
            if dSq <= bestSq then bestSq = dSq; best = v end
        end
    end
    return best
end

local function refuelAt(source, st)
    if busy[source] then
        Notify(source, 'Already refuelling.', { type = 'info' })
        return
    end
    local pv = rawget(_G, 'GetPlayerVehicle')
    local veh = (pv and pv(source)) or nearestVehicleNear(st.pos, tonumber(Config.MaxDistance) or 8.0)
    if not veh then
        Notify(source, 'Park your vehicle closer to the fuel pump.', { type = 'error' })
        return
    end
    local maxFuel = tonumber(veh.maxFuel) or 100
    local curFuel = tonumber(veh.fuel) or 0
    local missing = math.ceil(math.max(0, maxFuel - curFuel))
    if missing <= 1 then
        Notify(source, 'Your tank is already full.', { type = 'info' })
        return
    end

    local pricePer = tonumber(Config.PricePerLitre) or 2
    local cost = math.max(1, math.floor(missing * pricePer))
    local paidAccount = nil
    if (core:GetMoney(source, 'cash') or 0) >= cost then
        local ok = core:RemoveMoney(source, 'cash', cost, 'fuel:' .. st.id)
        if ok then paidAccount = 'cash' end
    elseif (core:GetMoney(source, 'bank') or 0) >= cost then
        local ok = core:RemoveMoney(source, 'bank', cost, 'fuel:' .. st.id)
        if ok then paidAccount = 'bank' end
    end
    if not paidAccount then
        Notify(source, string.format('Need $%d to refuel (%d units).', cost, missing), { type = 'error' })
        return
    end

    busy[source] = { veh = veh, maxFuel = maxFuel, cost = cost, account = paidAccount }
    local ms = math.max(800, math.min(6000, missing * (tonumber(Config.RefuelMsPerUnit) or 35)))
    Notify(source, string.format('Refuelling (%d units, $%d via %s)...', missing, cost, paidAccount), { type = 'info' })

    SetTimeout(ms, function()
        busy[source] = nil
        if not GetPlayer(source) then return end
        local setFuel = rawget(_G, 'SetVehicleFuel')
        if setFuel then
            local ok = setFuel(veh.entityId, maxFuel)
            if ok then
                Notify(source, string.format('Tank full! Paid $%d (%s).', cost, paidAccount), { type = 'success' })
                return
            end
        end
        core:AddMoney(source, paidAccount, cost, 'fuel_refund')
        Notify(source, 'Refuelling failed (vehicle moved away); refunded.', { type = 'error' })
    end)
end

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    for _, st in ipairs(Config.Stations or {}) do
        stations[st.id] = st
        if st.pos then
            local mk = rawget(_G, 'AddMarker')
            if mk then
                mk('fuel:' .. st.id, {
                    pos = { x = st.pos.x, y = st.pos.y - 0.95, z = st.pos.z },
                    type = 'cylinder',
                    color = { r = 227, g = 84, b = 26, a = 90 },
                })
            end
            AddInteraction('fuel:' .. st.id, { pos = st.pos, radius = 3.5, text = 'Press {key} to refuel at ' .. st.name })
            if Config.BlipIcon then
                AddBlip('fuel:' .. st.id, { pos = st.pos, icon = Config.BlipIcon, label = st.name })
            end
        end
    end
end)

-- A refuel is paid up front and filled by a timer; when the resource stops in between, fill the tank now (or give the
-- money back) so the payment is not lost with the timer.
AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    local setFuel = rawget(_G, 'SetVehicleFuel')
    for source, job in pairs(busy) do
        if type(job) == 'table' and GetPlayer(source) then
            local ok, filled = false, false
            if setFuel then ok, filled = pcall(setFuel, job.veh.entityId, job.maxFuel) end
            filled = ok and filled
            if not filled then pcall(function() core:AddMoney(source, job.account, job.cost, 'fuel_refund') end) end
        end
    end
    busy = {}
end)

AddEventHandler('interactionPressed', function(player, id)
    if type(id) ~= 'string' or id:sub(1, 5) ~= 'fuel:' then return end
    local st = stations[id:sub(6)]
    if st and player and player.source then refuelAt(player.source, st) end
end)

AddEventHandler('playerDropped', function(player)
    if player and player.source then busy[player.source] = nil end
end)

RegisterCommand('refuel', function(source)
    local p = GetPlayer(source)
    if not p or not p.position then return end
    for _, st in pairs(stations) do
        local dx = p.position.x - st.pos.x
        local dz = p.position.z - st.pos.z
        if dx * dx + dz * dz <= 64 then refuelAt(source, st) return end
    end
    Notify(source, 'You are not at a petrol station.', { type = 'info' })
end)
