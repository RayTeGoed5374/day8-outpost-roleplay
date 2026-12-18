local isOpen = false

local function closeUi()
    if not isOpen then return end
    isOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
    TriggerServerEvent('orp-casino:closed')
end

RegisterNetEvent('orp-casino:open', function(p)
    isOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({ action = 'open', data = p })
end)

RegisterNetEvent('orp-casino:result', function(r)
    if isOpen then SendNUIMessage({ action = 'result', data = r }) end
end)

RegisterNetEvent('orp-casino:error', function(msg)
    if isOpen then SendNUIMessage({ action = 'error', message = msg }) end
end)

RegisterNUICallback('play', function(d, cb)
    if type(d) == 'table' then TriggerServerEvent('orp-casino:play', d.game, d.bet, d.kind, d.value) end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('close', function(_, cb)
    closeUi()
    if cb then cb({ ok = true }) end
end)
