local allowed, offered, lastKnown = {}, {}, {}
local safeSince = {}

-- Who still has to pick a spawn point is also kept on disk: after an ensure of this resource those players get the
-- picker again (and only they; players who already spawned are left alone). A key only counts while the same
-- account is still on that source.
local function account(src) return tostring(GetPlayerSteamId(src) or GetPlayerName(src)) end
local function setPending(src, on)
    local key = 'pending:' .. tostring(src)
    if on then SetResourceKvp(key, account(src)) else DeleteResourceKvp(key) end
end
local resume = {}
do
    local keep = {}
    for _, s in ipairs(GetPlayers() or {}) do keep[tostring(s)] = account(tonumber(s) or s) end
    for _, key in ipairs(GetResourceKvpKeys('pending:') or {}) do
        local s = key:match('^pending:(%d+)$')
        if s and keep[s] and keep[s] == tostring(GetResourceKvp(key)) then resume[tonumber(s)] = true else DeleteResourceKvp(key) end
    end
end

local function safe(source, on)
    local f = rawget(_G, 'SetPlayerSafe')
    if f then pcall(f, source, on) end
    safeSince[source] = on and os.time() or nil
end

local function handlesSpawn()
    return Config.OpenOnCharacterReady ~= false and type(Config.Locations) == 'table' and #Config.Locations > 0
end

local function charKey(source)
    local byChar = rawget(_G, 'GetPlayerCharacterId')
    local id = byChar and byChar(source) or GetPlayerSteamId(source)
    return id and ('lastpos:' .. tostring(id)) or nil
end

local function validPos(pos)
    if type(pos) ~= 'table' or type(pos.x) ~= 'number' or type(pos.y) ~= 'number' or type(pos.z) ~= 'number' then return false end
    if math.abs(pos.x) < 1 and math.abs(pos.y) < 1 and math.abs(pos.z) < 1 then return false end
    return true
end

local function saveLastPos(source)
    if offered[source] or resume[source] then return end
    local key = charKey(source)
    if not key then return end
    local p = GetPlayer(source)
    local pos = p and p.position or nil
    if not validPos(pos) then pos = lastKnown[source] end
    if not validPos(pos) then return end
    lastKnown[source] = { x = pos.x, y = pos.y, z = pos.z }
    SetResourceKvp(key, json.encode(lastKnown[source]))
end

CreateThread(function()
    while true do
        Wait(15000)
        for _, src in ipairs(GetPlayers() or {}) do
            if not offered[src] then saveLastPos(src) end
        end
    end
end)

AddEventHandler('playerDropped', function(player)
    if not player or not player.source then return end
    saveLastPos(player.source)
    allowed[player.source] = nil
    offered[player.source] = nil
    resume[player.source] = nil
    setPending(player.source, false)
    lastKnown[player.source] = nil
    safeSince[player.source] = nil
end)

AddEventHandler('orp:characterChosen', function(source)
    allowed[source] = true
    resume[source] = nil
    if not handlesSpawn() then return end
    setPending(source, true)
    safe(source, true)
    local wait = math.max(10, tonumber(Config.SafeTimeoutSeconds) or 120)
    SetTimeout(wait * 1000, function()
        if allowed[source] and not offered[source] and safeSince[source] then
            -- the spawn menu never opened: let the player go where they stand
            local hold = rawget(_G, 'SetPlayerHeld')
            if hold then pcall(hold, source, false) end
            safe(source, false)
            setPending(source, false)
            TriggerEvent('orp-spawn:spawned', source, nil)
        end
    end)
end)

local function identityRunning()
    local ok = pcall(function() return exports['orp-identity']:IsRegistered(0) end)
    return ok
end

AddEventHandler('playerSpawned', function(player, respawnType)
    if not player or not player.source then return end
    if (respawnType == 'JoinMultiplayer' or respawnType == 'EnterMultiplayer') and not identityRunning() then allowed[player.source] = true end
end)

-- orp-ems: a player who died (also: joined dead, or left while downed) goes to the hospital, nowhere else.
local function emsHospital(source)
    local ok, yes = pcall(function() return exports['orp-ems']:NeedsHospital(source) end)
    if not ok or yes ~= true then return nil end
    local ok2, p = pcall(function() return exports['orp-ems']:GetRespawnPoint() end)
    if not ok2 or type(p) ~= 'table' then return nil end
    return { id = 'ems-hospital', name = 'Hospital', subtitle = 'You were brought to the hospital', x = p.x, y = p.y, z = p.z, ems = true }
end

local function openSpawnFor(source)
    local list = {}
    local hospital = emsHospital(source)
    if hospital then list[1] = hospital end
    if not hospital and Config.AllowLastLocation ~= false then
        local key = charKey(source)
        local raw = key and GetResourceKvp(key) or nil
        if raw and raw ~= '' then
            local ok, lp = pcall(json.decode, raw)
            if ok and validPos(lp) then
                list[#list + 1] = {
                    id = 'last',
                    name = 'Last Location',
                    subtitle = string.format('Continue at %.0f, %.0f', lp.x, lp.z),
                    x = lp.x, y = lp.y, z = lp.z,
                }
            end
        end
    end
    for _, loc in ipairs(hospital and {} or Config.Locations or {}) do
        list[#list + 1] = { id = loc.id, name = loc.name, subtitle = loc.subtitle or '', x = loc.x, y = loc.y, z = loc.z }
    end
    if #list == 0 then return end
    local ids = {}
    for _, l in ipairs(list) do ids[l.id] = l end
    offered[source] = ids
    setPending(source, true)
    local hold = rawget(_G, 'SetPlayerHeld')
    if hold then pcall(hold, source, true) end
    safe(source, true)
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
    setPending(source, false)
    local target = type(locId) == 'string' and ids[locId] or nil
    local hold = rawget(_G, 'SetPlayerHeld')
    if hold then pcall(hold, source, false) end
    if target and target.ems then
        local ok, done, p = pcall(function() return exports['orp-ems']:HospitalRespawn(source) end)
        if ok and done and type(p) == 'table' then lastKnown[source] = { x = p.x, y = p.y, z = p.z } end
    elseif target and type(target.x) == 'number' and type(target.z) == 'number' then
        local y = target.y
        if type(y) ~= 'number' then
            local gh = rawget(_G, 'GetTerrainHeight')
            y = (gh and gh(target.x, target.z) or 62) + 1.5
        end
        SetPlayerPosition(source, { x = target.x, y = y, z = target.z }, tonumber(target.rotY))
        lastKnown[source] = { x = target.x, y = y, z = target.z }
    end
    SetTimeout(math.max(0, tonumber(Config.SafeAfterSpawnSeconds) or 3) * 1000, function()
        if offered[source] or not GetPlayer(source) then return end
        safe(source, false)
        TriggerEvent('orp-spawn:spawned', source, target and target.id or nil)
    end)
end)

-- The new client instance after an ensure asks for this once its page is up.
RegisterNetEvent('orp-spawn:resume', function()
    local source = source
    if not resume[source] then return end
    resume[source] = nil
    setPending(source, false)
    openSpawnFor(source)
end)

-- Nobody may stay held or safe because this resource went away mid-pick: release them now, the pending keys bring
-- the picker back when the resource starts again.
AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    local hold = rawget(_G, 'SetPlayerHeld')
    for src in pairs(offered) do
        if hold then pcall(hold, src, false) end
    end
    for src in pairs(safeSince) do safe(src, false) end
end)

if Config.SpawnCommandAce then
    RegisterCommand('spawn', function(source)
        openSpawnFor(source)
    end, { ace = Config.SpawnCommandAce, help = 'Opens the spawn menu (a teleport to a spawn point)' })
end

exports('OpenSpawnMenu', openSpawnFor)
exports('HandlesSpawn', handlesSpawn)
