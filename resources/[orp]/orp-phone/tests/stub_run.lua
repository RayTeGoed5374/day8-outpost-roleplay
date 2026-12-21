-- Runs orp-phone's server script against stub natives and a fake orp-core.
-- usage: luajit tests/stub_run.lua <path to resources/[orp]/orp-phone>   (LuaJIT or Lua 5.1: uses setfenv)
local dir = assert(arg[1], 'usage: luajit tests/stub_run.lua <orp-phone folder>')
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

-- A tiny JSON decoder for the 0.2 inbox string (arrays of flat objects with string values).
local function jsonDecode(s)
    local out = {}
    for obj in s:gmatch('{(.-)}') do
        local t = {}
        for k, v in obj:gmatch('"(%w+)"%s*:%s*"(.-)"') do t[k] = v end
        out[#out + 1] = t
    end
    return out
end

local function newWorld(store)
    local W = { kvp = store or {}, online = {}, chars = {}, names = {}, money = {}, onDuty = {}, notes = {}, sent = {},
        handlers = {}, events = {}, exports = {}, time = { 12, 17, 30 } }
    local S = { pairs = pairs, ipairs = ipairs, next = next, type = type, tostring = tostring, tonumber = tonumber, math = math,
        string = string, table = table, os = os, pcall = pcall, error = error, print = function() end, select = select, rawget = rawget }
    S._G = S
    S.json = { decode = jsonDecode, encode = function() return '' end }
    S.GetResourceKvp = function(k) return deepcopy(W.kvp[k]) end
    S.SetResourceKvp = function(k, v) W.kvp[k] = deepcopy(v) end
    S.DeleteResourceKvp = function(k) W.kvp[k] = nil end
    S.GetPlayers = function() local t = {} for _, s in ipairs(W.online) do t[#t + 1] = s end return t end
    S.GetPlayerCharacterId = function(src) return W.chars[src] end
    S.GetPlayerSteamId = function(src) return 'steam' .. src end
    S.GetPlayerName = function(src) return W.names[src] end
    S.GetPlayer = function(src) return { source = src, name = W.names[src], position = { x = 1, y = 2, z = 3 } } end
    S.GetWorldTime = function() return W.time[1], W.time[2], W.time[3] end
    S.Notify = function(src, text, opts) W.notes[#W.notes + 1] = { src = src, text = text, type = opts and opts.type } end
    S.TriggerClientEvent = function(name, src, ...) W.sent[#W.sent + 1] = { name = name, src = src, args = { ... } } end
    S.RegisterNetEvent = function(name, fn) W.handlers[name] = fn end
    S.AddEventHandler = function(name, fn) W.events[name] = fn end
    S.GetItemCount = function(src, item, cb) cb(0) end
    local core = {
        GetCharacter = function(_, src) return W.names[src] and { name = W.names[src] } or nil end,
        GetJob = function() return { label = 'Unemployed' } end,
        IsOnDuty = function() return false end,
        GetMoney = function(_, src, acc) return (W.money[src] or {})[acc] or 0 end,
        TransferMoney = function(_, from, to, acc, amount)
            local f = W.money[from] or {}
            if (f[acc] or 0) < amount then return false, 'not enough money' end
            f[acc] = f[acc] - amount
            W.money[to] = W.money[to] or {}
            W.money[to][acc] = (W.money[to][acc] or 0) + amount
            return true
        end,
        GetJobs = function() return { police = {}, ambulance = {}, mechanic = {}, taxi = {} } end,
        GetPlayersOnDuty = function(_, id) return W.onDuty[id] or {} end,
    }
    S.exports = setmetatable({}, {
        __index = function(_, res)
            if res == 'orp-core' then return core end
            if res == 'orp-dispatch' then error('no running resource orp-dispatch') end
            return nil
        end,
        __call = function(_, name, fn) W.exports[name] = fn end,
    })
    local cfgEnv = {}
    local cf = assert(loadfile(dir .. '/config.default.lua'))
    setfenv(cf, cfgEnv); cf()
    S.Config = cfgEnv.Config
    local f = assert(loadfile(dir .. '/server/main.lua'))
    setfenv(f, S); f()

    function W.join(src, cid, name, bank)
        W.online[#W.online + 1] = src
        W.chars[src] = cid; W.names[src] = name
        W.money[src] = { bank = bank or 1000, cash = 50 }
    end
    function W.leave(src)
        for i, s in ipairs(W.online) do if s == src then table.remove(W.online, i) break end end
        W.events.playerDropped({ source = src })
    end
    function W.fire(src, name, ...)
        S.source = src
        W.handlers[name](...)
    end
    function W.lastState(src)
        for i = #W.sent, 1, -1 do
            local e = W.sent[i]
            if e.name == 'orp-phone:state' and e.src == src then return e.args[1], e.args[2] end
        end
    end
    function W.noted(src, pat)
        for _, n in ipairs(W.notes) do if n.src == src and n.text:find(pat, 1, true) then return true end end
        return false
    end
    function W.msgs(cid) return W.kvp['msgs:' .. cid] or {} end
    function W.clock(sec) os.time = function() return sec end end
    W.clock(1000)
    return W
end

-- the same first choice as the server (version 0.2's number)
local function firstChoice(cid)
    local hash = 0
    for i = 1, #cid do hash = (hash * 31 + string.byte(cid, i)) % 900000 end
    return (hash % 9000) + 1000
end

-- 1. numbers: one per character, kept, the 0.2 number first, never twice
do
    local W = newWorld()
    W.join(1, 'charA', 'Alice Adams'); W.join(2, 'charB', 'Bob Brown')
    W.fire(1, 'orp-phone:open')
    local st, openNow = W.lastState(1)
    check(st and openNow == true and st.me.number == string.format('555-%04d', firstChoice('charA')), 'numbers: the first number is the one 0.2 showed')
    W.fire(1, 'orp-phone:open')
    check(W.lastState(1).me.number == st.me.number, 'numbers: the same number at the next open')
    check(W.kvp['owner:' .. st.me.number] == 'charA', 'numbers: the number book knows the owner')
    -- another character whose first choice is taken gets the next free number
    local W2 = newWorld()
    W2.kvp['owner:' .. string.format('555-%04d', firstChoice('charC'))] = 'someoneElse'
    W2.join(3, 'charC', 'Carl'); W2.fire(3, 'orp-phone:open')
    local n = W2.lastState(3).me.number
    check(n ~= string.format('555-%04d', firstChoice('charC')) and W2.kvp['owner:' .. n] == 'charC', 'numbers: a taken number is never given twice')
    local dirList = W.lastState(1).directory
    check(type(dirList) == 'table' and #dirList == 1 and dirList[1].name == 'Bob Brown', 'numbers: the directory lists the others in town')
end

-- 2. messages: online and offline, both sides keep the conversation, unread and read
do
    local W = newWorld()
    W.join(1, 'charA', 'Alice'); W.join(2, 'charB', 'Bob')
    W.fire(1, 'orp-phone:open'); W.fire(2, 'orp-phone:open')
    local na, nb = W.lastState(1).me.number, W.lastState(2).me.number
    W.fire(1, 'orp-phone:sms', nb, '  hello Bob  ')
    local a, b = W.msgs('charA'), W.msgs('charB')
    check(#a == 1 and a[1].dir == 'out' and a[1].peer == nb and a[1].text == 'hello Bob', 'sms: the sender keeps the sent message')
    check(#b == 1 and b[1].dir == 'in' and b[1].peer == na and b[1].read == false, 'sms: the receiver gets it unread')
    check(W.noted(2, 'Message from ' .. na), 'sms: the receiver is told')
    local bs, bOpen = W.lastState(2)
    check(bOpen == false and #bs.messages == 1, 'sms: an open phone updates at once')
    W.fire(2, 'orp-phone:read', na)
    check(W.msgs('charB')[1].read == true, 'sms: read marks the conversation read')
    W.clock(1003)
    W.leave(2)
    W.fire(1, 'orp-phone:sms', nb, 'are you there?')
    check(#W.msgs('charB') == 2, 'sms: a text reaches a character who is not in town')
    W.clock(1006)
    W.fire(1, 'orp-phone:sms', '555-0001', 'x')
    check(W.noted(1, 'not a phone number'), 'sms: 555-0001 is no number')
    W.clock(1009)
    W.fire(1, 'orp-phone:sms', '555-9999', 'x')
    check(W.noted(1, 'No phone has the number 555-9999'), 'sms: an unknown number is refused')
    W.clock(1012)
    W.fire(1, 'orp-phone:sms', na, 'me')
    check(W.noted(1, 'your own number'), 'sms: texting yourself is refused')
    W.fire(1, 'orp-phone:sms', nb, 'again')
    check(W.noted(1, 'Wait a moment'), 'sms: two texts in a row are paced')
end

-- 3. contacts
do
    local W = newWorld()
    W.join(1, 'charA', 'Alice')
    W.fire(1, 'orp-phone:open')
    W.fire(1, 'orp-phone:contact', 'save', '5551234', '  Zed  ')
    W.fire(1, 'orp-phone:contact', 'save', '555-2345', 'amy')
    local c = W.kvp['contacts:charA']
    check(c and #c == 2 and c[1].name == 'amy' and c[2].number == '555-1234' and c[2].name == 'Zed', 'contacts: saved, sorted by name, numbers written 555-1234')
    W.fire(1, 'orp-phone:contact', 'save', '555-1234', 'Zed Z')
    check(#W.kvp['contacts:charA'] == 2, 'contacts: saving a number again renames it')
    W.fire(1, 'orp-phone:contact', 'save', '555-3456', '   ')
    check(W.noted(1, 'Give the contact a name') and #W.kvp['contacts:charA'] == 2, 'contacts: a contact needs a name')
    W.fire(1, 'orp-phone:contact', 'delete', '555-2345')
    check(#W.kvp['contacts:charA'] == 1, 'contacts: delete')
end

-- 4. bank transfers to a number
do
    local W = newWorld()
    W.join(1, 'charA', 'Alice', 500); W.join(2, 'charB', 'Bob', 0)
    W.fire(1, 'orp-phone:open'); W.fire(2, 'orp-phone:open')
    local nb = W.lastState(2).me.number
    W.fire(1, 'orp-phone:transfer', nb, '120.9')
    check(W.money[1].bank == 380 and W.money[2].bank == 120, 'transfer: $120 moves from bank to bank')
    local a, b = W.msgs('charA'), W.msgs('charB')
    check(a[#a].money == 120 and b[#b].money == 120 and b[#b].dir == 'in', 'transfer: both conversations show it')
    W.clock(1010)
    W.fire(1, 'orp-phone:transfer', nb, 1000)
    check(W.noted(1, 'Transfer failed') and W.money[2].bank == 120, 'transfer: not more than the account holds')
    W.clock(1020)
    W.leave(2)
    W.fire(1, 'orp-phone:transfer', nb, 10)
    check(W.noted(1, 'has to be in town'), 'transfer: the receiver must be in town')
    W.clock(1030)
    W.fire(1, 'orp-phone:transfer', nb, 1e9)
    check(W.noted(1, 'at most'), 'transfer: one transfer has a maximum')
end

-- 5. the feed survives a restart; 0.2 texts become one old conversation
do
    local W = newWorld()
    W.join(1, 'charA', 'Alice')
    W.fire(1, 'orp-phone:open')
    W.fire(1, 'orp-phone:postFeed', 'Selling a truck')
    local W2 = newWorld(W.kvp)
    W2.join(1, 'charA', 'Alice'); W2.fire(1, 'orp-phone:open')
    local feed = W2.lastState(1).feed
    check(#feed == 1 and feed[1].text == 'Selling a truck' and feed[1].author == 'Alice', 'feed: posts are kept after a restart')
    local W3 = newWorld({ ['sms:charA'] = '[{"from":"Old Pal","text":"hi there","time":"10:00"}]' })
    W3.join(1, 'charA', 'Alice'); W3.fire(1, 'orp-phone:open')
    local m = W3.msgs('charA')
    check(#m == 1 and m[1].peer == 'old:Old Pal' and m[1].text == 'hi there' and W3.kvp['sms:charA'] == nil, 'migration: 0.2 texts are kept as an old conversation')
end

-- 6. service calls and the exports
do
    local W = newWorld()
    W.join(1, 'charA', 'Alice'); W.join(2, 'charB', 'Officer Bob')
    W.onDuty.police = { 2 }
    W.fire(1, 'orp-phone:callService', 'taxi', 'x')
    check(W.noted(1, 'not available'), 'call: a job that is not a 911 service is refused')
    W.fire(1, 'orp-phone:callService', 'police', 'robbery at the bank')
    check(W.noted(2, '[POLICE CALL] Alice: robbery at the bank') and W.noted(1, '1 on duty'), 'call: without orp-dispatch the officers on duty are told')
    W.fire(2, 'orp-phone:open')
    local nb = W.lastState(2).me.number
    check(W.exports.GetPhoneNumber(2) == nb and W.exports.GetPlayerByNumber(nb) == 2, 'exports: number of a player and player of a number')
    local ok = W.exports.SendText(nb, 'Bank', 'Your loan is due')
    local m = W.msgs('charB')
    check(ok == true and m[#m].peer == 'svc:Bank' and m[#m].read == false, 'exports: SendText leaves a service message')
end

print(('%d passed, %d failed'):format(passes, failures))
os.exit(failures == 0 and 0 or 1)
