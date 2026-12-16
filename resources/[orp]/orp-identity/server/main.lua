local core = exports['orp-core']

local function log(message) print(message); TriggerEvent('orp:log', 'player', message, {}) end
local function reply(source, text) SendChatMessage(source, text) end

local function idOf(player)
    if type(player) == 'string' and (player:match('^%d+$') or player:match('^%d+#%d+$')) then return player end
    if type(player) ~= 'number' then return nil end
    local byChar = rawget(_G, 'GetPlayerCharacterId')
    if byChar then return byChar(player) end
    local s = GetPlayerSteamId(player)
    return s and (s:gsub('^Steam_', '')) or nil
end

local function properCase(s)
    s = s:lower()
    return (s:gsub("(%a)([%w]*)", function(first, rest) return first:upper() .. rest end))
end

local function checkName(s, what)
    if type(s) ~= 'string' then return nil, what .. ' is missing' end
    if #s < Config.MinNameLength or #s > Config.MaxNameLength then
        return nil, ('%s must be %d to %d letters'):format(what, Config.MinNameLength, Config.MaxNameLength)
    end
    if not s:match("^%a[%a'%-]*%a$") then return nil, what .. ' may only use letters, - and \'' end
    return properCase(s)
end

local DAYS = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 }

local function checkDob(s)
    local y, m, d = tostring(s or ''):match('^(%d%d%d%d)%-(%d%d)%-(%d%d)$')
    y, m, d = tonumber(y), tonumber(m), tonumber(d)
    if not y then return nil, 'date of birth must be YYYY-MM-DD, for example 1990-04-12' end
    local leap = (y % 4 == 0 and y % 100 ~= 0) or y % 400 == 0
    local maxDay = (m == 2 and leap) and 29 or DAYS[m]
    if m < 1 or m > 12 or d < 1 or d > maxDay then return nil, 'that date does not exist' end
    local now = os.date('*t')
    local age = now.year - y - ((now.month < m or (now.month == m and now.day < d)) and 1 or 0)
    if age < Config.MinAge or age > Config.MaxAge then
        return nil, ('age must be %d to %d (that date gives %d)'):format(Config.MinAge, Config.MaxAge, age)
    end
    return ('%04d-%02d-%02d'):format(y, m, d), age
end

local function isRegistered(player)
    local c = core:GetCharacter(player)
    return c ~= nil and c.firstname ~= nil and c.lastname ~= nil and c.dob ~= nil
end

local function register(player, first, last, dob)
    local id = idOf(player)
    if not id then return false, 'unknown player' end
    if not core:GetCharacter(id) then return false, 'no character yet' end
    if isRegistered(id) then return false, 'this character is already registered' end
    local f, e1 = checkName(first, 'first name'); if not f then return false, e1 end
    local l, e2 = checkName(last, 'last name'); if not l then return false, e2 end
    local born, e3 = checkDob(dob); if not born then return false, e3 end
    local full = f .. ' ' .. l
    if Config.UniqueNames then
        local key, taken = full:lower(), false
        UpdateResourceKvp('names', function(names)
            names = names or {}
            if names[key] and names[key] ~= id then taken = true; return names end
            names[key] = id
            return names
        end)
        if taken then return false, full .. ' is already taken on this server' end
    end
    core:UpdateCharacterInfo(id, { firstname = f, lastname = l, dob = born })
    TriggerEvent('orp:identityRegistered', type(player) == 'number' and player or id, full, born)
    log(('%s registered as %s (born %s)'):format(id, full, born))
    return true, full
end

local function reset(player)
    local id = idOf(player)
    if not id then return false, 'unknown player' end
    local c = core:GetCharacter(id)
    if not c then return false, 'no character' end
    if c.firstname and c.lastname then
        local key = (c.firstname .. ' ' .. c.lastname):lower()
        UpdateResourceKvp('names', function(names)
            names = names or {}
            if names[key] == id then names[key] = nil end
            return names
        end)
    end
    core:ClearCharacterInfo(id)
    log(('identity of %s reset'):format(id))
    return true
end

local function screenPayload(src)
    local c = core:GetCharacter(src)
    local slots = {}
    if c and c.firstname then
        local j = core:GetJob(src)
        slots[1] = { slot = 1, name = c.firstname .. ' ' .. c.lastname, job = j.label,
            grade = (j.gradeLabel ~= '' and j.gradeLabel ~= j.label) and j.gradeLabel or nil,
            cash = core:GetMoney(src, 'cash'), bank = core:GetMoney(src, 'bank') }
    end
    return {
        server = GetConvar('sv_hostname', 'Outpost Roleplay'),
        maxSlots = 1, slots = slots, options = Config.Appearance,
        rules = { nameMin = Config.MinNameLength, nameMax = Config.MaxNameLength, minAge = Config.MinAge, maxAge = Config.MaxAge, year = os.date('*t').year },
        create = (not (c and c.firstname)) and 1 or nil,
    }
end

local function openScreen(src)
    if not Config.UseScreen or not core:GetCharacter(src) then return end
    local p = GetPlayer(src)
    if not p or (p.entityId or -1) < 0 then return end
    TriggerClientEvent('orp-identity:open', src, screenPayload(src))
end

local function pick(list, value, fallback)
    for _, v in ipairs(list or {}) do
        if (type(v) == 'table' and v.id or v) == value then return value end
    end
    return fallback
end

local function cleanLook(d)
    local a, o = type(d.appearance) == 'table' and d.appearance or {}, Config.Appearance
    local function shape(v) v = tonumber(v) or 0 return math.max(-100, math.min(100, math.floor(v))) end
    local b, cl = type(d.body) == 'table' and d.body or {}, type(d.clothing) == 'table' and d.clothing or {}
    local male = d.male ~= false
    return {
        male = male,
        appearance = {
            race = pick(o.races, a.race, o.races[1].id), variant = pick(o.variants, tonumber(a.variant), 1),
            eyeColor = pick(o.eyeColors, a.eyeColor, o.eyeColors[1].id), hair = pick(o.hair, a.hair, o.hair[1].id),
            hairColor = pick(o.hairColors, a.hairColor, o.hairColors[1].id),
            mustache = male and pick(o.mustache, tonumber(a.mustache), 0) or 0,
            chops = male and pick(o.chops, tonumber(a.chops), 0) or 0,
            beard = male and pick(o.beard, tonumber(a.beard), 0) or 0,
        },
        body = { weight = shape(b.weight), height = shape(b.height), muscle = shape(b.muscle) },
        clothing = {
            body = pick(o.outfits and o.outfits.body, cl.body, ''), hands = pick(o.outfits and o.outfits.hands, cl.hands, ''),
            feet = pick(o.outfits and o.outfits.feet, cl.feet, ''),
        },
    }
end

RegisterNetEvent('orp-identity:ready', function()
    local src = source
    if not isRegistered(src) then openScreen(src) end
end)

RegisterNetEvent('orp-identity:create', function(data)
    local src = source
    if type(data) ~= 'table' then return end
    local ok, res = register(src, data.firstname, data.lastname, data.dob)
    if not ok then
        local msg = tostring(res)
        local field = (msg:find('date') or msg:find('age')) and 'dob' or 'name'
        return TriggerClientEvent('orp-identity:result', src, { ok = false, field = field, error = res })
    end
    SetPlayerData(src, 'look', cleanLook(data))
    TriggerClientEvent('orp-identity:result', src, { ok = true, name = res })
    SendChatMessage(src, ('You are now [ffffff]%s[-]. Welcome to the city.'):format(res))
end)

local function remind(source)
    reply(source, '[ff8800]Welcome![-] Register your character: [ffffff]/register <first name> <last name> <YYYY-MM-DD>[-]')
    reply(source, 'Example: /register Mia Kowalski 1990-04-12')
end

RegisterCommand('register', function(source, args)
    local ok, res = register(source, args[1], args[2], args[3])
    if ok then
        reply(source, ('You are now [ffffff]%s[-]. Welcome to the city.'):format(res))
    else
        reply(source, 'Not registered: ' .. tostring(res))
        if not isRegistered(source) then remind(source) end
    end
end, { help = 'Registers your character', params = { { name = 'first' }, { name = 'last' }, { name = 'dob', help = 'YYYY-MM-DD' } } })

RegisterCommand('id', function(source)
    local c = core:GetCharacter(source)
    if not c or not c.firstname then return remind(source) end
    local _, age = checkDob(c.dob)
    reply(source, ('%s %s, born %s%s'):format(c.firstname, c.lastname, c.dob, age and (' (' .. age .. ')') or ''))
end, { help = 'Shows your character\'s identity' })

RegisterCommand('resetidentity', function(source, args)
    local target = tonumber(args[1])
    if not target or not GetPlayer(target) then return reply(source, 'Usage: /resetidentity <player id>') end
    local ok, err = reset(target)
    reply(source, ok and 'Identity reset; the player registers again.' or ('Not reset: ' .. tostring(err)))
    if ok then remind(target) end
end, { ace = 'orp.admin', help = 'Lets a player register their character again', params = { { name = 'id' } } })

local function reminderLoop()
    for _, s in ipairs(GetPlayers()) do
        if core:GetCharacter(s) and not isRegistered(s) and not Config.UseScreen then remind(s) end
    end
    SetTimeout(math.max(1, Config.ReminderMinutes) * 60000, reminderLoop)
end

AddEventHandler('playerSpawned', function(player)
    if core:GetCharacter(player.source) and not isRegistered(player.source) then
        if Config.UseScreen then openScreen(player.source) else remind(player.source) end
    end
end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    SetTimeout(math.max(1, Config.ReminderMinutes) * 60000, reminderLoop)
end)

exports('IsRegistered', isRegistered)
exports('OpenScreen', openScreen)
exports('GetLook', function(player) return GetPlayerData(idOf(player), 'look') end)
exports('Register', register)
exports('ResetIdentity', reset)
exports('CheckName', function(s) return checkName(s, 'name') end)
exports('CheckDateOfBirth', checkDob)
