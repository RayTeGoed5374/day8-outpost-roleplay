local core = exports['orp-core']
local turfs, invites, warned = {}, {}, {}

local function reply(s, t) if type(s) == 'number' and s > 0 then SendChatMessage(s, t) end end
local function notify(s, t, kind)
    if type(s) ~= 'number' or s <= 0 then return end
    local n = rawget(_G, 'Notify')
    if n then n(s, t, { type = kind or 'info' }) else SendChatMessage(s, t) end
end
local function cur(n) return '$' .. tostring(math.floor(n)) end
local function log(message) TriggerEvent('orp:log', 'gangs', message, {}) end
local function native(name) return rawget(_G, name) end
local function account() return Config.Account == 'bank' and 'bank' or 'cash' end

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

local function sourceOf(arg)
    local n = tonumber(arg)
    if n and GetPlayer(n) then return n end
    return nil
end

local function nameOf(source)
    local c = core:GetCharacter(source)
    return c and c.name or ('#' .. tostring(source))
end

local function gangs() return GetResourceKvp('gangs') or {} end

local function gangOf(id)
    if not id then return nil end
    for gid, g in pairs(gangs()) do
        if g.members[id] then return g, gid end
    end
    return nil
end

local function playerGang(source) return gangOf(charId(source)) end

local function countMembers(g)
    local n = 0
    for _ in pairs(g.members) do n = n + 1 end
    return n
end

local function online(gid)
    local list, g = {}, gangs()[gid]
    if not g then return list end
    for _, s in ipairs(GetPlayers() or {}) do
        local id = charId(s)
        if id and g.members[id] then list[#list + 1] = s end
    end
    return list
end

local function tellGang(gid, text, kind)
    for _, s in ipairs(online(gid)) do notify(s, text, kind) end
end

local function turfState(id) return GetResourceKvp('turf:' .. id) or {} end

local function blip(t)
    local bl = native('AddBlip')
    if not bl or Config.Blips == false then return end
    local st, g = turfState(t.id), nil
    if st.owner then g = gangs()[st.owner] end
    local label = g and ('%s (%s)'):format(t.label, g.name) or t.label
    local ok, err = pcall(bl, 'turf_' .. t.id, { pos = t.pos, icon = Config.BlipIcon or 'ui_game_symbol_map_trader', label = label })
    if not ok then print(('blip %s: %s'):format(t.id, tostring(err))) end
end

local function create(source, name)
    local id = charId(source)
    if not id or not core:GetCharacter(source) then return false, 'no character loaded' end
    if playerGang(source) then return false, 'leave your gang first' end
    name = tostring(name or ''):gsub('%[%x%x%x%x%x%x%]', ''):gsub('%[%-%]', ''):gsub('%s+', ' '):gsub('^ ', ''):gsub(' $', '')
    if #name < 3 or #name > (Config.NameMax or 24) then return false, ('a name of 3 to %d characters'):format(Config.NameMax or 24) end
    local gid = name:lower():gsub('[^%w]', '')
    if gid == '' then return false, 'use letters or digits in the name' end
    for _, g in pairs(gangs()) do
        if g.name:lower() == name:lower() or g.id == gid then return false, 'that name is taken' end
    end
    local fee = Config.CreateFee or 0
    if fee > 0 then
        local ok, err = core:RemoveMoney(source, 'bank', fee, 'gang founded')
        if not ok then return false, err or 'not enough money' end
    end
    local made = false
    UpdateResourceKvp('gangs', function(all)
        all = all or {}
        if all[gid] then return all end
        for _, g in pairs(all) do if g.members[id] then return all end end
        all[gid] = { id = gid, name = name, leader = id, money = 0, created = os.time(), members = { [id] = { name = nameOf(source), rank = 'leader' } } }
        made = true
        return all
    end)
    if not made then
        if fee > 0 then core:AddMoney(source, 'bank', fee, 'gang fee back') end
        return false, 'that name is taken'
    end
    log(('%s founded the gang %s'):format(nameOf(source), name))
    return true, name
end

local function isLeader(g, id) return g and g.leader == id end

local function changeMember(gid, id, data)
    local done = false
    UpdateResourceKvp('gangs', function(all)
        all = all or {}
        local g = all[gid]
        if not g then return all end
        if data == nil then
            if g.members[id] then g.members[id] = nil; done = true end
        else
            for _, other in pairs(all) do if other.members[id] and other.id ~= gid then return all end end
            if g.members[id] then return all end
            local n = 0
            for _ in pairs(g.members) do n = n + 1 end
            if n >= (Config.MaxMembers or 12) then return all end
            g.members[id] = data
            done = true
        end
        return all
    end)
    return done
end

local function moveMoney(gid, delta)
    local ok = false
    UpdateResourceKvp('gangs', function(all)
        all = all or {}
        local g = all[gid]
        if not g or g.money + delta < 0 then return all end
        g.money = g.money + delta
        ok = true
        return all
    end)
    return ok
end

local function disband(gid, by)
    local g = gangs()[gid]
    if not g then return end
    UpdateResourceKvp('gangs', function(all)
        all = all or {}
        all[gid] = nil
        return all
    end)
    for _, t in pairs(turfs) do
        if turfState(t.id).owner == gid then
            SetResourceKvp('turf:' .. t.id, {})
            blip(t)
        end
    end
    log(('gang %s disbanded%s'):format(g.name, by and (' by ' .. by) or ''))
    return g
end

local function info(source)
    local g = playerGang(source)
    if not g then return reply(source, 'You are in no gang. /gang create <name> founds one; a leader can invite you.') end
    local names, owned = {}, {}
    for mid, m in pairs(g.members) do names[#names + 1] = m.name .. (mid == g.leader and ' (leader)' or '') end
    for _, t in pairs(turfs) do if turfState(t.id).owner == g.id then owned[#owned + 1] = t.label end end
    table.sort(names)
    reply(source, ('%s: %d/%d member(s), account %s.'):format(g.name, countMembers(g), Config.MaxMembers or 12, cur(g.money)))
    reply(source, 'Members: ' .. table.concat(names, ', '))
    reply(source, 'Turfs: ' .. (#owned > 0 and table.concat(owned, ', ') or 'none'))
end

local gangCommands = {}

gangCommands.create = function(source, args)
    local ok, res = create(source, table.concat(args, ' ', 2))
    if not ok then return notify(source, 'Gang: ' .. res, 'error') end
    SendChatMessage(-1, ('A new gang is on the streets: %s.'):format(res))
end

gangCommands.invite = function(source, args)
    local g, id = playerGang(source), charId(source)
    if not isLeader(g, id) then return notify(source, 'Gang: only the leader invites', 'error') end
    local target = sourceOf(args[2])
    if not target or not core:GetCharacter(target) then return reply(source, '/gang invite <id>') end
    if playerGang(target) then return notify(source, 'Gang: that player is in a gang already', 'error') end
    if countMembers(g) >= (Config.MaxMembers or 12) then return notify(source, 'Gang: the gang is full', 'error') end
    invites[target] = { gang = g.id, expires = os.time() + 300 }
    notify(target, ('%s invites you to %s: /gang join within 5 minutes.'):format(nameOf(source), g.name))
    reply(source, ('Invited %s.'):format(nameOf(target)))
end

gangCommands.join = function(source)
    local inv = invites[source]
    invites[source] = nil
    if not inv or inv.expires < os.time() then return notify(source, 'Gang: no open invitation', 'error') end
    local g, id = gangs()[inv.gang], charId(source)
    if not g or not id then return notify(source, 'Gang: that gang is gone', 'error') end
    if not changeMember(g.id, id, { name = nameOf(source), rank = 'member' }) then
        return notify(source, 'Gang: you cannot join (full, or you are in a gang)', 'error')
    end
    tellGang(g.id, ('%s joined %s.'):format(nameOf(source), g.name), 'success')
    log(('%s joined %s'):format(nameOf(source), g.name))
end

gangCommands.leave = function(source)
    local g, id = playerGang(source), charId(source)
    if not g then return reply(source, 'You are in no gang.') end
    if isLeader(g, id) then return notify(source, 'Gang: the leader hands over first (/gang leader <id>) or disbands', 'error') end
    changeMember(g.id, id, nil)
    notify(source, ('You left %s.'):format(g.name))
    tellGang(g.id, ('%s left the gang.'):format(nameOf(source)))
    log(('%s left %s'):format(nameOf(source), g.name))
end

gangCommands.kick = function(source, args)
    local g, id = playerGang(source), charId(source)
    if not isLeader(g, id) then return notify(source, 'Gang: only the leader removes members', 'error') end
    local target = sourceOf(args[2])
    local tid = target and charId(target)
    if not tid or not g.members[tid] or tid == id then return reply(source, '/gang kick <id> (a member who is online)') end
    changeMember(g.id, tid, nil)
    notify(target, ('You were removed from %s.'):format(g.name), 'error')
    tellGang(g.id, ('%s was removed from the gang.'):format(nameOf(target)))
    log(('%s removed %s from %s'):format(nameOf(source), nameOf(target), g.name))
end

gangCommands.leader = function(source, args)
    local g, id = playerGang(source), charId(source)
    if not isLeader(g, id) then return notify(source, 'Gang: only the leader hands over', 'error') end
    local target = sourceOf(args[2])
    local tid = target and charId(target)
    if not tid or not g.members[tid] or tid == id then return reply(source, '/gang leader <id> (a member who is online)') end
    UpdateResourceKvp('gangs', function(all)
        local x = all and all[g.id]
        if x and x.leader == id and x.members[tid] then
            x.leader = tid
            x.members[tid].rank = 'leader'
            if x.members[id] then x.members[id].rank = 'member' end
        end
        return all
    end)
    tellGang(g.id, ('%s now leads %s.'):format(nameOf(target), g.name))
    log(('%s handed %s to %s'):format(nameOf(source), g.name, nameOf(target)))
end

gangCommands.deposit = function(source, args)
    local g = playerGang(source)
    if not g then return reply(source, 'You are in no gang.') end
    local n = math.floor(tonumber(args[2]) or 0)
    if n <= 0 then return reply(source, '/gang deposit <amount>') end
    local ok, err = core:RemoveMoney(source, account(), n, 'gang deposit')
    if not ok then return notify(source, 'Gang: ' .. (err or 'not enough money'), 'error') end
    if not moveMoney(g.id, n) then
        core:AddMoney(source, account(), n, 'gang deposit back')
        return notify(source, 'Gang: the gang is gone', 'error')
    end
    notify(source, ('Put %s in the %s account.'):format(cur(n), g.name), 'success')
    log(('%s put %d in %s'):format(nameOf(source), n, g.name))
end

gangCommands.withdraw = function(source, args)
    local g, id = playerGang(source), charId(source)
    if not isLeader(g, id) then return notify(source, 'Gang: only the leader takes money out', 'error') end
    local n = math.floor(tonumber(args[2]) or 0)
    if n <= 0 then return reply(source, '/gang withdraw <amount>') end
    if not moveMoney(g.id, -n) then return notify(source, 'Gang: not that much in the account', 'error') end
    core:AddMoney(source, account(), n, 'gang withdrawal')
    notify(source, ('Took %s from the %s account.'):format(cur(n), g.name), 'success')
    log(('%s took %d from %s'):format(nameOf(source), n, g.name))
end

gangCommands.disband = function(source, args)
    local g, id = playerGang(source), charId(source)
    if not isLeader(g, id) then return notify(source, 'Gang: only the leader disbands', 'error') end
    if args[2] ~= 'confirm' then return reply(source, ('/gang disband confirm: ends %s; the account (%s) goes to you.'):format(g.name, cur(g.money))) end
    local members = online(g.id)
    local gone = disband(g.id, nameOf(source))
    if gone and gone.money > 0 then core:AddMoney(source, account(), gone.money, 'gang disbanded') end
    for _, s in ipairs(members) do notify(s, ('%s is disbanded.'):format(g.name)) end
end

RegisterCommand('gang', function(source, args)
    if type(source) ~= 'number' or source <= 0 then return end
    args = args or {}
    local f = gangCommands[args[1] or '']
    if f then return f(source, args) end
    info(source)
    reply(source, '/gang create <name>, invite <id>, join, leave, kick <id>, leader <id>, deposit <n>, withdraw <n>, disband')
end, { help = 'Your gang' })

local function payIncome(t, st)
    local per = Config.IncomePerHour or 0
    if not st.owner or per <= 0 then return end
    local hoursDue = math.floor((os.time() - (st.paidAt or st.capturedAt or os.time())) / 3600)
    if hoursDue < 1 then return end
    if moveMoney(st.owner, per * hoursDue) then
        UpdateResourceKvp('turf:' .. t.id, function(x)
            x = x or {}
            x.paidAt = (x.paidAt or x.capturedAt or os.time()) + hoursDue * 3600
            return x
        end)
    end
end

local function checkTurf(t)
    local st = turfState(t.id)
    if st.owner and not gangs()[st.owner] then st = {}; SetResourceKvp('turf:' .. t.id, st); blip(t) end
    payIncome(t, st)
    local present = {}
    for _, s in ipairs(GetPlayers() or {}) do
        if IsPlayerInZone(s, 'turf_' .. t.id) then
            local _, gid = gangOf(charId(s))
            if gid then present[gid] = (present[gid] or 0) + 1 end
        end
    end
    local gid, count, gangsHere = nil, 0, 0
    for k, n in pairs(present) do gangsHere = gangsHere + 1; gid, count = k, n end
    local step = Config.TickSeconds or 15
    if gangsHere ~= 1 or gid == st.owner or count < (Config.MinMembersToCapture or 1)
        or (st.protectedUntil and os.time() < st.protectedUntil) then
        if gangsHere == 0 and st.attacker then
            UpdateResourceKvp('turf:' .. t.id, function(x) x = x or {}; x.attacker, x.progress = nil, nil; return x end)
            warned[t.id] = nil
        end
        return
    end
    local need = (Config.CaptureMinutes or 5) * 60
    local progress = (st.attacker == gid and st.progress or 0) + step
    if progress < need then
        UpdateResourceKvp('turf:' .. t.id, function(x) x = x or {}; x.attacker, x.progress = gid, progress; return x end)
        if warned[t.id] ~= gid then
            warned[t.id] = gid
            if st.owner then tellGang(st.owner, ('%s is under attack by %s!'):format(t.label, gangs()[gid].name), 'error') end
            tellGang(gid, ('Hold %s for %d minute(s) to take it.'):format(t.label, Config.CaptureMinutes or 5))
        end
        return
    end
    local old = st.owner and gangs()[st.owner]
    SetResourceKvp('turf:' .. t.id, { owner = gid, capturedAt = os.time(), paidAt = os.time(),
        protectedUntil = os.time() + (Config.ProtectionMinutes or 0) * 60 })
    warned[t.id] = nil
    blip(t)
    local g = gangs()[gid]
    SendChatMessage(-1, ('%s took %s%s.'):format(g.name, t.label, old and (' from ' .. old.name) or ''))
    log(('%s captured %s%s'):format(g.name, t.id, old and (' from ' .. old.name) or ''))
    TriggerEvent('orp-gangs:captured', t.id, gid, old and old.id or nil)
end

local function tick()
    for _, t in pairs(turfs) do checkTurf(t) end
    SetTimeout((Config.TickSeconds or 15) * 1000, tick)
end

RegisterCommand('turfs', function(source)
    local any = false
    for _, t in pairs(turfs) do
        any = true
        local st = turfState(t.id)
        local g = st.owner and gangs()[st.owner]
        local line = ('%s: %s'):format(t.label, g and g.name or 'nobody')
        if st.attacker and gangs()[st.attacker] then
            line = line .. (', %s is taking it (%d%%)'):format(gangs()[st.attacker].name, math.floor((st.progress or 0) * 100 / ((Config.CaptureMinutes or 5) * 60)))
        end
        reply(source, line)
    end
    if not any then reply(source, 'No turfs.') end
end, { help = 'Turfs and who holds them' })

local function setup(t)
    turfs[t.id] = t
    AddZone('turf_' .. t.id, { type = 'sphere', center = t.pos, radius = t.radius })
    blip(t)
end

local function remove(id)
    for _, f in ipairs({ native('RemoveBlip'), native('RemoveZone') }) do pcall(f, 'turf_' .. id) end
    turfs[id] = nil
end

local function save()
    local list = {}
    for _, t in pairs(turfs) do if not t.fromConfig then list[#list + 1] = t end end
    SetResourceKvp('turfs', list)
end

RegisterCommand('turf', function(source, args)
    args = args or {}
    if type(source) == 'number' and source > 0 and not IsPlayerAceAllowed(source, 'orp.admin') then return reply(source, 'Only for staff.') end
    local sub = args[1]
    if sub == 'add' then
        local id = args[2] and args[2]:lower():gsub('[^%w_]', '')
        local radius = tonumber(args[3])
        local p = GetPlayer(source)
        if not id or id == '' or not radius or radius < 5 or radius > 200 or not p then return reply(source, '/turf add <id> <radius 5-200> [label]') end
        if turfs[id] and turfs[id].fromConfig then return reply(source, 'That id is in config.lua') end
        if turfs[id] then remove(id) end
        local t = { id = id, label = #args > 3 and table.concat(args, ' ', 4) or id, radius = radius,
                    pos = { x = math.floor(p.position.x * 10 + 0.5) / 10, y = math.floor(p.position.y * 10 + 0.5) / 10, z = math.floor(p.position.z * 10 + 0.5) / 10 } }
        setup(t)
        save()
        log(('%s marked turf %s (%d m) at %.0f %.0f %.0f'):format(nameOf(source), id, radius, t.pos.x, t.pos.y, t.pos.z))
        return reply(source, ('Turf %s is here, %d m around you.'):format(t.label, radius))
    elseif sub == 'remove' then
        local t = args[2] and turfs[args[2]]
        if not t then return reply(source, '/turf remove <id>') end
        if t.fromConfig then return reply(source, 'That turf is in config.lua') end
        remove(t.id)
        SetResourceKvp('turf:' .. t.id, nil)
        save()
        return reply(source, 'Removed ' .. t.label)
    elseif sub == 'reset' then
        local t = args[2] and turfs[args[2]]
        if not t then return reply(source, '/turf reset <id>') end
        SetResourceKvp('turf:' .. t.id, {})
        blip(t)
        return reply(source, t.label .. ' belongs to nobody now.')
    elseif sub == 'list' then
        local any = false
        for _, t in pairs(turfs) do any = true; reply(source, ('%s (%s), %d m at %.0f %.0f %.0f'):format(t.label, t.id, t.radius, t.pos.x, t.pos.y, t.pos.z)) end
        if not any then reply(source, 'No turfs.') end
        return
    end
    reply(source, '/turf add <id> <radius> [label], /turf remove <id>, /turf reset <id>, /turf list')
end, { help = 'Staff: mark turfs' })

RegisterCommand('gangadmin', function(source, args)
    args = args or {}
    if type(source) == 'number' and source > 0 and not IsPlayerAceAllowed(source, 'orp.admin') then return reply(source, 'Only for staff.') end
    if args[1] == 'disband' and args[2] then
        local g = disband(args[2], type(source) == 'number' and source > 0 and nameOf(source) or 'console')
        return reply(source, g and ('Disbanded %s (its account of %s is gone).'):format(g.name, cur(g.money)) or 'No such gang id.')
    end
    for gid, g in pairs(gangs()) do reply(source, ('%s (%s): %d member(s), %s'):format(g.name, gid, countMembers(g), cur(g.money))) end
    reply(source, '/gangadmin disband <gang id>')
end, { help = 'Staff: list and disband gangs' })

AddEventHandler('playerDropped', function(player) invites[player.source] = nil end)

AddEventHandler('orp:characterDeleted', function(id)
    local g = gangOf(id)
    if not g then return end
    if g.leader == id then disband(g.id, 'character deleted') else changeMember(g.id, id, nil) end
end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    for _, t in ipairs(Config.Turfs or {}) do t.fromConfig = true; setup(t) end
    for _, t in ipairs(GetResourceKvp('turfs') or {}) do if not turfs[t.id] then setup(t) end end
    local nt, ng = 0, 0
    for _ in pairs(turfs) do nt = nt + 1 end
    for _ in pairs(gangs()) do ng = ng + 1 end
    print(('%d gang(s), %d turf(s), capture in %d min, %s per turf per hour'):format(ng, nt, Config.CaptureMinutes or 5, cur(Config.IncomePerHour or 0)))
    tick()
end)

exports('GetGang', function(player)
    local g = playerGang(player)
    if not g then return nil end
    return { id = g.id, name = g.name, leader = g.leader, money = g.money, members = countMembers(g) }
end)
exports('GetGangs', function()
    local list = {}
    for gid, g in pairs(gangs()) do list[#list + 1] = { id = gid, name = g.name, members = countMembers(g) } end
    return list
end)
exports('GetTurfOwner', function(turfId) return turfState(turfId).owner end)
exports('AddGangMoney', function(gangId, amount)
    local n = math.floor(tonumber(amount) or 0)
    if n == 0 then return false end
    return moveMoney(gangId, n)
end)
