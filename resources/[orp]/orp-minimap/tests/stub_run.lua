-- Runs orp-minimap's server and client scripts against stub natives: showing after an ensure, the waypoint, icons.
-- usage: luajit tests/stub_run.lua <path to resources/[orp]/orp-minimap>   (LuaJIT or Lua 5.1: uses setfenv)
local dir = assert(arg[1], 'usage: luajit tests/stub_run.lua <orp-minimap folder>')
local passes, failures = 0, 0
local function check(ok, what)
    if ok then passes = passes + 1; print('PASS ' .. what) else failures = failures + 1; print('FAIL ' .. what) end
end

local function deepcopy(v)
    if type(v) ~= 'table' then return v end
    local o = {}
    for k, x in pairs(v) do o[deepcopy(k)] = deepcopy(x) end
    return o
end

local function base()
    local S = { pairs = pairs, ipairs = ipairs, next = next, type = type, tostring = tostring, tonumber = tonumber, math = math, string = string,
        table = table, os = os, pcall = pcall, error = error, print = function() end, select = select, rawget = rawget }
    S._G = S
    local cfgEnv = {}
    local cf = assert(loadfile(dir .. '/config.default.lua'))
    setfenv(cf, cfgEnv); cf()
    S.Config = cfgEnv.Config
    return S
end

-- server: who already plays a character, also over an ensure
local function newServer(store, players)
    local W = { kvp = store or {}, players = players or {}, sent = {}, handlers = {}, events = {} }
    local S = base()
    S.GetResourceKvp = function(k) return deepcopy(W.kvp[k]) end
    S.SetResourceKvp = function(k, v) W.kvp[k] = deepcopy(v) end
    S.DeleteResourceKvp = function(k) W.kvp[k] = nil end
    S.GetResourceKvpKeys = function(prefix) local t = {} for k in pairs(W.kvp) do if k:sub(1, #prefix) == prefix then t[#t + 1] = k end end return t end
    S.GetPlayers = function() local t = {} for s in pairs(W.players) do t[#t + 1] = s end return t end
    S.GetPlayerSteamId = function(src) return W.players[src] and ('Steam_' .. W.players[src]) or nil end
    S.GetPlayerName = function(src) return 'P' .. src end
    S.TriggerClientEvent = function(name, src) W.sent[#W.sent + 1] = { name = name, src = src } end
    S.RegisterNetEvent = function(name, fn) W.handlers[name] = fn end
    S.AddEventHandler = function(name, fn) W.events[name] = W.events[name] or {}; table.insert(W.events[name], fn) end
    S.exports = setmetatable({}, { __index = function(_, res) error('no running resource ' .. tostring(res)) end })
    local f = assert(loadfile(dir .. '/server/main.lua'))
    setfenv(f, S); f()
    function W.net(src, name, ...) S.source = src; W.handlers[name](...) end
    function W.fire(name, ...) for _, fn in ipairs(W.events[name] or {}) do fn(...) end end
    return W
end

-- client: what the page and the server hear
local function newClient()
    local C = { nui = {}, server = {}, events = {}, net = {}, keys = {} }
    local S = base()
    S.SendNUIMessage = function(m) C.nui[#C.nui + 1] = deepcopy(m) end
    S.TriggerServerEvent = function(name, ...) C.server[#C.server + 1] = name end
    S.AddEventHandler = function(name, fn) C.events[name] = C.events[name] or {}; table.insert(C.events[name], fn) end
    S.RegisterNetEvent = function(name, fn) C.net[name] = fn end
    S.RegisterCommand = function() end
    S.RegisterKeyMapping = function(cmd, _, _, key) C.keys[cmd] = key end
    S.RegisterNUICallback = function() end
    S.CreateThread = function() end
    S.IsNuiFocused = function() return false end
    S.GetCurrentResourceName = function() return 'orp-minimap' end
    S.exports = setmetatable({}, { __call = function() end })
    local f = assert(loadfile(dir .. '/client/main.lua'))
    setfenv(f, S); f()
    function C.fire(name, ...) for _, fn in ipairs(C.events[name] or {}) do fn(...) end end
    return C
end

-- 1. an ensure of the minimap: a player who already plays sees it again
do
    local W = newServer(nil, { [1] = '7656001' })
    W.fire('orp:characterChosen', 1)
    local W2 = newServer(W.kvp, { [1] = '7656001' })
    W2.net(1, 'orp-minimap:ready')
    check(W2.sent[1] and W2.sent[1].name == 'orp-minimap:resume', 'ensure: a player who plays gets the minimap back')
    local W3 = newServer(W.kvp, { [1] = '7656999' })
    W3.net(1, 'orp-minimap:ready')
    check(#W3.sent == 0, 'ensure: another player on that source does not')
end

-- 2. the waypoint: set and gone reach the page; after an ensure the minimap asks orp-map for it
do
    local C = newClient()
    C.net['orp-map:waypoint']({ x = 10, y = 60, z = 20 })
    check(C.nui[#C.nui].action == 'waypoint' and C.nui[#C.nui].waypoint.x == 10, 'waypoint: set')
    C.net['orp-map:waypoint'](false)
    check(C.nui[#C.nui].action == 'waypoint' and C.nui[#C.nui].waypoint == false, 'waypoint: gone')
    C.fire('onClientResourceStart', 'orp-minimap', true)
    check(C.server[#C.server] == 'orp-map:resync', 'ensure: asks orp-map for the waypoint')
end

-- 3. the page asks for icons in parts through orp-icons.js
do
    local fh = assert(io.open(dir .. '/html/app.js', 'r'))
    local page = fh:read('*a')
    fh:close()
    local ih = assert(io.open(dir .. '/html/index.html', 'r'))
    local index = ih:read('*a')
    ih:close()
    check(page:find('ORPIcons.request', 1, true) ~= nil and page:find('__day8_icons', 1, true) == nil
        and index:find('orp-icons.js', 1, true) ~= nil, 'icons: in parts through orp-icons.js')
end

-- 4. the minimap sits above every line orp-hud shows (its game buffs too), not only above orp-health's list
do
    local C = newClient()
    local function count()
        for i = #C.nui, 1, -1 do if C.nui[i].action == 'conditions' then return C.nui[i].count end end
    end
    C.fire('orp-hud:conditions', { { name = 'bleeding' } })
    check(count() == 1, 'conditions: an older orp-hud, the list it is sent is counted')
    C.fire('orp-hud:conditionsShown', 3)
    check(count() == 3, 'conditions: orp-hud says how many lines it shows (game buffs included)')
    C.fire('orp-hud:conditions', { { name = 'bleeding' } })
    check(count() == 3, 'conditions: after that, only orp-hud\'s count counts')
end

print(('%d passed, %d failed'):format(passes, failures))
os.exit(failures == 0 and 0 or 1)
