local isOpen = false

local function closeUi()
    if not isOpen then return end
    isOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
    TriggerServerEvent('orp-licences:closed')
end

RegisterNetEvent('orp-licences:open', function(p)
    isOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({ action = 'open', data = p })
end)

RegisterNetEvent('orp-licences:questions', function(q)
    if isOpen then SendNUIMessage({ action = 'questions', data = q }) end
end)

RegisterNetEvent('orp-licences:result', function(r)
    if isOpen then SendNUIMessage({ action = 'result', data = r }) end
end)

RegisterNetEvent('orp-licences:error', function(msg)
    if isOpen then SendNUIMessage({ action = 'error', message = msg }) end
end)

RegisterNUICallback('start', function(d, cb)
    if type(d) == 'table' then TriggerServerEvent('orp-licences:start', d.kind) end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('answer', function(d, cb)
    if type(d) == 'table' then TriggerServerEvent('orp-licences:answer', d.answers) end
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('close', function(_, cb)
    closeUi()
    if cb then cb({ ok = true }) end
end)
