local pending
local open = false

SetNuiFocus(false, false)

local function close()
    open = false
    SendNUIMessage({ action = 'close' })
    SetNuiFocus(false, false)
end

RegisterNetEvent('orp-identity:open', function(payload)
    open = true
    payload.action = 'open'
    SendNUIMessage(payload)
end)

RegisterNUICallback('shown', function(_, cb)
    cb({ ok = true })
    if open then SetNuiFocus(true, true) end
end)

RegisterNUICallback('escape', function(_, cb)
    cb({ ok = true })
    close()
    Notify('Type /character to open the character screen again.', { type = 'info', seconds = 6 })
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

RegisterCommand('character', function()
    TriggerServerEvent('orp-identity:ready')
end)

RegisterNUICallback('ready', function(_, cb)
    cb({ ok = true })
    TriggerServerEvent('orp-identity:ready')
end)

CreateThread(function()
    Wait(2000)
    TriggerServerEvent('orp-identity:ready')
end)
