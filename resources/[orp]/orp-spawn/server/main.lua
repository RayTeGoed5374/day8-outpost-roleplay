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
    if not player or not player.source then return end
    saveLastPos(player.source)
    allowed[player.source] = nil
    offered[player.source] = nil
end)

local allowed, offered = {}, {}

AddEventHandler('orp:characterChosen', function(source) allowed[source] = true end)

local function identityRunning()
    local ok = pcall(function() return exports['orp-identity']:IsRegistered(0) end)
    return ok
end

AddEventHandler('playerSpawned', function(player, respawnType)
    if not player or not player.source then return end
    if (respawnType == 'JoinMultiplayer' or respawnType == 'EnterMultiplayer') and not identityRunning() then allowed[player.source] = true end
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
    local ids = {}
    for _, l in ipairs(list) do ids[l.id] = l end
    offered[source] = ids
    local hold = rawget(_G, 'SetPlayerHeld')
    if hold then pcall(hold, source, true) end
    TriggerClientEvent('orp-spawn:open', source, list)
end

RegisterNetEvent('orp-spawn:requestOpen', function()
    local source = source
    if Config.OpenOnCharacterReady == false or not allowed[source] or offered[source] then return end
    allowed[source] = nil
    openSpawnFor(source)
end)

RegisterNetEvent('orp-spawn:choose', function(locId)
    local source = source
    local ids = offered[source]
    if not ids then return end
    offered[source] = nil
    local target = type(locId) == 'string' and ids[locId] or nil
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

if Config.SpawnCommandAce then
    RegisterCommand('spawn', function(source)
        openSpawnFor(source)
    end, { ace = Config.SpawnCommandAce, help = 'Opens the spawn menu (a teleport to a spawn point)' })
end

exports('OpenSpawnMenu', openSpawnFor)
