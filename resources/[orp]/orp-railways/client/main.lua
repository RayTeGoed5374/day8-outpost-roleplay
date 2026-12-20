local isOpen = false

SetNuiFocus(false, false)

-- Closes whatever opened the page (also a page another resource showed directly); the server is told only when it
-- opened the panel itself.
local function closePanel()
    local wasOpen = isOpen
    isOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
    if wasOpen then TriggerServerEvent('orp-railways:closePanel') end
end

RegisterNetEvent('orp-railways:showPanel', function(payload)
    if type(payload) ~= 'table' then return end
    payload.action = 'show'
    SendNUIMessage(payload)
    if not isOpen then
        isOpen = true
        SetNuiFocus(true, true)
    end
end)

RegisterNetEvent('orp-railways:waypoint', function(pos, label)
    if type(pos) ~= 'table' then return end
    local setWp = rawget(_G, 'SetWaypoint')
    if setWp then
        pcall(setWp, pos.x, pos.z, label or 'Rail Destination')
    end
end)

RegisterNetEvent('orp-railways:targetBoard', function()
    TriggerServerEvent('orp-railways:targetAction', 'board')
end)

RegisterNetEvent('orp-railways:targetFuel', function()
    TriggerServerEvent('orp-railways:targetAction', 'fuel')
end)

RegisterNUICallback('action', function(data, cb)
    if type(data) == 'table' and type(data.action) == 'string' then
        TriggerServerEvent('orp-railways:action', data.action, data.data)
    end
    cb({ ok = true })
end)

RegisterNUICallback('close', function(_, cb)
    closePanel()
    cb({ ok = true })
end)

if Config and Config.PanelKey then
    RegisterKeyMapping('railpanel', 'Open Outpost Railways panel', 'keyboard', Config.PanelKey)
end

if Config and Config.DispatchKey then
    RegisterKeyMapping('raildispatch', 'Open Rail Dispatch console', 'keyboard', Config.DispatchKey)
end

CreateThread(function()
    Wait(3000)
    pcall(function()
        local target = exports['orp-target']
        local blocks = Config and Config.TargetBlocks or {}
        for _, block in ipairs(blocks.StationBoard or {}) do
            target:AddBlockTarget(block, {
                id = 'orp-railways:board:' .. block,
                label = 'Rail Freight Board',
                icon = 'R',
                event = 'orp-railways:targetBoard',
                distance = 5,
            })
        end
        for _, block in ipairs(blocks.FuelPump or {}) do
            target:AddBlockTarget(block, {
                id = 'orp-railways:fuel:' .. block,
                label = 'Refuel Locomotive',
                icon = 'F',
                event = 'orp-railways:targetFuel',
                distance = 6,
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
AddEventHandler('orp-railways:close', function() closePanel() end)
