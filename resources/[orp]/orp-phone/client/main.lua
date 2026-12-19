-- orp-phone client: K key smartphone NUI bridge.

local isOpen = false

local function closePhone()
    if not isOpen then return end
    isOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end

RegisterCommand('+orp_phone', function()
    if isOpen then closePhone() return end
    TriggerServerEvent('orp-phone:open')
end)

RegisterKeyMapping('+orp_phone', 'Toggle smartphone', 'keyboard', Config.Key or 'K')

RegisterNetEvent('orp-phone:state', function(state, openNow)
    if openNow then
        isOpen = true
        SetNuiFocus(true, true)
    end
    if isOpen then
        SendNUIMessage({ action = openNow and 'open' or 'sync', state = state })
    end
end)

RegisterNUICallback('close', function(_, cb)
    closePhone()
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('transfer', function(d, cb)
    if d then TriggerServerEvent('orp-phone:transfer', d.targetId, d.amount) end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('sms', function(d, cb)
    if d then TriggerServerEvent('orp-phone:sms', d.targetId, d.text) end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('service', function(d, cb)
    if d then TriggerServerEvent('orp-phone:callService', d.service, d.message) end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('post', function(d, cb)
    if d then TriggerServerEvent('orp-phone:postFeed', d.text) end
    if cb then cb({ ok = true }) end
end)

-- Give the cursor back when this resource stops with the phone open.
AddEventHandler('onClientResourceStop', function(name)
    if name == GetCurrentResourceName() and isOpen then
        isOpen = false
        SetNuiFocus(false, false)
    end
end)
