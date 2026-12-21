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

local opened = {}

local function mayUse(source, stashId)
    local o = opened[source]
    if not o or o.id ~= stashId or stashId:sub(1, 7) == 'search:' then return false end
    local p = GetPlayer(source)
    if not p or not p.position or not o.pos then return false end
    local dx, dy, dz = p.position.x - o.pos.x, p.position.y - o.pos.y, p.position.z - o.pos.z
    return dx * dx + dy * dy + dz * dz <= (tonumber(Config.StashReach) or 8) ^ 2
end

AddEventHandler('playerDropped', function(player) if player and player.source then opened[player.source] = nil end end)

local function openStashFor(source, stashId, label, maxSlots)
    local st = loadStash(stashId, label, maxSlots)
    local p = GetPlayer(source)
    opened[source] = { id = stashId, pos = p and p.position and { x = p.position.x, y = p.position.y, z = p.position.z } or nil }
    TriggerClientEvent('orp-inventory:openStash', source, {
        id = st.id,
        label = st.label,
        slots = st.slots,
        items = st.items,
    })
end

RegisterNetEvent('orp-inventory:stashPut', function(stashId, itemName, count)
    local source = source
    if type(stashId) ~= 'string' or type(itemName) ~= 'string' or not mayUse(source, stashId) then return end
    count = math.floor(tonumber(count) or 1)
    if count < 1 then return end
    TakeItem(source, itemName, count, function(ok, taken)
        if not ok then
            Notify(source, 'You do not have enough of that item.', { type = 'error' })
            return
        end
        taken = tonumber(taken) or count
        if not mayUse(source, stashId) then
            GiveItem(source, itemName, taken)
            return
        end
        local st = loadStash(stashId)
        local placed = false
        for i = 1, st.slots do
            local slot = st.items[tostring(i)]
            if slot and slot.name == itemName then
                slot.count = (slot.count or 0) + taken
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
end)

RegisterNetEvent('orp-inventory:stashTake', function(stashId, slotKey, count)
    local source = source
    if type(stashId) ~= 'string' or not slotKey or not mayUse(source, stashId) then return end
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
    TakeItem(source, itemName, count, function(ok, taken)
        if not ok then
            Notify(source, 'You do not have that item.', { type = 'error' })
            return
        end
        taken = tonumber(taken) or count
        local given, err = false, 'that player left'
        if GetPlayer(nearest.source) then given, err = GiveItem(nearest.source, itemName, taken) end
        if not given then
            GiveItem(source, itemName, taken)
            Notify(source, 'Transfer failed: ' .. tostring(err), { type = 'error' })
            return
        end
        Notify(source, string.format('Gave %dx %s to %s', taken, itemName, nearest.name), { type = 'success' })
        Notify(nearest.source, string.format('Received %dx %s from %s', taken, itemName, me.name), { type = 'success' })
    end)
end)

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
    if not targetPlayer or targetPlayer.source == source then return end
    local me = GetPlayer(source)
    if not me or not me.position or not targetPlayer.position then return end
    local dx, dy, dz = me.position.x - targetPlayer.position.x, me.position.y - targetPlayer.position.y, me.position.z - targetPlayer.position.z
    if dx * dx + dy * dy + dz * dz > (tonumber(Config.SearchReach) or 3.0) ^ 2 then return Notify(source, 'Too far away to search.', { type = 'error' }) end
    if not isPolice and not IsPlayerDowned(targetPlayer.source) then
        Notify(source, 'You can only search downed players or while on police duty.', { type = 'error' })
        return
    end
    GetInventory(targetPlayer.source, function(list)
        local items, idx = {}, 1
        for _, it in ipairs(list or {}) do
            if it.name and (it.count or 0) > 0 then
                items[tostring(idx)] = { name = it.name, count = it.count, quality = it.quality or 0 }
                idx = idx + 1
            end
        end
        Notify(targetPlayer.source, (GetPlayerName(source) or 'Someone') .. ' is searching your pockets.', { type = 'info' })
        TriggerClientEvent('orp-inventory:openStash', source, {
            id = 'search:' .. tostring(targetPlayer.source),
            label = 'Search: ' .. targetPlayer.name,
            slots = math.max(16, idx),
            readOnly = true,
            items = items,
        })
    end)
end)

-- A client started by a live ensure asks whether its player already plays a character (orp-identity knows).
RegisterNetEvent('orp-inventory:resume', function()
    local source = source
    local ok, chosen = pcall(function() return exports['orp-identity']:HasChosen(source) end)
    TriggerClientEvent('orp-inventory:resume', source, (not ok) or chosen == true)
end)

exports('RegisterStash', function(stashId, label, maxSlots)
    stashMeta[stashId] = { label = label or stashId, slots = maxSlots or (Config.StashSlots or 24) }
end)

exports('OpenStash', function(source, stashId, label, maxSlots)
    openStashFor(source, stashId, label, maxSlots)
end)

exports('GetStash', function(stashId)
    return loadStash(stashId)
end)

-- ---- ORP loot window: the game opens the container (its lock: one player at a time), the server moves the items ----

local looting = {}   -- [source] = { target = { x, y, z } | entityId, busy = bool }

local function lootTarget(t)
    if type(t) == 'number' and t >= 0 and t == math.floor(t) then return t end
    if type(t) == 'table' and tonumber(t.x) and tonumber(t.y) and tonumber(t.z) then
        return { x = math.floor(tonumber(t.x)), y = math.floor(tonumber(t.y)), z = math.floor(tonumber(t.z)) }
    end
    return nil
end

local function lootNear(source, c)
    local p = GetPlayer(source)
    if not p or not p.position or type(c) ~= 'table' or type(c.position) ~= 'table' then return false end
    local dx, dy, dz = p.position.x - c.position.x, p.position.y - c.position.y, p.position.z - c.position.z
    return dx * dx + dy * dy + dz * dz <= (tonumber(Config.LootReach) or 8.0) ^ 2
end

-- Reads the container again (the server's own copy); closes the window when the player no longer has it open or walked away.
local function readLoot(source)
    local l = looting[source]
    if not l then return nil end
    local c = GetContainer(l.target)
    if not c or c.openBy ~= source or not lootNear(source, c) then
        looting[source] = nil
        TriggerClientEvent('orp-inventory:lootGone', source, not c and 'The container is gone.' or nil)
        return nil
    end
    return c
end

local function sendLoot(source, note)
    local c = readLoot(source)
    if not c then return nil end
    TriggerClientEvent('orp-inventory:loot', source, {
        label = c.label, kind = c.kind, slots = c.slots, size = c.size, items = c.items,
    }, note)
    return c
end

local function lootReady(source)
    local l = looting[source]
    if not l or l.busy then return nil end
    return l
end

local function lootDone(source, l)
    return function(ok, detail)
        l.busy = false
        if looting[source] ~= l then return end
        sendLoot(source, (not ok) and tostring(detail) or nil)
    end
end

RegisterNetEvent('orp-inventory:lootOpen', function(target)
    local source = source
    if not rawget(_G, 'GetContainer') then return end
    local t = lootTarget(target)
    if not t then return end
    local c = GetContainer(t)
    -- only what the game itself opened for this player (it holds the game's lock)
    if not c or c.openBy ~= source then return end
    looting[source] = { target = t, busy = false }
    sendLoot(source)
end)

RegisterNetEvent('orp-inventory:lootClose', function()
    looting[source] = nil
end)

RegisterNetEvent('orp-inventory:lootTake', function(slot, count, name)
    local source = source
    local l = lootReady(source)
    slot = math.floor(tonumber(slot) or 0)
    if not l or slot < 1 then return end
    if not readLoot(source) then return end
    l.busy = true
    TakeFromContainer(source, l.target, slot, {
        count = math.max(0, math.floor(tonumber(count) or 0)),
        name = type(name) == 'string' and name or nil,
    }, lootDone(source, l))
end)

RegisterNetEvent('orp-inventory:lootPut', function(area, slot, count, toSlot, name)
    local source = source
    local l = lootReady(source)
    slot = math.floor(tonumber(slot) or 0)
    if not l or (area ~= 'bag' and area ~= 'belt') or slot < 1 then return end
    if not readLoot(source) then return end
    l.busy = true
    PutIntoContainer(source, l.target, area, slot, {
        count = math.max(0, math.floor(tonumber(count) or 0)),
        toSlot = math.max(0, math.floor(tonumber(toSlot) or 0)),
        name = type(name) == 'string' and name or nil,
    }, lootDone(source, l))
end)

RegisterNetEvent('orp-inventory:lootMove', function(from, to, count)
    local source = source
    local l = lootReady(source)
    from, to = math.floor(tonumber(from) or 0), math.floor(tonumber(to) or 0)
    if not l or from < 1 or to < 1 then return end
    if not readLoot(source) then return end
    local ok, err = MoveContainerSlot(source, l.target, from, to, math.max(0, math.floor(tonumber(count) or 0)))
    sendLoot(source, (not ok) and tostring(err) or nil)
end)

-- Everything, one stack after the other (one move at a time); stops at the first one that does not fit.
-- closeAfter (the R key): the window closes when everything was taken; if something did not fit it stays open with why.
RegisterNetEvent('orp-inventory:lootTakeAll', function(closeAfter)
    local source = source
    closeAfter = closeAfter == true
    local l = lootReady(source)
    if not l then return end
    local c = readLoot(source)
    if not c then return end
    local queue = {}
    for _, it in ipairs(c.items or {}) do queue[#queue + 1] = { slot = it.slot, name = it.name } end
    table.sort(queue, function(a, b) return a.slot < b.slot end)
    local i = 0
    local function step(ok, detail)
        if i > 0 then
            if looting[source] ~= l then l.busy = false return end
            if not ok then
                l.busy = false
                sendLoot(source, tostring(detail))
                return
            end
        end
        i = i + 1
        local it = queue[i]
        if not it then
            l.busy = false
            if closeAfter then
                looting[source] = nil
                TriggerClientEvent('orp-inventory:lootGone', source)
            else
                sendLoot(source)
            end
            return
        end
        TakeFromContainer(source, l.target, it.slot, { name = it.name }, step)
    end
    l.busy = true
    step(true)
end)

AddEventHandler('playerDropped', function(player)
    if player and player.source then looting[player.source] = nil end
end)
