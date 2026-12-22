-- Runs orp-map's server script against stub natives (waypoints), and checks the page closes on the configured key.
-- usage: luajit tests/stub_run.lua <path to resources/[orp]/orp-map>   (LuaJIT or Lua 5.1: uses setfenv)
local dir = assert(arg[1], 'usage: luajit tests/stub_run.lua <orp-map folder>')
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

local function newWorld(store, before)
    local W = { kvp = store or {}, players = {}, sent = {}, handlers = {}, events = {}, blips = {} }
    local S = { pairs = pairs, ipairs = ipairs, next = next, type = type, tostring = tostring, tonumber = tonumber, math = math, string = string,
        table = table, os = os, pcall = pcall, error = error, print = function() end, select = select, rawget = rawget }
    S._G = S
    S.GetResourceKvp = function(k) return deepcopy(W.kvp[k]) end
    S.SetResourceKvp = function(k, v) W.kvp[k] = deepcopy(v) end
    S.DeleteResourceKvp = function(k) W.kvp[k] = nil end
    S.GetResourceKvpKeys = function(prefix) local t = {} for k in pairs(W.kvp) do if k:sub(1, #prefix) == prefix then t[#t + 1] = k end end return t end
    S.GetPlayers = function() local t = {} for s in pairs(W.players) do t[#t + 1] = s end return t end
    S.GetPlayerSteamId = function(src) return W.players[src] and ('Steam_' .. W.players[src]) or nil end
    S.GetPlayerName = function(src) return 'P' .. src end
    S.GetMapInfo = function() return { minX = -3000, maxX = 3000, minZ = -3000, maxZ = 3000 } end
    S.GetTerrainHeight = function() return 61 end
    S.AddBlip = function(id, o) W.blips[id] = deepcopy(o) end
    S.RemoveBlip = function(id) W.blips[id] = nil return true end
    S.TriggerClientEvent = function(name, src, ...) W.sent[#W.sent + 1] = { name = name, src = src, args = { ... } } end
    S.RegisterNetEvent = function(name, fn) W.handlers[name] = fn end
    S.AddEventHandler = function(name, fn) W.events[name] = W.events[name] or {}; table.insert(W.events[name], fn) end
    S.GetCurrentResourceName = function() return 'orp-map' end
    local cfgEnv = {}
    local cf = assert(loadfile(dir .. '/config.default.lua'))
    setfenv(cf, cfgEnv); cf()
    S.Config = cfgEnv.Config
    local f = assert(loadfile(dir .. '/server/main.lua'))
    setfenv(f, S); f()
    function W.net(src, name, ...) S.source = src; W.handlers[name](...) end
    function W.fire(name, ...) for _, fn in ipairs(W.events[name] or {}) do fn(...) end end
    if before then before(W) end
    W.fire('onResourceStart', 'orp-map', store ~= nil)
    return W
end

-- 1. a waypoint: a blip only for that player; values outside the map or not a number are refused
do
    local W = newWorld()
    W.players[1] = '7656001'
    W.net(1, 'orp-map:setWaypoint', 100, 200, 'Home')
    check(W.blips['wp:1'] and W.blips['wp:1'].visibleTo[1] == 1 and W.blips['wp:1'].pos.y == 61, 'waypoint: a blip for that player, on the ground')
    W.net(1, 'orp-map:setWaypoint', 0 / 0, 5, 'x')
    W.net(1, 'orp-map:setWaypoint', 1e9, 5, 'x')
    check(W.blips['wp:1'].pos.x == 100, 'waypoint: not a number or outside the map is refused')
    W.net(1, 'orp-map:clearWaypoint')
    check(W.blips['wp:1'] == nil and W.kvp['wp:1'] == nil, 'waypoint: cleared')
    local last = W.sent[#W.sent]
    check(last and last.name == 'orp-map:waypoint' and last.src == 1 and last.args[1] == false, 'waypoint: the player\'s screens (map, minimap) hear it is gone')
end

-- 2. an ensure keeps the waypoint for the same player, not for someone else on that source
do
    local W = newWorld()
    W.players[1] = '7656001'
    W.net(1, 'orp-map:setWaypoint', 100, 200, 'Home')
    local W2 = newWorld(W.kvp, function(w) w.players[1] = '7656001' end)
    check(W2.blips['wp:1'] and W2.blips['wp:1'].label == 'Home', 'ensure: the waypoint is kept')
    local W3 = newWorld(W.kvp, function(w) w.players[1] = '7656999' end)
    check(W3.blips['wp:1'] == nil, 'ensure: another player on that source does not get it')
end

-- 3. the page closes on the configured key (sent with the open message), not on a fixed M
do
    local fh = assert(io.open(dir .. '/ui/index.html', 'r'))
    local page = fh:read('*a')
    fh:close()
    local cf = assert(io.open(dir .. '/client/main.lua', 'r'))
    local client = cf:read('*a')
    cf:close()
    check(client:find("key = Config.Key", 1, true) ~= nil and page:find('closeKey = keyName(d.key)', 1, true) ~= nil
        and page:find("e.key.toLowerCase() === 'm'", 1, true) == nil, 'page: closes on Config.Key')
end

print(('%d passed, %d failed'):format(passes, failures))
os.exit(failures == 0 and 0 or 1)
