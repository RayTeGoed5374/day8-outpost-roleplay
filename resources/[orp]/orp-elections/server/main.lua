local core = exports['orp-core']
local stations = {}

local function reply(s, t) if type(s) == 'number' and s > 0 then SendChatMessage(s, t) end end
local function notify(s, t, kind)
    if type(s) ~= 'number' or s <= 0 then return end
    local n = rawget(_G, 'Notify')
    if n then n(s, t, { type = kind or 'info' }) else SendChatMessage(s, t) end
end
local function cur(n) return '$' .. tostring(math.floor(n)) end
local function log(message) TriggerEvent('orp:log', 'elections', message, {}) end
local function native(name) return rawget(_G, name) end
local function title() return Config.Title or 'Mayor' end

local function steamId(source)
    local s = GetPlayerSteamId(source)
    return s and (s:gsub('^Steam_', '')) or nil
end

local function charId(player)
    if type(player) ~= 'number' or player <= 0 then return nil end
    local byChar = rawget(_G, 'GetPlayerCharacterId')
    if byChar then return byChar(player) end
    return steamId(player)
end

local function nameOf(source)
    local c = core:GetCharacter(source)
    return c and c.name or ('#' .. tostring(source))
end

local function hours(h) return math.floor((h or 0) * 3600) end

local function election() return GetResourceKvp('election') or { number = 0, phase = 'idle', candidates = {}, voters = {} } end
local function office() return GetResourceKvp('office') end

local function timeLeft(at)
    local left = math.max(0, (at or 0) - os.time())
    if left >= 86400 then return ('%dd %dh'):format(math.floor(left / 86400), math.floor(left % 86400 / 3600)) end
    return ('%dh %02dm'):format(math.floor(left / 3600), math.floor(left % 3600 / 60))
end

local function atStation(source)
    for id, s in pairs(stations) do
        if IsPlayerInZone(source, 'poll_' .. id) then return s end
    end
    return nil
end

local function startCampaign(by)
    local e = election()
    if e.phase ~= 'idle' then return false, 'an election is already running' end
    local n = e.number + 1
    SetResourceKvp('election', { number = n, phase = 'campaign', phaseEnds = os.time() + hours(Config.CampaignHours or 48), candidates = {}, voters = {} })
    SendChatMessage(-1, ('Election #%d for %s: candidates can register for %dh with /candidate <slogan> (%s).'):format(n, title(),
        Config.CampaignHours or 48, cur(Config.CandidateFee or 0)))
    log(('election #%d started%s'):format(n, by and (' by ' .. by) or ''))
    return true, n
end

local function install(e, winner, votes, turnout)
    local until_ = os.time() + hours(Config.TermHours or 168)
    SetResourceKvp('office', { id = winner.id, name = winner.name, since = os.time(), untilTime = until_, number = e.number })
    UpdateResourceKvp('history', function(list)
        list = list or {}
        table.insert(list, 1, { number = e.number, time = os.time(), name = winner.name, votes = votes, turnout = turnout })
        while #list > 10 do table.remove(list) end
        return list
    end)
    TriggerEvent('orp-elections:elected', winner.id, winner.name, e.number)
end

local function finish()
    local e = election()
    local turnout, best, top = 0, -1, {}
    for _, c in ipairs(e.candidates) do
        turnout = turnout + c.votes
        if c.votes > best then best, top = c.votes, { c } elseif c.votes == best then top[#top + 1] = c end
    end
    SetResourceKvp('election', { number = e.number, phase = 'idle', candidates = {}, voters = {} })
    if #e.candidates == 0 then
        SendChatMessage(-1, ('Election #%d for %s: no candidates, no %s.'):format(e.number, title(), title()))
        log(('election #%d: no candidates'):format(e.number))
        return nil
    end
    local winner = top[math.random(1, #top)]
    install(e, winner, best, turnout)
    SendChatMessage(-1, ('Election #%d: %s is the new %s with %d of %d vote(s)%s.'):format(e.number, winner.name, title(), best, turnout,
        #top > 1 and ' (a tie, decided by lot)' or ''))
    log(('election #%d: %s won with %d of %d vote(s)'):format(e.number, winner.name, best, turnout))
    return winner
end

local function advance()
    local e = election()
    if e.phase == 'campaign' and os.time() >= e.phaseEnds then
        if #e.candidates == 1 then
            local c = e.candidates[1]
            SetResourceKvp('election', { number = e.number, phase = 'idle', candidates = {}, voters = {} })
            install(e, c, 0, 0)
            SendChatMessage(-1, ('Election #%d: %s was the only candidate and is the new %s.'):format(e.number, c.name, title()))
            log(('election #%d: %s elected unopposed'):format(e.number, c.name))
            return
        end
        if #e.candidates == 0 then return finish() end
        UpdateResourceKvp('election', function(x)
            x.phase, x.phaseEnds = 'voting', os.time() + hours(Config.VotingHours or 24)
            return x
        end)
        SendChatMessage(-1, ('Election #%d: voting is open for %dh at the polling stations. /election shows the candidates.'):format(e.number, Config.VotingHours or 24))
    elseif e.phase == 'voting' and os.time() >= e.phaseEnds then
        finish()
    elseif e.phase == 'idle' and Config.AutoRepeat ~= false then
        local o = office()
        if o and o.untilTime and os.time() >= o.untilTime and not o.called then
            UpdateResourceKvp('office', function(x) x.called = true return x end)
            startCampaign()
        end
    end
end

local function tick()
    advance()
    SetTimeout(60000, tick)
end

local function show(source)
    local e, o = election(), office()
    if o then reply(source, ('%s: %s, until %s (%s).'):format(title(), o.name, os.date('%d-%m %H:%M', o.untilTime), o.untilTime > os.time() and ('term ends in ' .. timeLeft(o.untilTime)) or 'term over, in office until the next winner'))
    else reply(source, ('There is no %s right now.'):format(title())) end
    if e.phase == 'idle' then return reply(source, 'No election is running.') end
    reply(source, ('Election #%d: %s, %s left.'):format(e.number, e.phase == 'campaign' and 'candidates register' or 'voting', timeLeft(e.phaseEnds)))
    for i, c in ipairs(e.candidates) do reply(source, ('  %d. %s: "%s"'):format(i, c.name, c.slogan)) end
    if e.phase == 'campaign' then reply(source, ('/candidate <slogan> to stand (%s).'):format(cur(Config.CandidateFee or 0)))
    else reply(source, '/vote <number> at a polling station.') end
end

local function register(source, slogan)
    local id = charId(source)
    if not id or not core:GetCharacter(source) then return false, 'no character loaded' end
    local e = election()
    if e.phase ~= 'campaign' then return false, 'candidates register only during the campaign' end
    for _, c in ipairs(e.candidates) do if c.id == id then return false, 'you are already a candidate' end end
    slogan = tostring(slogan or ''):gsub('%[%x%x%x%x%x%x%]', ''):gsub('%[%-%]', ''):gsub('%s+', ' '):gsub('^ ', ''):sub(1, 80)
    if slogan == '' then return false, 'give a slogan: /candidate <slogan>' end
    local fee = Config.CandidateFee or 0
    if fee > 0 then
        local ok, err = core:RemoveMoney(source, 'bank', fee, 'election candidate fee')
        if not ok then return false, err or 'not enough money' end
    end
    local added = false
    UpdateResourceKvp('election', function(x)
        if x.phase ~= 'campaign' then return x end
        for _, c in ipairs(x.candidates) do if c.id == id then return x end end
        x.candidates[#x.candidates + 1] = { id = id, name = nameOf(source), slogan = slogan, votes = 0 }
        added = true
        return x
    end)
    if not added then
        if fee > 0 then core:AddMoney(source, 'bank', fee, 'election candidate fee back') end
        return false, 'registration closed'
    end
    SendChatMessage(-1, ('%s stands for %s: "%s"'):format(nameOf(source), title(), slogan))
    log(('%s registered as candidate in election #%d'):format(nameOf(source), e.number))
    return true
end

local function vote(source, choice)
    local id = charId(source)
    if not id or not core:GetCharacter(source) then return false, 'no character loaded' end
    local e = election()
    if e.phase ~= 'voting' then return false, 'there is no vote right now' end
    if not atStation(source) then return false, 'vote at a polling station' end
    local n = math.floor(tonumber(choice) or 0)
    if not e.candidates[n] then return false, ('pick a candidate from 1 to %d (/election)'):format(#e.candidates) end
    local key = Config.OneVotePerAccount ~= false and ('s:' .. tostring(steamId(source))) or ('c:' .. id)
    local counted = false
    UpdateResourceKvp('election', function(x)
        if x.phase ~= 'voting' or x.voters[key] or not x.candidates[n] then return x end
        x.voters[key] = true
        x.candidates[n].votes = x.candidates[n].votes + 1
        counted = true
        return x
    end)
    if not counted then return false, 'you already voted in this election' end
    log(('%s voted in election #%d'):format(nameOf(source), e.number))
    return true, e.candidates[n].name
end

RegisterCommand('election', function(source, args)
    args = args or {}
    local sub = args[1]
    local staff = type(source) ~= 'number' or source <= 0 or IsPlayerAceAllowed(source, 'orp.admin')
    local by = type(source) == 'number' and source > 0 and nameOf(source) or 'console'
    if sub == 'start' or sub == 'end' or sub == 'cancel' or sub == 'history' then
        if sub == 'history' then
            local list = GetResourceKvp('history') or {}
            if #list == 0 then return reply(source, 'No elections yet.') end
            for _, h in ipairs(list) do reply(source, ('#%d %s: %s (%d of %d votes)'):format(h.number, os.date('%d-%m', h.time), h.name, h.votes, h.turnout)) end
            return
        end
        if not staff then return reply(source, 'Only for staff.') end
        if sub == 'start' then
            local ok, res = startCampaign(by)
            return reply(source, ok and ('Election #%d started.'):format(res) or res)
        elseif sub == 'end' then
            local e = election()
            if e.phase == 'idle' then return reply(source, 'No election is running.') end
            UpdateResourceKvp('election', function(x) x.phaseEnds = os.time() return x end)
            advance()
            log(('%s ended the %s phase early'):format(by, e.phase))
            return reply(source, 'Phase ended.')
        else
            local e = election()
            if e.phase == 'idle' then return reply(source, 'No election is running.') end
            SetResourceKvp('election', { number = e.number, phase = 'idle', candidates = {}, voters = {} })
            SendChatMessage(-1, ('Election #%d was cancelled.'):format(e.number))
            log(('%s cancelled election #%d'):format(by, e.number))
            return reply(source, 'Election cancelled.')
        end
    end
    if type(source) == 'number' and source > 0 then show(source) end
end, { help = 'The election, the office and the candidates' })

RegisterCommand('candidate', function(source, args)
    if type(source) ~= 'number' or source <= 0 then return end
    local ok, err = register(source, table.concat(args or {}, ' '))
    if not ok then return notify(source, 'Election: ' .. err, 'error') end
    notify(source, 'You are a candidate.', 'success')
end, { help = 'Stand as a candidate in the election' })

RegisterCommand('vote', function(source, args)
    if type(source) ~= 'number' or source <= 0 then return end
    local ok, res = vote(source, (args or {})[1])
    if not ok then return notify(source, 'Election: ' .. res, 'error') end
    notify(source, ('Your vote for %s is counted.'):format(res), 'success')
end, { help = 'Vote at a polling station' })

AddEventHandler('interactionPressed', function(player, id)
    local stationId = type(id) == 'string' and id:match('^poll_(.+)$')
    if stationId and stations[stationId] then show(player.source) end
end)

local function setup(s)
    stations[s.id] = s
    AddZone('poll_' .. s.id, { type = 'sphere', center = s.pos, radius = 5 })
    local add, mk, bl = native('AddInteraction'), native('AddMarker'), native('AddBlip')
    if add then add('poll_' .. s.id, { pos = s.pos, radius = 2.5, text = ('Press {key} for the election at %s'):format(s.label) }) end
    if mk then mk('poll_' .. s.id, { pos = { x = s.pos.x, y = s.pos.y - 0.95, z = s.pos.z }, type = 'cylinder', color = { r = 227, g = 84, b = 26, a = 90 } }) end
    if bl and Config.Blips ~= false then
        local ok, err = pcall(bl, 'poll_' .. s.id, { pos = s.pos, icon = Config.BlipIcon or 'ui_game_symbol_map_trader', label = s.label })
        if not ok then print(('blip %s: %s'):format(s.id, tostring(err))) end
    end
end

local function remove(id)
    for _, f in ipairs({ native('RemoveInteraction'), native('RemoveMarker'), native('RemoveBlip'), native('RemoveZone') }) do
        pcall(f, 'poll_' .. id)
    end
    stations[id] = nil
end

local function save()
    local list = {}
    for _, s in pairs(stations) do if not s.fromConfig then list[#list + 1] = s end end
    SetResourceKvp('stations', list)
end

RegisterCommand('pollstation', function(source, args)
    args = args or {}
    if type(source) == 'number' and source > 0 and not IsPlayerAceAllowed(source, 'orp.admin') then return reply(source, 'Only for staff.') end
    local sub = args[1]
    if sub == 'add' then
        local id = args[2] and args[2]:lower():gsub('[^%w_]', '')
        local p = GetPlayer(source)
        if not id or id == '' or not p then return reply(source, '/pollstation add <id> [label]') end
        if stations[id] and stations[id].fromConfig then return reply(source, 'That id is in config.lua') end
        if stations[id] then remove(id) end
        local s = { id = id, label = #args > 2 and table.concat(args, ' ', 3) or 'Polling station',
                    pos = { x = math.floor(p.position.x * 10 + 0.5) / 10, y = math.floor(p.position.y * 10 + 0.5) / 10, z = math.floor(p.position.z * 10 + 0.5) / 10 } }
        setup(s)
        save()
        log(('%s put polling station %s at %.0f %.0f %.0f'):format(nameOf(source), id, s.pos.x, s.pos.y, s.pos.z))
        return reply(source, ('%s is here.'):format(s.label))
    elseif sub == 'remove' then
        local s = args[2] and stations[args[2]]
        if not s then return reply(source, '/pollstation remove <id>') end
        if s.fromConfig then return reply(source, 'That station is in config.lua') end
        remove(s.id)
        save()
        return reply(source, 'Removed ' .. s.label)
    elseif sub == 'list' then
        local any = false
        for _, s in pairs(stations) do any = true; reply(source, ('%s (%s) at %.0f %.0f %.0f'):format(s.label, s.id, s.pos.x, s.pos.y, s.pos.z)) end
        if not any then reply(source, 'No polling stations.') end
        return
    end
    reply(source, '/pollstation add <id> [label], /pollstation remove <id>, /pollstation list')
end, { help = 'Staff: place polling stations' })

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    for _, s in ipairs(Config.PollingStations or {}) do s.fromConfig = true; setup(s) end
    for _, s in ipairs(GetResourceKvp('stations') or {}) do if not stations[s.id] then setup(s) end end
    local n = 0
    for _ in pairs(stations) do n = n + 1 end
    local e, o = election(), office()
    print(('%d polling station(s), election %s, %s: %s'):format(n, e.phase, title(), o and o.name or 'none'))
    tick()
end)

exports('GetOffice', function()
    local o = office()
    if not o then return nil end
    return { id = o.id, name = o.name, since = o.since, untilTime = o.untilTime }
end)
exports('IsOfficeHolder', function(player)
    local o, id = office(), charId(player)
    return o ~= nil and id ~= nil and o.id == id
end)
exports('GetElection', function()
    local e = election()
    local list = {}
    for i, c in ipairs(e.candidates) do list[i] = { name = c.name, slogan = c.slogan } end
    return { number = e.number, phase = e.phase, phaseEnds = e.phaseEnds, candidates = list }
end)
exports('StartElection', function() return startCampaign('export') end)
