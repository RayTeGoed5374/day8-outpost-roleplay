local visible = true
local vanillaHidden = false

local function call(name, ...)
    local fn = rawget(_G, name)
    if not fn then return false end
    local ok, err = pcall(fn, ...)
    if not ok then print(('[orp-hud] %s: %s'):format(name, tostring(err))) end
    return ok
end

local function applyVanilla()
    if not Config.HideVanillaHud then return end
    if not call('SetHudHidden', true) then return end
    vanillaHidden = true
    for _, part in ipairs(Config.KeepVanilla or {}) do call('SetHudComponentVisible', part, true) end
end

local function sendConfig()
    SendNUIMessage({
        action = 'config',
        vitals = Config.ShowVitals and rawget(_G, 'GetPlayerStats') ~= nil,
        compass = Config.ShowCompass and rawget(_G, 'GetPlayerStats') ~= nil,
        money = Config.ShowMoney,
        hideVanilla = vanillaHidden,
        temperature = Config.ShowTemperature,
        clock = Config.ClockFormat,
        unit = Config.TemperatureUnit,
        low = Config.LowVital,
    })
    local stats = rawget(_G, 'GetPlayerStats')
    if stats then
        local ok, s = pcall(stats)
        if ok and type(s) == 'table' then SendNUIMessage({ action = 'stats', stats = s }) end
    end
end

AddEventHandler('playerStatsChanged', function(s)
    SendNUIMessage({ action = 'stats', stats = s })
end)

AddEventHandler('playerLocationChanged', function(l)
    SendNUIMessage({ action = 'location', location = l })
end)

RegisterNetEvent('orp-hud:update', function(data)
    data.action = 'hud'
    SendNUIMessage(data)
    if not visible then SendNUIMessage({ action = 'hide' }) end
end)

RegisterNetEvent('orp-hud:money', function(data)
    data.action = 'money'
    SendNUIMessage(data)
end)

RegisterCommand('hud', function()
    visible = not visible
    SendNUIMessage({ action = visible and 'show' or 'hide' })
end)

RegisterNUICallback('ready', function(_, cb)
    cb({ ok = true })
    sendConfig()
    TriggerServerEvent('orp-hud:ready')
end)

applyVanilla()

CreateThread(function()
    Wait(2000)
    sendConfig()
    TriggerServerEvent('orp-hud:ready')
end)
