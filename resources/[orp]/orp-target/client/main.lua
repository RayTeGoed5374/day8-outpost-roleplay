-- orp-target: qb-target / ox_target style interaction with zero idle cost.
-- Nothing runs until the player presses the target key (default Left Alt).
-- Other resources register options via exports['orp-target']:AddBlockTarget / AddEntityTypeTarget / AddEntityTarget / RemoveTarget.

local blockTargets = {}       -- [blockNameLower] = { { id, label, icon, distance, event, serverEvent, action } }
local entityTypeTargets = {}  -- [entityTypeLower] = { ... }
local entityTargets = {}      -- [entityId] = { ... }

local activeHit = nil
local activeOptions = {}
local isOpen = false

local function addOption(bucket, key, opt)
    if not bucket[key] then bucket[key] = {} end
    table.insert(bucket[key], opt)
end

local function removeById(bucket, id)
    for k, list in pairs(bucket) do
        for i = #list, 1, -1 do
            if list[i].id == id then table.remove(list, i) end
        end
        if #list == 0 then bucket[k] = nil end
    end
end

local function closeMenu()
    if not isOpen then return end
    isOpen = false
    activeHit = nil
    activeOptions = {}
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end

local function collectOptions(hit)
    local out = {}
    local function pushList(list)
        if not list then return end
        for _, opt in ipairs(list) do
            local maxD = tonumber(opt.distance) or (Config.MaxDistance or 4.0)
            if (hit.distance or 0) <= maxD then
                table.insert(out, opt)
            end
        end
    end

    if hit.kind == 'block' and hit.block then
        pushList(blockTargets[string.lower(hit.block)])
        pushList(blockTargets['*'])
    elseif hit.kind == 'entity' then
        if hit.entityId then pushList(entityTargets[hit.entityId]) end
        if hit.entityType then pushList(entityTypeTargets[string.lower(hit.entityType)]) end
        pushList(entityTypeTargets['*'])
    end
    return out
end

RegisterCommand('+orp_target', function()
    if isOpen then closeMenu() return end
    local aimFn = rawget(_G, 'GetAimTarget')
    if not aimFn then return end
    local hit = aimFn(Config.MaxDistance or 4.0)
    if not hit then return end
    local opts = collectOptions(hit)
    if #opts == 0 then return end

    activeHit = hit
    activeOptions = opts
    isOpen = true

    local payload = {}
    for i, o in ipairs(opts) do
        payload[i] = { index = i, label = o.label or 'Interact', icon = o.icon or '•' }
    end
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = 'open',
        title = hit.name ~= '' and hit.name or (hit.block or hit.entityType or 'Target'),
        options = payload,
    })
end)

RegisterKeyMapping('+orp_target', 'Inspect / interact with target', 'keyboard', Config.Key or 'LMENU')

RegisterNUICallback('select', function(data, cb)
    local idx = tonumber(data and data.index)
    local hit = activeHit
    local opt = idx and activeOptions[idx] or nil
    closeMenu()
    if opt and hit then
        if type(opt.action) == 'function' then
            pcall(opt.action, hit)
        elseif type(opt.event) == 'string' then
            TriggerEvent(opt.event, hit)
        elseif type(opt.serverEvent) == 'string' then
            TriggerServerEvent(opt.serverEvent, hit)
        end
    end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('close', function(_, cb)
    closeMenu()
    if cb then cb({ ok = true }) end
end)

-- ---- Public exports ----

exports('AddBlockTarget', function(blockName, opt)
    if type(blockName) ~= 'string' or type(opt) ~= 'table' then return false end
    addOption(blockTargets, string.lower(blockName), opt)
    return true
end)

exports('AddEntityTypeTarget', function(entityType, opt)
    if type(entityType) ~= 'string' or type(opt) ~= 'table' then return false end
    addOption(entityTypeTargets, string.lower(entityType), opt)
    return true
end)

exports('AddEntityTarget', function(entityId, opt)
    if type(entityId) ~= 'number' or type(opt) ~= 'table' then return false end
    addOption(entityTargets, entityId, opt)
    return true
end)

exports('RemoveTarget', function(id)
    if not id then return end
    removeById(blockTargets, id)
    removeById(entityTypeTargets, id)
    removeById(entityTargets, id)
end)
