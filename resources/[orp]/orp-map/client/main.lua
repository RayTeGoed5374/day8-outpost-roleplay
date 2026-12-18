local isOpen = false
local lastLoc = { pos = { x = 0, y = 0, z = 0 }, heading = 0 }
local waypoint = nil

local function closeMap()
    if not isOpen then return end
    isOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end

AddEventHandler('playerLocationChanged', function(loc)
    if type(loc) ~= 'table' or type(loc.pos) ~= 'table' then return end
    lastLoc = loc
    if isOpen then SendNUIMessage({ action = 'pos', loc = loc }) end
    if waypoint then
        local dx, dz = loc.pos.x - waypoint.x, loc.pos.z - waypoint.z
        local reach = tonumber(Config.WaypointReachedDistance) or 20
        if dx * dx + dz * dz <= reach * reach then
            waypoint = nil
            TriggerServerEvent('orp-map:clearWaypoint')
            SendNUIMessage({ action = 'waypoint', waypoint = false })
            Notify('Waypoint reached', { type = 'success' })
        end
    end
end)

RegisterNetEvent('orp-map:waypoint', function(wp)
    waypoint = wp or nil
    SendNUIMessage({ action = 'waypoint', waypoint = wp or false })
end)

RegisterCommand('+orp_map', function()
    if isOpen then closeMap() return end
    isOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({ action = 'open', loc = lastLoc, waypoint = waypoint or false, tiers = Config.ShowTiers })
end)

RegisterKeyMapping('+orp_map', 'Open the map', 'keyboard', Config.Key or 'M')

RegisterNUICallback('close', function(_, cb)
    closeMap()
    cb({ ok = true })
end)

RegisterNUICallback('setWaypoint', function(data, cb)
    local x, z = tonumber(data and data.x), tonumber(data and data.z)
    if not x or not z then cb({ ok = false }) return end
    TriggerServerEvent('orp-map:setWaypoint', x, z, tostring(data.label or 'Waypoint'))
    cb({ ok = true })
end)

RegisterNUICallback('clearWaypoint', function(_, cb)
    waypoint = nil
    TriggerServerEvent('orp-map:clearWaypoint')
    SendNUIMessage({ action = 'waypoint', waypoint = false })
    cb({ ok = true })
end)
