-- orp-inventory client: TAB NUI inventory synced with Day8's local inventory natives & A13 events.

local isOpen = false
local activeStash = nil

local function itemWeight(name)
    local w = Config.Weights and Config.Weights[name]
    return tonumber(w) or (Config.DefaultItemWeight or 0.25)
end

local function enrichArea(slots)
    local out = {}
    local weight = 0
    if type(slots) ~= 'table' then return out, 0 end
    for i, s in ipairs(slots) do
        if s and s.item and s.count and s.count > 0 then
            local info = GetItemInfo(s.item)
            local w = itemWeight(s.item) * s.count
            weight = weight + w
            out[i] = {
                slot = s.slot or (i - 1),
                item = s.item,
                label = (info and info.localizedName) or s.item,
                count = s.count,
                quality = s.quality or 0,
                weight = math.floor(w * 100 + 0.5) / 100,
            }
        else
            out[i] = { slot = (s and s.slot) or (i - 1), empty = true }
        end
    end
    return out, weight
end

local function pushInventory()
    local inv = GetLocalInventory()
    if not inv then return end
    local toolbelt, w1 = enrichArea(inv.toolbelt)
    local bag, w2 = enrichArea(inv.bag)
    SendNUIMessage({
        action = 'sync',
        toolbelt = toolbelt,
        bag = bag,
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

AddEventHandler('itemPickedUp', function(itemName, count)
    if isOpen then pushInventory() end
end)

AddEventHandler('itemUsed', function(itemName, count)
    if isOpen then pushInventory() end
end)

RegisterNetEvent('orp-inventory:openStash', function(stash)
    openInventory(stash)
end)

-- ---- NUI callbacks ----

RegisterNUICallback('close', function(_, cb)
    closeInventory()
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('move', function(d, cb)
    if d then
        MoveInventoryItem(d.fromArea, tonumber(d.fromSlot) or 0, d.toArea, tonumber(d.toSlot) or 0, tonumber(d.count) or 0)
        pushInventory()
    end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('drop', function(d, cb)
    if d then
        DropInventoryItem(d.area, tonumber(d.slot) or 0, tonumber(d.count) or 1)
        pushInventory()
    end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('give', function(d, cb)
    if d and d.item then
        TriggerServerEvent('orp-inventory:give', d.item, tonumber(d.count) or 1)
    end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('stashPut', function(d, cb)
    if activeStash and d and d.item then
        TriggerServerEvent('orp-inventory:stashPut', activeStash.id, d.item, tonumber(d.count) or 1)
    end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('stashTake', function(d, cb)
    if activeStash and d and d.slotKey then
        TriggerServerEvent('orp-inventory:stashTake', activeStash.id, d.slotKey, tonumber(d.count) or 1)
    end
    if cb then cb({ ok = true }) end
end)
