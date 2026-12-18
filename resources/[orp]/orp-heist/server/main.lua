local core, dispatch, police = exports['orp-core'], exports['orp-dispatch'], exports['orp-police']
local vaults, heists = {}, {}

local function reply(s, t) if type(s) == 'number' and s > 0 then SendChatMessage(s, t) end end
local function notify(s, t, kind)
    if type(s) ~= 'number' or s <= 0 then return end
    local n = rawget(_G, 'Notify')
    if n then n(s, t, { type = kind or 'info' }) else SendChatMessage(s, t) end
end
local function cur(n) return '$' .. tostring(math.floor(n)) end
local function log(message) TriggerEvent('orp:log', 'heist', message, {}) end

local function charId(player)
    if type(player) == 'string' then return (player:match('^%d+$') or player:match('^%d+#%d+$')) and player or nil end
    if type(player) ~= 'number' or player <= 0 then return nil end
    local byChar = rawget(_G, 'GetPlayerCharacterId')
    if byChar then return byChar(player) end
    local s = GetPlayerSteamId(player)
    return s and (s:gsub('^Steam_', '')) or nil
end

local function nameOf(id)
    local c = id and core:GetCharacter(id)
    return c and c.name or tostring(id)
end

local function blocked(player)
    local job = core:GetJob(player)
    local name = job and job.name
    for _, j in ipairs(Config.BlockedJobs or {}) do if j == name then return true end end
    return false
end

local function cuffed(player)
    local ok, res = pcall(function() return police:IsCuffed(player) end)
    return ok and res == true
end

local function zoneOf(id) return 'heist_' .. id end

local function center(v)
    if v.point then return v.point end
    local s = v.shape
    if s.type == 'sphere' then return s.center end
    return { x = (s.min.x + s.max.x) / 2, y = (s.min.y + s.max.y) / 2, z = (s.min.z + s.max.z) / 2 }
end

local function minutesLeft(key, minutes)
    local last = tonumber(GetResourceKvp(key))
    if not last then return 0 end
    return math.max(0, math.ceil((minutes * 60 - (os.time() - last)) / 60))
end

local function canRob(player, vaultId)
    local id, v = charId(player), vaults[vaultId]
    if not v then return false, 'unknown vault' end
    if not id or not core:GetCharacter(id) then return false, 'no character loaded' end
    if blocked(player) then return false, 'not with your job' end
    if heists[vaultId] then return false, 'this vault is already being robbed' end
    if #core:GetPlayersOnDuty('police') < (Config.MinPolice or 0) then return false, 'the vault is on a time lock right now (not enough police on duty)' end
    local m = minutesLeft('robbed:' .. vaultId, Config.CooldownMinutes or 0)
    if m > 0 then return false, ('the vault was emptied not long ago (%d min)'):format(m) end
    m = minutesLeft('lastHeist', Config.GlobalCooldownMinutes or 0)
    if m > 0 then return false, ('every bank is on high alert (%d min)'):format(m) end
    return true
end

local function crew(vaultId, starter)
    local list = { starter }
    if not Config.ShareWithCrew then return list end
    for _, p in ipairs(core:GetOnlinePlayers()) do
        local s = p.source
        if s ~= starter and IsPlayerInZone(s, zoneOf(vaultId)) and not blocked(s) and not cuffed(s) and charId(s) then
            list[#list + 1] = s
        end
    end
    return list
end

local function finish(vaultId, result, reason)
    local h = heists[vaultId]
    if not h then return false end
    heists[vaultId] = nil
    local v = vaults[vaultId]
    if result == 'done' then
        local members = crew(vaultId, h.source)
        local take = math.random(v.take[1], v.take[2])
        local share = math.floor(take / #members)
        for _, s in ipairs(members) do
            local cid = charId(s)
            if cid then
                core:AddMoney(cid, 'black', share, 'heist ' .. vaultId)
                notify(s, ('The vault is open: %s for you. Get out before the police are in.'):format(cur(share)), 'success')
            end
        end
        log(('%s robbed the vault of %s for %s, %d in the crew'):format(nameOf(h.robber), v.label, cur(take), #members))
        TriggerEvent('orp:heistDone', h.robber, vaultId, take, #members)
    else
        notify(h.source, 'The heist failed: ' .. reason, 'error')
        log(('heist at %s by %s failed: %s'):format(v.label, nameOf(h.robber), reason))
        TriggerEvent('orp:heistFailed', h.robber, vaultId, reason)
    end
    return true
end

local function tick(vaultId, started)
    local h = heists[vaultId]
    if not h or h.started ~= started then return end
    local s = h.source
    if not GetPlayer(s) then return finish(vaultId, 'failed', 'the robber is gone') end
    if not IsPlayerInZone(s, zoneOf(vaultId)) then return finish(vaultId, 'failed', 'you left the bank') end
    if cuffed(s) then return finish(vaultId, 'failed', 'you were cuffed') end
    local left = (Config.Seconds or 300) - (os.time() - started)
    if left <= 0 then return finish(vaultId, 'done') end
    if left % 60 < 5 or left <= 15 then notify(s, ('The vault is opening... %d s'):format(left)) end
    SetTimeout(5000, function() tick(vaultId, started) end)
end

local function begin(source, vaultId)
    local ok, err = canRob(source, vaultId)
    if not ok then return false, err end
    local v, id, now = vaults[vaultId], charId(source), os.time()
    heists[vaultId] = { robber = id, source = source, started = now }
    SetResourceKvp('robbed:' .. vaultId, now)
    SetResourceKvp('lastHeist', now)
    pcall(function() dispatch:AddCall('police', nil, ('Bank alarm: the vault of %s is being broken open'):format(v.label), center(v), 'ALARM') end)
    log(('%s started a heist at %s'):format(nameOf(id), v.label))
    TriggerEvent('orp:heistStarted', id, vaultId)
    notify(source, ('The vault is cracked. Hold the bank for %d s; the police got the alarm.'):format(Config.Seconds or 300), 'error')
    SetTimeout(5000, function() tick(vaultId, now) end)
    return true
end

local function start(source, vaultId)
    local ok, err = canRob(source, vaultId)
    if not ok then return notify(source, 'Heist: ' .. err, 'error') end
    if not IsPlayerInZone(source, zoneOf(vaultId)) then return notify(source, 'Heist: stand at the vault', 'error') end
    local item = Config.RequiredItem
    if not item or (item.count or 0) <= 0 then
        local started, why = begin(source, vaultId)
        if not started then notify(source, 'Heist: ' .. why, 'error') end
        return
    end
    TakeItem(source, item.name, item.count, function(taken, why)
        if not taken then return notify(source, ('Heist: you need %dx %s'):format(item.count, item.name), 'error') end
        local started, reason = begin(source, vaultId)
        if not started then
            local give = rawget(_G, 'GiveItem')
            if give then pcall(give, source, item.name, item.count) end
            notify(source, 'Heist: ' .. reason, 'error')
        end
    end)
end

AddEventHandler('interactionPressed', function(player, id)
    local vaultId = type(id) == 'string' and id:match('^heist_(.+)$')
    if not vaultId or not vaults[vaultId] then return end
    start(player.source, vaultId)
end)

RegisterCommand('heists', function(source)
    if type(source) == 'number' and source > 0 and not (IsPlayerAceAllowed(source, 'orp.admin') or core:IsOnDuty(source)) then
        return reply(source, 'Only for staff and jobs on duty.')
    end
    local any = false
    for vid, v in pairs(vaults) do
        local h = heists[vid]
        local line = h and ('[ff5555]being robbed[-], %d s left'):format(math.max(0, (Config.Seconds or 300) - (os.time() - h.started)))
            or ((minutesLeft('robbed:' .. vid, Config.CooldownMinutes or 0) > 0) and 'emptied, closed' or 'quiet')
        reply(source, ('%s: %s'):format(v.label, line))
        any = true
    end
    if not any then reply(source, 'No vaults.') end
end, { help = 'Shows the state of every bank vault' })

AddEventHandler('playerDropped', function(player)
    for vid, h in pairs(heists) do
        if h.source == player.source then finish(vid, 'failed', 'the robber left the city') end
    end
end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    local add, mark = rawget(_G, 'AddInteraction'), rawget(_G, 'AddMarker')
    local n = 0
    for _, v in ipairs(Config.Vaults or {}) do
        vaults[v.id] = v
        AddZone(zoneOf(v.id), v.shape)
        local pos = center(v)
        if add then
            add('heist_' .. v.id, { pos = pos, radius = 1.6, text = 'Hold {key} to crack the vault',
                holdMs = math.floor((Config.CrackSeconds or 10) * 1000), cooldownMs = 3000 })
        end
        if mark and Config.Marker ~= false then
            mark('heist_' .. v.id, { pos = { x = pos.x, y = pos.y - 0.95, z = pos.z }, type = 'cylinder', color = { r = 198, g = 43, b = 47, a = 70 } })
        end
        n = n + 1
    end
    print(('%d vault(s), %d police needed, %d s to hold, cooldown %d min per vault'):format(n, Config.MinPolice or 0,
        Config.Seconds or 300, Config.CooldownMinutes or 0))
end)

exports('CanRob', canRob)
exports('StartHeist', begin)
exports('StopHeist', function(vaultId, reason) return finish(vaultId, 'failed', reason or 'stopped') end)
exports('GetHeists', function()
    local out = {}
    for vid, h in pairs(heists) do out[vid] = { robber = h.robber, started = h.started, label = vaults[vid].label } end
    return out
end)
