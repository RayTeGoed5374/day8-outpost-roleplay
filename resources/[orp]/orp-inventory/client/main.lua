local isOpen = false
local activeStash = nil
local infoCache = {}

local function itemWeight(name)
    local w = Config.Weights and Config.Weights[name]
    return tonumber(w) or (Config.DefaultItemWeight or 0.25)
end

local function itemInfo(name)
    local hit = infoCache[name]
    if hit == nil then
        hit = GetItemInfo(name) or false
        infoCache[name] = hit
    end
    return hit or nil
end

local function buildSlots(sparseMap, size)
    local out, weight = {}, 0
    local n = tonumber(size) or 0
    sparseMap = type(sparseMap) == 'table' and sparseMap or {}
    for i = 1, n do
        local s = sparseMap[tostring(i)] or sparseMap[i]
        if s and s.name and s.count and s.count > 0 then
            local w = itemWeight(s.name) * s.count
            local info = itemInfo(s.name)
            weight = weight + w
            out[i] = {
                slot = i,
                name = s.name,
                label = s.label or s.name,
                icon = s.icon or s.name,
                tint = s.tint,
                count = s.count,
                stack = s.stack or 1,
                quality = s.quality,
                uses = s.uses,
                weight = math.floor(w * 100 + 0.5) / 100,
                unit = itemWeight(s.name),
                group = info and info.group or nil,
                description = info and info.description or nil,
            }
        else
            out[i] = { slot = i, empty = true }
        end
    end
    return out, weight
end

local function buildEquipment(eq)
    local out, weight = {}, 0
    for part, s in pairs(type(eq) == 'table' and eq or {}) do
        if type(s) == 'table' and s.name then
            local info = itemInfo(s.name)
            local w = itemWeight(s.name)
            weight = weight + w
            out[part] = {
                part = part,
                name = s.name,
                label = s.label or s.name,
                icon = s.icon or s.name,
                count = 1,
                quality = s.quality,
                uses = s.uses,
                locked = s.locked,
                unit = w,
                group = info and info.group or nil,
                description = info and info.description or nil,
            }
        end
    end
    return out, weight
end

local function stats()
    local fn = rawget(_G, 'GetPlayerStats')
    local ok, s = pcall(function() return fn and fn() end)
    return ok and s or nil
end

local function pushInventory()
    local inv = GetLocalInventory()
    if not inv then return end
    local belt, w1 = buildSlots(inv.belt, inv.beltSize or 10)
    local bag, w2 = buildSlots(inv.bag, inv.bagSize or 45)
    local equipment, w3 = buildEquipment(inv.equipment)
    SendNUIMessage({
        action = 'sync',
        belt = belt,
        bag = bag,
        equipment = equipment,
        held = inv.held or 1,
        weight = math.floor((w1 + w2 + w3) * 100 + 0.5) / 100,
        maxWeight = Config.MaxWeight or 45.0,
        stash = activeStash or false,
        stats = stats(),
    })
end

local function openInventory(stash)
    activeStash = stash
    if not isOpen then
        isOpen = true
        SetNuiFocus(true, true)
        SetHudComponentVisible('toolbelt', false)
    end
    pushInventory()
    SendNUIMessage({ action = 'open' })
end

local function closeInventory()
    if not isOpen then return end
    isOpen = false
    activeStash = nil
    SetNuiFocus(false, false)
    SetHudComponentVisible('toolbelt', true)
    SendNUIMessage({ action = 'close' })
end

local function slotRef(area, slot)
    return { area = tostring(area or 'bag'), slot = tonumber(slot) or 1 }
end

RegisterCommand('+orp_inventory', function()
    if isOpen then closeInventory() else openInventory(nil) end
end)

RegisterKeyMapping('+orp_inventory', 'Open the inventory', 'keyboard', Config.Key or 'TAB')

AddEventHandler('inventoryChanged', function()
    if isOpen then pushInventory() end
end)

AddEventHandler('itemPickedUp', function()
    if isOpen then pushInventory() end
end)

AddEventHandler('itemUsed', function()
    if isOpen then pushInventory() end
end)

AddEventHandler('playerStatsChanged', function(s)
    if isOpen then SendNUIMessage({ action = 'stats', stats = s }) end
end)

RegisterNetEvent('orp-inventory:openStash', function(stash)
    if type(stash) == 'table' and type(stash.items) == 'table' then
        for _, entry in pairs(stash.items) do
            if type(entry) == 'table' and entry.name then
                local info = itemInfo(entry.name)
                entry.label = info and info.label or entry.name
                entry.icon = info and info.icon or entry.name
                entry.description = info and info.description or nil
                entry.unit = itemWeight(entry.name)
            end
        end
    end
    openInventory(stash)
end)

CreateThread(function()
    Wait(500)
    local ok = pcall(function()
        exports['orp-target']:AddEntityTypeTarget('player', {
            id = 'orp-inventory:searchPlayer',
            label = 'Search pockets',
            icon = 'search',
            distance = 3.0,
            serverEvent = 'orp-inventory:requestSearch',
        })
    end)
    if not ok then print('orp-target is not running: searching players is off') end
end)

RegisterNUICallback('close', function(_, cb)
    closeInventory()
    cb({ ok = true })
end)

RegisterNUICallback('move', function(d, cb)
    local ok, why = false, 'bad request'
    if type(d) == 'table' then
        ok, why = MoveInventoryItem(slotRef(d.fromArea, d.fromSlot), slotRef(d.toArea, d.toSlot), tonumber(d.count) or 0)
        pushInventory()
    end
    cb({ ok = ok == true, error = (ok ~= true) and why or nil })
end)

RegisterNUICallback('drop', function(d, cb)
    local ok, why = false, 'bad request'
    if type(d) == 'table' then
        ok, why = DropInventoryItem(slotRef(d.area, d.slot), tonumber(d.count) or 0)
        pushInventory()
    end
    cb({ ok = ok == true, error = (ok ~= true) and why or nil })
end)

RegisterNUICallback('equip', function(d, cb)
    local ok, why = false, 'bad request'
    if type(d) == 'table' then
        ok, why = EquipInventoryItem(slotRef(d.area, d.slot))
        pushInventory()
    end
    cb({ ok = ok == true, error = (ok ~= true) and why or nil })
end)

RegisterNUICallback('unequip', function(d, cb)
    local ok, why = false, 'bad request'
    if type(d) == 'table' and d.part then
        if d.toArea then ok, why = UnequipItem(tostring(d.part), slotRef(d.toArea, d.toSlot))
        else ok, why = UnequipItem(tostring(d.part)) end
        pushInventory()
    end
    cb({ ok = ok == true, error = (ok ~= true) and why or nil })
end)

RegisterNUICallback('sort', function(_, cb)
    local ok, why = SortLocalInventory()
    pushInventory()
    cb({ ok = ok == true, error = (ok ~= true) and why or nil })
end)

RegisterNUICallback('give', function(d, cb)
    if type(d) == 'table' and d.name then
        TriggerServerEvent('orp-inventory:give', d.name, tonumber(d.count) or 1)
    end
    cb({ ok = true })
end)

RegisterNUICallback('stashPut', function(d, cb)
    if activeStash and type(d) == 'table' and d.name then
        TriggerServerEvent('orp-inventory:stashPut', activeStash.id, d.name, tonumber(d.count) or 1)
    end
    cb({ ok = true })
end)

RegisterNUICallback('stashTake', function(d, cb)
    if activeStash and type(d) == 'table' and d.slotKey then
        TriggerServerEvent('orp-inventory:stashTake', activeStash.id, tostring(d.slotKey), tonumber(d.count) or 1)
    end
    cb({ ok = true })
end)
