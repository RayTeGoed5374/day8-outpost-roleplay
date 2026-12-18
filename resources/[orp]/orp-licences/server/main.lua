local core = exports['orp-core']
local centres, openAt, sessions, drafts = {}, {}, {}, {}

local function reply(s, t) if type(s) == 'number' and s > 0 then SendChatMessage(s, t) end end
local function notify(s, t, kind)
    if type(s) ~= 'number' or s <= 0 then return end
    local n = rawget(_G, 'Notify')
    if n then n(s, t, { type = kind or 'info' }) else SendChatMessage(s, t) end
end
local function cur(n) return '$' .. tostring(math.floor(n)) end
local function log(message) TriggerEvent('orp:log', 'licences', message, {}) end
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
    return c and c.name or ('#' .. tostring(source))
end

local function posOf(source)
    local p = GetPlayer(source)
    if not p or not p.position then return nil end
    return { x = math.floor(p.position.x * 10 + 0.5) / 10, y = math.floor(p.position.y * 10 + 0.5) / 10, z = math.floor(p.position.z * 10 + 0.5) / 10 }
end

local function account() return Config.Account == 'cash' and 'cash' or 'bank' end

local function examOf(kind)
    for _, e in ipairs(Config.Exams or {}) do if e.kind == kind then return e end end
end

local function labelOf(kind)
    local types = core:GetLicenseTypes() or {}
    return types[kind] or kind
end

local function waitSeconds(id, exam)
    local d = GetPlayerData(id, 'licences') or {}
    local now, left = os.time(), 0
    local failed = d.failed and d.failed[exam.kind]
    if failed then left = math.max(left, failed + (exam.retryMinutes or 0) * 60 - now) end
    local revoked = d.revoked and d.revoked[exam.kind]
    if revoked then left = math.max(left, revoked + (Config.RevokedWaitHours or 0) * 3600 - now) end
    return left
end

local function mark(id, field, kind, value)
    UpdatePlayerData(id, 'licences', function(d)
        d = d or {}
        d[field] = d[field] or {}
        d[field][kind] = value
        return d
    end)
end

local function payload(source, centreId)
    local c, id = centres[centreId], charId(source)
    local exams = {}
    for _, e in ipairs(Config.Exams or {}) do
        local pool = (Config.Questions or {})[e.kind] or {}
        local status, wait = 'open', 0
        if core:HasLicense(source, e.kind) then status = 'have'
        elseif e.practical and (not c.route or #c.route < 2) then status = 'noroute'
        elseif #pool < (e.questions or 1) then status = 'noquestions'
        else
            wait = waitSeconds(id, e)
            if wait > 0 then status = 'wait' end
        end
        exams[#exams + 1] = { kind = e.kind, label = labelOf(e.kind), fee = e.fee or 0, questions = e.questions or #pool,
                              pass = e.pass or e.questions, practical = e.practical == true, status = status,
                              waitMinutes = math.ceil(wait / 60) }
    end
    return { id = centreId, label = c.label, exams = exams, account = account(), balance = core:GetMoney(source, account()),
             theoryMinutes = Config.TheoryMinutes or 10, practicalSeconds = Config.PracticalSeconds or 300 }
end

local function clearRoute(source)
    local s = sessions[source]
    local rz, rm, rb = native('RemoveZone'), native('RemoveMarker'), native('RemoveBlip')
    if s and s.route then
        for i = 1, #s.route do if rz then pcall(rz, ('examcp_%d_%d'):format(source, i)) end end
    end
    if rm then pcall(rm, 'examcp_' .. source) end
    if rb then pcall(rb, 'examcp_' .. source) end
end

local function endSession(source) clearRoute(source); sessions[source] = nil end

local function fail(source, s, why, score)
    local id = s.id
    endSession(source)
    mark(id, 'failed', s.kind, os.time())
    TriggerEvent('orp:examFailed', id, s.kind, s.stage, score or 0)
    log(('%s failed the %s %s (%s)'):format(nameOf(source), labelOf(s.kind), s.stage, why))
    return why
end

local function grant(source, s, score)
    endSession(source)
    local ok, err = core:AddLicense(source, s.kind, 'exam')
    if not ok and err ~= 'already has it' then return false, err end
    TriggerEvent('orp:examPassed', s.id, s.kind, score or 0)
    log(('%s passed the exam for %s'):format(nameOf(source), labelOf(s.kind)))
    return true
end

local function showNext(source, s)
    local pos = s.route[s.next]
    local mk, vis, bl = native('AddMarker'), native('SetMarkerVisibleTo'), native('AddBlip')
    local last = s.next == #s.route
    if mk then
        local r = (Config.CheckpointRadius or 8) * 2
        mk('examcp_' .. source, { pos = pos, type = 'cylinder', size = { x = r, y = 5, z = r },
            color = last and { r = 91, g = 184, b = 96, a = 110 } or { r = 61, g = 134, b = 217, a = 110 } })
        if vis then vis('examcp_' .. source, { source }) end
    end
    if bl then pcall(bl, 'examcp_' .. source, { pos = pos, label = last and 'Exam: finish' or ('Exam: checkpoint %d'):format(s.next), visibleTo = { source } }) end
end

local function startPractical(source, s)
    local c = centres[s.centre]
    s.stage, s.route, s.next, s.token = 'practical', c.route, 1, {}
    for i, pos in ipairs(s.route) do
        AddZone(('examcp_%d_%d'):format(source, i), { type = 'sphere', center = pos, radius = Config.CheckpointRadius or 8 })
    end
    showNext(source, s)
    local token = s.token
    SetTimeout((Config.PracticalSeconds or 300) * 1000, function()
        local now = sessions[source]
        if now and now.token == token then
            notify(source, 'Exam: ' .. fail(source, now, 'time is up'), 'error')
        end
    end)
end

local function start(source, kind)
    local id, centreId = charId(source), openAt[source]
    if not id or not core:GetCharacter(source) then return false, 'no character loaded' end
    if not centreId or not centres[centreId] then return false, 'open an exam centre first' end
    if not IsPlayerInZone(source, 'exam_' .. centreId) then return false, 'you walked away from the desk' end
    if sessions[source] then return false, 'you are already taking an exam' end
    local exam = type(kind) == 'string' and examOf(kind)
    if not exam then return false, 'unknown exam' end
    if core:HasLicense(source, exam.kind) then return false, 'you already have this licence' end
    local c = centres[centreId]
    if exam.practical and (not c.route or #c.route < 2) then return false, 'this centre has no driving route yet' end
    local pool = (Config.Questions or {})[exam.kind] or {}
    local count = math.min(exam.questions or #pool, #pool)
    if count < 1 then return false, 'there are no questions for this exam' end
    local wait = waitSeconds(id, exam)
    if wait > 0 then return false, ('you can try again in %d minute(s)'):format(math.ceil(wait / 60)) end
    local fee = exam.fee or 0
    if fee > 0 then
        local ok, err = core:RemoveMoney(source, account(), fee, 'exam fee ' .. exam.kind)
        if not ok then return false, err or 'not enough money' end
    end
    local order = {}
    for i = 1, #pool do order[i] = i end
    for i = #order, 2, -1 do local j = math.random(1, i); order[i], order[j] = order[j], order[i] end
    local picked, questions = {}, {}
    for i = 1, count do
        local item, a, right = pool[order[i]], {}, 0
        local perm = {}
        for k = 1, #item.a do perm[k] = k end
        for k = #perm, 2, -1 do local j = math.random(1, k); perm[k], perm[j] = perm[j], perm[k] end
        for k, from in ipairs(perm) do
            a[k] = item.a[from]
            if from == item.right then right = k end
        end
        picked[i] = right
        questions[i] = { q = item.q, a = a }
    end
    sessions[source] = { id = id, kind = exam.kind, centre = centreId, picked = picked, pass = math.min(exam.pass or count, count),
                         stage = 'theory', deadline = os.time() + (Config.TheoryMinutes or 10) * 60, practical = exam.practical == true }
    return true, { kind = exam.kind, label = labelOf(exam.kind), questions = questions, pass = sessions[source].pass,
                   minutes = Config.TheoryMinutes or 10, balance = core:GetMoney(source, account()) }
end

local function answer(source, answers)
    local s = sessions[source]
    if not s or s.stage ~= 'theory' then return false, 'you are not taking a theory exam' end
    if type(answers) ~= 'table' then return false, 'no answers' end
    if os.time() > s.deadline then return true, { passed = false, score = 0, total = #s.picked, reason = fail(source, s, 'too late') } end
    local score = 0
    for i, right in ipairs(s.picked) do
        local given = tonumber(answers[i] or answers[tostring(i)])
        if given and given == right then score = score + 1 end
    end
    local total = #s.picked
    if score < s.pass then
        return true, { passed = false, score = score, total = total, reason = fail(source, s, ('%d of %d right, %d needed'):format(score, total, s.pass), score) }
    end
    if s.practical then
        startPractical(source, s)
        return true, { passed = true, score = score, total = total, practical = true, seconds = Config.PracticalSeconds or 300, checkpoints = #s.route }
    end
    local ok, err = grant(source, s, score)
    if not ok then return false, err end
    return true, { passed = true, score = score, total = total, licence = labelOf(s.kind) }
end

RegisterNetEvent('orp-licences:start', function(kind)
    local source = source
    if type(source) ~= 'number' or source <= 0 then return end
    local ok, res = start(source, kind)
    TriggerClientEvent(ok and 'orp-licences:questions' or 'orp-licences:error', source, res)
end)

RegisterNetEvent('orp-licences:answer', function(answers)
    local source = source
    if type(source) ~= 'number' or source <= 0 then return end
    local ok, res = answer(source, answers)
    TriggerClientEvent(ok and 'orp-licences:result' or 'orp-licences:error', source, res)
end)

RegisterNetEvent('orp-licences:closed', function()
    local source = source
    if type(source) ~= 'number' then return end
    local s = sessions[source]
    if s and s.stage == 'theory' then
        notify(source, 'Exam: ' .. fail(source, s, 'walked out of the theory'), 'error')
    end
    openAt[source] = nil
end)

AddEventHandler('zoneEnter', function(player, zone)
    local who, i = tostring(zone):match('^examcp_(%d+)_(%d+)$')
    if not who then return end
    local source = player.source
    if tonumber(who) ~= source then return end
    local s = sessions[source]
    if not s or s.stage ~= 'practical' or s.next ~= tonumber(i) then return end
    if Config.RequireVehicle ~= false then
        local gv = native('GetPlayerVehicle')
        if gv and not gv(source) then return notify(source, 'Exam: checkpoints only count in a vehicle', 'error') end
    end
    if s.next < #s.route then
        s.next = s.next + 1
        return showNext(source, s)
    end
    local ok, err = grant(source, s)
    if ok then notify(source, ('You passed! You now have the %s.'):format(labelOf(s.kind)), 'success')
    else notify(source, 'Exam: ' .. tostring(err), 'error') end
end)

local function open(source, centreId)
    if not centres[centreId] then return end
    if not core:GetCharacter(source) then return notify(source, 'Exam: no character loaded', 'error') end
    local s = sessions[source]
    if s and s.stage == 'practical' then return notify(source, ('Drive to checkpoint %d of %d.'):format(s.next, #s.route)) end
    openAt[source] = centreId
    TriggerClientEvent('orp-licences:open', source, payload(source, centreId))
end

AddEventHandler('interactionPressed', function(player, id)
    local centreId = type(id) == 'string' and id:match('^exam_(.+)$')
    if centreId then open(player.source, centreId) end
end)

AddEventHandler('orp:licenseChanged', function(player, kind, given)
    if given or (Config.RevokedWaitHours or 0) <= 0 then return end
    local id = type(player) == 'number' and charId(player) or player
    if id then mark(id, 'revoked', kind, os.time()) end
end)

local function setup(c)
    centres[c.id] = c
    AddZone('exam_' .. c.id, { type = 'sphere', center = c.pos, radius = 8 })
    local add, mk, bl = native('AddInteraction'), native('AddMarker'), native('AddBlip')
    if add then add('exam_' .. c.id, { pos = c.pos, radius = 2.5, text = ('Press {key} for exams at %s'):format(c.label) }) end
    if mk then mk('exam_' .. c.id, { pos = { x = c.pos.x, y = c.pos.y - 0.95, z = c.pos.z }, type = 'cylinder', color = { r = 61, g = 134, b = 217, a = 80 } }) end
    if bl and Config.Blips ~= false then pcall(bl, 'exam_' .. c.id, { pos = c.pos, label = c.label }) end
end

local function remove(id)
    local ri, rm, rb, rz = native('RemoveInteraction'), native('RemoveMarker'), native('RemoveBlip'), native('RemoveZone')
    for _, f in ipairs({ ri, rm, rb, rz }) do if f then pcall(f, 'exam_' .. id) end end
    centres[id] = nil
end

local function save()
    local list = {}
    for _, c in pairs(centres) do if not c.fromConfig then list[#list + 1] = c end end
    SetResourceKvp('centres', list)
end

local function routeCommand(source, args)
    local sub = args[2]
    if sub == 'start' then
        local c = args[3] and centres[args[3]]
        if not c then return reply(source, '/exam route start <centre>') end
        if c.fromConfig then return reply(source, 'That centre is in config.lua') end
        drafts[source] = { centre = c.id, points = {} }
        return reply(source, ('Route for %s: drive it and /exam route cp at every checkpoint, then /exam route save.'):format(c.label))
    end
    local d = drafts[source]
    if sub == 'cp' then
        if not d then return reply(source, '/exam route start <centre> first') end
        local pos = posOf(source)
        if not pos then return end
        d.points[#d.points + 1] = pos
        return reply(source, ('Checkpoint %d at %.0f %.0f %.0f'):format(#d.points, pos.x, pos.y, pos.z))
    elseif sub == 'undo' then
        if not d or #d.points == 0 then return reply(source, 'Nothing to undo') end
        table.remove(d.points)
        return reply(source, ('%d checkpoint(s) left'):format(#d.points))
    elseif sub == 'save' then
        if not d then return reply(source, '/exam route start <centre> first') end
        if #d.points < 2 then return reply(source, 'At least 2 checkpoints') end
        local c = centres[d.centre]
        if not c then drafts[source] = nil; return reply(source, 'That centre is gone') end
        c.route = d.points
        save()
        drafts[source] = nil
        log(('%s saved a driving route of %d checkpoints for %s'):format(nameOf(source), #c.route, c.id))
        return reply(source, ('Saved: %d checkpoints for %s.'):format(#c.route, c.label))
    end
    reply(source, '/exam route start <centre>, /exam route cp, /exam route undo, /exam route save')
end

RegisterCommand('exam', function(source, args)
    args = args or {}
    if type(source) == 'number' and source > 0 and not IsPlayerAceAllowed(source, 'orp.admin') then return reply(source, 'Only for staff.') end
    local sub = args[1]
    if sub == 'add' then
        local id = args[2] and args[2]:lower():gsub('[^%w_]', '')
        local pos = posOf(source)
        if not id or id == '' or not pos then return reply(source, '/exam add <id> [label]') end
        if centres[id] and centres[id].fromConfig then return reply(source, 'That id is in config.lua') end
        local route = centres[id] and centres[id].route
        if centres[id] then remove(id) end
        local c = { id = id, label = #args > 2 and table.concat(args, ' ', 3) or id, pos = pos, route = route }
        setup(c)
        save()
        log(('%s put exam centre %s at %.0f %.0f %.0f'):format(nameOf(source), id, pos.x, pos.y, pos.z))
        return reply(source, ('Exam centre %s is here.%s'):format(c.label, route and '' or ' Build the driving route with /exam route start ' .. id))
    elseif sub == 'remove' then
        local c = args[2] and centres[args[2]]
        if not c then return reply(source, '/exam remove <id>') end
        if c.fromConfig then return reply(source, 'That centre is in config.lua') end
        remove(c.id)
        save()
        return reply(source, 'Removed ' .. c.label)
    elseif sub == 'route' then
        return routeCommand(source, args)
    elseif sub == 'list' then
        local any = false
        for _, c in pairs(centres) do
            any = true
            reply(source, ('%s (%s) at %.0f %.0f %.0f, route: %s'):format(c.label, c.id, c.pos.x, c.pos.y, c.pos.z, c.route and (#c.route .. ' checkpoints') or 'none'))
        end
        if not any then reply(source, 'No exam centres.') end
        return
    end
    reply(source, '/exam add <id> [label], /exam remove <id>, /exam route ..., /exam list')
end, { help = 'Staff: place exam centres and driving routes' })

AddEventHandler('playerDropped', function(player)
    endSession(player.source)
    openAt[player.source], drafts[player.source] = nil, nil
end)

AddEventHandler('orp:characterDeleted', function(id) DeletePlayerData(id, 'licences') end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    for _, c in ipairs(Config.Centres or {}) do c.fromConfig = true; setup(c) end
    for _, c in ipairs(GetResourceKvp('centres') or {}) do if not centres[c.id] then setup(c) end end
    local n = 0
    for _ in pairs(centres) do n = n + 1 end
    print(('%d exam centre(s), %d exam(s)'):format(n, #(Config.Exams or {})))
end)

exports('GetExams', function() return Config.Exams end)
exports('GetCentres', function() return centres end)
exports('IsTakingExam', function(player) return sessions[player] ~= nil end)
exports('CanTakeExam', function(player, kind)
    local exam, id = examOf(kind), charId(player)
    if not exam or not id then return false, 'unknown exam' end
    if core:HasLicense(player, kind) then return false, 'already has it' end
    local wait = waitSeconds(id, exam)
    if wait > 0 then return false, ('wait %d minute(s)'):format(math.ceil(wait / 60)) end
    return true
end)
