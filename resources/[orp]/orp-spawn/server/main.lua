-- orp-spawn server: saves last position per character, holds player while picking spawn,
-- and teleports safely using Day8Core 0.7.90 GetTerrainHeight(x, z).

local function charKey(source)
    local byChar = rawget(_G, 'GetPlayerCharacterId')
    local id = byChar and byChar(source) or GetPlayerSteamId(source)
    return id and ('lastpos:' .. tostring(id)) or nil
end

local function saveLastPos(source)
    local key = charKey(source)
    local p = GetPlayer(source)
    if not key or not p or not p.position then return end
    SetResourceKvp(key, json.encode({ x = p.position.x, y = p.position.y, z = p.position.z }))
end

AddEventHandler('playerDropped', function(player)
    if player and player.source then saveLastPos(player.source) end
end)

local function openSpawnFor(source)
    local list = {}
    if Config.AllowLastLocation ~= false then
        local key = charKey(source)
        local raw = key and GetResourceKvp(key) or nil
        if raw and raw ~= '' then
            local ok, lp = pcall(json.decode, raw)
            if ok and type(lp) == 'table' and type(lp.x) == 'number' and type(lp.z) == 'number' then
                list[#list + 1] = {
                    id = 'last',
                    name = 'Last Location',
                    subtitle = string.format('Continue at %.0f, %.0f', lp.x, lp.z),
                    x = lp.x, y = lp.y, z = lp.z,
                }
            end
        end
    end
    for _, loc in ipairs(Config.Locations or {}) do
        list[#list + 1] = { id = loc.id, name = loc.name, subtitle = loc.subtitle or '', x = loc.x, y = loc.y, z = loc.z }
    end
    if #list == 0 then return end
    local hold = rawget(_G, 'SetPlayerHeld')
    if hold then pcall(hold, source, true) end
    TriggerClientEvent('orp-spawn:open', source, list)
end

RegisterNetEvent('orp-spawn:requestOpen', function()
    local source = source
    if Config.OpenOnCharacterReady ~= false then openSpawnFor(source) end
end)

RegisterNetEvent('orp-spawn:choose', function(locId)
    local source = source
    local target = nil
    if locId == 'last' and Config.AllowLastLocation ~= false then
        local key = charKey(source)
        local raw = key and GetResourceKvp(key) or nil
        if raw and raw ~= '' then
            local ok, lp = pcall(json.decode, raw)
            if ok and type(lp) == 'table' then target = lp end
        end
    else
        for _, loc in ipairs(Config.Locations or {}) do
            if loc.id == locId then target = loc; break end
        end
    end
    local hold = rawget(_G, 'SetPlayerHeld')
    if hold then pcall(hold, source, false) end
    if target and type(target.x) == 'number' and type(target.z) == 'number' then
        local y = target.y
        if type(y) ~= 'number' then
            local gh = rawget(_G, 'GetTerrainHeight')
            y = (gh and gh(target.x, target.z) or 62) + 1.5
        end
        SetPlayerPosition(source, { x = target.x, y = y, z = target.z }, tonumber(target.rotY))
    end
end)

RegisterCommand('spawn', function(source)
    openSpawnFor(source)
end)

exports('OpenSpawnMenu', openSpawnFor)
