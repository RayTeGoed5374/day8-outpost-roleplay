local core = exports['orp-core']
local boards, active = {}, {}
local tokens = 0

local function reply(s, t) if type(s) == 'number' and s > 0 then SendChatMessage(s, t) end end
local function notify(s, t, kind)
    if type(s) ~= 'number' or s <= 0 then return end
    local n = rawget(_G, 'Notify')
    if n then n(s, t, { type = kind or 'info' }) else SendChatMessage(s, t) end
end
local function cur(n) return '$' .. tostring(math.floor(n)) end
local function log(message) TriggerEvent('orp:log', 'bounty', message, {}) end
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

local function today()
    local t = os.date('*t')
    local day = math.floor(os.time({ year = t.year, month = t.month, day = t.day, hour = 12 }) / 86400)
    if t.hour < (Config.ResetHour or 0) then day = day - 1 end
    return day
end

local function account() return Config.Account == 'cash' and 'cash' or 'bank' end

local function contractById(id)
    for _, c in ipairs(Config.Contracts or {}) do if c.id == id then return c end end
    return nil
end

local function killPay(class)
    if type(class) ~= 'string' then return nil end
    for _, line in ipairs(Config.PerKill or {}) do
        if class:find(line.match) then return line.pay or 0 end
    end
    return nil
end

local function stats(id)
    local d = GetPlayerData(id, 'bounty') or {}
    if d.day ~= today() then d.earned, d.kills, d.completed = 0, 0, 0 end
    return d
end

local function capLeft(id)
    local cap = Config.DailyCap or 0
    if cap <= 0 then return nil end
    return math.max(0, cap - (stats(id).earned or 0))
end

local function credit(source, id, amount, kill, completed, reason)
    local day, cap, paid = today(), Config.DailyCap or 0, 0
    UpdatePlayerData(id, 'bounty', function(d)
        d = d or {}
        if d.day ~= day then d.day, d.earned, d.kills, d.completed = day, 0, 0, 0 end
        paid = math.max(0, math.floor(amount or 0))
        if cap > 0 then paid = math.min(paid, math.max(0, cap - d.earned)) end
        d.earned = d.earned + paid
        d.kills = d.kills + (kill and 1 or 0)
        d.completed = d.completed + (completed and 1 or 0)
        d.total = (d.total or 0) + paid
        return d
    end)
    if paid > 0 then core:AddMoney(source, account(), paid, reason) end
    return paid
end

local function setCooldown(id)
    local minutes = Config.CooldownMinutes or 0
    UpdatePlayerData(id, 'bounty', function(d)
        d = d or {}
        d.cooldownUntil = os.time() + minutes * 60
        return d
    end)
end

local function cooldownLeft(id)
    local d = GetPlayerData(id, 'bounty')
    local left = d and d.cooldownUntil and (d.cooldownUntil - os.time()) or 0
    return left > 0 and left or 0
end

local function finish(source, why)
    local a = active[source]
    if not a then return end
    active[source] = nil
    setCooldown(a.char)
    log(('%s: contract %s %s at %d/%d kills'):format(nameOf(source), a.contract.id, why, a.kills, a.contract.kills))
end

local function minutesLeft(a) return math.max(0, math.ceil((a.deadline - os.time()) / 60)) end

local function atBoard(source)
    for id in pairs(boards) do
        if IsPlayerInZone(source, 'bounty_' .. id) then return boards[id] end
    end
    return nil
end

local function showBoard(source, board)
    reply(source, ('%s, pay per kill while a contract runs, into your %s:'):format(board.label, account()))
    for _, c in ipairs(Config.Contracts or {}) do
        reply(source, ('  %s: %s, %d %skills in %d min, reward %s  (/bounty take %s)'):format(c.id, c.label, c.kills,
            c.match and (c.match .. ' ') or '', c.minutes, cur(c.reward or 0), c.id))
    end
    local id, left = charId(source), nil
    if id then left = capLeft(id) end
    if left then reply(source, ('You can still earn %s today.'):format(cur(left))) end
end

local function take(source, contractId)
    local id = charId(source)
    if not id or not core:GetCharacter(source) then return false, 'no character loaded' end
    if active[source] then return false, 'you already have a contract (/bounty status)' end
    local board = atBoard(source)
    if not board then return false, 'take a contract at a bounty board' end
    local c = contractById(contractId)
    if not c then return false, 'no such contract' end
    local wait = cooldownLeft(id)
    if wait > 0 then return false, ('next contract in %d minute(s)'):format(math.ceil(wait / 60)) end
    local left = capLeft(id)
    if left and left <= 0 then return false, 'you reached the daily bounty cap' end
    tokens = tokens + 1
    local token = tokens
    active[source] = { char = id, contract = c, kills = 0, deadline = os.time() + c.minutes * 60, token = token, board = board.id }
    SetTimeout(c.minutes * 60 * 1000, function()
        local a = active[source]
        if a and a.token == token then
            notify(source, ('Bounty failed: %s ran out of time at %d/%d.'):format(c.label, a.kills, c.kills), 'error')
            finish(source, 'failed')
        end
    end)
    log(('%s took contract %s at %s'):format(nameOf(source), c.id, board.id))
    return true, c
end

AddEventHandler('entityKilled', function(victim, killer)
    if type(victim) ~= 'table' or type(killer) ~= 'table' or not killer.isPlayer or victim.isPlayer then return end
    local source = killer.source
    local a = type(source) == 'number' and active[source]
    if not a then return end
    if charId(source) ~= a.char then return finish(source, 'dropped') end
    if os.time() > a.deadline then
        notify(source, 'Bounty failed: out of time.', 'error')
        return finish(source, 'failed')
    end
    local pay = killPay(victim.class)
    if not pay then return end
    if a.contract.match and not tostring(victim.class):find(a.contract.match) then return end
    local maxd = Config.MaxKillDistance or 0
    if maxd > 0 and killer.x and victim.x then
        local dx, dy, dz = killer.x - victim.x, (killer.y or 0) - (victim.y or 0), killer.z - victim.z
        if dx * dx + dy * dy + dz * dz > maxd * maxd then return end
    end
    a.kills = a.kills + 1
    local paid = credit(source, a.char, pay, true, false, 'bounty kill')
    if a.kills >= a.contract.kills then
        local reward = credit(source, a.char, a.contract.reward or 0, false, true, 'bounty ' .. a.contract.id)
        notify(source, ('Bounty done: %s. Reward %s.'):format(a.contract.label, cur(reward)), 'success')
        if reward < (a.contract.reward or 0) then reply(source, 'Part of the reward was over your daily bounty cap.') end
        TriggerEvent('orp-bounty:completed', source, a.contract.id, a.kills)
        return finish(source, 'completed')
    end
    notify(source, ('Bounty %d/%d (+%s), %d min left'):format(a.kills, a.contract.kills, cur(paid), minutesLeft(a)))
end)

RegisterCommand('bounty', function(source, args)
    args = args or {}
    if type(source) ~= 'number' or source <= 0 then return end
    local sub = args[1]
    if sub == 'take' then
        local ok, res = take(source, args[2])
        if not ok then return notify(source, 'Bounty: ' .. res, 'error') end
        return notify(source, ('Contract %s: %d kills in %d minutes, reward %s.'):format(res.label, res.kills, res.minutes, cur(res.reward or 0)), 'success')
    elseif sub == 'cancel' then
        if not active[source] then return reply(source, 'You have no contract.') end
        notify(source, 'Contract cancelled.')
        return finish(source, 'cancelled')
    elseif sub == 'status' or (sub == nil and not atBoard(source)) then
        local a = active[source]
        local id = charId(source)
        local s = id and stats(id) or {}
        if a then
            reply(source, ('%s: %d/%d kills, %d min left, reward %s'):format(a.contract.label, a.kills, a.contract.kills, minutesLeft(a), cur(a.contract.reward or 0)))
        else
            local wait = id and cooldownLeft(id) or 0
            reply(source, wait > 0 and ('No contract; next one in %d minute(s).'):format(math.ceil(wait / 60)) or 'No contract. Find a bounty board.')
        end
        return reply(source, ('Today: %d kills, %d contract(s), earned %s.'):format(s.kills or 0, s.completed or 0, cur(s.earned or 0)))
    end
    local board = atBoard(source)
    if board then return showBoard(source, board) end
    reply(source, '/bounty, /bounty take <contract>, /bounty status, /bounty cancel')
end, { help = 'Bounty contracts on zombies' })

AddEventHandler('interactionPressed', function(player, id)
    local boardId = type(id) == 'string' and id:match('^bounty_(.+)$')
    if boardId and boards[boardId] then showBoard(player.source, boards[boardId]) end
end)

local function setup(b)
    boards[b.id] = b
    AddZone('bounty_' .. b.id, { type = 'sphere', center = b.pos, radius = 6 })
    local add, mk, bl = native('AddInteraction'), native('AddMarker'), native('AddBlip')
    if add then add('bounty_' .. b.id, { pos = b.pos, radius = 2.5, text = ('Press {key} for contracts at %s'):format(b.label) }) end
    if mk then mk('bounty_' .. b.id, { pos = { x = b.pos.x, y = b.pos.y - 0.95, z = b.pos.z }, type = 'cylinder', color = { r = 227, g = 84, b = 26, a = 90 } }) end
    if bl and Config.Blips ~= false then
        local ok, err = pcall(bl, 'bounty_' .. b.id, { pos = b.pos, icon = Config.BlipIcon or 'ui_game_symbol_map_trader', label = b.label })
        if not ok then print(('blip %s: %s'):format(b.id, tostring(err))) end
    end
end

local function remove(id)
    for _, f in ipairs({ native('RemoveInteraction'), native('RemoveMarker'), native('RemoveBlip'), native('RemoveZone') }) do
        pcall(f, 'bounty_' .. id)
    end
    boards[id] = nil
end

local function save()
    local list = {}
    for _, b in pairs(boards) do if not b.fromConfig then list[#list + 1] = b end end
    SetResourceKvp('boards', list)
end

RegisterCommand('bountyboard', function(source, args)
    args = args or {}
    if type(source) == 'number' and source > 0 and not IsPlayerAceAllowed(source, 'orp.admin') then return reply(source, 'Only for staff.') end
    local sub = args[1]
    if sub == 'add' then
        local id = args[2] and args[2]:lower():gsub('[^%w_]', '')
        local p = GetPlayer(source)
        if not id or id == '' or not p then return reply(source, '/bountyboard add <id> [label]') end
        if boards[id] and boards[id].fromConfig then return reply(source, 'That id is in config.lua') end
        if boards[id] then remove(id) end
        local b = { id = id, label = #args > 2 and table.concat(args, ' ', 3) or 'Bounty board',
                    pos = { x = math.floor(p.position.x * 10 + 0.5) / 10, y = math.floor(p.position.y * 10 + 0.5) / 10, z = math.floor(p.position.z * 10 + 0.5) / 10 } }
        setup(b)
        save()
        log(('%s put bounty board %s at %.0f %.0f %.0f'):format(nameOf(source), id, b.pos.x, b.pos.y, b.pos.z))
        return reply(source, ('%s is here.'):format(b.label))
    elseif sub == 'remove' then
        local b = args[2] and boards[args[2]]
        if not b then return reply(source, '/bountyboard remove <id>') end
        if b.fromConfig then return reply(source, 'That board is in config.lua') end
        remove(b.id)
        save()
        return reply(source, 'Removed ' .. b.label)
    elseif sub == 'list' then
        local any = false
        for _, b in pairs(boards) do any = true; reply(source, ('%s (%s) at %.0f %.0f %.0f'):format(b.label, b.id, b.pos.x, b.pos.y, b.pos.z)) end
        if not any then reply(source, 'No bounty boards.') end
        return
    end
    reply(source, '/bountyboard add <id> [label], /bountyboard remove <id>, /bountyboard list')
end, { help = 'Staff: place bounty boards' })

AddEventHandler('playerDropped', function(player)
    if active[player.source] then finish(player.source, 'dropped') end
end)

AddEventHandler('orp:characterDeleted', function(id) DeletePlayerData(id, 'bounty') end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    for _, b in ipairs(Config.Boards or {}) do b.fromConfig = true; setup(b) end
    for _, b in ipairs(GetResourceKvp('boards') or {}) do if not boards[b.id] then setup(b) end end
    local n = 0
    for _ in pairs(boards) do n = n + 1 end
    print(('%d bounty board(s), %d contract(s), daily cap %s'):format(n, #(Config.Contracts or {}),
        (Config.DailyCap or 0) > 0 and cur(Config.DailyCap) or 'none'))
end)

exports('GetContracts', function() return Config.Contracts or {} end)
exports('GetBoards', function() return boards end)
exports('GetActive', function(player)
    local a = active[player]
    if not a then return nil end
    return { contract = a.contract.id, kills = a.kills, needed = a.contract.kills, minutesLeft = minutesLeft(a) }
end)
exports('GetEarnedToday', function(player)
    local id = charId(player)
    return id and (stats(id).earned or 0) or 0
end)
exports('TakeContract', take)
