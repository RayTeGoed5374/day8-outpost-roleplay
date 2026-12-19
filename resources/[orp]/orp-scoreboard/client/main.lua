local isOpen = false

local function closeBoard()
    if not isOpen then return end
    isOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end

local function toggleBoard()
    if isOpen then closeBoard() return end
    isOpen = true
    SetNuiFocus(true, true)
    TriggerServerEvent('orp-scoreboard:request')
end

RegisterCommand('+orp_scoreboard', toggleBoard)
RegisterCommand('+orp_players', toggleBoard)

RegisterKeyMapping('+orp_scoreboard', 'Open the scoreboard', 'keyboard', Config.Key or 'F9')
RegisterKeyMapping('+orp_players', 'Open the player list', 'keyboard', Config.PlayersKey or 'I')

RegisterNetEvent('orp-scoreboard:snapshot', function(data)
    if isOpen then
        SendNUIMessage({ action = 'open', data = data })
    end
end)

-- An ensure while the board is open: give the cursor back before this instance goes away
AddEventHandler('onClientResourceStop', function(res)
    if res == GetCurrentResourceName() then closeBoard() end
end)

RegisterNUICallback('close', function(_, cb)
    closeBoard()
    if cb then cb({ ok = true }) end
end)
