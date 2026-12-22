local core = exports['orp-core']
local lastGlobal = 0

local function reply(s, t) if type(s) == 'number' and s > 0 then SendChatMessage(s, t) end end
local function notify(s, t, kind)
    if type(s) ~= 'number' or s <= 0 then return end
    local n = rawget(_G, 'Notify')
    if n then n(s, t, { type = kind or 'info' }) else SendChatMessage(s, t) end
end
local function cur(n) return '$' .. tostring(math.floor(n)) end
local function log(message) TriggerEvent('orp:log', 'adverts', message, {}) end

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

local function clean(text)
    text = tostring(text or ''):gsub('%[%x%x%x%x%x%x%]', ''):gsub('%[%-%]', ''):gsub('%s+', ' ')
    return (text:gsub('^ ', ''):gsub(' $', ''))
end

local function blocked(text)
    local low = text:lower()
    for _, w in ipairs(Config.BlockedWords or {}) do
        if low:find(w:lower(), 1, true) then return w end
    end
    return nil
end

local function format(name, text)
    local f = Config.Format or '[Ad] {name}: {text}'
    return (f:gsub('{(%w+)}', function(k)
        if k == 'name' then return name elseif k == 'text' then return text end
        return '{' .. k .. '}'
    end))
end

local function cooldownLeft(key)
    local until_ = GetResourceKvp('cooldown:' .. key)
    local left = (tonumber(until_) or 0) - os.time()
    return left > 0 and left or 0
end

local function setCooldown(key)
    SetResourceKvp('cooldown:' .. key, os.time() + (Config.CooldownMinutes or 0) * 60)
end

local function bannedUntil(id)
    local b = GetPlayerData(id, 'adban')
    if b and b.untilTime and b.untilTime > os.time() then return b.untilTime end
    return nil
end

local function remember(name, text)
    UpdateResourceKvp('recent', function(list)
        list = list or {}
        table.insert(list, 1, { t = os.time(), name = name, text = text })
        while #list > math.max(1, Config.Recent or 5) do table.remove(list) end
        return list
    end)
end

local function check(source, text)
    local id = charId(source)
    if not id or not core:GetCharacter(source) then return nil, 'no character loaded' end
    local untilTime = bannedUntil(id)
    if untilTime then return nil, ('you may not place adverts until %s'):format(os.date('%d-%m %H:%M', untilTime)) end
    text = clean(text)
    if text == '' then return nil, 'write the advert after the command' end
    if #text > (Config.MaxLength or 150) then return nil, ('at most %d characters'):format(Config.MaxLength or 150) end
    local w = blocked(text)
    if w then return nil, ('"%s" is not allowed in adverts'):format(w) end
    local wait = (Config.GlobalCooldownSeconds or 0) - (os.time() - lastGlobal)
    if wait > 0 then return nil, ('another advert just ran; try again in %d second(s)'):format(wait) end
    return id, text
end

local function pay(from, price, reason)
    if price <= 0 then return true end
    local ok, err
    if from.job then
        ok, err = core:RemoveSocietyMoney(from.job, price, reason)
    else
        ok, err = core:RemoveMoney(from.source, 'bank', price, reason)
    end
    if not ok then return false, err or 'not enough money' end
    if Config.Society then core:AddSocietyMoney(Config.Society, price, reason) end
    return true
end

local function publish(source, text, asJob)
    local id, res = check(source, text)
    if not id then return false, res end
    text = res
    local name, key, from = nameOf(source), 'char:' .. id, { source = source }
    if asJob then
        local job = core:GetJob(source)
        local def = job and (core:GetJobs() or {})[job.name]
        if not job or not job.boss then return false, 'only the boss of a job places job adverts' end
        if not def or not def.society then return false, 'your job has no account' end
        name, key, from = job.label, 'job:' .. job.name, { job = job.name }
    end
    local wait = cooldownLeft(key)
    if wait > 0 then return false, ('next advert in %d minute(s)'):format(math.ceil(wait / 60)) end
    local price = Config.Price or 0
    local ok, err = pay(from, price, 'advert')
    if not ok then return false, err end
    setCooldown(key)
    lastGlobal = os.time()
    SendChatMessage(-1, format(name, text))
    remember(name, text)
    log(('%s placed an advert%s (%s): %s'):format(nameOf(source), asJob and (' for ' .. name) or '', cur(price), text))
    TriggerEvent('orp-adverts:placed', source, name, text)
    return true, price
end

RegisterCommand('ad', function(source, args)
    if type(source) ~= 'number' or source <= 0 then return end
    local ok, res = publish(source, table.concat(args or {}, ' '))
    if not ok then return notify(source, 'Advert: ' .. res, 'error') end
    if res > 0 then notify(source, ('Advert placed for %s.'):format(cur(res)), 'success') end
end, { help = 'Places a paid advert in the chat' })

RegisterCommand('jobad', function(source, args)
    if type(source) ~= 'number' or source <= 0 then return end
    local ok, res = publish(source, table.concat(args or {}, ' '), true)
    if not ok then return notify(source, 'Advert: ' .. res, 'error') end
    if res > 0 then notify(source, ('Job advert placed for %s from the job account.'):format(cur(res)), 'success') end
end, { help = 'Bosses: an advert for your job, paid from the job account' })

RegisterCommand('ads', function(source)
    local list = GetResourceKvp('recent') or {}
    if #list == 0 then return reply(source, 'No adverts yet.') end
    for _, a in ipairs(list) do reply(source, ('%s %s: %s'):format(os.date('%H:%M', a.t), a.name, a.text)) end
end, { help = 'The latest adverts' })

RegisterCommand('adban', function(source, args)
    args = args or {}
    if type(source) == 'number' and source > 0 and not IsPlayerAceAllowed(source, 'orp.admin') then return reply(source, 'Only for staff.') end
    local target, hours = sourceOf(args[1]), tonumber(args[2])
    local id = target and charId(target)
    if not id or not hours or hours <= 0 then return reply(source, '/adban <id> <hours>') end
    UpdatePlayerData(id, 'adban', function() return { untilTime = os.time() + math.floor(hours * 3600), by = steamId(source) } end)
    notify(target, ('You may not place adverts for %s hour(s).'):format(hours), 'error')
    log(('%s banned %s from adverts for %s hour(s)'):format(type(source) == 'number' and source > 0 and nameOf(source) or 'console', nameOf(target), hours))
    reply(source, ('%s may not place adverts for %s hour(s).'):format(nameOf(target), hours))
end, { help = 'Staff: no adverts for a player for some hours' })

RegisterCommand('adunban', function(source, args)
    args = args or {}
    if type(source) == 'number' and source > 0 and not IsPlayerAceAllowed(source, 'orp.admin') then return reply(source, 'Only for staff.') end
    local target = sourceOf(args[1])
    local id = target and charId(target)
    if not id then return reply(source, '/adunban <id>') end
    DeletePlayerData(id, 'adban')
    reply(source, ('%s may place adverts again.'):format(nameOf(target)))
end, { help = 'Staff: lifts an advert ban' })

AddEventHandler('orp:characterDeleted', function(id) DeletePlayerData(id, 'adban') end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    print(('adverts cost %s, %d min apart per character, %d s apart on the server'):format(cur(Config.Price or 0),
        Config.CooldownMinutes or 0, Config.GlobalCooldownSeconds or 0))
end)

exports('PlaceAdvert', function(player, text) return publish(player, text, false) end)
exports('PlaceJobAdvert', function(player, text) return publish(player, text, true) end)
exports('GetRecent', function() return GetResourceKvp('recent') or {} end)
exports('IsBanned', function(player)
    local id = charId(player)
    return id and bannedUntil(id) ~= nil or false
end)
