local Preview = rawget(_G, 'SetCharacterPreview')
local Rotate = rawget(_G, 'RotateCharacterPreview')
local Zoom = rawget(_G, 'SetCharacterPreviewZoom')
local ClearPreview = rawget(_G, 'ClearCharacterPreview')
local views = { 'body', 'chest', 'head' }
local view = 1
local previewFailed = false
local selectRect = { x = 0.6, y = 0.12, w = 0.4, h = 0.88 }

local open = false
local mustChoose = false
local waiting = {}
local looks = {}
local selected

local function stopPreview()
    view = 1
    if ClearPreview then ClearPreview() end
end

local function showLook(look, rect)
    if not Preview then return end
    if type(look) ~= 'table' then return stopPreview() end
    local ok, err = Preview({ male = look.male, appearance = look.appearance, clothing = look.clothing, body = look.body, rect = rect or selectRect })
    if not ok and not previewFailed then
        previewFailed = true
        print('character preview: ' .. tostring(err))
    end
end

local function remember(slots)
    looks = {}
    for _, s in pairs(slots or {}) do
        if type(s) == 'table' and s.slot and not s.empty then looks[s.slot] = s.look end
    end
end

SetNuiFocus(false, false)

local function close()
    open = false
    stopPreview()
    SendNUIMessage({ action = 'close' })
    SetNuiFocus(false, false)
end

RegisterNetEvent('orp-identity:open', function(payload)
    open = true
    TriggerEvent('orp:characterSelecting')
    mustChoose = payload.mustChoose == true
    remember(payload.slots)
    selected = payload.selected
    payload.action = 'open'
    payload.liveModel = Preview ~= nil
    SendNUIMessage(payload)
end)

RegisterNetEvent('orp-identity:reply', function(name, result)
    local cb = waiting[name]
    waiting[name] = nil
    if cb then cb(result) end
    if not result.ok then return end
    if name == 'create' or name == 'play' then
        mustChoose = false
        close()
        TriggerEvent('orp:characterReady')
    elseif name == 'delete' and result.slots then
        remember(result.slots)
        SendNUIMessage({ action = 'slots', slots = result.slots })
        showLook(selected and looks[selected])
    end
end)

RegisterNUICallback('shown', function(_, cb)
    cb({ ok = true })
    if open then SetNuiFocus(true, true) end
end)

RegisterNUICallback('escape', function(_, cb)
    cb({ ok = true })
    if mustChoose then
        Notify('Choose or create a character first.', { type = 'info', seconds = 4 })
        return
    end
    close()
    TriggerServerEvent('orp-identity:closed')
    TriggerEvent('orp:characterReady')
    Notify('Type /character to open the character screen again.', { type = 'info', seconds = 6 })
end)

RegisterNUICallback('create', function(data, cb)
    waiting.create = cb
    TriggerServerEvent('orp-identity:create', data)
end)

RegisterNUICallback('play', function(data, cb)
    waiting.play = cb
    TriggerServerEvent('orp-identity:play', data.slot)
end)

RegisterNUICallback('delete', function(data, cb)
    waiting.delete = cb
    TriggerServerEvent('orp-identity:delete', data.slot)
end)

RegisterNUICallback('selectSlot', function(data, cb)
    cb({ ok = true })
    selected = tonumber(data.slot)
    view = 1
    showLook(selected and looks[selected])
end)

RegisterNUICallback('preview', function(data, cb)
    cb({ ok = true })
    showLook(data, data.rect)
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

RegisterNUICallback('creating', function(_, cb)
    cb({ ok = true })
    view = 1
end)

RegisterNUICallback('cancelCreate', function(_, cb)
    cb({ ok = true })
    view = 1
    showLook(selected and looks[selected])
end)

RegisterNetEvent('orp-identity:noScreen', function()
    TriggerEvent('orp:characterReady')
end)

RegisterCommand('character', function()
    TriggerServerEvent('orp-identity:menu')
end)

RegisterNUICallback('ready', function(_, cb)
    cb({ ok = true })
    TriggerServerEvent('orp-identity:ready')
end)

CreateThread(function()
    Wait(2000)
    TriggerServerEvent('orp-identity:ready')
end)
