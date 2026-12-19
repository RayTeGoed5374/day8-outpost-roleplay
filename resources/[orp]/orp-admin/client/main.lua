local isOpen = false
local infoCache = {}
local fallbackItems = nil
local fallbackRequested = false
local recipesMerged = false

SetNuiFocus(false, false)

local function splitGroups(raw)
    if type(raw) == 'table' then
        local out = {}
        for _, g in ipairs(raw) do
            local s = tostring(g or ''):match('^%s*(.-)%s*$')
            if s ~= '' then out[#out + 1] = s end
        end
        return out
    end
    if type(raw) ~= 'string' or raw == '' then return {} end
    local out = {}
    for part in raw:gmatch('[^,]+') do
        local s = part:match('^%s*(.-)%s*$')
        if s ~= '' then out[#out + 1] = s end
    end
    return out
end

local function normalizeItem(it)
    if type(it) ~= 'table' or type(it.name) ~= 'string' or it.name == '' then return nil end
    local groups = splitGroups(it.groups or it.group)
    local stack = tonumber(it.stack or it.stackSize or it.maxStack) or 1
    if stack < 1 then stack = 1 end
    return {
        name = it.name,
        label = (type(it.label) == 'string' and it.label ~= '') and it.label or it.name,
        icon = (type(it.icon) == 'string' and it.icon ~= '') and it.icon or it.name,
        stack = math.floor(stack),
        quality = it.quality == true or it.hasQuality == true,
        groups = groups,
        isBlock = it.isBlock == true or it.block == true,
        isDev = it.isDev == true or it.dev == true,
        value = tonumber(it.value or it.economicValue) or 0,
        description = type(it.description) == 'string' and it.description or '',
    }
end

local function getItemInfoCached(itemName)
    if type(itemName) ~= 'string' or itemName == '' then return nil end
    local hit = infoCache[itemName]
    if hit ~= nil then return hit or nil end
    local fn = rawget(_G, 'GetItemInfo')
    if type(fn) ~= 'function' then
        infoCache[itemName] = false
        return nil
    end
    local ok, res = pcall(fn, itemName)
    if ok and type(res) == 'table' then
        local norm = normalizeItem(res)
        infoCache[itemName] = norm or false
        return norm
    end
    infoCache[itemName] = false
    return nil
end

local function hasGroup(groups, targetGroup)
    if not targetGroup or targetGroup == '' or targetGroup == 'all' then return true end
    local needle = targetGroup:lower()
    for _, g in ipairs(groups or {}) do
        if g:lower() == needle then return true end
    end
    return false
end

local function matchesFilter(item, searchLower, group, includeDev, filterType)
    if not includeDev and item.isDev then return false end
    if filterType == 'items' and item.isBlock then return false end
    if filterType == 'blocks' and not item.isBlock then return false end
    if group and group ~= '' and group ~= 'all' and not hasGroup(item.groups, group) then return false end
    if searchLower and searchLower ~= '' then
        local n = item.name:lower()
        local l = item.label:lower()
        if not n:find(searchLower, 1, true) and not l:find(searchLower, 1, true) then
            return false
        end
    end
    return true
end

local function mergeRecipesIntoFallback()
    if recipesMerged or type(fallbackItems) ~= 'table' then return end
    recipesMerged = true
    local getRecipes = rawget(_G, 'GetRecipes')
    if type(getRecipes) ~= 'function' then return end
    local ok, list = pcall(getRecipes)
    if not ok or type(list) ~= 'table' then return end
    local seen = {}
    for _, it in ipairs(fallbackItems) do seen[it.name] = true end
    for _, r in ipairs(list) do
        local rname = type(r) == 'table' and (r.name or r.item or r.output) or nil
        if type(rname) == 'string' and rname ~= '' and not seen[rname] then
            seen[rname] = true
            fallbackItems[#fallbackItems + 1] = {
                name = rname,
                label = (type(r.label) == 'string' and r.label ~= '') and r.label or rname,
                icon = (type(r.icon) == 'string' and r.icon ~= '') and r.icon or rname,
                stack = 1,
                quality = false,
                groups = {},
                isBlock = false,
                isDev = false,
                value = 0,
                description = '',
            }
        end
    end
end

local function enrichFallbackItem(it)
    if it._enriched then return it end
    local info = getItemInfoCached(it.name)
    if info then
        it.label = info.label
        it.icon = info.icon
        it.stack = info.stack
        it.quality = info.quality
        if #info.groups > 0 then it.groups = info.groups end
        it.description = info.description
        it.value = info.value
    end
    it._enriched = true
    return it
end

local function queryIdList(ids, searchLower, filterType, offset, limit)
    local matched = {}
    for _, itemName in ipairs(ids or {}) do
        if type(itemName) == 'string' and itemName ~= '' then
            local it = getItemInfoCached(itemName)
            if not it and type(fallbackItems) == 'table' then
                for _, fb in ipairs(fallbackItems) do
                    if fb.name == itemName then
                        it = fb
                        break
                    end
                end
            end
            if not it then
                it = {
                    name = itemName,
                    label = itemName,
                    icon = itemName,
                    stack = 1,
                    quality = false,
                    groups = {},
                    isBlock = false,
                    isDev = false,
                    value = 0,
                    description = '',
                }
            end
            if matchesFilter(it, searchLower, nil, true, filterType) then
                matched[#matched + 1] = it
            end
        end
    end
    local page = {}
    local startIdx = offset + 1
    local endIdx = math.min(#matched, offset + limit)
    for i = startIdx, endIdx do
        page[#page + 1] = matched[i]
    end
    return { ok = true, items = page, total = #matched, source = 'list' }
end

local function queryNativeItems(params)
    local getItems = rawget(_G, 'GetGameItems')
    if type(getItems) ~= 'function' then return nil end

    local search = type(params.search) == 'string' and params.search or ''
    local group = type(params.group) == 'string' and params.group or ''
    if group == 'all' then group = '' end
    local includeDev = params.includeDev == true
    local filterType = type(params.filterType) == 'string' and params.filterType or 'all'
    local offset = math.max(0, math.floor(tonumber(params.offset) or 0))
    local limit = math.max(1, math.min(200, math.floor(tonumber(params.limit) or 72)))

    if filterType == 'blocks' then
        local ok, res = pcall(getItems, {
            search = search ~= '' and search or nil,
            group = group ~= '' and group or nil,
            includeDev = includeDev,
            includeBlocks = true,
            offset = 0,
            limit = 4000,
        })
        if not ok or type(res) ~= 'table' then return { ok = true, items = {}, total = 0, source = 'native' } end
        local rawList = type(res.items) == 'table' and res.items or res
        local blocks = {}
        for _, raw in ipairs(rawList) do
            local norm = normalizeItem(raw)
            if norm and norm.isBlock then
                blocks[#blocks + 1] = norm
            end
        end
        local page = {}
        local startIdx = offset + 1
        local endIdx = math.min(#blocks, offset + limit)
        for i = startIdx, endIdx do page[#page + 1] = blocks[i] end
        return { ok = true, items = page, total = #blocks, source = 'native' }
    end

    local ok, res = pcall(getItems, {
        search = search ~= '' and search or nil,
        group = group ~= '' and group or nil,
        includeDev = includeDev,
        includeBlocks = filterType ~= 'items',
        offset = offset,
        limit = limit,
    })
    if not ok or type(res) ~= 'table' then return { ok = true, items = {}, total = 0, source = 'native' } end

    local rawList = type(res.items) == 'table' and res.items or res
    local total = tonumber(res.total) or #rawList
    local items = {}
    for _, raw in ipairs(rawList) do
        local norm = normalizeItem(raw)
        if norm then items[#items + 1] = norm end
    end
    return { ok = true, items = items, total = total, source = 'native' }
end

local function queryFallbackItems(params)
    if type(fallbackItems) ~= 'table' then
        if not fallbackRequested then
            fallbackRequested = true
            TriggerServerEvent('orp-admin:requestFallbackCatalog')
        end
        return { ok = true, items = {}, total = 0, loading = true, source = 'fallback' }
    end
    mergeRecipesIntoFallback()
    local searchLower = type(params.search) == 'string' and params.search:lower() or ''
    local group = type(params.group) == 'string' and params.group or ''
    if group == 'all' then group = '' end
    local includeDev = params.includeDev == true
    local filterType = type(params.filterType) == 'string' and params.filterType or 'all'
    local offset = math.max(0, math.floor(tonumber(params.offset) or 0))
    local limit = math.max(1, math.min(200, math.floor(tonumber(params.limit) or 72)))

    local matched = {}
    for _, it in ipairs(fallbackItems) do
        if matchesFilter(it, searchLower, group, includeDev, filterType) then
            matched[#matched + 1] = it
        end
    end
    local page = {}
    local startIdx = offset + 1
    local endIdx = math.min(#matched, offset + limit)
    for i = startIdx, endIdx do
        page[#page + 1] = enrichFallbackItem(matched[i])
    end
    return { ok = true, items = page, total = #matched, source = 'fallback' }
end

local function fetchGroups()
    local getGroups = rawget(_G, 'GetGameItemGroups')
    if type(getGroups) == 'function' then
        local ok, res = pcall(getGroups)
        if ok and type(res) == 'table' then
            local list = {}
            if #res > 0 then
                for _, entry in ipairs(res) do
                    if type(entry) == 'string' and entry ~= '' then
                        list[#list + 1] = { id = entry, label = entry }
                    elseif type(entry) == 'table' and type(entry.name or entry.id) == 'string' then
                        local gid = entry.name or entry.id
                        list[#list + 1] = { id = gid, label = entry.label or gid, count = tonumber(entry.count) }
                    end
                end
            else
                for k, v in pairs(res) do
                    if type(k) == 'string' and k ~= '' then
                        list[#list + 1] = { id = k, label = k, count = tonumber(v) }
                    end
                end
            end
            table.sort(list, function(a, b) return a.label:lower() < b.label:lower() end)
            return list
        end
    end
    local counts = {}
    for _, it in ipairs(fallbackItems or {}) do
        for _, g in ipairs(it.groups or {}) do
            counts[g] = (counts[g] or 0) + 1
        end
    end
    local list = {}
    for k, v in pairs(counts) do
        list[#list + 1] = { id = k, label = k, count = v }
    end
    table.sort(list, function(a, b) return a.label:lower() < b.label:lower() end)
    return list
end

local function closePanel()
    if not isOpen then return end
    isOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end

RegisterNetEvent('orp-admin:open', function(payload)
    if type(payload) ~= 'table' then return end
    payload.action = 'open'
    payload.hasNativeCatalog = type(rawget(_G, 'GetGameItems')) == 'function'
    if not payload.hasNativeCatalog and not fallbackRequested then
        fallbackRequested = true
        TriggerServerEvent('orp-admin:requestFallbackCatalog')
    end
    SendNUIMessage(payload)
    if not isOpen then
        isOpen = true
        SetNuiFocus(true, true)
    end
end)

RegisterNetEvent('orp-admin:state', function(payload)
    if type(payload) ~= 'table' then return end
    payload.action = 'state'
    SendNUIMessage(payload)
end)

RegisterNetEvent('orp-admin:actionResult', function(res)
    if type(res) ~= 'table' then return end
    SendNUIMessage({ action = 'toast', ok = res.ok == true, message = tostring(res.message or '') })
end)

RegisterNetEvent('orp-admin:fallbackCatalog', function(list)
    if type(list) ~= 'table' then return end
    local out = {}
    for _, raw in ipairs(list) do
        local norm = normalizeItem(raw)
        if norm then out[#out + 1] = norm end
    end
    fallbackItems = out
    recipesMerged = false
    mergeRecipesIntoFallback()
    if isOpen then
        SendNUIMessage({ action = 'fallbackReady' })
    end
end)

RegisterNetEvent('orp-admin:deliverItem', function(token, itemName, count, quality)
    if type(token) ~= 'string' or token == '' then return end
    local ok = false
    local add = rawget(_G, 'AddLocalItem')
    if type(add) == 'function' then
        local q = tonumber(quality) or 0
        local fine, r
        if q > 0 then
            fine, r = pcall(add, itemName, count, q)
        else
            fine, r = pcall(add, itemName, count)
        end
        ok = fine and r == true
    end
    TriggerServerEvent('orp-admin:deliverAck', token, ok)
end)

RegisterNetEvent('orp-admin:clientHeal', function()
    local heal = rawget(_G, 'HealPlayer')
    if type(heal) == 'function' then
        pcall(heal)
    end
end)

RegisterNUICallback('queryItems', function(data, cb)
    data = type(data) == 'table' and data or {}
    local searchLower = type(data.search) == 'string' and data.search:lower() or ''
    local filterType = type(data.filterType) == 'string' and data.filterType or 'all'
    local offset = math.max(0, math.floor(tonumber(data.offset) or 0))
    local limit = math.max(1, math.min(200, math.floor(tonumber(data.limit) or 72)))

    if data.favoritesOnly == true then
        cb(queryIdList(data.favoriteIds, searchLower, filterType, offset, limit))
        return
    end
    if data.recentOnly == true then
        cb(queryIdList(data.recentIds, searchLower, filterType, offset, limit))
        return
    end

    local nativeRes = queryNativeItems(data)
    if nativeRes then
        cb(nativeRes)
        return
    end
    cb(queryFallbackItems(data))
end)

RegisterNUICallback('getGroups', function(_, cb)
    cb({ ok = true, groups = fetchGroups() })
end)

RegisterNUICallback('spawnItem', function(data, cb)
    if type(data) == 'table' and type(data.item) == 'string' then
        local target = tonumber(data.target) or 0
        local count = tonumber(data.count) or 1
        local quality = tonumber(data.quality) or 0
        TriggerServerEvent('orp-admin:spawnItem', target, data.item, count, quality)
    end
    cb({ ok = true })
end)

RegisterNUICallback('staffAction', function(data, cb)
    if type(data) == 'table' and type(data.action) == 'string' then
        TriggerServerEvent('orp-admin:staffAction', data.action, data.data)
    end
    cb({ ok = true })
end)

RegisterNUICallback('refresh', function(_, cb)
    TriggerServerEvent('orp-admin:requestRefresh')
    cb({ ok = true })
end)

RegisterNUICallback('close', function(_, cb)
    closePanel()
    cb({ ok = true })
end)

RegisterCommand('+orp_admin_creative', function()
    if isOpen then
        closePanel()
    else
        TriggerServerEvent('orp-admin:requestOpen', 'creative')
    end
end, false)

RegisterCommand('-orp_admin_creative', function() end, false)

if Config and Config.CreativeKey and Config.CreativeKey ~= '' then
    RegisterKeyMapping('+orp_admin_creative', 'Open Creative Item Menu', 'keyboard', Config.CreativeKey)
end

if Config and Config.StaffKey and Config.StaffKey ~= '' then
    RegisterCommand('+orp_admin_staff', function()
        if isOpen then
            closePanel()
        else
            TriggerServerEvent('orp-admin:requestOpen', 'players')
        end
    end, false)
    RegisterCommand('-orp_admin_staff', function() end, false)
    RegisterKeyMapping('+orp_admin_staff', 'Open Staff Panel', 'keyboard', Config.StaffKey)
end
