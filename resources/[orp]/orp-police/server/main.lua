-- orp-police: everything is keyed by SteamID64, so the exports also work for offline players and the
-- self-test. Stored per player (this resource): 'fines' (unpaid list), 'jail', 'cuffed', 'record'.
-- Resource values: 'nextFine' (fine numbers), 'evidence'. Duty and 911 calls live in memory.
-- Teleport and the cuff buff come from day8-core#42; until those natives exist the state is kept and
-- officers are told, and nothing breaks (see native()).
local core = exports['orp-core']
local duty = {}           -- SteamID64 -> true
local calls, nextCall = {}, 1
local lastCall = {}       -- SteamID64 -> time of their last 911 call
local escaped = {}        -- SteamID64 -> true once reported, until back in the jail

local function native(name) return rawget(_G, name) end

local function reply(s, t) if type(s) == 'number' and s > 0 then SendChatMessage(s, t) end end
local function cur(n) return '$' .. tostring(math.floor(n)) end

local function steamId(player)
    if type(player) == 'string' then return player:match('^%d+$') and player or nil end
    if type(player) ~= 'number' or player <= 0 then return nil end
    local s = GetPlayerSteamId(player)
    return s and (s:gsub('^Steam_', '')) or nil
end

local function sourceOf(id)
    for _, p in ipairs(core:GetOnlinePlayers()) do
        if p.id == id then return p.source end
    end
    return nil
end

local function nameOf(id)
    local c = core:GetCharacter(id)
    return c and c.name or tostring(id)
end

local function isPoliceJob(job)
    for _, j in ipairs(Config.PoliceJobs) do if j == job then return true end end
    return false
end

local function isPolice(player)
    local id = steamId(player)
    return id ~= nil and core:GetCharacter(id) ~= nil and isPoliceJob(core:GetJob(id).name)
end

local function onDuty(player)
    local id = steamId(player)
    return id ~= nil and duty[id] == true
end

local function log(message, data) TriggerEvent('orp:log', 'police', message, data or {}) end

local function record(id, kind, detail, officer)
    UpdatePlayerData(id, 'record', function(r)
        r = r or {}
        table.insert(r, 1, { t = os.time(), kind = kind, detail = detail or '', by = officer })
        while #r > Config.RecordLines do table.remove(r) end
        return r
    end)
end

local function tellPolice(text)
    for id in pairs(duty) do reply(sourceOf(id), text) end
end

local function distance(a, b)
    local pa, pb = GetPlayer(a), GetPlayer(b)
    if not pa or not pb then return math.huge end
    local dx, dy, dz = pa.position.x - pb.position.x, pa.position.y - pb.position.y, pa.position.z - pb.position.z
    return math.sqrt(dx * dx + dy * dy + dz * dz)
end

-- Compass direction and distance from one position to another (+z is north in 7DTD)
local function bearing(from, to)
    local dx, dz = to.x - from.x, to.z - from.z
    local names = { 'N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW' }
    local a = math.deg((math.atan2 or math.atan)(dx, dz)) % 360
    return names[math.floor((a + 22.5) / 45) % 8 + 1], math.floor(math.sqrt(dx * dx + dz * dz))
end

-- ------------------------------------------------------------ natives (#42)

local function teleport(id, pos)
    local f, src = native('SetPlayerPosition'), sourceOf(id)
    if not f or not src or not pos then return false end
    local ok = f(src, pos)
    return ok == true
end

local function setCuffBuff(id, on)
    local src = sourceOf(id)
    if not src then return false end
    local f = native(on and 'AddPlayerBuff' or 'RemovePlayerBuff')
    if not f then return false end
    return f(src, Config.CuffBuff) == true
end

-- ------------------------------------------------------------------ duty

local function setDuty(player, on)
    local id = steamId(player)
    if not id then return false, 'unknown player' end
    if on and not isPolice(id) then return false, 'only police can go on duty' end
    duty[id] = on and true or nil
    log(('%s %s duty'):format(nameOf(id), on and 'on' or 'off'))
    TriggerEvent('orp:policeDuty', id, on and true or false)
    return true
end

local function onDutyList()
    local list = {}
    for id in pairs(duty) do list[#list + 1] = { id = id, name = nameOf(id), source = sourceOf(id) } end
    return list
end

local function countOnDuty() local n = 0 for _ in pairs(duty) do n = n + 1 end return n end

local function officerCheck(officer, target)
    local o = steamId(officer)
    if not o or not onDuty(o) then return nil, nil, 'only for police on duty' end
    local t = steamId(target)
    if not t or not core:GetCharacter(t) then return nil, nil, 'unknown player' end
    if t == o then return nil, nil, 'not yourself' end
    return o, t
end

-- ----------------------------------------------------------------- cuffs

local function isCuffed(player)
    local id = steamId(player)
    return id ~= nil and GetPlayerData(id, 'cuffed') ~= nil
end

local function cuff(officer, target)
    local o, t, err = officerCheck(officer, target)
    if not o then return false, err end
    if isCuffed(t) then return false, 'already cuffed' end
    SetPlayerData(t, 'cuffed', { by = o, t = os.time() })
    setCuffBuff(t, true)
    record(t, 'cuffed', '', o)
    return true
end

local function uncuff(officer, target)
    local o, t, err = officerCheck(officer, target)
    if not o then return false, err end
    if not isCuffed(t) then return false, 'not cuffed' end
    DeletePlayerData(t, 'cuffed')
    setCuffBuff(t, false)
    record(t, 'uncuffed', '', o)
    return true
end

-- ----------------------------------------------------------------- fines

local function getFines(player)
    local id = steamId(player)
    return id and (GetPlayerData(id, 'fines') or {}) or {}
end

local function fine(officer, target, amount, reason)
    local o, t, err = officerCheck(officer, target)
    if not o then return false, err end
    local n = tonumber(amount)
    if not n or n <= 0 or n ~= math.floor(n) then return false, 'amount must be a whole number above 0' end
    if n > Config.MaxFine then return false, 'the highest fine is ' .. cur(Config.MaxFine) end
    reason = tostring(reason or ''):sub(1, 120)
    if reason == '' then return false, 'give a reason' end
    local fid
    UpdateResourceKvp('nextFine', function(v) fid = (tonumber(v) or 0) + 1; return fid end)
    UpdatePlayerData(t, 'fines', function(f)
        f = f or {}
        f[#f + 1] = { id = fid, amount = n, reason = reason, by = o, t = os.time() }
        return f
    end)
    record(t, 'fine', ('#%d %s: %s'):format(fid, cur(n), reason), o)
    log(('%s fined %s %s (#%d): %s'):format(nameOf(o), nameOf(t), cur(n), fid, reason))
    return true, fid
end

-- Removes one fine from the unpaid list and returns it
local function takeFine(id, fid)
    local taken
    UpdatePlayerData(id, 'fines', function(f)
        if f == nil then return nil end
        for i, x in ipairs(f) do
            if x.id == fid then taken = x; table.remove(f, i); break end
        end
        return f
    end)
    return taken
end

local function payOne(id, fid)
    local f
    for _, x in ipairs(getFines(id)) do if x.id == fid then f = x end end
    if not f then return false, 'no unpaid fine #' .. tostring(fid) end
    local ok, err = core:RemoveMoney(id, 'bank', f.amount, 'fine #' .. fid)
    if not ok then return false, 'not enough money on the bank (' .. tostring(err) .. ')' end
    if not takeFine(id, fid) then
        core:AddMoney(id, 'bank', f.amount, 'fine #' .. fid .. ' refund')   -- paid twice at once
        return false, 'already paid'
    end
    if Config.FineSociety then core:AddSocietyMoney(Config.FineSociety, f.amount, 'fine #' .. fid) end
    record(id, 'paid', ('#%d %s'):format(fid, cur(f.amount)))
    return true, f.amount
end

local function payFine(player, which)
    local id = steamId(player)
    if not id then return false, 'unknown player' end
    if which ~= 'all' then return payOne(id, tonumber(which)) end
    local list, total = getFines(id), 0
    if #list == 0 then return false, 'no unpaid fines' end
    for _, f in ipairs(list) do total = total + f.amount end
    if core:GetMoney(id, 'bank') < total then return false, ('not enough money on the bank for %s'):format(cur(total)) end
    local paid = 0
    for _, f in ipairs(list) do
        local ok, n = payOne(id, f.id)
        if ok then paid = paid + n end
    end
    return true, paid
end

local function cancelFine(officer, target, fid)
    local o, t, err = officerCheck(officer, target)
    if not o then return false, err end
    local f = takeFine(t, tonumber(fid))
    if not f then return false, 'no unpaid fine #' .. tostring(fid) end
    record(t, 'cancelled', ('#%d %s'):format(f.id, cur(f.amount)), o)
    return true
end

-- ------------------------------------------------------------------ jail

local function getJail(player)
    local id = steamId(player)
    return id and GetPlayerData(id, 'jail') or nil
end

local function jail(officer, target, minutes, reason)
    local o, t, err = officerCheck(officer, target)
    if not o then return false, err end
    local m = tonumber(minutes)
    if not m or m < 1 or m ~= math.floor(m) then return false, 'minutes must be a whole number of at least 1' end
    if m > Config.MaxJailMinutes then return false, ('at most %d minutes'):format(Config.MaxJailMinutes) end
    if getJail(t) then return false, 'already in jail' end
    reason = tostring(reason or ''):sub(1, 120)
    if reason == '' then return false, 'give a reason' end
    SetPlayerData(t, 'jail', { remaining = m * 60, total = m * 60, reason = reason, by = o, t = os.time() })
    if isCuffed(t) then DeletePlayerData(t, 'cuffed'); setCuffBuff(t, false) end
    escaped[t] = nil
    teleport(t, Config.JailCell)
    record(t, 'jail', ('%d min: %s'):format(m, reason), o)
    log(('%s jailed %s for %d min: %s'):format(nameOf(o), nameOf(t), m, reason))
    return true
end

local function release(player, reason, officer)
    local id = steamId(player)
    if not id or not getJail(id) then return false, 'not in jail' end
    DeletePlayerData(id, 'jail')
    escaped[id] = nil
    teleport(id, Config.ReleasePoint)
    record(id, 'release', reason or '', officer)
    reply(sourceOf(id), 'You are free to go.')
    return true
end

-- Every minute: online prisoners serve a minute
local function jailTick()
    for _, p in ipairs(core:GetOnlinePlayers()) do
        local done = false
        UpdatePlayerData(p.id, 'jail', function(j)
            if j == nil then return nil end
            j.remaining = math.max(0, (j.remaining or 0) - 60)
            done = j.remaining == 0
            return j
        end)
        if done then release(p.id, 'time served') end
    end
    SetTimeout(60000, jailTick)
end

-- ----------------------------------------------------------------- calls

local function addCall(caller, message, pos, kind)
    local id = steamId(caller)
    local now = os.time()
    for n, c in pairs(calls) do
        if now - c.t > Config.CallMinutes * 60 then calls[n] = nil end
    end
    local open = 0
    for _ in pairs(calls) do open = open + 1 end
    if open >= Config.MaxCalls then return false, 'too many open calls' end
    if not pos and type(caller) == 'number' then local p = GetPlayer(caller) pos = p and p.position end
    local n = nextCall
    nextCall = nextCall + 1
    calls[n] = { id = n, t = now, caller = id, callerName = id and nameOf(id) or 'unknown', message = tostring(message or ''):sub(1, 160),
                 pos = pos, kind = kind or '911', responders = {} }
    for oid in pairs(duty) do
        local src = sourceOf(oid)
        local o = src and GetPlayer(src)
        local where = ''
        if o and pos then
            local dir, d = bearing(o.position, pos)
            where = (' %d m %s'):format(d, dir)
        end
        reply(src, ('[ff4040]%s #%d[-] %s:%s %s (/respond %d)'):format(kind == '911' and '911' or kind, n, calls[n].callerName, where, calls[n].message, n))
    end
    return true, n
end

local function getCalls()
    local list = {}
    for _, c in pairs(calls) do list[#list + 1] = c end
    table.sort(list, function(a, b) return a.id > b.id end)
    return list
end

-- ------------------------------------------------------------ commands

local function inZone(source, zone) return IsPlayerInZone(source, zone) end

local function targetArg(arg)
    if not arg then return nil end
    if arg:match('^%d+$') and #arg >= 15 then return arg end
    local n = tonumber(arg)
    if n and GetPlayer(n) then return n end
    return nil
end

local function near(source, target, metres)
    if type(target) ~= 'number' then return false end
    return distance(source, target) <= metres
end

RegisterCommand('duty', function(source)
    if not isPolice(source) then return reply(source, 'Only police can go on duty.') end
    if not Config.DutyAnywhere and not inZone(source, Config.Station.id) then
        return reply(source, 'Go on and off duty at the ' .. Config.Station.label .. '.')
    end
    local on = not onDuty(source)
    setDuty(source, on)
    reply(source, on and ('You are on duty. %d officers on duty.'):format(countOnDuty()) or 'You are off duty.')
end, { help = 'Goes on or off duty (police, at the station)' })

RegisterCommand('cops', function(source)
    reply(source, ('Police on duty: %d'):format(countOnDuty()))
end, { help = 'How many police are on duty' })

local function suspectCommand(fn, okText, usage)
    return function(source, args)
        local target = targetArg(args[1])
        if type(target) ~= 'number' then return reply(source, usage) end
        if not near(source, target, Config.InteractDistance) then return reply(source, 'Too far away.') end
        local ok, err = fn(source, target)
        if not ok then return reply(source, 'Not done: ' .. tostring(err)) end
        reply(source, okText[1]:format(GetPlayerName(target) or target))
        reply(target, okText[2])
    end
end

RegisterCommand('cuff', suspectCommand(cuff, { '%s is cuffed.', '[ff4040]You have been cuffed.[-]' }, 'Usage: /cuff <player id>'),
    { help = 'Cuffs a player next to you (police on duty)', params = { { name = 'id' } } })
RegisterCommand('uncuff', suspectCommand(uncuff, { '%s is uncuffed.', 'Your cuffs are off.' }, 'Usage: /uncuff <player id>'),
    { help = 'Removes cuffs (police on duty)', params = { { name = 'id' } } })

RegisterCommand('search', function(source, args)
    local target = targetArg(args[1])
    if type(target) ~= 'number' then return reply(source, 'Usage: /search <player id>') end
    local o, t, err = officerCheck(source, target)
    if not o then return reply(source, 'Not done: ' .. err) end
    if not near(source, target, Config.InteractDistance) then return reply(source, 'Too far away.') end
    if Config.SearchNeedsCuffs and not isCuffed(t) then return reply(source, 'Cuff them first.') end
    reply(target, 'You are being searched.')
    GetInventory(target, function(items, from)
        if not items then return reply(source, 'Search failed: ' .. tostring(from)) end
        if #items == 0 then return reply(source, 'Nothing found.') end
        reply(source, ('[ffd200]Search of %s[-] (%d stacks):'):format(nameOf(t), #items))
        for _, it in ipairs(items) do
            reply(source, ('%s x%d%s'):format(it.name, it.count, (it.quality or 0) > 0 and (' q' .. it.quality) or ''))
        end
        record(t, 'searched', '', o)
    end)
end, { help = 'Searches a cuffed player next to you (police on duty)', params = { { name = 'id' } } })

RegisterCommand('confiscate', function(source, args)
    local target, item, count = targetArg(args[1]), args[2], tonumber(args[3] or '1')
    if type(target) ~= 'number' or not item or not count or count < 1 then return reply(source, 'Usage: /confiscate <player id> <item> [count]') end
    local o, t, err = officerCheck(source, target)
    if not o then return reply(source, 'Not done: ' .. err) end
    if not near(source, target, Config.InteractDistance) then return reply(source, 'Too far away.') end
    if not isCuffed(t) then return reply(source, 'Cuff them first.') end
    local ok, perr = pcall(TakeItem, target, item, count, function(taken, r)
        if not taken then return reply(source, 'Not taken: ' .. tostring(r)) end
        UpdateResourceKvp('evidence', function(e)
            e = e or {}
            table.insert(e, 1, { t = os.time(), item = item, count = count, from = t, by = o })
            while #e > 200 do table.remove(e) end
            return e
        end)
        record(t, 'confiscated', ('%s x%d'):format(item, count), o)
        reply(source, ('Confiscated %s x%d into evidence.'):format(item, count))
        reply(target, ('The police took %s x%d.'):format(item, count))
    end)
    if not ok then reply(source, 'Not taken: ' .. tostring(perr)) end
end, { help = 'Takes items from a cuffed player into evidence (police on duty)', params = { { name = 'id' }, { name = 'item' }, { name = 'count' } } })

RegisterCommand('fine', function(source, args)
    local target = targetArg(args[1])
    if type(target) ~= 'number' or not args[2] then return reply(source, 'Usage: /fine <player id> <amount> <reason>') end
    if not near(source, target, Config.FineDistance) then return reply(source, 'Too far away.') end
    local ok, res = fine(source, target, args[2], table.concat(args, ' ', 3))
    if not ok then return reply(source, 'Not fined: ' .. tostring(res)) end
    reply(source, ('Fine #%d written.'):format(res))
    reply(target, ('[ff4040]You got fine #%d of %s.[-] /fines, /payfine %d'):format(res, cur(tonumber(args[2])), res))
end, { help = 'Writes a fine (police on duty)', params = { { name = 'id' }, { name = 'amount' }, { name = 'reason' } } })

RegisterCommand('fines', function(source)
    local list = getFines(source)
    if #list == 0 then return reply(source, 'You have no unpaid fines.') end
    for _, f in ipairs(list) do reply(source, ('#%d %s: %s'):format(f.id, cur(f.amount), f.reason)) end
    reply(source, '/payfine <number> or /payfine all (paid from your bank)')
end, { help = 'Your unpaid fines' })

RegisterCommand('payfine', function(source, args)
    if not args[1] then return reply(source, 'Usage: /payfine <number|all>') end
    local ok, res = payFine(source, args[1] == 'all' and 'all' or tonumber(args[1]))
    reply(source, ok and ('Paid %s.'):format(cur(res)) or ('Not paid: ' .. tostring(res)))
end, { help = 'Pays a fine from your bank', params = { { name = 'number', help = 'fine number or all' } } })

RegisterCommand('cancelfine', function(source, args)
    local target = targetArg(args[1])
    if not target or not tonumber(args[2] or '') then return reply(source, 'Usage: /cancelfine <player id or SteamID64> <fine number>') end
    local ok, err = cancelFine(source, target, args[2])
    reply(source, ok and 'Fine cancelled.' or ('Not cancelled: ' .. tostring(err)))
end, { help = 'Cancels a wrong fine (police on duty)', params = { { name = 'id' }, { name = 'number' } } })

RegisterCommand('jail', function(source, args)
    local target = targetArg(args[1])
    if type(target) ~= 'number' or not args[2] then return reply(source, 'Usage: /jail <player id> <minutes> <reason>') end
    if not near(source, target, Config.InteractDistance) then return reply(source, 'Too far away.') end
    if not inZone(target, Config.Jail.id) then return reply(source, 'Bring them to the ' .. Config.Jail.label .. ' first.') end
    local ok, err = jail(source, target, args[2], table.concat(args, ' ', 3))
    if not ok then return reply(source, 'Not jailed: ' .. tostring(err)) end
    reply(source, ('%s is jailed for %s min.'):format(GetPlayerName(target) or target, args[2]))
    reply(target, ('[ff4040]You are jailed for %s minutes.[-] Time only counts while you are online. /jailtime'):format(args[2]))
end, { help = 'Jails a player at the jail (police on duty)', params = { { name = 'id' }, { name = 'minutes' }, { name = 'reason' } } })

RegisterCommand('unjail', function(source, args)
    local target = targetArg(args[1])
    if not target then return reply(source, 'Usage: /unjail <player id or SteamID64>') end
    if not onDuty(source) and not IsPlayerAceAllowed(source, 'orp.admin') then return reply(source, 'Only for police on duty.') end
    local ok, err = release(target, 'released by ' .. tostring(steamId(source)), steamId(source))
    reply(source, ok and 'Released.' or ('Not released: ' .. tostring(err)))
end, { help = 'Releases a prisoner (police on duty)', params = { { name = 'id' } } })

RegisterCommand('jailtime', function(source)
    local j = getJail(source)
    reply(source, j and ('%d min left: %s'):format(math.ceil(j.remaining / 60), j.reason) or 'You are not in jail.')
end, { help = 'Your time left in jail' })

RegisterCommand('records', function(source, args)
    local target = targetArg(args[1])
    if not target then return reply(source, 'Usage: /records <player id or SteamID64>') end
    if not onDuty(source) then return reply(source, 'Only for police on duty.') end
    local id = steamId(target)
    if not id or not core:GetCharacter(id) then return reply(source, 'Unknown player.') end
    local fines, j = getFines(id), getJail(id)
    local owed = 0
    for _, f in ipairs(fines) do owed = owed + f.amount end
    reply(source, ('[ffd200]%s[-]: %d unpaid fines (%s)%s%s'):format(nameOf(id), #fines, cur(owed),
        j and (', in jail ' .. math.ceil(j.remaining / 60) .. ' min') or '', isCuffed(id) and ', cuffed' or ''))
    for i, r in ipairs(GetPlayerData(id, 'record') or {}) do
        if i > 8 then break end
        reply(source, ('%s %s %s'):format(os.date('%d-%m %H:%M', r.t), r.kind, r.detail))
    end
end, { help = 'A player\'s police record (police on duty)', params = { { name = 'id' } } })

RegisterCommand('911', function(source, args)
    local id = steamId(source)
    if id and lastCall[id] and os.time() - lastCall[id] < Config.CallCooldown then return reply(source, 'Wait a moment before calling again.') end
    local msg = table.concat(args, ' ')
    if msg == '' then return reply(source, 'Usage: /911 <what is happening>') end
    if countOnDuty() == 0 then return reply(source, 'No police on duty right now.') end
    local ok, res = addCall(source, msg, nil, '911')
    if not ok then return reply(source, 'Call failed: ' .. tostring(res)) end
    if id then lastCall[id] = os.time() end
    reply(source, ('Your call #%d went to %d officers.'):format(res, countOnDuty()))
end, { help = 'Calls the police', params = { { name = 'message' } } })

RegisterCommand('calls', function(source)
    if not onDuty(source) then return reply(source, 'Only for police on duty.') end
    local me = GetPlayer(source)
    local list = getCalls()
    if #list == 0 then return reply(source, 'No open calls.') end
    for i, c in ipairs(list) do
        if i > 8 then break end
        local where = ''
        if me and c.pos then local dir, d = bearing(me.position, c.pos) where = (' %d m %s'):format(d, dir) end
        reply(source, ('#%d %s %s:%s %s (%d responding)'):format(c.id, os.date('%H:%M', c.t), c.callerName, where, c.message, #c.responders))
    end
end, { help = 'Open 911 calls (police on duty)' })

RegisterCommand('respond', function(source, args)
    if not onDuty(source) then return reply(source, 'Only for police on duty.') end
    local c = calls[tonumber(args[1] or '')]
    if not c then return reply(source, 'No such call. /calls') end
    table.insert(c.responders, steamId(source))
    local me = GetPlayer(source)
    if me and c.pos then
        local dir, d = bearing(me.position, c.pos)
        reply(source, ('Call #%d: %d m %s of you (%d, %d).'):format(c.id, d, dir, math.floor(c.pos.x), math.floor(c.pos.z)))
    end
    reply(c.caller and sourceOf(c.caller), ('Officer %s is on the way.'):format(nameOf(steamId(source))))
    tellPolice(('%s responds to call #%d.'):format(nameOf(steamId(source)), c.id))
end, { help = 'Responds to a 911 call (police on duty)', params = { { name = 'call' } } })

RegisterCommand('panic', function(source)
    if not onDuty(source) then return reply(source, 'Only for police on duty.') end
    addCall(source, 'PANIC BUTTON', nil, 'PANIC')
end, { help = 'Alerts every officer on duty to your position' })

-- ---------------------------------------------------------------- events

AddEventHandler('zoneExit', function(player, zone)
    if zone ~= Config.Jail.id then return end
    local id = steamId(player.source)
    if not id or not getJail(id) or escaped[id] then return end
    if teleport(id, Config.JailCell) then return reply(player.source, 'You cannot leave the jail.') end
    escaped[id] = true
    record(id, 'escape', '')
    log(nameOf(id) .. ' left the jail')
    tellPolice(('[ff4040]%s escaped from the jail![-]'):format(nameOf(id)))
end)

AddEventHandler('zoneEnter', function(player, zone)
    if zone == Config.Jail.id then
        local id = steamId(player.source)
        if id then escaped[id] = nil end
    elseif zone == Config.Station.id and isPolice(player.source) and not onDuty(player.source) then
        reply(player.source, ('[ffd200]%s[-]: /duty to go on duty'):format(Config.Station.label))
    end
end)

AddEventHandler('orp:playerLoaded', function(source)
    local id = steamId(source)
    if not id then return end
    local j = GetPlayerData(id, 'jail')
    if j then
        teleport(id, Config.JailCell)
        reply(source, ('[ff4040]You are in jail: %d min left.[-] %s'):format(math.ceil(j.remaining / 60),
            native('SetPlayerPosition') and '' or 'Go back to the ' .. Config.Jail.label .. '.'))
    end
    if GetPlayerData(id, 'cuffed') then
        setCuffBuff(id, true)
        reply(source, '[ff4040]You are still cuffed.[-]')
    end
    local fines = GetPlayerData(id, 'fines') or {}
    if #fines > 0 then reply(source, ('You have %d unpaid fines. /fines'):format(#fines)) end
end)

AddEventHandler('playerDropped', function(player)
    local id = steamId(player.source)
    if not id then return end
    if duty[id] then duty[id] = nil; TriggerEvent('orp:policeDuty', id, false) end
    if GetPlayerData(id, 'cuffed') then log(nameOf(id) .. ' left the server while cuffed') end
end)

AddEventHandler('orp:jobChanged', function(player, job)
    local id = steamId(player)
    if id and duty[id] and not isPoliceJob(job) then
        duty[id] = nil
        TriggerEvent('orp:policeDuty', id, false)
    end
end)

AddEventHandler('orp:characterDeleted', function(id)
    duty[id] = nil
    for _, k in ipairs({ 'fines', 'jail', 'cuffed', 'record' }) do DeletePlayerData(id, k) end
end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    AddZone(Config.Station.id, Config.Station.shape)
    if Config.Jail.id ~= Config.Station.id then AddZone(Config.Jail.id, Config.Jail.shape) end
    SetTimeout(60000, jailTick)
    local missing = {}
    for _, n in ipairs({ 'SetPlayerPosition', 'AddPlayerBuff', 'RemovePlayerBuff' }) do
        if not native(n) then missing[#missing + 1] = n end
    end
    print(#missing == 0 and 'ready, with teleport and cuff buff'
        or ('ready; waiting for Day8 natives %s (jail and cuffs are RP state until then)'):format(table.concat(missing, ', ')))
end)

-- --------------------------------------------------------------- exports
-- No distance or zone checks here; a player is a source or a SteamID64; officer actions need duty.

exports('IsPolice', isPolice)
exports('SetDuty', setDuty)
exports('IsOnDuty', onDuty)
exports('GetOnDuty', onDutyList)
exports('CountOnDuty', countOnDuty)
exports('Cuff', cuff)
exports('Uncuff', uncuff)
exports('IsCuffed', isCuffed)
exports('Fine', fine)
exports('GetFines', getFines)
exports('PayFine', payFine)
exports('CancelFine', cancelFine)
exports('Jail', jail)
exports('Release', function(player, reason) return release(player, reason or 'released') end)
exports('GetJail', getJail)
exports('GetRecord', function(player) local id = steamId(player) return id and (GetPlayerData(id, 'record') or {}) or {} end)
exports('AddCall', addCall)
exports('GetCalls', getCalls)
