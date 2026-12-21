local visible = true
local ready = Config.WaitForCharacter == false
local vanillaHidden = false

local function applyShown()
    SendNUIMessage({ action = (visible and ready) and 'show' or 'hide' })
    -- orp-inventory's toolbelt bar follows the HUD (/hud, character screen)
    TriggerEvent('orp-hud:visible', visible and ready)
end

AddEventHandler('orp:characterSelecting', function()
    ready = false
    applyShown()
end)

AddEventHandler('orp:characterReady', function()
    ready = true
    applyShown()
end)

-- The server's answer to orp-hud:ready when the character was chosen before this instance started (an ensure).
RegisterNetEvent('orp-hud:resume', function()
    if ready then return end
    ready = true
    applyShown()
end)

local function call(name, ...)
    local fn = rawget(_G, name)
    if not fn then return false end
    local ok, err = pcall(fn, ...)
    if not ok then print(('[orp-hud] %s: %s'):format(name, tostring(err))) end
    return ok
end

local diag = {}

local function applyVanilla()
    diag.natives = rawget(_G, 'SetHudHidden') ~= nil and rawget(_G, 'SetHudComponentVisible') ~= nil
    if not Config.HideVanillaHud then return end
    local fn = rawget(_G, 'SetHudHidden')
    if fn then
        local ok, err = pcall(fn, true)
        diag.hidden, diag.err = ok, err and tostring(err) or nil
    end
    if not diag.hidden then return end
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
    applyShown()
end

AddEventHandler('playerStatsChanged', function(s)
    SendNUIMessage({ action = 'stats', stats = s })
end)

AddEventHandler('playerLocationChanged', function(l)
    if type(l) == 'table' then
        local pedFn, coordFn = rawget(_G, 'PlayerPedId'), rawget(_G, 'GetEntityCoords')
        if pedFn and coordFn then
            local ok, pos = pcall(coordFn, pedFn())
            if ok and type(pos) == 'table' then
                l.x = pos.x
                l.z = pos.z
            end
        end
    end
    SendNUIMessage({ action = 'location', location = l })
end)

RegisterNetEvent('orp-hud:update', function(data)
    data.action = 'hud'
    SendNUIMessage(data)
    if not (visible and ready) then SendNUIMessage({ action = 'hide' }) end
end)

RegisterNetEvent('orp-hud:money', function(data)
    data.action = 'money'
    SendNUIMessage(data)
end)

RegisterCommand('hud', function()
    visible = not visible
    applyShown()
end)

AddEventHandler('orp-hud:conditions', function(list)
    SendNUIMessage({ action = 'conditions', list = list })
end)

RegisterNUICallback('ready', function(_, cb)
    cb({ ok = true })
    sendConfig()
    TriggerEvent('orp-hud:ready')
    TriggerServerEvent('orp-hud:ready')
end)

applyVanilla()

-- The game's toolbelt and ammo display stay hidden only while orp-inventory draws its own toolbelt bar.
local beltReplaced = nil
local function checkToolbelt()
    if not vanillaHidden then return end
    local ok, has = pcall(function() return exports['orp-inventory']:HasToolbelt() end)
    local replaced = ok and has == true
    if replaced == beltReplaced then return end
    beltReplaced = replaced
    call('SetHudComponentVisible', 'toolbelt', not replaced)
    call('SetHudComponentVisible', 'itemStats', not replaced)
end

AddEventHandler('orp-inventory:toolbelt', function() checkToolbelt() end)

CreateThread(function()
    while true do
        Wait(beltReplaced == nil and 1000 or 5000)
        checkToolbelt()
    end
end)

CreateThread(function()
    Wait(2000)
    sendConfig()
    TriggerServerEvent('orp-hud:ready')
    local stats = rawget(_G, 'GetPlayerStats')
    local ok, s = false, nil
    if stats then ok, s = pcall(stats) end
    diag.stats = ok and type(s) == 'table' and (tostring(s.health) .. '/' .. tostring(s.maxHealth)) or tostring(s)
    TriggerServerEvent('orp-hud:diag', diag)
end)

-- Stopped for good the vanilla HUD would stay hidden; a restart hides it again at once.
AddEventHandler('onClientResourceStop', function(name)
    if name ~= GetCurrentResourceName() or not vanillaHidden then return end
    call('SetHudHidden', false)
end)

-- First or third person on a key (Day8 SetCameraView; the server's camera setting still decides what is allowed)
if Config.ViewKey ~= false and rawget(_G, 'SetCameraView') then
    RegisterCommand('orp_view', function()
        if IsNuiFocused() then return end
        local ok, why = SetCameraView('toggle')
        if not ok and why then
            local notify = rawget(_G, 'Notify')
            if notify then pcall(notify, why) end
        end
    end, false)
    RegisterKeyMapping('orp_view', 'First or third person', 'keyboard', Config.ViewKey or 'F5')
end
