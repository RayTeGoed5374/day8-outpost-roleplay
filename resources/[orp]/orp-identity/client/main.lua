local Preview = rawget(_G, 'SetCharacterPreview')
local Rotate = rawget(_G, 'RotateCharacterPreview')
local Zoom = rawget(_G, 'SetCharacterPreviewZoom')
local ClearPreview = rawget(_G, 'ClearCharacterPreview')
local views = { 'body', 'chest', 'head' }
local view = 1
local previewFailed = false

local function stopPreview()
    view = 1
    if ClearPreview then ClearPreview() end
end

local pending
local open = false

SetNuiFocus(false, false)

local function close()
    open = false
    stopPreview()
    SendNUIMessage({ action = 'close' })
    SetNuiFocus(false, false)
end

RegisterNetEvent('orp-identity:open', function(payload)
    open = true
    payload.action = 'open'
    payload.liveModel = Preview ~= nil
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

RegisterNUICallback('preview', function(data, cb)
    cb({ ok = true })
    if not Preview then return end
    local ok, err = Preview(data)
    if not ok and not previewFailed then
        previewFailed = true
        print('character preview: ' .. tostring(err))
    end
end)

RegisterNUICallback('rotate', function(data, cb)
    cb({ ok = true })
    if Rotate and type(data.delta) == 'number' then Rotate(data.delta) end
end)

RegisterNUICallback('zoom', function(data, cb)
    cb({ ok = true })
    if not Zoom or type(data.delta) ~= 'number' then return end
    view = math.max(1, math.min(#views, view + (data.delta < 0 and 1 or -1)))
    Zoom(views[view])
end)

RegisterNUICallback('cancelCreate', function(_, cb)
    cb({ ok = true })
    stopPreview()
end)

for _, name in ipairs({ 'selectSlot', 'creating' }) do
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
