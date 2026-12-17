-- orp-scoreboard client: F9 toggle for on-demand scoreboard.

local isOpen = false

local function closeBoard()
    if not isOpen then return end
    isOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end

RegisterCommand('+orp_scoreboard', function()
    if isOpen then closeBoard() return end
    isOpen = true
    SetNuiFocus(true, true)
    TriggerServerEvent('orp-scoreboard:request')
end)

RegisterKeyMapping('+orp_scoreboard', 'Toggle scoreboard', 'keyboard', Config.Key or 'F9')

RegisterNetEvent('orp-scoreboard:snapshot', function(data)
    if isOpen then
        SendNUIMessage({ action = 'open', data = data })
    end
end)

RegisterNUICallback('close', function(_, cb)
    closeBoard()
    if cb then cb({ ok = true }) end
end)
