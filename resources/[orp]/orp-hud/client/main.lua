local visible = true

RegisterNetEvent('orp-hud:update', function(data)
    data.action = 'hud'
    SendNUIMessage(data)
    if not visible then SendNUIMessage({ action = 'hide' }) end
end)

RegisterNetEvent('orp-hud:money', function(data)
    data.action = 'money'
    SendNUIMessage(data)
end)

RegisterCommand('hud', function()
    visible = not visible
    SendNUIMessage({ action = visible and 'show' or 'hide' })
end)

RegisterNUICallback('ready', function(_, cb)
    cb({ ok = true })
    TriggerServerEvent('orp-hud:ready')
end)

CreateThread(function()
    Wait(2000)
    TriggerServerEvent('orp-hud:ready')
end)
