local core = exports['orp-core']
local locations = {}

local function native(name) return rawget(_G, name) end
local function reply(s, t) if type(s) == 'number' and s > 0 then SendChatMessage(s, t) end end
local function cur(n) return '$' .. tostring(math.floor(n)) end

local function charId(player)
    if type(player) == 'string' then return (player:match('^%d+$') or player:match('^%d+#%d+$')) and player or nil end
    if type(player) ~= 'number' or player <= 0 then return nil end
    local byChar = rawget(_G, 'GetPlayerCharacterId')
    if byChar then return byChar(player) end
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

local function log(message) TriggerEvent('orp:log', 'vehicles', message, {}) end

local function model(m)
    for _, v in ipairs(Config.Catalog) do if v.model == m then return v end end
    return nil
end

local function normPlate(p) return p and tostring(p):upper():gsub('%s+', '-') or nil end

local function getVehicles(player)
    local id = charId(player)
    return id and (GetPlayerData(id, 'vehicles') or {}) or {}
end

local function register(player, m, price)
    local id = charId(player)
    if not id or not core:GetCharacter(id) then return false, 'unknown player' end
    local v = model(m)
    if not v then return false, 'unknown model' end
    if #getVehicles(id) >= Config.MaxVehicles then return false, ('at most %d vehicles'):format(Config.MaxVehicles) end
    local n
    UpdateResourceKvp('plateCounter', function(c) n = (tonumber(c) or 0) + 1; return n end)
    local plate = ('%s-%04d'):format(Config.PlatePrefix, n % 10000)
    UpdatePlayerData(id, 'vehicles', function(list)
        list = list or {}
        list[#list + 1] = { plate = plate, model = v.model, label = v.label, price = price or 0, t = os.time() }
        return list
    end)
    SetResourceKvp('plate:' .. plate, { owner = id, model = v.model })
    log(('%s registered %s %s'):format(nameOf(id), v.label, plate))
    return true, plate
end

local function unregister(id, plate)
    local removed
    UpdatePlayerData(id, 'vehicles', function(list)
        if list == nil then return nil end
        for i, x in ipairs(list) do
            if x.plate == plate then removed = x; table.remove(list, i); break end
        end
        return list
    end)
    if removed then DeleteResourceKvp('plate:' .. plate); DeleteResourceKvp('keys:' .. plate) end
    return removed
end

local function findPlate(plate)
    plate = normPlate(plate)
    local r = plate and GetResourceKvp('plate:' .. plate)
    if not r then return nil end
    return { plate = plate, owner = r.owner, ownerName = nameOf(r.owner), model = r.model }
end

local function transfer(from, to, plate)
    local f, t = charId(from), charId(to)
    if not f or not t or not core:GetCharacter(t) then return false, 'unknown player' end
    if f == t then return false, 'not yourself' end
    plate = normPlate(plate)
    local mine
    for _, x in ipairs(getVehicles(f)) do if x.plate == plate then mine = x end end
    if not mine then return false, 'not your vehicle' end
    if #getVehicles(t) >= Config.MaxVehicles then return false, 'the new owner has too many vehicles' end
    if not unregister(f, plate) then return false, 'not your vehicle' end
    UpdatePlayerData(t, 'vehicles', function(list) list = list or {}; list[#list + 1] = mine; return list end)
    SetResourceKvp('plate:' .. plate, { owner = t, model = mine.model })
    local setOwner = native('SetVehicleOwner')
    if setOwner and mine.entityId then setOwner(mine.entityId, t) end
    log(('%s transferred %s to %s'):format(nameOf(f), plate, nameOf(t)))
    return true
end

local function buy(player, m)
    local id = charId(player)
    if not id or not core:GetCharacter(id) then return false, 'unknown player' end
    local v = model(m)
    if not v then return false, 'not for sale here (/dealer)' end
    if #getVehicles(id) >= Config.MaxVehicles then return false, ('at most %d vehicles'):format(Config.MaxVehicles) end
    local ok, err = core:RemoveMoney(id, 'bank', v.price, 'vehicle ' .. v.model)
    if not ok then return false, 'not enough money on the bank (' .. tostring(err) .. ')' end
    local src = sourceOf(id)
    local given, gerr = false, 'the buyer must be online'
    if src then given, gerr = GiveItem(src, v.item, 1) end
    if not given then
        core:AddMoney(id, 'bank', v.price, 'vehicle refund')
        return false, 'could not hand over the vehicle: ' .. tostring(gerr)
    end
    if Config.DealerSociety then core:AddSocietyMoney(Config.DealerSociety, v.price, 'vehicle sale') end
    local rok, plate = register(id, v.model, v.price)
    return rok, plate
end

local function sell(player, plate, done)
    done = done or function() end
    local id = charId(player)
    plate = normPlate(plate)
    local mine
    for _, x in ipairs(getVehicles(id)) do if x.plate == plate then mine = x end end
    if not mine then return done(false, 'not your vehicle') end
    local v = model(mine.model)
    local src = sourceOf(id)
    if not v or not src then return done(false, 'the owner must be online with the vehicle in the bag') end
    TakeItem(src, v.item, 1, function(ok, r)
        if not ok then return done(false, 'pick the vehicle up first (' .. tostring(r) .. ')') end
        if not unregister(id, plate) then return done(false, 'already sold') end
        local back = math.floor(mine.price * Config.SellBackPercent / 100)
        if back > 0 then core:AddMoney(id, 'bank', back, 'vehicle sold ' .. plate) end
        log(('%s sold %s for %s'):format(nameOf(id), plate, cur(back)))
        done(true, back)
    end)
end

local function buyFuel(player, cans)
    local id = charId(player)
    local n = tonumber(cans)
    if not n or n < 1 or n ~= math.floor(n) then return false, 'a whole number of cans' end
    if n > Config.FuelMaxPerPurchase then return false, ('at most %d cans at a time'):format(Config.FuelMaxPerPurchase) end
    local src = sourceOf(id)
    if not src then return false, 'the buyer must be online' end
    local price = n * Config.FuelPrice
    local ok, err = core:RemoveMoney(id, Config.FuelAccount, price, 'fuel')
    if not ok then return false, ('not enough %s (%s)'):format(Config.FuelAccount, tostring(err)) end
    local given, gerr = GiveItem(src, Config.FuelItem, n)
    if not given then
        core:AddMoney(id, Config.FuelAccount, price, 'fuel refund')
        return false, tostring(gerr)
    end
    return true, price
end

local function at(source, kind)
    for zid, loc in pairs(locations) do
        if loc.kind == kind and IsPlayerInZone(source, zid) then return loc end
    end
    return nil
end

local function nearestHint(source, kind)
    local p, best, bestD = GetPlayer(source), nil, nil
    if p then
        for _, loc in pairs(locations) do
            if loc.kind == kind then
                local s = loc.shape
                local c = s.center or { x = (s.min.x + s.max.x) / 2, z = (s.min.z + s.max.z) / 2 }
                local d = math.sqrt((p.position.x - c.x) ^ 2 + (p.position.z - c.z) ^ 2)
                if not bestD or d < bestD then best, bestD = loc, d end
            end
        end
    end
    reply(source, best and ('Go to %s, about %d m away.'):format(best.label, math.floor(bestD)) or 'There is none on this map.')
end

local function targetArg(arg)
    local n = tonumber(arg or '')
    if n and GetPlayer(n) then return n end
    return nil
end

local function showDealer(source)
    reply(source, ('[ffd200]%s[-] (/buyvehicle <model>, paid from the bank):'):format(Config.Dealer.label))
    for _, v in ipairs(Config.Catalog) do reply(source, ('%s: %s, %s'):format(v.model, v.label, cur(v.price))) end
end

RegisterCommand('dealer', showDealer, { help = 'What the vehicle dealer sells' })

RegisterCommand('buyvehicle', function(source, args)
    if not args[1] then return reply(source, 'Usage: /buyvehicle <model> (see /dealer)') end
    if not at(source, 'dealer') then return nearestHint(source, 'dealer') end
    local ok, res = buy(source, args[1]:lower())
    if not ok then return reply(source, 'Not bought: ' .. tostring(res)) end
    reply(source, ('Bought, plate %s. The vehicle is at your feet: place it to drive. /myvehicles'):format(res))
end, { help = 'Buys a vehicle (at the dealer)', params = { { name = 'model' } } })

RegisterCommand('sellvehicle', function(source, args)
    if not args[1] then return reply(source, 'Usage: /sellvehicle <plate> (the vehicle picked up, in your bag)') end
    if not at(source, 'dealer') then return nearestHint(source, 'dealer') end
    sell(source, args[1], function(ok, res)
        reply(source, ok and ('Sold for %s.'):format(cur(res)) or ('Not sold: ' .. tostring(res)))
    end)
end, { help = 'Sells a vehicle back to the dealer', params = { { name = 'plate' } } })

RegisterCommand('myvehicles', function(source)
    local list = getVehicles(source)
    if #list == 0 then return reply(source, 'You have no registered vehicles. /dealer') end
    for _, v in ipairs(list) do reply(source, ('%s %s (bought %s)'):format(v.plate, v.label, os.date('%d-%m', v.t))) end
end, { help = 'Your registered vehicles' })

RegisterCommand('transfervehicle', function(source, args)
    local target = targetArg(args[1])
    if not target or not args[2] then return reply(source, 'Usage: /transfervehicle <player id> <plate>') end
    local a, b = GetPlayer(source), GetPlayer(target)
    if not a or not b or math.sqrt((a.position.x - b.position.x) ^ 2 + (a.position.z - b.position.z) ^ 2) > 5 then
        return reply(source, 'Stand next to the new owner.')
    end
    local ok, err = transfer(source, target, args[2])
    if not ok then return reply(source, 'Not transferred: ' .. tostring(err)) end
    reply(source, 'Papers handed over.')
    reply(target, ('You are now the registered owner of %s.'):format(normPlate(args[2])))
end, { help = 'Hands a vehicle\'s papers to another player', params = { { name = 'id' }, { name = 'plate' } } })

RegisterCommand('runplate', function(source, args)
    local j = core:GetJob(source)
    if j.name ~= 'police' or not core:IsOnDuty(source) then return reply(source, 'Only for police on duty.') end
    local r = findPlate(table.concat(args, '-'))
    reply(source, r and ('%s: %s, owner %s'):format(r.plate, (model(r.model) or {}).label or r.model, r.ownerName) or 'No vehicle with that plate.')
end, { help = 'Looks up a plate (police on duty)', params = { { name = 'plate' } } })

RegisterCommand('fuel', function(source, args)
    if not at(source, 'gas') then return nearestHint(source, 'gas') end
    local ok, res = buyFuel(source, args[1])
    reply(source, ok and ('%s gas cans for %s are at your feet.'):format(args[1], cur(res)) or ('Not bought: ' .. tostring(res)))
end, { help = 'Buys gas cans (at a gas station)', params = { { name = 'cans' } } })

RegisterCommand('givevehicle', function(source, args)
    local target = targetArg(args[1])
    local v = model((args[2] or ''):lower())
    if not target or not v then return reply(source, 'Usage: /givevehicle <player id> <model>') end
    local given, err = GiveItem(target, v.item, 1)
    if not given then return reply(source, 'Not given: ' .. tostring(err)) end
    local ok, plate = register(target, v.model, 0)
    reply(source, ok and ('Given, plate %s.'):format(plate) or ('Given, but not registered: ' .. tostring(plate)))
end, { ace = 'orp.admin', help = 'Gives and registers a vehicle (admins)', params = { { name = 'id' }, { name = 'model' } } })

AddEventHandler('vehiclePlaced', function(player, vehicle)
    local id = charId(player.source)
    if not id or not vehicle then return end
    local plate
    UpdatePlayerData(id, 'vehicles', function(list)
        if list == nil then return nil end
        for _, x in ipairs(list) do
            local v = model(x.model)
            if not x.entityId and v and vehicle.class and vehicle.class:lower():find(x.model, 1, true) then
                x.entityId, plate = vehicle.entityId, x.plate
                break
            end
        end
        return list
    end)
    if not plate then return end
    local setOwner, setPlate = native('SetVehicleOwner'), native('SetVehiclePlate')
    if setOwner then setOwner(vehicle.entityId, id) end
    if setPlate then setPlate(vehicle.entityId, plate) end
    local lock = native('SetVehicleLocked')
    if lock and Config.LockOnPlace ~= false then lock(vehicle.entityId, true, {}) end
end)

AddEventHandler('interactionPressed', function(player, id)
    if id == 'veh_dealer' then return showDealer(player.source) end
    if type(id) == 'string' and id:match('^veh_gas_') then
        local n = native('Notify')
        local text = ('Gas cans: %s each, paid in %s. /fuel <cans>'):format(cur(Config.FuelPrice), Config.FuelAccount)
        if n then n(player.source, text, { type = 'info' }) else reply(player.source, text) end
    end
end)

AddEventHandler('zoneEnter', function(player, zone)
    local loc = locations[zone]
    if not loc or native('AddInteraction') then return end
    reply(player.source, loc.kind == 'dealer' and ('[ffd200]%s[-]: /dealer, /buyvehicle <model>, /sellvehicle <plate>'):format(loc.label)
        or ('[ffd200]%s[-]: /fuel <cans> (%s per can)'):format(loc.label, cur(Config.FuelPrice)))
end)

AddEventHandler('orp:characterDeleted', function(id)
    for _, v in ipairs(GetPlayerData(id, 'vehicles') or {}) do DeleteResourceKvp('plate:' .. v.plate) end
    DeletePlayerData(id, 'vehicles')
end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    AddZone(Config.Dealer.id, Config.Dealer.shape)
    locations[Config.Dealer.id] = { kind = 'dealer', label = Config.Dealer.label, shape = Config.Dealer.shape }
    for _, g in ipairs(Config.GasStations) do
        AddZone(g.id, g.shape)
        locations[g.id] = { kind = 'gas', label = g.label, shape = g.shape }
    end
    local addI = native('AddInteraction')
    if addI then
        local dpos = Config.Dealer.point or Config.Dealer.shape.center
        local mk = rawget(_G, 'AddMarker') if mk then mk('veh_dealer', { pos = { x = (dpos).x, y = (dpos).y - 0.95, z = (dpos).z }, type = 'cylinder', color = { r = 227, g = 84, b = 26, a = 90 } }) end
        addI('veh_dealer', { pos = Config.Dealer.point or Config.Dealer.shape.center, radius = 4, text = 'Press {key} to see the vehicles' })
        for _, g in ipairs(Config.GasStations) do
            addI('veh_gas_' .. g.id, { pos = g.point or g.shape.center, radius = 8, text = 'Press {key} for gas cans' })
            local mk = rawget(_G, 'AddMarker') if mk then mk('veh_gas_' .. g.id, { pos = g.point or g.shape.center, type = 'cylinder', color = { r = 227, g = 84, b = 26, a = 90 } }) end
        end
    end
    local missing = {}
    for _, n in ipairs({ 'SetVehicleOwner', 'SetVehiclePlate', 'SetVehicleLocked', 'StoreVehicle', 'RestoreVehicle' }) do
        if not native(n) then missing[#missing + 1] = n end
    end
    print(('%d models, %d gas stations; %s'):format(#Config.Catalog, #Config.GasStations,
        #missing == 0 and 'vehicle natives found' or ('waiting for Day8 vehicle natives (day8-core#43): ' .. table.concat(missing, ', '))))
end)

exports('BuyVehicle', buy)
exports('SellVehicle', function(player, plate)
    local sync, r1, r2 = true, nil, nil
    sell(player, plate, function(ok, res)
        if sync then r1, r2 = ok, res
        else TriggerEvent('orp:vehicleSold', charId(player), normPlate(plate), ok, res) end
    end)
    sync = false
    if r1 ~= nil then return r1, r2 end
    return true, 'pending'
end)
exports('RegisterVehicle', register)
exports('TransferVehicle', transfer)
exports('GetVehicles', getVehicles)
exports('FindPlate', findPlate)
exports('BuyFuel', buyFuel)
exports('GetCatalog', function() return Config.Catalog end)

local function blipPos(point, shape)
    if point then return point end
    if not shape then return nil end
    if shape.type == 'sphere' then return shape.center end
    if shape.type == 'box' then
        return { x = (shape.min.x + shape.max.x) / 2, y = (shape.min.y + shape.max.y) / 2, z = (shape.min.z + shape.max.z) / 2 }
    end
    return nil
end

local function blip(id, point, shape, icon, label)
    local add = rawget(_G, 'AddBlip')
    local pos = blipPos(point, shape)
    if not add or Config.Blips == false or not pos then return end
    local ok, err = pcall(add, id, { pos = pos, icon = icon, label = label })
    if not ok then print(('blip %s: %s'):format(id, tostring(err))) end
end

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    blip(Config.Dealer.id, Config.Dealer.point, Config.Dealer.shape, 'ui_game_symbol_4x4', Config.Dealer.label)
    for _, g in ipairs(Config.GasStations) do blip(g.id, g.point, g.shape, 'ui_game_symbol_gas', g.label) end
end)

local function keysOf(plate) return GetResourceKvp('keys:' .. plate) or {} end

local function allowedFor(plate, owner)
    local list = {}
    if owner then list[#list + 1] = owner end
    for k in pairs(keysOf(plate)) do list[#list + 1] = k end
    return list
end

local function ownerOfPlate(plate)
    local reg = GetResourceKvp('plate:' .. plate)
    return reg and reg.owner or nil
end

local function nearestVehicle(source, mayUse)
    local me = GetPlayer(source)
    local get = native('GetVehicles')
    if not me or not me.position or not get then return nil end
    local best, bestD
    for _, v in ipairs(get({ near = me.position, radius = Config.KeyRange or 6 })) do
        if v.plate and mayUse(v) then
            local dx, dz = v.position.x - me.position.x, v.position.z - me.position.z
            local d = dx * dx + dz * dz
            if not bestD or d < bestD then best, bestD = v, d end
        end
    end
    return best
end

local function notify(source, text, kind)
    local n = native('Notify')
    if n then n(source, text, { type = kind or 'info' }) else reply(source, text) end
end

RegisterCommand('lock', function(source)
    local id = charId(source)
    if not id or not native('SetVehicleLocked') then return notify(source, 'Vehicle locks need a newer Day8', 'error') end
    local v = nearestVehicle(source, function(v) return ownerOfPlate(v.plate) == id or keysOf(v.plate)[id] ~= nil end)
    if not v then return notify(source, 'No vehicle of yours (or with your key) nearby', 'error') end
    local ok, err = SetVehicleLocked(v.entityId, not v.locked, allowedFor(v.plate, ownerOfPlate(v.plate)))
    if not ok then return notify(source, 'Could not: ' .. tostring(err), 'error') end
    notify(source, ('%s %s'):format(v.plate, v.locked and 'unlocked' or 'locked'), 'success')
end, { help = 'Lock or unlock the nearest vehicle you own or have a key for' })

local function keyCommand(give)
    return function(source, args)
        local id = charId(source)
        local target = charId(tonumber(args[1]) or args[1])
        if not id or not target then return notify(source, ('Usage: /%s <player id>'):format(give and 'givekeys' or 'takekeys'), 'error') end
        local v = nearestVehicle(source, function(v) return ownerOfPlate(v.plate) == id end)
        if not v then return notify(source, 'Stand next to a vehicle you own', 'error') end
        local keys = keysOf(v.plate)
        keys[target] = give and true or nil
        SetResourceKvp('keys:' .. v.plate, keys)
        local lock = native('SetVehicleLocked')
        if lock then lock(v.entityId, v.locked, allowedFor(v.plate, id)) end
        notify(source, ('%s %s %s'):format(give and 'Gave a key of' or 'Took the key of', v.plate, give and ('to ' .. nameOf(target)) or ('from ' .. nameOf(target))), 'success')
        local ts = sourceOf(target)
        if ts then notify(ts, ('%s %s of %s'):format(nameOf(id), give and 'gave you a key' or 'took back your key', v.plate), 'info') end
        log(('%s %s key of %s %s %s'):format(nameOf(id), give and 'gave' or 'took', v.plate, give and 'to' or 'from', nameOf(target)))
    end
end

RegisterCommand('givekeys', keyCommand(true), { help = 'Give a key of the vehicle you stand next to', params = { { name = 'player', help = 'player id' } } })
RegisterCommand('takekeys', keyCommand(false), { help = 'Take a key of your vehicle back', params = { { name = 'player', help = 'player id' } } })
