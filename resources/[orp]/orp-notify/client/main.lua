local active = { notifications = false, prompts = false }

local function hide(part)
    local fn = rawget(_G, 'SetHudComponentVisible')
    if not fn then return false end
    local ok, err = pcall(fn, part, false)
    if not ok then print(('[orp-notify] %s: %s'):format(part, tostring(err))) end
    return ok
end

if Config.Notifications then active.notifications = hide('notifications') end
if Config.Prompts then active.prompts = hide('interactionPrompt') end

AddEventHandler('notifyReceived', function(text, options)
    if not active.notifications then return end
    options = options or {}
    SendNUIMessage({ action = 'notify', text = text, type = options.type, seconds = options.seconds, title = options.title })
end)

AddEventHandler('interactionShown', function(id, text, holdMs)
    if not active.prompts then return end
    SendNUIMessage({ action = 'prompt', id = id, text = text, holdMs = holdMs })
end)

AddEventHandler('interactionHold', function(id, holding)
    if not active.prompts then return end
    SendNUIMessage({ action = 'promptHold', id = id, holding = holding })
end)

AddEventHandler('interactionHidden', function(id)
    if not active.prompts then return end
    SendNUIMessage({ action = 'promptHide', id = id })
end)

RegisterNUICallback('ready', function(_, cb)
    cb({ ok = true })
    SendNUIMessage({ action = 'config', position = Config.Position, max = Config.MaxVisible })
end)
