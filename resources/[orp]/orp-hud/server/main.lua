local core = exports['orp-core']

local function switch(system, on)
    local fn = rawget(_G, 'SetWorldSystem')
    if not fn then return end
    local ok, err = pcall(fn, system, on)
    if not ok then print(('[orp-hud] %s cannot be switched yet: %s'):format(system, tostring(err))) end
end

if Config.DisableChallenges then switch('challenges', false) end
if Config.DisableTutorial then switch('tutorial', false) end

local function sourceOf(player)
    if type(player) == 'number' then return player end
    for _, p in ipairs(core:GetOnlinePlayers()) do
        if p.id == player then return p.source end
    end
    return nil
end

local function send(player)
    local src = sourceOf(player)
    if not src or not core:GetCharacter(src) then return end
    local j = core:GetJob(src)
    local def = core:GetJobs()[j.name]
    TriggerClientEvent('orp-hud:update', src, {
        job = j.label,
        grade = (j.gradeLabel ~= '' and j.gradeLabel ~= j.label) and j.gradeLabel or nil,
        duty = (def and def.duty) and (core:IsOnDuty(src) == true) or 'none',
        cash = core:GetMoney(src, 'cash'),
        bank = core:GetMoney(src, 'bank'),
        black = core:GetMoney(src, 'black'),
    })
end

RegisterNetEvent('orp-hud:ready', function() send(source) end)
AddEventHandler('orp:playerLoaded', function(src) send(src) end)
AddEventHandler('orp:jobChanged', function(player) send(player) end)
AddEventHandler('orp:dutyChanged', function(id) send(id) end)
AddEventHandler('orp:moneyChanged', function(player, account, delta, balance)
    local src = sourceOf(player)
    if src then TriggerClientEvent('orp-hud:money', src, { account = account, delta = delta, balance = balance }) end
end)

RegisterNetEvent('orp-hud:diag', function(d)
    if type(d) ~= 'table' then return end
    print(('hud check from %s: natives %s, hidden %s%s, stats %s'):format(GetPlayerName(source) or source, tostring(d.natives), tostring(d.hidden), d.err and (' (' .. d.err .. ')') or '', tostring(d.stats)))
end)
