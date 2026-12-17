-- orp-map server: caches map bounds + POIs from Day8Core 0.7.90 (GetMapInfo / GetWorldPOIs) and serves them on demand.

local cachedPayload = nil

local function buildPayload()
    if cachedPayload then return cachedPayload end
    local gm = rawget(_G, 'GetMapInfo')
    local gp = rawget(_G, 'GetWorldPOIs')
    local info = gm and gm() or { world = 'Navezgane', minX = -3072, maxX = 3072, minZ = -3072, maxZ = 3072, size = 6144 }
    local all = gp and gp() or {}
    local maxPois = tonumber(Config.MaxPois) or 250
    local pois = {}
    for i = 1, math.min(#all, maxPois) do
        local p = all[i]
        pois[i] = {
            name = p.localizedName ~= '' and p.localizedName or p.name,
            raw = p.name,
            x = p.x,
            z = p.z,
            tier = p.tier or 0,
        }
    end
    cachedPayload = { info = info, pois = pois }
    return cachedPayload
end

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    if Config.DisableVanillaMap == true then
        local set = rawget(_G, 'SetWorldSystem')
        if set then pcall(set, 'map', false) end
    end
end)

AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    if Config.DisableVanillaMap == true then
        local reset = rawget(_G, 'ResetWorldSystem')
        if reset then pcall(reset, 'map') end
    end
end)

RegisterNetEvent('orp-map:requestData', function(source)
    TriggerClientEvent('orp-map:data', source, buildPayload())
end)
