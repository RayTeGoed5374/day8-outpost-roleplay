-- orp-core: characters, money, jobs, society accounts, paychecks (docs/CORE.md).
--
-- Storage (Day8 Data API, per resource):
--   player data 'character'  one document per player (SteamID64), see newCharacter()
--   resource kvp 'society:<job>'  { money = n } for jobs with society = true
-- Every change to money goes through UpdatePlayerData / UpdateResourceKvp, which read, change and
-- write in one step, so two events can never lose each other's change.
-- Money is never an item: items live on the player's machine and could be faked; money stays here.

local CHAR_KEY = 'character'
local ACCOUNTS = { cash = true, bank = true, black = true }

local online = {}        -- source -> { id = SteamID64, name = string }
local duty = {}          -- SteamID64 -> true while on duty (jobs with a duty place); not saved
local refreshDutyPoints

-- ---------------------------------------------------------------- helpers

local function log(category, message, data)
    print(('%s: %s'):format(category, message))   -- Day8 prefixes the resource name
    TriggerEvent('orp:log', category, message, data or {})
end

local function steamId64(source)
    local s = GetPlayerSteamId(source)
    if not s then return nil end
    return (s:gsub('^Steam_', ''))
end

-- A player reference is an online source (number) or a SteamID64 (string, also offline).
local function idOf(player)
    if type(player) == 'number' then
        local o = online[player]
        if o then return o.id end
        return steamId64(player)
    end
    if type(player) == 'string' and player:match('^%d+$') then return player end
    return nil
end

local function amountOf(value)
    local n = tonumber(value)
    if not n or n ~= n or n <= 0 or n ~= math.floor(n) then return nil, 'amount must be a whole number above 0' end
    if n > Config.MaxAmount then return nil, 'amount above MaxAmount (' .. Config.MaxAmount .. ')' end
    return n
end

local function money(n)
    return Config.Currency .. tostring(math.floor(n))
end

local function copy(t)
    if type(t) ~= 'table' then return t end
    local r = {}
    for k, v in pairs(t) do r[k] = copy(v) end
    return r
end

local function jobDef(job) return Config.Jobs[job] end

local function gradeDef(job, grade)
    local j = jobDef(job)
    return j and j.grades[tonumber(grade)] or nil
end

-- ------------------------------------------------------------- characters

local function newCharacter(name)
    return {
        v = 1,
        name = name or 'Unknown',
        firstname = nil, lastname = nil, dob = nil,     -- filled in by orp-identity
        job = { name = Config.DefaultJob, grade = 0 },
        accounts = {
            cash = Config.StartMoney.cash or 0,
            bank = Config.StartMoney.bank or 0,
            black = Config.StartMoney.black or 0,
        },
        created = os.time(),
    }
end

-- Loads the character, creating it the first time. Returns the character (a copy).
local function loadCharacter(player, name)
    local id = idOf(player)
    if not id then return nil, 'unknown player' end
    local created = false
    local char = UpdatePlayerData(id, CHAR_KEY, function(c)
        if c == nil then
            created = true
            return newCharacter(name)
        end
        -- a job or grade that is no longer in the config falls back to the default job
        if not gradeDef(c.job and c.job.name, c.job and c.job.grade) then
            c.job = { name = Config.DefaultJob, grade = 0 }
        end
        c.accounts = c.accounts or {}
        for acc in pairs(ACCOUNTS) do c.accounts[acc] = c.accounts[acc] or 0 end
        return c
    end)
    return char, created
end

local function getCharacter(player)
    local id = idOf(player)
    if not id then return nil end
    return GetPlayerData(id, CHAR_KEY)
end

-- ----------------------------------------------------------------- money

local function getMoney(player, account)
    account = account or 'cash'
    if not ACCOUNTS[account] then return nil, 'unknown account ' .. tostring(account) end
    local c = getCharacter(player)
    if not c then return nil, 'no character' end
    return c.accounts[account] or 0
end

-- delta > 0 adds, delta < 0 removes; removing more than the balance fails and changes nothing.
local function changeMoney(player, account, delta, reason)
    if not ACCOUNTS[account] then return false, 'unknown account ' .. tostring(account) end
    local id = idOf(player)
    if not id then return false, 'unknown player' end
    local ok, err, balance = true, nil, nil
    UpdatePlayerData(id, CHAR_KEY, function(c)
        if c == nil then ok, err = false, 'no character'; return nil end
        local cur = c.accounts[account] or 0
        if cur + delta < 0 then ok, err = false, 'not enough money'; return c end
        c.accounts[account] = cur + delta
        balance = c.accounts[account]
        return c
    end)
    if not ok then return false, err end
    local source = type(player) == 'number' and player or nil
    TriggerEvent('orp:moneyChanged', source or id, account, delta, balance, reason or '')
    log('money', ('%s %s %s %s (%s) -> %s'):format(id, delta >= 0 and '+' or '-', money(math.abs(delta)),
        account, reason or '', money(balance)), { id = id, account = account, delta = delta, balance = balance, reason = reason })
    return true, balance
end

local function addMoney(player, account, amount, reason)
    local n, err = amountOf(amount)
    if not n then return false, err end
    return changeMoney(player, account or 'cash', n, reason)
end

local function removeMoney(player, account, amount, reason)
    local n, err = amountOf(amount)
    if not n then return false, err end
    return changeMoney(player, account or 'cash', -n, reason)
end

-- Moves money between two accounts of the same player in one atomic step (bank deposit/withdraw).
local function moveMoney(player, fromAcc, toAcc, amount, reason)
    local n, err = amountOf(amount)
    if not n then return false, err end
    if not ACCOUNTS[fromAcc] or not ACCOUNTS[toAcc] or fromAcc == toAcc then return false, 'bad accounts' end
    local id = idOf(player)
    if not id then return false, 'unknown player' end
    local ok, e, balances = true, nil, nil
    UpdatePlayerData(id, CHAR_KEY, function(c)
        if c == nil then ok, e = false, 'no character'; return nil end
        if (c.accounts[fromAcc] or 0) < n then ok, e = false, 'not enough money'; return c end
        c.accounts[fromAcc] = c.accounts[fromAcc] - n
        c.accounts[toAcc] = (c.accounts[toAcc] or 0) + n
        balances = { [fromAcc] = c.accounts[fromAcc], [toAcc] = c.accounts[toAcc] }
        return c
    end)
    if not ok then return false, e end
    local source = type(player) == 'number' and player or nil
    TriggerEvent('orp:moneyChanged', source or id, fromAcc, -n, balances[fromAcc], reason or '')
    TriggerEvent('orp:moneyChanged', source or id, toAcc, n, balances[toAcc], reason or '')
    log('money', ('%s moved %s %s -> %s (%s)'):format(id, money(n), fromAcc, toAcc, reason or ''))
    return true, balances
end

-- Moves money between two players (same account on both sides). Rolls back when the receiver fails.
local function transferMoney(from, to, account, amount, reason)
    local n, err = amountOf(amount)
    if not n then return false, err end
    account = account or 'cash'
    local ok, e = changeMoney(from, account, -n, reason or 'transfer')
    if not ok then return false, e end
    local ok2, e2 = changeMoney(to, account, n, reason or 'transfer')
    if not ok2 then
        changeMoney(from, account, n, 'transfer rolled back')
        return false, e2
    end
    return true
end

-- ------------------------------------------------------------------ jobs

local function jobInfo(c)
    local j = c and c.job or { name = Config.DefaultJob, grade = 0 }
    local def, g = jobDef(j.name), gradeDef(j.name, j.grade)
    return {
        name = j.name, grade = j.grade,
        label = def and def.label or j.name,
        gradeName = g and g.name or '', gradeLabel = g and g.label or '',
        salary = g and g.salary or 0, boss = g and g.boss == true or false,
    }
end

local function setJob(player, job, grade, reason)
    grade = tonumber(grade) or 0
    if not gradeDef(job, grade) then return false, ('unknown job or grade: %s %s'):format(tostring(job), tostring(grade)) end
    local id = idOf(player)
    if not id then return false, 'unknown player' end
    local old
    local ok, err = true, nil
    UpdatePlayerData(id, CHAR_KEY, function(c)
        if c == nil then ok, err = false, 'no character'; return nil end
        old = copy(c.job)
        c.job = { name = job, grade = grade }
        return c
    end)
    if not ok then return false, err end
    if duty[id] and (not old or old.name ~= job) then   -- a promotion keeps duty, another job ends it
        duty[id] = nil
        TriggerEvent('orp:dutyChanged', id, old and old.name, false)
    end
    local source = type(player) == 'number' and player or nil
    TriggerEvent('orp:jobChanged', source or id, job, grade, old and old.name, old and old.grade)
    log('job', ('%s %s %d -> %s %d (%s)'):format(id, old and old.name or '-', old and old.grade or 0, job, grade, reason or ''))
    return true
end

local function playersWithJob(job)
    local list = {}
    for source in pairs(online) do
        local c = getCharacter(source)
        if c and c.job and c.job.name == job then list[#list + 1] = source end
    end
    return list
end

-- ------------------------------------------------------------------ duty

local function needsDuty(job) local d = jobDef(job) return d ~= nil and d.duty ~= nil end

local function isOnDuty(player)
    local id = idOf(player)
    if not id then return false end
    local c = getCharacter(id)
    if not c then return false end
    if not needsDuty(c.job.name) then return true end
    return duty[id] == true
end

local function setDuty(player, on)
    local id = idOf(player)
    if not id then return false, 'unknown player' end
    local c = getCharacter(id)
    if not c then return false, 'no character' end
    if not needsDuty(c.job.name) then return false, 'your job has no duty' end
    on = on and true or false
    if (duty[id] == true) == on then return false, on and 'already on duty' or 'already off duty' end
    duty[id] = on or nil
    TriggerEvent('orp:dutyChanged', id, c.job.name, on)
    log('duty', ('%s %s duty (%s)'):format(c.name or id, on and 'on' or 'off', c.job.name))
    return true
end

local function playersOnDuty(job)
    local list = {}
    for source, o in pairs(online) do
        local c = getCharacter(source)
        if c and c.job and c.job.name == job and (not needsDuty(job) or duty[o.id]) then list[#list + 1] = source end
    end
    return list
end

-- -------------------------------------------------------------- licences

local function hasLicense(player, kind)
    local c = getCharacter(player)
    return c ~= nil and type(c.licenses) == 'table' and c.licenses[kind] ~= nil
end

local function setLicense(player, kind, give, by)
    if not Config.Licenses[kind] then return false, 'unknown licence ' .. tostring(kind) end
    local id = idOf(player)
    if not id then return false, 'unknown player' end
    local ok, err = true, nil
    UpdatePlayerData(id, CHAR_KEY, function(c)
        if c == nil then ok, err = false, 'no character'; return nil end
        c.licenses = c.licenses or {}
        if give and c.licenses[kind] then ok, err = false, 'already has it'; return c end
        if not give and not c.licenses[kind] then ok, err = false, 'does not have it'; return c end
        c.licenses[kind] = give and { t = os.time(), by = by and tostring(by) or '' } or nil
        return c
    end)
    if not ok then return false, err end
    TriggerEvent('orp:licenseChanged', type(player) == 'number' and player or id, kind, give)
    log('license', ('%s %s %s (%s)'):format(id, give and 'got' or 'lost', kind, tostring(by or '')))
    return true
end

-- --------------------------------------------------------------- society

local function societyKey(job) return 'society:' .. job end

local function getSocietyMoney(job)
    local def = jobDef(job)
    if not def or not def.society then return nil, 'no society account for ' .. tostring(job) end
    local s = GetResourceKvp(societyKey(job))
    return s and s.money or 0
end

local function changeSocietyMoney(job, delta, reason)
    local def = jobDef(job)
    if not def or not def.society then return false, 'no society account for ' .. tostring(job) end
    local ok, err, balance = true, nil, nil
    UpdateResourceKvp(societyKey(job), function(s)
        s = s or { money = 0 }
        if s.money + delta < 0 then ok, err = false, 'not enough money in the society'; return s end
        s.money = s.money + delta
        balance = s.money
        return s
    end)
    if not ok then return false, err end
    TriggerEvent('orp:societyMoneyChanged', job, delta, balance, reason or '')
    log('society', ('%s %s%s (%s) -> %s'):format(job, delta >= 0 and '+' or '-', money(math.abs(delta)), reason or '', money(balance)))
    return true, balance
end

-- ------------------------------------------------------------- paychecks

local function payday()
    for source in pairs(online) do
        local c = getCharacter(source)
        local j = jobInfo(c)
        if c and j.salary > 0 and (not needsDuty(j.name) or duty[online[source].id]) then
            local paid = true
            if Config.SocietyPaysSalaries and jobDef(j.name) and jobDef(j.name).society then
                paid = changeSocietyMoney(j.name, -j.salary, 'salary ' .. source)
            end
            if paid then
                changeMoney(source, 'bank', j.salary, 'salary')
                SendChatMessage(source, ('Paycheck: %s on your bank (%s, %s).'):format(money(j.salary), j.label, j.gradeLabel))
            else
                SendChatMessage(source, ('No paycheck: the %s account is empty.'):format(j.label))
            end
        end
    end
    SetTimeout(math.max(1, Config.PaycheckMinutes) * 60000, payday)
end

-- ---------------------------------------------------------------- events

AddEventHandler('playerJoined', function(player)
    local id = steamId64(player.source)
    if not id then
        log('player', ('%s joined without a Steam id; no character'):format(player.name))
        return
    end
    online[player.source] = { id = id, name = player.name }
    local char, created = loadCharacter(player.source, player.name)
    if created then log('player', ('new character for %s (%s)'):format(player.name, id)) end
    TriggerEvent('orp:playerLoaded', player.source, copy(char), created == true)
end)

AddEventHandler('playerDropped', function(player)
    if online[player.source] then
        local id = online[player.source].id
        if duty[id] then
            duty[id] = nil
            local c = getCharacter(id)
            TriggerEvent('orp:dutyChanged', id, c and c.job.name, false)
        end
        TriggerEvent('orp:playerUnloaded', player.source, online[player.source].id)
        online[player.source] = nil
    end
end)

AddEventHandler('onResourceStart', function(resourceName)
    if resourceName ~= GetCurrentResourceName() then return end
    -- players who were already online when the resource (re)started
    for _, source in ipairs(GetPlayers()) do
        local p = GetPlayer(source)
        local id = steamId64(source)
        if p and id then
            online[source] = { id = id, name = p.name }
            loadCharacter(source, p.name)
        end
    end
    for name, def in pairs(Config.Jobs) do
        if def.duty then
            AddZone('duty_' .. name, def.duty.shape)
            local add = rawget(_G, 'AddInteraction')
            if add and def.duty.point then
                add('duty_' .. name, { pos = def.duty.point, radius = 2.5, text = 'Press {key} to go on or off duty', visibleTo = {} })
            end
        end
    end
    SetTimeout(math.max(1, Config.PaycheckMinutes) * 60000, payday)
    SetTimeout(500, refreshDutyPoints)
    log('core', ('started: %d jobs, paycheck every %d min'):format((function() local n = 0 for _ in pairs(Config.Jobs) do n = n + 1 end return n end)(), Config.PaycheckMinutes))
end)

-- --------------------------------------------------------------- exports
-- Other resources: exports['orp-core']:AddMoney(source, 'bank', 250, 'job payout')
-- A player is an online source number, or a SteamID64 string (also for offline players).

exports('GetCharacter', function(player) return copy(getCharacter(player)) end)
exports('LoadCharacter', function(player, name) return copy((loadCharacter(player, name))) end)
exports('UpdateCharacterInfo', function(player, info)
    -- orp-identity: name and date of birth
    local id = idOf(player)
    if not id or type(info) ~= 'table' then return false, 'bad arguments' end
    local ok = true
    UpdatePlayerData(id, CHAR_KEY, function(c)
        if c == nil then ok = false; return nil end
        for _, k in ipairs({ 'firstname', 'lastname', 'dob' }) do
            if info[k] ~= nil then c[k] = tostring(info[k]):sub(1, 64) end
        end
        if c.firstname and c.lastname then c.name = c.firstname .. ' ' .. c.lastname end
        return c
    end)
    return ok
end)
exports('ClearCharacterInfo', function(player)
    -- orp-identity reset: name and date of birth go, money and job stay
    local id = idOf(player)
    if not id then return false, 'unknown player' end
    local ok = true
    UpdatePlayerData(id, CHAR_KEY, function(c)
        if c == nil then ok = false; return nil end
        c.firstname, c.lastname, c.dob = nil, nil, nil
        return c
    end)
    return ok
end)
exports('DeleteCharacter', function(player)
    -- orp-identity (character deletion) and tests; nothing else should call this
    local id = idOf(player)
    if not id then return false, 'unknown player' end
    DeletePlayerData(id, CHAR_KEY)
    TriggerEvent('orp:characterDeleted', id)   -- other resources remove their own data for this player
    log('player', 'character deleted for ' .. id)
    return true
end)
exports('GetMoney', getMoney)
exports('AddMoney', addMoney)
exports('RemoveMoney', removeMoney)
exports('TransferMoney', transferMoney)
exports('MoveMoney', moveMoney)
exports('GetJob', function(player) return jobInfo(getCharacter(player)) end)
exports('SetJob', setJob)
exports('GetPlayersWithJob', playersWithJob)
exports('HasLicense', hasLicense)
exports('AddLicense', function(player, kind, by) return setLicense(player, kind, true, by) end)
exports('RemoveLicense', function(player, kind, by) return setLicense(player, kind, false, by) end)
exports('GetLicenses', function(player)
    local c, list = getCharacter(player), {}
    for kind in pairs(c and c.licenses or {}) do list[#list + 1] = { kind = kind, label = Config.Licenses[kind] or kind } end
    table.sort(list, function(a, b) return a.kind < b.kind end)
    return list
end)
exports('GetLicenseTypes', function() return copy(Config.Licenses) end)
exports('IsOnDuty', isOnDuty)
exports('SetDuty', setDuty)
exports('GetPlayersOnDuty', playersOnDuty)
exports('GetJobs', function() return copy(Config.Jobs) end)
exports('GetSocietyMoney', getSocietyMoney)
exports('AddSocietyMoney', function(job, amount, reason)
    local n, err = amountOf(amount)
    if not n then return false, err end
    return changeSocietyMoney(job, n, reason)
end)
exports('RemoveSocietyMoney', function(job, amount, reason)
    local n, err = amountOf(amount)
    if not n then return false, err end
    return changeSocietyMoney(job, -n, reason)
end)
exports('GetOnlinePlayers', function()
    local list = {}
    for source, o in pairs(online) do list[#list + 1] = { source = source, id = o.id, name = o.name } end
    return list
end)

-- -------------------------------------------------------------- commands

local function reply(source, text) SendChatMessage(source, text) end

local function notify(source, text, kind)
    if type(source) ~= 'number' or source <= 0 then return end
    local n = rawget(_G, 'Notify')
    if n then n(source, text, { type = kind or 'info' }) else SendChatMessage(source, text) end
end

exports('Notify', notify)

local function targetOf(arg)
    local t = tonumber(arg)
    if t and online[t] then return t end
    return nil
end

local function distance(a, b)
    local pa, pb = GetPlayer(a), GetPlayer(b)
    if not pa or not pb then return math.huge end
    local dx, dy, dz = pa.position.x - pb.position.x, pa.position.y - pb.position.y, pa.position.z - pb.position.z
    return math.sqrt(dx * dx + dy * dy + dz * dz)
end

RegisterCommand('money', function(source)
    local c = getCharacter(source)
    if not c then return reply(source, 'No character yet.') end
    reply(source, ('Cash %s · Bank %s · Black %s'):format(money(c.accounts.cash), money(c.accounts.bank), money(c.accounts.black)))
end, { help = 'Shows your cash, bank and black money' })

RegisterCommand('job', function(source)
    local j = jobInfo(getCharacter(source))
    reply(source, ('Job: %s, %s (salary %s)'):format(j.label, j.gradeLabel, money(j.salary)))
end, { help = 'Shows your job and grade' })

RegisterCommand('pay', function(source, args)
    local target, amount = targetOf(args[1]), args[2]
    if not target or target == source then return reply(source, 'Usage: /pay <player id> <amount>') end
    if distance(source, target) > Config.PayDistance then return reply(source, 'Too far away to hand over cash.') end
    local ok, err = transferMoney(source, target, 'cash', amount, 'pay')
    if not ok then return reply(source, 'Not paid: ' .. tostring(err)) end
    reply(source, ('You gave %s to %s.'):format(money(tonumber(amount)), online[target].name))
    reply(target, ('%s gave you %s.'):format(online[source].name, money(tonumber(amount))))
end, { help = 'Hands cash to a player next to you', params = { { name = 'id', help = 'player id' }, { name = 'amount', help = 'amount' } } })

RegisterCommand('setjob', function(source, args)
    local target = targetOf(args[1])
    if not target then return reply(source, 'Usage: /setjob <player id> <job> <grade>') end
    local ok, err = setJob(target, args[2], args[3], 'by admin ' .. tostring(source))
    reply(source, ok and 'Job set.' or ('Not set: ' .. tostring(err)))
    if ok then
        local j = jobInfo(getCharacter(target))
        reply(target, ('Your job is now %s, %s.'):format(j.label, j.gradeLabel))
    end
end, { ace = 'orp.admin', help = 'Sets a player\'s job', params = { { name = 'id' }, { name = 'job' }, { name = 'grade' } } })

RegisterCommand('givemoney', function(source, args)
    local target = targetOf(args[1])
    if not target then return reply(source, 'Usage: /givemoney <player id> <cash|bank|black> <amount>') end
    local ok, res = addMoney(target, args[2], args[3], 'by admin ' .. tostring(source))
    reply(source, ok and ('Done, new balance %s.'):format(money(res)) or ('Not done: ' .. tostring(res)))
end, { ace = 'orp.admin', help = 'Gives a player money', params = { { name = 'id' }, { name = 'account' }, { name = 'amount' } } })

RegisterCommand('removemoney', function(source, args)
    local target = targetOf(args[1])
    if not target then return reply(source, 'Usage: /removemoney <player id> <cash|bank|black> <amount>') end
    local ok, res = removeMoney(target, args[2], args[3], 'by admin ' .. tostring(source))
    reply(source, ok and ('Done, new balance %s.'):format(money(res)) or ('Not done: ' .. tostring(res)))
end, { ace = 'orp.admin', help = 'Takes money from a player', params = { { name = 'id' }, { name = 'account' }, { name = 'amount' } } })

local function toggleDuty(source)
    local c = getCharacter(source)
    local j = jobInfo(c)
    local def = jobDef(j.name)
    if not c or not def or not def.duty then return notify(source, 'Your job has no duty.', 'error') end
    if not Config.DutyAnywhere and not IsPlayerInZone(source, 'duty_' .. j.name) then
        return notify(source, ('Go on and off duty at the %s.'):format(def.duty.label), 'error')
    end
    local on = not isOnDuty(source)
    setDuty(source, on)
    notify(source, on and ('On duty: %s (%d on duty)'):format(def.label, #playersOnDuty(j.name)) or ('Off duty: ' .. def.label), on and 'success' or 'info')
end

RegisterCommand('duty', toggleDuty, { help = 'Goes on or off duty at your job\'s duty place' })

-- Press E at a duty place: only shown to members of that job
refreshDutyPoints = function()
    local set = rawget(_G, 'SetInteractionVisibleTo')
    if not set then return end
    for name, def in pairs(Config.Jobs) do
        if def.duty then set('duty_' .. name, playersWithJob(name)) end
    end
end

AddEventHandler('interactionPressed', function(player, id)
    if type(id) == 'string' and id:match('^duty_') then toggleDuty(player.source) end
end)
AddEventHandler('orp:jobChanged', function() SetTimeout(100, refreshDutyPoints) end)
AddEventHandler('orp:playerLoaded', function() SetTimeout(100, refreshDutyPoints) end)
AddEventHandler('playerDropped', function() SetTimeout(100, refreshDutyPoints) end)

AddEventHandler('zoneEnter', function(player, zone)
    local job = zone:match('^duty_(.+)$')
    if not job or not online[player.source] then return end
    local j = jobInfo(getCharacter(player.source))
    if j.name == job and not isOnDuty(player.source) then
        reply(player.source, ('[ffd200]%s[-]: /duty to go on duty'):format(jobDef(job).duty.label))
    end
end)

RegisterCommand('licenses', function(source)
    local c = getCharacter(source)
    local list = {}
    for kind in pairs(c and c.licenses or {}) do list[#list + 1] = Config.Licenses[kind] or kind end
    table.sort(list)
    reply(source, #list > 0 and ('Your licences: ' .. table.concat(list, ', ')) or 'You hold no licences.')
end, { help = 'Your licences' })

RegisterCommand('society', function(source, args)
    local job = args[1] or jobInfo(getCharacter(source)).name
    local mine = jobInfo(getCharacter(source))
    if not (IsPlayerAceAllowed(source, 'orp.admin') or (mine.name == job and mine.boss)) then
        return reply(source, 'Only the boss of that job can see its account.')
    end
    local balance, err = getSocietyMoney(job)
    reply(source, balance and ('%s account: %s'):format(job, money(balance)) or tostring(err))
end, { help = 'Shows your job\'s society account (bosses)', params = { { name = 'job', help = 'optional, admins only' } } })
