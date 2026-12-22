local core = exports['orp-core']
local tracks, races, racerOf, drafts = {}, {}, {}, {}

local function reply(s, t) if type(s) == 'number' and s > 0 then SendChatMessage(s, t) end end
local function notify(s, t, kind)
    if type(s) ~= 'number' or s <= 0 then return end
    local n = rawget(_G, 'Notify')
    if n then n(s, t, { type = kind or 'info' }) else SendChatMessage(s, t) end
end
local function cur(n) return '$' .. tostring(math.floor(n)) end
local function log(message) TriggerEvent('orp:log', 'races', message, {}) end
local function native(name) return rawget(_G, name) end

local function charId(player)
    if type(player) ~= 'number' or player <= 0 then return nil end
    local byChar = rawget(_G, 'GetPlayerCharacterId')
    if byChar then return byChar(player) end
    local s = GetPlayerSteamId(player)
    return s and (s:gsub('^Steam_', '')) or nil
end

local function nameOf(source)
    local c = core:GetCharacter(source)
    if c and c.name then return c.name end
    local p = GetPlayer(source)
    return p and p.name or ('#' .. tostring(source))
end

local function posOf(source)
    local p = GetPlayer(source)
    if not p or not p.position then return nil end
    return { x = math.floor(p.position.x * 10 + 0.5) / 10, y = math.floor(p.position.y * 10 + 0.5) / 10, z = math.floor(p.position.z * 10 + 0.5) / 10 }
end

local function clock(ms)
    ms = math.floor(ms)
    return ('%d:%02d.%03d'):format(math.floor(ms / 60000), math.floor(ms / 1000) % 60, ms % 1000)
end

local function isStaff(source) return type(source) ~= 'number' or source <= 0 or IsPlayerAceAllowed(source, 'orp.admin') end

local function zoneId(trackId, i) return ('cp_%s_%d'):format(trackId, i) end

local function clearRacer(source)
    local rm, rb = native('RemoveMarker'), native('RemoveBlip')
    if rm then pcall(rm, 'cp_' .. source) end
    if rb then pcall(rb, 'cp_' .. source) end
end

local function showNext(source, track, r)
    local pos = track.checkpoints[r.next]
    if not pos then return clearRacer(source) end
    local last = r.next == #track.checkpoints and r.lap == (track.laps or 1)
    local mk, vis, bl = native('AddMarker'), native('SetMarkerVisibleTo'), native('AddBlip')
    if mk then
        mk('cp_' .. source, { pos = pos, type = 'cylinder', size = { x = (Config.CheckpointRadius or 12) * 2, y = 6, z = (Config.CheckpointRadius or 12) * 2 },
            color = last and { r = 91, g = 184, b = 96, a = 110 } or { r = 198, g = 43, b = 47, a = 110 } })
        if vis then vis('cp_' .. source, { source }) end
    end
    if bl then pcall(bl, 'cp_' .. source, { pos = pos, label = last and 'Finish' or ('Checkpoint %d'):format(r.next), visibleTo = { source } }) end
end

local function trackList()
    local list = {}
    for _, t in pairs(tracks) do list[#list + 1] = t end
    table.sort(list, function(a, b) return a.label < b.label end)
    return list
end

local function setupTrack(t)
    tracks[t.id] = t
    local add, mk = native('AddInteraction'), native('AddMarker')
    if add then add('join_' .. t.id, { pos = t.start, radius = 6, text = ('Press {key} to join %s'):format(t.label) }) end
    if mk then mk('start_' .. t.id, { pos = t.start, type = 'ring', color = { r = 198, g = 43, b = 47, a = 90 }, size = { x = 8, y = 0.4, z = 8 } }) end
    if Config.Blips ~= false then
        local bl = native('AddBlip')
        if bl then pcall(bl, 'race_' .. t.id, { pos = t.start, label = t.label, icon = Config.BlipIcon }) end
    end
end

local function removeTrack(id)
    local ri, rm, rb = native('RemoveInteraction'), native('RemoveMarker'), native('RemoveBlip')
    if ri then pcall(ri, 'join_' .. id) end
    if rm then pcall(rm, 'start_' .. id) end
    if rb then pcall(rb, 'race_' .. id) end
    tracks[id] = nil
end

local function best(trackId) return GetResourceKvp('best:' .. trackId) or {} end

local function saveBest(trackId, source, ms)
    local id, name, isBest = charId(source), nameOf(source), false
    if not id then return false end
    UpdateResourceKvp('best:' .. trackId, function(list)
        list = list or {}
        local found
        for _, e in ipairs(list) do if e.id == id then found = e end end
        if found then
            if ms >= found.ms then return list end
            found.ms, found.name = ms, name
        else
            list[#list + 1] = { id = id, name = name, ms = ms }
        end
        table.sort(list, function(a, b) return a.ms < b.ms end)
        while #list > (Config.BestTimes or 10) do table.remove(list) end
        isBest = list[1] and list[1].id == id and list[1].ms == ms
        return list
    end)
    return isBest
end

local function endRace(trackId, why)
    local race = races[trackId]
    if not race then return end
    races[trackId] = nil
    local rz = native('RemoveZone')
    local t = tracks[trackId]
    if rz and t then for i = 1, #t.checkpoints do pcall(rz, zoneId(trackId, i)) end end
    local finished = {}
    for src, r in pairs(race.racers) do
        racerOf[src] = nil
        clearRacer(src)
        if r.ms then finished[#finished + 1] = { src = src, r = r } end
    end
    table.sort(finished, function(a, b) return a.r.ms < b.r.ms end)
    if #finished == 0 then
        for src, r in pairs(race.racers) do
            if r.paid and r.paid > 0 and GetPlayer(src) then core:AddMoney(src, 'cash', r.paid, 'race entry back ' .. trackId) end
        end
        race.pot = 0
    end
    local lines = {}
    for place, f in ipairs(finished) do
        local pct = (Config.Payout or {})[place] or 0
        local prize = math.floor((race.pot or 0) * pct / 100)
        if prize > 0 then core:AddMoney(f.src, 'cash', prize, 'race prize ' .. trackId) end
        lines[#lines + 1] = ('%d. %s %s%s'):format(place, f.r.name, clock(f.r.ms), prize > 0 and (' +' .. cur(prize)) or '')
    end
    local text = ('%s is over%s. %s'):format(t and t.label or trackId, why and (' (' .. why .. ')') or '', #lines > 0 and table.concat(lines, ', ') or 'Nobody finished.')
    for src in pairs(race.racers) do reply(src, text) end
    log(text)
    TriggerEvent('orp:raceEnded', trackId, finished[1] and charId(finished[1].src) or nil, #finished)
end

local function checkDone(trackId)
    local race = races[trackId]
    if not race then return end
    for _, r in pairs(race.racers) do if not r.ms and not r.out then return end end
    endRace(trackId)
end

local function leave(source, why)
    local trackId = racerOf[source]
    local race = trackId and races[trackId]
    if not race then return false end
    local r = race.racers[source]
    racerOf[source] = nil
    clearRacer(source)
    if race.phase == 'lobby' then
        race.racers[source] = nil
        if r and r.paid and r.paid > 0 then
            core:AddMoney(source, 'cash', r.paid, 'race entry back ' .. trackId)
            race.pot = race.pot - r.paid
        end
        if race.host == source then
            race.host = next(race.racers)
            if race.host then notify(race.host, 'You lead the lobby now: /race start') end
        end
        if not next(race.racers) then races[trackId] = nil end
    elseif r then
        r.out = why or 'left'
        checkDone(trackId)
    end
    return true
end

local function join(source, trackId)
    local t = tracks[trackId]
    if not t then return false, 'unknown track' end
    if not charId(source) or not core:GetCharacter(source) then return false, 'no character loaded' end
    if racerOf[source] then return false, 'you are already in a race (/race leave)' end
    local race = races[trackId]
    if race and race.phase ~= 'lobby' then return false, 'a race is running on this track' end
    if race then
        local n = 0
        for _ in pairs(race.racers) do n = n + 1 end
        if n >= (Config.MaxRacers or 8) then return false, 'the race is full' end
    end
    local fee = Config.EntryFee or 0
    if fee > 0 then
        local ok = core:RemoveMoney(source, 'cash', fee, 'race entry ' .. trackId)
        if not ok then return false, ('the entry is %s cash'):format(cur(fee)) end
    end
    if not race then
        race = { phase = 'lobby', host = source, racers = {}, pot = 0 }
        races[trackId] = race
    end
    race.racers[source] = { name = nameOf(source), next = 1, lap = 1, paid = fee }
    race.pot = race.pot + fee
    racerOf[source] = trackId
    for src in pairs(race.racers) do
        if src ~= source then notify(src, ('%s joined %s'):format(race.racers[source].name, t.label)) end
    end
    return true
end

local function startRace(source)
    local trackId = racerOf[source]
    local race = trackId and races[trackId]
    if not race then return false, 'you are not in a race' end
    if race.phase ~= 'lobby' then return false, 'the race already started' end
    if race.host ~= source then return false, 'only the first who joined can start' end
    local n = 0
    for _ in pairs(race.racers) do n = n + 1 end
    if n < (Config.MinRacers or 2) then return false, ('at least %d racers'):format(Config.MinRacers or 2) end
    local t = tracks[trackId]
    for i, pos in ipairs(t.checkpoints) do AddZone(zoneId(trackId, i), { type = 'sphere', center = pos, radius = Config.CheckpointRadius or 12 }) end
    race.phase = 'countdown'
    local secs = Config.CountdownSeconds or 5
    local function count(left)
        if races[trackId] ~= race then return end
        if left > 0 then
            for src in pairs(race.racers) do notify(src, ('%s starts in %d'):format(t.label, left)) end
            return SetTimeout(1000, function() count(left - 1) end)
        end
        race.phase, race.started = 'running', GetGameTimer()
        for src, r in pairs(race.racers) do
            notify(src, 'GO!', 'success')
            showNext(src, t, r)
        end
        log(('%s started with %d racers, pot %s'):format(t.label, n, cur(race.pot)))
        TriggerEvent('orp:raceStarted', trackId, n)
        SetTimeout((Config.MaxMinutes or 15) * 60000, function()
            if races[trackId] == race then endRace(trackId, 'time is up') end
        end)
    end
    count(secs)
    return true
end

AddEventHandler('zoneEnter', function(player, zone)
    local trackId, i = tostring(zone):match('^cp_(.+)_(%d+)$')
    if not trackId then return end
    local source = player.source
    local race = races[trackId]
    if not race or race.phase ~= 'running' or racerOf[source] ~= trackId then return end
    local r, t = race.racers[source], tracks[trackId]
    if not r or r.ms or r.out or r.next ~= tonumber(i) then return end
    if Config.RequireVehicle ~= false then
        local gv = native('GetPlayerVehicle')
        if gv and not gv(source) then return notify(source, 'Checkpoints only count in a vehicle', 'error') end
    end
    if r.next < #t.checkpoints then
        r.next = r.next + 1
        return showNext(source, t, r)
    end
    if r.lap < (t.laps or 1) then
        r.lap, r.next = r.lap + 1, 1
        notify(source, ('Lap %d of %d'):format(r.lap, t.laps))
        return showNext(source, t, r)
    end
    r.ms = GetGameTimer() - race.started
    clearRacer(source)
    local place = 0
    for _, o in pairs(race.racers) do if o.ms then place = place + 1 end end
    local record = saveBest(trackId, source, r.ms)
    notify(source, ('Finished %d. in %s%s'):format(place, clock(r.ms), record and ', a track record!' or ''), 'success')
    for src in pairs(race.racers) do if src ~= source then reply(src, ('%s finished %d. (%s)'):format(r.name, place, clock(r.ms))) end end
    checkDone(trackId)
end)

AddEventHandler('interactionPressed', function(player, id)
    local trackId = type(id) == 'string' and id:match('^join_(.+)$')
    if not trackId or not tracks[trackId] then return end
    local source = player.source
    local ok, err = join(source, trackId)
    if not ok then return notify(source, 'Race: ' .. err, 'error') end
    local race = races[trackId]
    notify(source, race.host == source
        and ('You joined %s and lead the lobby. /race start when everyone is here.'):format(tracks[trackId].label)
        or ('You joined %s. Wait for the start.'):format(tracks[trackId].label), 'success')
end)

local function saveTracks()
    local list = {}
    for _, t in pairs(tracks) do if not t.fromConfig then list[#list + 1] = t end end
    SetResourceKvp('tracks', list)
end

local function trackCommand(source, args)
    if not isStaff(source) then return reply(source, 'Only for staff.') end
    local sub = args[1]
    if sub == 'new' then
        local id = args[2] and args[2]:lower():gsub('[^%w_]', '')
        if not id or id == '' then return reply(source, '/track new <id> [label]') end
        if tracks[id] and tracks[id].fromConfig then return reply(source, 'That id is in config.lua') end
        local pos = posOf(source)
        if not pos then return end
        drafts[source] = { id = id, label = #args > 2 and table.concat(args, ' ', 3) or id, laps = 1, start = pos, checkpoints = {} }
        return reply(source, ('Track %s: the start is here. Drive the route and /track cp at every checkpoint, then /track save.'):format(id))
    end
    local d = drafts[source]
    if sub == 'cp' then
        if not d then return reply(source, '/track new <id> first') end
        local pos = posOf(source)
        if not pos then return end
        d.checkpoints[#d.checkpoints + 1] = pos
        return reply(source, ('Checkpoint %d at %.0f %.0f %.0f'):format(#d.checkpoints, pos.x, pos.y, pos.z))
    elseif sub == 'undo' then
        if not d or #d.checkpoints == 0 then return reply(source, 'Nothing to undo') end
        table.remove(d.checkpoints)
        return reply(source, ('%d checkpoint(s) left'):format(#d.checkpoints))
    elseif sub == 'laps' then
        local n = tonumber(args[2])
        if not d or not n or n < 1 or n > 20 then return reply(source, '/track laps <1-20> (while building)') end
        d.laps = math.floor(n)
        return reply(source, ('%d lap(s)'):format(d.laps))
    elseif sub == 'save' then
        if not d then return reply(source, '/track new <id> first') end
        if #d.checkpoints < 2 then return reply(source, 'At least 2 checkpoints') end
        if races[d.id] then return reply(source, 'A race is running on that track') end
        if tracks[d.id] then removeTrack(d.id) end
        setupTrack(d)
        saveTracks()
        drafts[source] = nil
        log(('%s saved track %s with %d checkpoints'):format(nameOf(source), d.id, #d.checkpoints))
        return reply(source, ('Saved %s: %d checkpoints, %d lap(s).'):format(d.label, #d.checkpoints, d.laps))
    elseif sub == 'delete' then
        local t = args[2] and tracks[args[2]]
        if not t then return reply(source, '/track delete <id>') end
        if t.fromConfig then return reply(source, 'That track is in config.lua') end
        if races[t.id] then endRace(t.id, 'track deleted') end
        removeTrack(t.id)
        saveTracks()
        DeleteResourceKvp('best:' .. t.id)
        return reply(source, 'Deleted ' .. t.label)
    end
    reply(source, '/track new <id> [label], /track cp, /track undo, /track laps <n>, /track save, /track delete <id>')
end

RegisterCommand('track', function(source, args) trackCommand(source, args or {}) end, { help = 'Staff: build race tracks' })

RegisterCommand('race', function(source, args)
    if type(source) ~= 'number' or source <= 0 then return end
    local sub = (args or {})[1]
    if sub == 'start' then
        local ok, err = startRace(source)
        if not ok then notify(source, 'Race: ' .. err, 'error') end
    elseif sub == 'leave' then
        if not leave(source, 'left') then reply(source, 'You are not in a race.') else notify(source, 'You left the race.') end
    else
        local trackId = racerOf[source]
        local race = trackId and races[trackId]
        if race then
            local names = {}
            for _, r in pairs(race.racers) do names[#names + 1] = r.name end
            return reply(source, ('%s (%s): %s. Pot %s. /race start, /race leave'):format(tracks[trackId].label, race.phase, table.concat(names, ', '), cur(race.pot)))
        end
        reply(source, 'Go to a start line and press the key to join. /races lists the tracks.')
    end
end, { help = 'Your race: /race start, /race leave' })

RegisterCommand('races', function(source, args)
    local id = (args or {})[1]
    if id and tracks[id] then
        local list = best(id)
        if #list == 0 then return reply(source, tracks[id].label .. ': no times yet') end
        for i, e in ipairs(list) do reply(source, ('%d. %s %s'):format(i, e.name, clock(e.ms))) end
        return
    end
    local list = trackList()
    if #list == 0 then return reply(source, 'No tracks yet.') end
    for _, t in ipairs(list) do
        local b = best(t.id)[1]
        reply(source, ('%s (%s): %d checkpoints, %d lap(s)%s%s'):format(t.label, t.id, #t.checkpoints, t.laps or 1,
            b and (', record ' .. clock(b.ms) .. ' by ' .. b.name) or '', races[t.id] and (' [' .. races[t.id].phase .. ']') or ''))
    end
end, { help = 'Race tracks and best times: /races [track]' })

AddEventHandler('playerDropped', function(player)
    leave(player.source, 'left the city')
    drafts[player.source] = nil
end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    for _, t in ipairs(Config.Tracks or {}) do t.fromConfig = true; setupTrack(t) end
    for _, t in ipairs(GetResourceKvp('tracks') or {}) do if not tracks[t.id] then setupTrack(t) end end
    local n = 0
    for _ in pairs(tracks) do n = n + 1 end
    print(('%d track(s), entry %s, %d-%d racers'):format(n, cur(Config.EntryFee or 0), Config.MinRacers or 2, Config.MaxRacers or 8))
end)

exports('GetTracks', trackList)
exports('GetRace', function(trackId) return races[trackId] end)
exports('JoinRace', join)
exports('LeaveRace', leave)
exports('GetBestTimes', best)
