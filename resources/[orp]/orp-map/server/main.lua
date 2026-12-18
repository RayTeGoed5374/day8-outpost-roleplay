local waypoints = {}

local function blipId(source) return 'wp:' .. source end

local function clear(source)
    if waypoints[source] then
        RemoveBlip(blipId(source))
        waypoints[source] = nil
    end
end

RegisterNetEvent('orp-map:setWaypoint', function(x, z, label)
    local source = source
    x, z = tonumber(x), tonumber(z)
    if not x or not z then return end
    local info = GetMapInfo()
    if x < info.minX or x > info.maxX or z < info.minZ or z > info.maxZ then return end
    label = tostring(label or 'Waypoint'):sub(1, 60)
    local y = GetTerrainHeight(x, z)
    waypoints[source] = { x = x, y = y, z = z, label = label }
    AddBlip(blipId(source), {
        pos = { x = x, y = y, z = z },
        icon = 'ui_game_symbol_map_waypoint_set',
        label = label,
        color = { r = 227, g = 84, b = 26 },
        visibleTo = { source },
    })
    TriggerClientEvent('orp-map:waypoint', source, waypoints[source])
end)

RegisterNetEvent('orp-map:clearWaypoint', function()
    local source = source
    clear(source)
end)

AddEventHandler('playerDropped', function(player)
    clear(type(player) == 'table' and player.source or player)
end)
