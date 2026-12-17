-- orp-spawn client: opens NUI spawn picker on orp:characterReady or /spawn.

local isOpen = false

AddEventHandler('orp:characterReady', function()
    TriggerServerEvent('orp-spawn:requestOpen')
end)

RegisterNetEvent('orp-spawn:open', function(locations)
    if type(locations) ~= 'table' or #locations == 0 then return end
    isOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({ action = 'open', locations = locations })
end)

RegisterNUICallback('choose', function(data, cb)
    isOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
    TriggerServerEvent('orp-spawn:choose', data and data.id or 'last')
    if cb then cb({ ok = true }) end
end)
