local core = exports['orp-core']
local players = {}
local ownDamage = {}
local NAME = GetCurrentResourceName()

local function native(name) return rawget(_G, name) end

local function call(name, ...)
    local fn = native(name)
    if not fn then return false end
    local ok, a, b = pcall(fn, ...)
    if not ok then print(('%s: %s'):format(name, tostring(a))) return false end
    return a, b
end

local function log(message) TriggerEvent('orp:log', 'health', message, {}) end

local function notify(src, text, kind)
    if not call('Notify', src, text, { type = kind or 'info', seconds = 6 }) then SendChatMessage(src, text) end
end

local function charId(src)
    local byChar = native('GetPlayerCharacterId')
    if byChar then return byChar(src) end
    local s = GetPlayerSteamId(src)
    return s and (s:gsub('^Steam_', '')) or nil
end

local function def(name) return Config.Conditions[name] end

local function voice(src, sound)
    if type(sound) ~= 'string' then return nil end
    local p = players[src]
    if p and p.female then return (sound:gsub('^player1', 'player2')) end
    return sound
end

local function statId(name, stat) return ('%s:%s:%s'):format(NAME, name, stat) end

local function inList(list, value)
    for _, v in ipairs(list or {}) do if v == value then return true end end
    return false
end

local function startsWithAny(text, list)
    if type(text) ~= 'string' then return false end
    for _, p in ipairs(list or {}) do if text:sub(1, #p) == p then return true end end
    return false
end

local function statsOf(name, c)
    local d = def(name)
    if name == 'infection' then
        local s = math.max(0, 1 - (d.staminaPerStage or 0) * (c.stage or 1))
        return { stamina = s }
    end
    if c.treated and d.treatedStats then return d.treatedStats end
    return d.stats or {}
end

local function screenOf(name, c)
    local d = def(name)
    if not d.screen then return nil, 0 end
    if name == 'infection' then return d.screen, math.min(1, (d.strengthPerStage or 0.15) * (c.stage or 1)) end
    if c.treated and d.treatedScreen ~= nil then return d.screen, d.treatedScreen end
    return d.screen, d.strength or 0.5
end

local function applyLasting(src, name, c)
    local d = def(name)
    local applied = c.applied or {}
    for stat in pairs(applied.stats or {}) do call('ClearPlayerStatModifier', src, statId(name, stat)) end
    local stats = {}
    for stat, mult in pairs(statsOf(name, c)) do
        if mult ~= 1 then
            call('SetPlayerStatModifier', src, statId(name, stat), stat, mult)
            stats[stat] = true
        end
    end
    local screen, strength = screenOf(name, c)
    if screen and strength > 0 then call('PlayPlayerScreenEffect', src, screen, strength, 0, 2)
    elseif applied.screen then call('StopPlayerScreenEffect', src, applied.screen, 2) end
    if d.loopSound and not applied.loop then call('PlayPlayerSound', src, d.loopSound, { loop = true }) end
    c.applied = { stats = stats, screen = screen, loop = d.loopSound }
end

local function clearLasting(src, name, c)
    local applied = c.applied or {}
    for stat in pairs(applied.stats or {}) do call('ClearPlayerStatModifier', src, statId(name, stat)) end
    if applied.screen then
        local still = false
        for other, oc in pairs(players[src] and players[src].c or {}) do
            if other ~= name and oc.applied and oc.applied.screen == applied.screen then still = true end
        end
        if not still then call('StopPlayerScreenEffect', src, applied.screen, 2) end
    end
    if applied.loop then call('StopPlayerSound', src, applied.loop) end
    c.applied = nil
end

local function snapshot(p)
    local out = {}
    for name, c in pairs(p.c) do
        out[name] = { stage = c.stage, left = c.left, treated = c.treated, pausedUntil = c.pausedUntil and math.max(0, c.pausedUntil - os.time()) or nil, curing = c.curing and math.max(0, c.curing - os.time()) or nil }
    end
    return out
end

local function save(src)
    local p = players[src]
    if p and p.id then SetPlayerData(p.id, 'conditions', snapshot(p)) end
end

local function publish(src)
    local p = players[src]
    if not p then return end
    local list = {}
    for name, c in pairs(p.c) do
        local d = def(name)
        list[#list + 1] = {
            name = name, label = d.label, kind = d.kind, icon = d.icon, stage = c.stage,
            maxStage = d.maxStage, left = c.left and c.left > 0 and math.floor(c.left) or nil, treated = c.treated == true,
        }
    end
    table.sort(list, function(a, b) return a.label < b.label end)
    TriggerClientEvent('orp-health:status', src, list)
end

local function hurt(src, amount, kind)
    amount = math.floor(amount or 0)
    if amount < 1 then return end
    ownDamage[src] = { until_ = os.clock() + 3, kind = kind or 'bloodLoss' }
    call('DamagePlayer', src, amount, kind or 'bloodLoss')
end

local function remove(src, name, why)
    local p = players[src]
    local c = p and p.c[name]
    if not c then return false end
    clearLasting(src, name, c)
    p.c[name] = nil
    save(src)
    publish(src)
    if why then notify(src, ('%s: %s'):format(def(name).label, why), 'success') end
    TriggerEvent('orp-health:changed', src, name, false)
    return true
end

local function add(src, name, opts)
    local d = def(name)
    local p = players[src]
    if not d or not p then return false, 'unknown condition or player' end
    opts = opts or {}
    local c = p.c[name]
    if c then
        if name == 'infection' then return true, 'already infected' end
        if d.seconds and d.seconds > 0 then c.left = math.max(c.left or 0, d.seconds) end
        if name == 'sprain' and opts.worse and def('fracture') then remove(src, 'sprain') return add(src, 'fracture') end
        save(src)
        publish(src)
        return true
    end
    if name == 'sprain' and p.c.fracture then return true, 'already broken' end
    if name == 'fracture' and p.c.sprain then remove(src, 'sprain') end
    c = { stage = name == 'infection' and 1 or nil, since = os.time(), left = (d.seconds or 0) > 0 and d.seconds or nil }
    if opts.restore then
        for k, v in pairs(opts.restore) do c[k] = v end
        if c.pausedUntil then c.pausedUntil = os.time() + c.pausedUntil end
        if c.curing then c.curing = os.time() + c.curing end
    end
    if name == 'infection' then c.nextStage = os.time() + (d.stageSeconds or 600) end
    p.c[name] = c
    applyLasting(src, name, c)
    if not opts.restore then
        if name == 'fracture' then call('RagdollPlayer', src, d.fallSeconds or 1.5) end
        if name == 'concussion' then call('RagdollPlayer', src, d.dizzySeconds or 2) end
        local pain = voice(src, d.painSound or 'player1painlg')
        if pain then call('PlayPlayerSound', src, pain, { nearby = true }) end
        notify(src, d.label, 'error')
        log(('%s: %s'):format(tostring(p.id), name))
        save(src)
    end
    publish(src)
    TriggerEvent('orp-health:changed', src, name, true)
    return true
end

local function stage(src, c, to)
    local d = def('infection')
    to = math.max(0, math.min(d.maxStage or 4, to))
    if to == 0 then return remove(src, 'infection', 'cured') end
    if to == c.stage then return end
    local worse = to > c.stage
    c.stage = to
    c.nextStage = os.time() + (d.stageSeconds or 600)
    applyLasting(src, 'infection', c)
    save(src)
    publish(src)
    if worse then notify(src, ('Infection: stage %d'):format(to), 'error') end
end

local function treat(src, name, item)
    local p = players[src]
    local c = p and p.c[name]
    local d = def(name)
    if not c or not d or not inList(d.cures, item) then return false end
    if name == 'bleeding' or name == 'dysentery' or name == 'foodPoisoning' then
        remove(src, name, 'treated')
    elseif name == 'sprain' then
        if c.treated then return false end
        c.treated = true
        c.left = math.max(10, (c.left or d.seconds or 300) * (d.treatedSeconds or 0.5))
        applyLasting(src, name, c)
        notify(src, 'Sprained leg: splinted', 'success')
    elseif name == 'fracture' then
        local seconds = item == 'medicalPlasterCast' and (d.castSeconds or d.healSeconds) or d.healSeconds
        if c.treated and item ~= 'medicalPlasterCast' then return false end
        c.treated = true
        c.left = math.min(c.left and c.left > 0 and c.left or math.huge, seconds or 900)
        applyLasting(src, name, c)
        notify(src, item == 'medicalPlasterCast' and 'Broken leg: in a cast' or 'Broken leg: splinted', 'success')
    elseif name == 'concussion' then
        if c.treated then return false end
        c.treated = true
        applyLasting(src, name, c)
        notify(src, 'Concussion: the painkillers help', 'success')
    elseif name == 'infection' then
        if item == 'drugAntibiotics' then
            c.curing = os.time() + (d.cureSeconds or 120)
            c.treated = true
            notify(src, 'Infection: the antibiotics start to work', 'success')
        else
            c.pausedUntil = os.time() + (d.herbalPauseSeconds or 600)
            c.treated = true
            notify(src, 'Infection: the herbal antibiotics slow it down', 'success')
            stage(src, c, c.stage - 1)
            if not p.c.infection then return true end
        end
    else
        return false
    end
    if p.c[name] then save(src) publish(src) end
    log(('%s: %s treated with %s'):format(tostring(p.id), name, item))
    return true
end

local function treatWithItem(src, item)
    local p = players[src]
    if not p then return false end
    local done = false
    for name in pairs(p.c) do
        if treat(src, name, item) then done = true end
    end
    return done
end

local function catch(src, name, chance)
    if chance and math.random() > chance then return false end
    return add(src, name)
end

local function onHit(src, hit)
    local p = players[src]
    if not p or type(hit) ~= 'table' then return end
    local own = ownDamage[src]
    if own and os.clock() < own.until_ and hit.type == own.kind then return end
    local amount, kind, part = tonumber(hit.amount) or 0, hit.type, tostring(hit.bodyPart or '')
    local causes = Config.Causes
    local legs = part:find('Leg') ~= nil or part:find('leg') ~= nil or part:find('Foot') ~= nil
    local head = part:find('Head') ~= nil or part:find('head') ~= nil
    local b = causes.bleeding
    if b and inList(b.types, kind) and amount >= (b.minDamage or 0) then
        catch(src, 'bleeding', hit.critical and b.critical or b.chance)
    end
    local f = causes.fall
    if f and kind == 'falling' and amount >= (f.minDamage or 0) then
        if amount >= (f.breakDamage or math.huge) and math.random() <= (f.breakChance or 0) then add(src, 'fracture')
        else catch(src, 'sprain', f.chance) end
    end
    local l = causes.legHit
    if l and legs and inList(l.types, kind) and amount >= (l.minDamage or 0) then catch(src, 'fracture', l.chance) end
    local h = causes.headHit
    if h and head and inList(h.types, kind) and (amount >= (h.minDamage or 0) or hit.critical) then
        catch(src, 'concussion', hit.critical and h.critical or h.chance)
    end
    local i = causes.infection
    if i and not hit.attackerIsPlayer and startsWithAny(hit.attackerClass, i.attackers) then
        catch(src, 'infection', hit.critical and i.critical or i.chance)
    end
end

local function tickOne(src, name, c, dt, now)
    local d = def(name)
    if c.left then
        c.left = c.left - dt
        if c.left <= 0 then remove(src, name, 'gone') return end
    end
    if name == 'infection' then
        if c.curing and now >= c.curing then remove(src, name, 'cured') return end
        if not c.curing and now >= (c.nextStage or now) and not (c.pausedUntil and now < c.pausedUntil) then
            if c.stage < (d.maxStage or 4) then stage(src, c, c.stage + 1) else c.nextStage = now + (d.stageSeconds or 600) end
        end
        if c.stage >= (d.damageFromStage or 99) then
            c.acc = (c.acc or 0) + dt
            if c.acc >= (d.damageEvery or 8) then c.acc = 0 hurt(src, d.damage or 1, 'disease') end
        end
        if d.coughChance and math.random() < d.coughChance * c.stage / 2 then call('PlayPlayerSound', src, voice(src, d.coughSound), { nearby = true }) end
    end
    if name == 'bleeding' then
        c.acc = (c.acc or 0) + dt
        if c.acc >= (d.damageEvery or 4) then c.acc = 0 hurt(src, d.damage or 1, 'bloodLoss') end
    end
    if d.painChance and math.random() < d.painChance then call('PlayPlayerSound', src, voice(src, d.painSound), { nearby = true }) end
    if name == 'fracture' and not c.treated and d.fallChance and math.random() < d.fallChance then call('RagdollPlayer', src, d.fallSeconds or 1.5) end
    if name == 'concussion' and not c.treated and d.dizzyChance and math.random() < d.dizzyChance then call('RagdollPlayer', src, d.dizzySeconds or 2) end
    if d.vomitChance and math.random() < d.vomitChance then
        call('PlayPlayerSound', src, voice(src, d.vomitSound), { nearby = true })
        hurt(src, d.vomitDamage or 0, 'toxic')
    end
end

local function tickPlayer(src, p, dt)
    local now = os.time()
    local names = {}
    for name in pairs(p.c) do names[#names + 1] = name end
    for _, name in ipairs(names) do
        local c = p.c[name]
        if c then tickOne(src, name, c, dt, now) end
    end
end

local lastTick = os.clock()
local function tick()
    local now = os.clock()
    local dt = math.max(0, now - lastTick)
    lastTick = now
    for src, p in pairs(players) do
        if next(p.c) then
            local ok, err = pcall(tickPlayer, src, p, dt)
            if not ok then print('tick: ' .. tostring(err)) end
        end
    end
    SetTimeout(math.floor((Config.TickSeconds or 2) * 1000), tick)
end

local function load(src, char)
    local id = charId(src)
    if not id then return end
    local old = players[src]
    if old then for name, c in pairs(old.c) do clearLasting(src, name, c) end end
    local female = false
    if type(char) == 'table' and type(char.info) == 'table' and char.info.male == false then female = true end
    if type(char) == 'table' and char.male == false then female = true end
    players[src] = { id = id, c = {}, female = female }
    local saved = GetPlayerData(id, 'conditions')
    if type(saved) == 'table' then
        for name, c in pairs(saved) do if def(name) then add(src, name, { restore = c }) end end
    end
    publish(src)
end

local function clearAll(src, why)
    local p = players[src]
    if not p then return end
    for name in pairs(p.c) do remove(src, name, nil) end
    if why then save(src) end
end

local function distance(a, b)
    local pa, pb = GetPlayer(a), GetPlayer(b)
    if not pa or not pb or not pa.position or not pb.position then return math.huge end
    local dx, dy, dz = pa.position.x - pb.position.x, pa.position.y - pb.position.y, pa.position.z - pb.position.z
    return math.sqrt(dx * dx + dy * dy + dz * dz)
end

local function isMedic(src)
    return core:GetCharacter(src) ~= nil and core:GetJob(src).name == Config.MedicJob and core:IsOnDuty(src) == true
end

local function describe(src)
    local p = players[src]
    if not p or not next(p.c) then return 'healthy' end
    local parts = {}
    for name, c in pairs(p.c) do
        local d = def(name)
        local s = d.label
        if c.stage then s = s .. ' ' .. c.stage end
        if c.treated then s = s .. ' (treated)' end
        parts[#parts + 1] = s
    end
    table.sort(parts)
    return table.concat(parts, ', ')
end

local function medicTreat(medic, target)
    if not isMedic(medic) then return false, 'only for EMS on duty' end
    if not players[target] then return false, 'unknown patient' end
    if distance(medic, target) > (Config.TreatDistance or 4) then return false, 'too far away' end
    local p = players[target]
    if not next(p.c) then return false, 'the patient is healthy' end
    local function settle()
        local fee = math.min(Config.TreatFee or 0, core:GetMoney(target, 'bank') or 0)
        if fee > 0 then
            core:RemoveMoney(target, 'bank', fee, 'treatment')
            core:AddSocietyMoney(Config.MedicJob, fee, 'treatment')
        end
    end
    if not Config.MedicNeedsItems then
        for name in pairs(p.c) do
            local d = def(name)
            treat(target, name, d.cures[#d.cures])
        end
        settle()
        return true, describe(target)
    end
    local queue = {}
    for name in pairs(p.c) do queue[#queue + 1] = name end
    local function nextOne(i, any)
        local name = queue[i]
        if not name then
            if any then settle() end
            notify(medic, any and ('Treated: patient now %s'):format(describe(target)) or 'You carry nothing that helps', any and 'success' or 'error')
            return
        end
        local d = def(name)
        local cures = {}
        for k = #d.cures, 1, -1 do cures[#cures + 1] = d.cures[k] end
        local function try(k)
            local item = cures[k]
            if not item or not players[target] or not players[target].c[name] then return nextOne(i + 1, any) end
            TakeItem(medic, item, 1, function(ok)
                if ok and treat(target, name, item) then return nextOne(i + 1, true) end
                if ok then GiveItem(medic, item, 1) end
                try(k + 1)
            end)
        end
        try(1)
    end
    nextOne(1, false)
    return true, 'treating'
end

RegisterNetEvent('orp-health:used', function(item, consumed)
    local source = source
    local p = players[source]
    if not p or type(item) ~= 'string' or consumed == false then return end
    local now = os.clock()
    if p.lastUse and now - p.lastUse < 0.5 then return end
    p.lastUse = now
    treatWithItem(source, item)
    local f = Config.Causes.food and Config.Causes.food[item]
    if f and def(f.illness) then catch(source, f.illness, f.chance) end
end)

RegisterNetEvent('orp-health:ready', function()
    local source = source
    if not players[source] then load(source, core:GetCharacter(source)) else publish(source) end
end)

AddEventHandler('playerDamaged', function(player, hit)
    if player and players[player.source] then onHit(player.source, hit) end
end)

AddEventHandler('orp:playerLoaded', function(src, char) load(src, char) end)

AddEventHandler('playerDied', function(player)
    if Config.ClearOnDeath and player then clearAll(player.source, true) end
end)

AddEventHandler('playerDropped', function(player)
    local src = player and player.source
    if not src or not players[src] then return end
    save(src)
    players[src], ownDamage[src] = nil, nil
end)

RegisterCommand('health', function(source)
    if source <= 0 then return end
    SendChatMessage(source, 'You: ' .. describe(source))
end, { help = 'Your injuries and illnesses' })

RegisterCommand('diagnose', function(source, args)
    local target = tonumber(args[1] or '')
    if not isMedic(source) then return SendChatMessage(source, 'Only for EMS on duty') end
    if not target or not players[target] then return SendChatMessage(source, 'Usage: /diagnose <player id>') end
    if distance(source, target) > (Config.TreatDistance or 4) then return SendChatMessage(source, 'Too far away') end
    SendChatMessage(source, ('Patient %d: %s'):format(target, describe(target)))
end, { help = 'EMS: what is wrong with a patient' })

RegisterCommand('treat', function(source, args)
    local target = tonumber(args[1] or '')
    if not target then return SendChatMessage(source, 'Usage: /treat <player id>') end
    local ok, msg = medicTreat(source, target)
    if not ok then SendChatMessage(source, msg) end
end, { help = 'EMS: treat a patient with the items you carry' })

RegisterCommand('cure', function(source, args)
    -- staff: take away every injury and illness (yourself, or a player by id)
    local target = tonumber(args[1] or '') or source
    if target <= 0 or not players[target] then
        if source > 0 then SendChatMessage(source, 'Usage: /cure [player id]') end
        return
    end
    clearAll(target, true)
    publish(target)
    if source > 0 then SendChatMessage(source, target == source and 'You are cured.' or ('Player %d is cured.'):format(target)) end
    if target ~= source then SendChatMessage(target, 'A staff member cured you.') end
end, true)

AddEventHandler('onResourceStart', function(name)
    if name ~= NAME then return end
    if Config.ReplaceGameConditions then
        local fn = native('SetWorldSystem')
        local ok = fn and pcall(fn, 'injuries', false) and pcall(fn, 'illnesses', false)
        if not ok then print('the game\'s own injuries cannot be switched off by this Day8Core; both run side by side') end
    end
    local missing = {}
    for _, n in ipairs({ 'RagdollPlayer', 'DamagePlayer', 'PlayPlayerScreenEffect', 'PlayPlayerSound', 'SetPlayerStatModifier' }) do
        if not native(n) then missing[#missing + 1] = n end
    end
    if #missing > 0 then print('waiting for Day8 natives: ' .. table.concat(missing, ', ') .. ' (symptoms are partly missing until then)') end
    for _, p in ipairs(core:GetOnlinePlayers()) do load(p.source, core:GetCharacter(p.source)) end
    SetTimeout(math.floor((Config.TickSeconds or 2) * 1000), tick)
end)

AddEventHandler('onResourceStop', function(name)
    if name ~= NAME then return end
    for src in pairs(players) do save(src) end
    if Config.ReplaceGameConditions then
        call('ResetWorldSystem', 'injuries')
        call('ResetWorldSystem', 'illnesses')
    end
end)

exports('GetConditions', function(src)
    local p = players[src]
    if not p then return nil end
    return snapshot(p)
end)
exports('HasCondition', function(src, name) return players[src] ~= nil and players[src].c[name] ~= nil end)
exports('AddCondition', function(src, name) return add(src, name) end)
exports('CureCondition', function(src, name) return remove(src, name, 'cured') end)
exports('TreatWithItem', treatWithItem)
exports('Treat', medicTreat)
exports('Describe', describe)
