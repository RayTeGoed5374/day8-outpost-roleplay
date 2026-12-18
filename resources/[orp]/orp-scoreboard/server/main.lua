-- orp-scoreboard server: on-demand snapshot (zero periodic broadcast bandwidth, scales to 1000 players).

local core = exports['orp-core']

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    if Config.DisableVanillaPlayers == true then
        local set = rawget(_G, 'SetWorldSystem')
        if set then pcall(set, 'players', false) end
    end
end)

AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    if Config.DisableVanillaPlayers == true then
        local reset = rawget(_G, 'ResetWorldSystem')
        if reset then pcall(reset, 'players') end
    end
end)

local lastAsk = {}
AddEventHandler('playerDropped', function(player) if player and player.source then lastAsk[player.source] = nil end end)

RegisterNetEvent('orp-scoreboard:request', function()
    local source = source
    local now = GetGameTimer()
    if lastAsk[source] and now - lastAsk[source] < 1000 then return end
    lastAsk[source] = now
    local all = GetPlayers()
    local police = #(core:GetPlayersOnDuty('police') or {})
    local ems = #(core:GetPlayersOnDuty('ambulance') or {})
    local mech = #(core:GetPlayersOnDuty('mechanic') or {})

    local rows = {}
    if Config.ShowPlayerList ~= false then
        local cap = tonumber(Config.MaxListRows) or 64
        for i = 1, math.min(#all, cap) do
            local pid = all[i]
            local ch = core:GetCharacter(pid)
            local job = core:GetJob(pid)
            rows[i] = {
                id = pid,
                name = (ch and ch.name) or GetPlayerName(pid) or ('Player ' .. tostring(pid)),
                job = (job and job.label) or 'Unemployed',
                onDuty = core:IsOnDuty(pid) == true,
            }
        end
    end

    TriggerClientEvent('orp-scoreboard:snapshot', source, {
        hostname = GetConvar('sv_hostname', 'Day8 Server'),
        total = #all,
        maxPlayers = GetConvarInt('sv_maxclients', 64),
        duty = { police = police, ems = ems, mechanic = mech },
        players = rows,
    })
end)
