-- orp-inventory server: server-authoritative give, persistent stashes (d8-mysql via orp-core when ready,
-- automatic KVP fallback otherwise), and exports for jobs/housing/vehicles.

local stashes = {}      -- [stashId] = { id, label, slots, items = { [slotIdx] = { name, count, quality } } }
local stashMeta = {}    -- [stashId] = { label, slots }

local function saveStash(id)
    local st = stashes[id]
    if not st then return end
    local encoded = json.encode(st.items or {})
    SetResourceKvp('stash:' .. id, encoded)
    local ok, core = pcall(function() return exports['orp-core'] end)
    if ok and core and core:DbReady() then
        core:DbExecute(
            'INSERT INTO orp_stashes (id, label, data) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE label = VALUES(label), data = VALUES(data)',
            { id, st.label, encoded }
        )
    end
end

local function loadStash(id, label, maxSlots)
    if stashes[id] then return stashes[id] end
    local meta = stashMeta[id] or {}
    local items = {}
    local raw = GetResourceKvp('stash:' .. id)
    if raw and raw ~= '' then
        local ok, parsed = pcall(json.decode, raw)
        if ok and type(parsed) == 'table' then items = parsed end
    end
    stashes[id] = {
        id = id,
        label = label or meta.label or id,
        slots = maxSlots or meta.slots or (Config.StashSlots or 24),
        items = items,
    }
    return stashes[id]
end

local function openStashFor(source, stashId, label, maxSlots)
    local st = loadStash(stashId, label, maxSlots)
    TriggerClientEvent('orp-inventory:openStash', source, {
        id = st.id,
        label = st.label,
        slots = st.slots,
        items = st.items,
    })
end

RegisterNetEvent('orp-inventory:stashPut', function(stashId, itemName, count)
    local source = source
    if type(stashId) ~= 'string' or type(itemName) ~= 'string' then return end
    count = math.floor(tonumber(count) or 1)
    if count < 1 then return end
    local st = loadStash(stashId)
    local taken = TakeItem(source, itemName, count)
    if not taken or taken <= 0 then
        Notify(source, 'You do not have enough of that item.', { type = 'error' })
        return
    end
    -- Stack onto matching slot or first free slot
    local placed = false
    for i = 1, st.slots do
        local s = st.items[tostring(i)]
        if s and s.name == itemName then
            s.count = (s.count or 0) + taken
            placed = true
            break
        end
    end
    if not placed then
        for i = 1, st.slots do
            local k = tostring(i)
            if not st.items[k] then
                st.items[k] = { name = itemName, count = taken, quality = 0 }
                placed = true
                break
            end
        end
    end
    if not placed then
        GiveItem(source, itemName, taken)
        Notify(source, 'Stash is full.', { type = 'error' })
        return
    end
    saveStash(stashId)
    openStashFor(source, stashId, st.label, st.slots)
end)

RegisterNetEvent('orp-inventory:stashTake', function(stashId, slotKey, count)
    local source = source
    if type(stashId) ~= 'string' or not slotKey then return end
    count = math.floor(tonumber(count) or 1)
    if count < 1 then return end
    local st = loadStash(stashId)
    local k = tostring(slotKey)
    local entry = st.items[k]
    if not entry or (entry.count or 0) <= 0 then return end
    local take = math.min(count, entry.count)
    local ok, err = GiveItem(source, entry.name, take, entry.quality or 0)
    if not ok then
        Notify(source, 'Could not take item: ' .. tostring(err), { type = 'error' })
        return
    end
    entry.count = entry.count - take
    if entry.count <= 0 then st.items[k] = nil end
    saveStash(stashId)
    openStashFor(source, stashId, st.label, st.slots)
end)

RegisterNetEvent('orp-inventory:give', function(itemName, count)
    local source = source
    if type(itemName) ~= 'string' then return end
    count = math.floor(tonumber(count) or 1)
    if count < 1 then return end
    local me = GetPlayer(source)
    if not me or not me.position then return end
    local maxD = tonumber(Config.GiveDistance) or 4.0
    local nearest, bestDist = nil, maxD * maxD
    for _, pid in ipairs(GetPlayers()) do
        if pid ~= source then
            local other = GetPlayer(pid)
            if other and other.position then
                local dx = other.position.x - me.position.x
                local dy = other.position.y - me.position.y
                local dz = other.position.z - me.position.z
                local dSq = dx * dx + dy * dy + dz * dz
                if dSq <= bestDist then bestDist = dSq; nearest = other end
            end
        end
    end
    if not nearest then
        Notify(source, 'No player nearby to give items to.', { type = 'info' })
        return
    end
    local taken = TakeItem(source, itemName, count)
    if not taken or taken <= 0 then
        Notify(source, 'You do not have that item.', { type = 'error' })
        return
    end
    local ok, err = GiveItem(nearest.source, itemName, taken)
    if not ok then
        GiveItem(source, itemName, taken)
        Notify(source, 'Transfer failed: ' .. tostring(err), { type = 'error' })
        return
    end
    Notify(source, string.format('Gave %dx %s to %s', taken, itemName, nearest.name), { type = 'success' })
    Notify(nearest.source, string.format('Received %dx %s from %s', taken, itemName, me.name), { type = 'success' })
end)

-- Police / downed frisk via orp-target (opens a read-only view of target's inventory in the stash pane)
RegisterNetEvent('orp-inventory:requestSearch', function(hit)
    local source = source
    if type(hit) ~= 'table' or not hit.entityId then return end
    local okCore, core = pcall(function() return exports['orp-core'] end)
    local isPolice = false
    if okCore and core then
        local job = core:GetJob(source)
        isPolice = job and job.name == 'police' and core:IsOnDuty(source)
    end
    local targetPlayer = nil
    for _, pid in ipairs(GetPlayers()) do
        local p = GetPlayer(pid)
        if p and p.entityId == hit.entityId then targetPlayer = p; break end
    end
    if not targetPlayer then return end
    if not isPolice and not IsPlayerDowned(targetPlayer.source) then
        Notify(source, 'You can only search downed players or while on police duty.', { type = 'error' })
        return
    end
    local inv = GetInventory(targetPlayer.source)
    local items = {}
    local idx = 1
    if type(inv) == 'table' then
        for _, area in ipairs({ inv.belt or {}, inv.bag or {} }) do
            for _, s in pairs(area) do
                if s and s.name and (s.count or 0) > 0 then
                    items[tostring(idx)] = { name = s.name, count = s.count, quality = s.quality or 0 }
                    idx = idx + 1
                end
            end
        end
    end
    Notify(targetPlayer.source, GetPlayerName(source) .. ' is searching your pockets.', { type = 'info' })
    TriggerClientEvent('orp-inventory:openStash', source, {
        id = 'search:' .. tostring(targetPlayer.source),
        label = 'Search: ' .. targetPlayer.name,
        slots = math.max(16, idx),
        readOnly = true,
        items = items,
    })
end)

-- ---- Public exports ----

exports('RegisterStash', function(stashId, label, maxSlots)
    stashMeta[stashId] = { label = label or stashId, slots = maxSlots or (Config.StashSlots or 24) }
end)

exports('OpenStash', function(source, stashId, label, maxSlots)
    openStashFor(source, stashId, label, maxSlots)
end)

exports('GetStash', function(stashId)
    return loadStash(stashId)
end)
