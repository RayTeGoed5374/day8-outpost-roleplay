local pending

local function close()
    SendNUIMessage({ action = 'close' })
    SetNuiFocus(false, false)
end

RegisterNetEvent('orp-identity:open', function(payload)
    payload.action = 'open'
    SendNUIMessage(payload)
    SetNuiFocus(true, true)
end)

RegisterNetEvent('orp-identity:result', function(result)
    if pending then
        local cb = pending
        pending = nil
        cb(result)
    end
    if result.ok then close() end
end)

RegisterNUICallback('create', function(data, cb)
    pending = cb
    TriggerServerEvent('orp-identity:create', data)
end)

RegisterNUICallback('play', function(_, cb)
    cb({ ok = true })
    close()
end)

RegisterNUICallback('delete', function(_, cb)
    cb({ ok = false, error = 'Deleting characters comes with character slots.' })
end)

for _, name in ipairs({ 'preview', 'rotate', 'zoom', 'selectSlot', 'creating', 'cancelCreate' }) do
    RegisterNUICallback(name, function(_, cb) cb({ ok = true }) end)
end

CreateThread(function()
    Wait(800)
    TriggerServerEvent('orp-identity:ready')
end)
