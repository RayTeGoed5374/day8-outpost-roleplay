local isOpen = false

SetNuiFocus(false, false)

-- Closes whatever opened the page (also a page another resource showed directly): it must always be possible to get
-- the tablet off the screen. The server is told only when it opened the panel itself.
local function closePanel()
    local wasOpen = isOpen
    isOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
    if wasOpen then TriggerServerEvent('orp-electrician:closePanel') end
end

RegisterNetEvent('orp-electrician:showPanel', function(payload)
    if type(payload) ~= 'table' then return end
    payload.action = 'show'
    SendNUIMessage(payload)
    if not isOpen then
        isOpen = true
        SetNuiFocus(true, true)
    end
end)

RegisterNetEvent('orp-electrician:waypoint', function(pos, label)
    if type(pos) ~= 'table' then return end
    local setWp = rawget(_G, 'SetWaypoint')
    if setWp then
        pcall(setWp, pos.x, pos.z, label or 'Electrical Site')
    end
end)

RegisterNetEvent('orp-electrician:craftProgress', function(label, ms)
    SendNUIMessage({ action = 'craftProgress', label = tostring(label or 'Item'), ms = tonumber(ms) or 3000 })
end)

RegisterNetEvent('orp-electrician:targetGrid', function()
    TriggerServerEvent('orp-electrician:targetAction', 'grid')
end)

RegisterNetEvent('orp-electrician:targetWorkshop', function()
    TriggerServerEvent('orp-electrician:targetAction', 'workshop')
end)

RegisterNetEvent('orp-electrician:targetRepair', function()
    TriggerServerEvent('orp-electrician:targetAction', 'repair')
end)

RegisterNUICallback('action', function(data, cb)
    if type(data) == 'table' and type(data.action) == 'string' then
        TriggerServerEvent('orp-electrician:action', data.action, data.data)
    end
    cb({ ok = true })
end)

RegisterNUICallback('close', function(_, cb)
    closePanel()
    cb({ ok = true })
end)

if Config and Config.PanelKey then
    RegisterKeyMapping('elecpanel', 'Open Electrician Tablet / Grid Monitor', 'keyboard', Config.PanelKey)
end

CreateThread(function()
    Wait(3000)
    pcall(function()
        local target = exports['orp-target']
        local blocks = Config and Config.TargetBlocks or {}
        for _, block in ipairs(blocks.Relay or {}) do
            target:AddBlockTarget(block, {
                id = 'orp-electrician:grid:' .. block,
                label = 'Grid Monitor',
                icon = 'E',
                event = 'orp-electrician:targetGrid',
                distance = 5,
            })
        end
        for _, block in ipairs(blocks.Generator or {}) do
            target:AddBlockTarget(block, {
                id = 'orp-electrician:repair:' .. block,
                label = 'Inspect / Repair Grid',
                icon = 'R',
                event = 'orp-electrician:targetRepair',
                distance = 5,
            })
        end
        for _, block in ipairs(blocks.Workbench or {}) do
            target:AddBlockTarget(block, {
                id = 'orp-electrician:workshop:' .. block,
                label = 'Electrical Workshop',
                icon = 'W',
                event = 'orp-electrician:targetWorkshop',
                distance = 5,
            })
        end
    end)
end)

AddEventHandler('onClientResourceStop', function(name)
    if name ~= GetCurrentResourceName() or not isOpen then return end
    isOpen = false
    SetNuiFocus(false, false)
end)

-- Another resource (a showcase, a cutscene) can close the panel like Escape does.
AddEventHandler('orp-electrician:close', function() closePanel() end)
