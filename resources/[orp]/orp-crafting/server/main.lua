-- orp-crafting server: interaction points, job checks, server-authoritative ingredient consumption & timers.

local core = exports['orp-core']
local stationById = {}
local craftingBusy = {}

local function canUseStation(source, st)
    if not st.job then return true end
    local job = core:GetJob(source)
    return job and job.name == st.job and core:IsOnDuty(source)
end

local function buildStationPayload(source, st)
    local recipes = {}
    for i, r in ipairs(st.recipes or {}) do
        local ings = {}
        local canCraft = true
        for j, ing in ipairs(r.ingredients or {}) do
            local have = GetItemCount(source, ing.item) or 0
            if have < ing.count then canCraft = false end
            ings[j] = { item = ing.item, need = ing.count, have = have }
        end
        recipes[i] = {
            id = r.id,
            item = r.item,
            label = r.label or r.item,
            count = r.count or 1,
            timeMs = r.timeMs or 3000,
            ingredients = ings,
            canCraft = canCraft,
        }
    end
    return { id = st.id, label = st.label, recipes = recipes }
end

local function openStation(source, st)
    if not canUseStation(source, st) then
        Notify(source, 'Requires on-duty job: ' .. tostring(st.job), { type = 'error' })
        return
    end
    TriggerClientEvent('orp-crafting:open', source, buildStationPayload(source, st))
end

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    for _, st in ipairs(Config.Stations or {}) do
        stationById[st.id] = st
        if st.pos then
            AddInteraction('craft:' .. st.id, { pos = st.pos, radius = st.radius or 3.0, text = 'Press {key} to open ' .. st.label })
            if st.blip then
                AddBlip('craft:' .. st.id, { pos = st.pos, icon = st.blip, label = st.label })
            end
        end
    end
end)

AddEventHandler('interactionPressed', function(player, id)
    if type(id) ~= 'string' or id:sub(1, 6) ~= 'craft:' then return end
    local st = stationById[id:sub(7)]
    if st and player and player.source then openStation(player.source, st) end
end)

AddEventHandler('playerDropped', function(player)
    if player and player.source then craftingBusy[player.source] = nil end
end)

RegisterNetEvent('orp-crafting:craft', function(stationId, recipeId)
    local source = source
    if craftingBusy[source] then
        Notify(source, 'Already crafting an item.', { type = 'info' })
        return
    end
    local st = stationById[stationId]
    if not st or not canUseStation(source, st) then return end
    local recipe = nil
    for _, r in ipairs(st.recipes or {}) do
        if r.id == recipeId then recipe = r; break end
    end
    if not recipe then return end

    -- Verify all ingredients before taking anything
    for _, ing in ipairs(recipe.ingredients or {}) do
        if (GetItemCount(source, ing.item) or 0) < ing.count then
            Notify(source, 'Missing ingredient: ' .. ing.item, { type = 'error' })
            TriggerClientEvent('orp-crafting:refresh', source, buildStationPayload(source, st))
            return
        end
    end

    -- Take ingredients atomically; refund on unexpected partial failure
    local takenList = {}
    for _, ing in ipairs(recipe.ingredients or {}) do
        local taken = TakeItem(source, ing.item, ing.count) or 0
        if taken < ing.count then
            if taken > 0 then GiveItem(source, ing.item, taken) end
            for _, prev in ipairs(takenList) do GiveItem(source, prev.item, prev.count) end
            Notify(source, 'Could not take ingredients.', { type = 'error' })
            return
        end
        takenList[#takenList + 1] = { item = ing.item, count = taken }
    end

    craftingBusy[source] = true
    local ms = tonumber(recipe.timeMs) or 3000
    TriggerClientEvent('orp-crafting:progress', source, recipe.label or recipe.item, ms)

    SetTimeout(ms, function()
        craftingBusy[source] = nil
        if not GetPlayer(source) then return end
        local ok, err = GiveItem(source, recipe.item, recipe.count or 1)
        if not ok then
            for _, prev in ipairs(takenList) do GiveItem(source, prev.item, prev.count) end
            Notify(source, 'Crafting failed: ' .. tostring(err), { type = 'error' })
        else
            Notify(source, string.format('Crafted %dx %s', recipe.count or 1, recipe.label or recipe.item), { type = 'success' })
        end
        TriggerClientEvent('orp-crafting:refresh', source, buildStationPayload(source, st))
    end)
end)

exports('OpenStation', function(source, stationId)
    local st = stationById[stationId]
    if st then openStation(source, st) end
end)
