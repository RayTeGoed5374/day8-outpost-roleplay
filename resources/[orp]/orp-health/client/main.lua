local last = {}

RegisterNetEvent('orp-health:status', function(list)
    last = type(list) == 'table' and list or {}
    TriggerEvent('orp-hud:conditions', last)
end)

AddEventHandler('itemUsed', function(item, count, consumed)
    if type(item) == 'string' then TriggerServerEvent('orp-health:used', item, consumed ~= false) end
end)

AddEventHandler('orp-hud:ready', function()
    TriggerEvent('orp-hud:conditions', last)
end)

CreateThread(function()
    Wait(3000)
    TriggerServerEvent('orp-health:ready')
end)
