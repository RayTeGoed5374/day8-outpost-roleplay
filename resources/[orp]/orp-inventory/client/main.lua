-- orp-inventory client 0.2.0: TAB NUI inventory synced with Day8's real LocalInventory API
-- (areas 'belt' and 'bag', 1-based slots, real 7DTD item icons via __day8_icons, drag/drop/split/drop/give/stashes).

local isOpen = false
local activeStash = nil

local function itemWeight(name)
    local w = Config.Weights and Config.Weights[name]
    return tonumber(w) or (Config.DefaultItemWeight or 0.25)
end

local function buildSlots(sparseMap, size)
    local out = {}
    local weight = 0
    local n = tonumber(size) or 0
    if n <= 0 then return out, 0 end
    sparseMap = type(sparseMap) == 'table' and sparseMap or {}
    for i = 1, n do
        local s = sparseMap[tostring(i)] or sparseMap[i]
        if s and s.name and s.count and s.count > 0 then
            local w = itemWeight(s.name) * s.count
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
            }
        else
            out[i] = { slot = i, empty = true }
        end
    end
    return out, weight
end

local function pushInventory()
    local inv = GetLocalInventory()
    if not inv then return end
    local belt, w1 = buildSlots(inv.belt, inv.beltSize or 10)
    local bag, w2 = buildSlots(inv.bag, inv.bagSize or 45)
    SendNUIMessage({
        action = 'sync',
        belt = belt,
        bag = bag,
        held = inv.held or 1,
        weight = math.floor((w1 + w2) * 100 + 0.5) / 100,
        maxWeight = Config.MaxWeight or 45.0,
        stash = activeStash,
    })
end

local function openInventory(stash)
    activeStash = stash
    isOpen = true
    SetNuiFocus(true, true)
    pushInventory()
    SendNUIMessage({ action = 'open' })
end

local function closeInventory()
    if not isOpen then return end
    isOpen = false
    activeStash = nil
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end

RegisterCommand('+orp_inventory', function()
    if isOpen then closeInventory() else openInventory(nil) end
end)

RegisterKeyMapping('+orp_inventory', 'Open inventory', 'keyboard', Config.Key or 'TAB')

AddEventHandler('inventoryChanged', function()
    if isOpen then pushInventory() end
end)

AddEventHandler('itemPickedUp', function()
    if isOpen then pushInventory() end
end)

AddEventHandler('itemUsed', function()
    if isOpen then pushInventory() end
end)

RegisterNetEvent('orp-inventory:openStash', function(stash)
    if type(stash) == 'table' and type(stash.items) == 'table' then
        for _, entry in pairs(stash.items) do
            if entry and entry.name then
                local info = GetItemInfo(entry.name)
                if info then
                    entry.label = info.label or entry.name
                    entry.icon = info.icon or entry.name
                end
            end
        end
    end
    openInventory(stash)
end)

-- Register police/player search hook on orp-target when present
CreateThread(function()
    Wait(500)
    local ok, target = pcall(function() return exports['orp-target'] end)
    if ok and target then
        target:AddEntityTypeTarget('player', {
            id = 'orp-inventory:searchPlayer',
            label = 'Search pockets',
            icon = '🔍',
            distance = 3.0,
            serverEvent = 'orp-inventory:requestSearch',
        })
    end
end)

-- ---- NUI callbacks ----

RegisterNUICallback('close', function(_, cb)
    closeInventory()
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('move', function(d, cb)
    if d then
        MoveInventoryItem(d.fromArea, tonumber(d.fromSlot) or 1, d.toArea, tonumber(d.toSlot) or 1, tonumber(d.count) or 0)
        pushInventory()
    end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('drop', function(d, cb)
    if d then
        DropInventoryItem(d.area, tonumber(d.slot) or 1, tonumber(d.count) or 1)
        pushInventory()
    end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('give', function(d, cb)
    if d and d.name then
        TriggerServerEvent('orp-inventory:give', d.name, tonumber(d.count) or 1)
    end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('stashPut', function(d, cb)
    if activeStash and d and d.name then
        TriggerServerEvent('orp-inventory:stashPut', activeStash.id, d.name, tonumber(d.count) or 1)
    end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('stashTake', function(d, cb)
    if activeStash and d and d.slotKey then
        TriggerServerEvent('orp-inventory:stashTake', activeStash.id, d.slotKey, tonumber(d.count) or 1)
    end
    if cb then cb({ ok = true }) end
end)
