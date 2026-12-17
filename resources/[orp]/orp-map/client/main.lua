-- orp-map client: M key interactive Canvas map with live player position and heading.

local isOpen = false
local hasData = false
local lastLoc = { pos = { x = 0, y = 0, z = 0 }, heading = 0, biome = '', poi = '' }

AddEventHandler('playerLocationChanged', function(loc)
    if type(loc) == 'table' then
        lastLoc = loc
        if isOpen then
            SendNUIMessage({ action = 'pos', loc = loc })
        end
    end
end)

RegisterNetEvent('orp-map:data', function(payload)
    hasData = true
    SendNUIMessage({ action = 'data', map = payload })
end)

local function closeMap()
    if not isOpen then return end
    isOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end

RegisterCommand('+orp_map', function()
    if isOpen then closeMap() return end
    isOpen = true
    SetNuiFocus(true, true)
    if not hasData then TriggerServerEvent('orp-map:requestData') end
    SendNUIMessage({ action = 'open', loc = lastLoc })
end)

RegisterKeyMapping('+orp_map', 'Toggle ORP map', 'keyboard', Config.Key or 'M')

RegisterNUICallback('close', function(_, cb)
    closeMap()
    if cb then cb({ ok = true }) end
end)
