-- orp-admin: /report for players, tools for staff (orp.staff) and admins (orp.admin).
-- Reports live in the resource value 'reports' ({ next = n, open = { [id] = report } }), changed with
-- UpdateResourceKvp so two reports at the same moment never overwrite each other.

local lastReport = {}     -- source -> os.time()

local function log(category, message) print(message); TriggerEvent('orp:log', category, message, {}) end
local function reply(source, text) SendChatMessage(source, text) end
local function isStaff(source) return IsPlayerAceAllowed(source, 'orp.staff') or IsPlayerAceAllowed(source, 'orp.admin') end
local function name(source) local p = GetPlayer(source); return p and p.name or ('#' .. tostring(source)) end

local function staffOnline()
    local list = {}
    for _, s in ipairs(GetPlayers()) do if isStaff(s) then list[#list + 1] = s end end
    return list
end

local function notifyStaff(text)
    for _, s in ipairs(staffOnline()) do reply(s, text) end
end

local function joinArgs(args, from)
    local parts = {}
    for i = from, #args do parts[#parts + 1] = tostring(args[i]) end
    return table.concat(parts, ' ')
end

-- --------------------------------------------------------------- reports

local function addReport(source, text)
    local id
    -- look everything up before the atomic update: its function only changes the stored table
    local online = type(source) == 'number' and source > 0 and GetPlayer(source) ~= nil
    -- source 0 = console/no player (Day8Core 0.7.13 cannot read back negative numbers, issue reported)
    local entry = { source = online and source or 0, steamId = online and GetPlayerSteamId(source) or nil,
                    name = online and name(source) or 'console', text = text, time = os.time() }
    UpdateResourceKvp('reports', function(r)
        r = r or { next = 1, open = {} }
        id = r.next
        r.next = r.next + 1
        entry.id = id
        r.open[tostring(id)] = entry
        -- keep at most MaxOpenReports: drop the oldest
        local ids = {}
        for k in pairs(r.open) do ids[#ids + 1] = tonumber(k) end
        table.sort(ids)
        while #ids > Config.MaxOpenReports do r.open[tostring(table.remove(ids, 1))] = nil end
        return r
    end)
    return id
end

local function closeReport(id)
    local closed
    UpdateResourceKvp('reports', function(r)
        r = r or { next = 1, open = {} }
        closed = r.open[tostring(id)]
        r.open[tostring(id)] = nil
        return r
    end)
    return closed
end

local function openReports()
    local r = GetResourceKvp('reports') or { open = {} }
    local list = {}
    for _, rep in pairs(r.open or {}) do list[#list + 1] = rep end
    table.sort(list, function(a, b) return a.id < b.id end)
    return list
end

RegisterCommand('report', function(source, args)
    local text = joinArgs(args, 1):sub(1, Config.MaxReportLength)
    if text == '' then return reply(source, 'Usage: /report <what happened>') end
    local now = os.time()
    if lastReport[source] and now - lastReport[source] < Config.ReportCooldown then
        return reply(source, ('Wait %d s before the next report.'):format(Config.ReportCooldown - (now - lastReport[source])))
    end
    lastReport[source] = now
    local id = addReport(source, text)
    reply(source, ('Report #%d sent to the staff. Thanks.'):format(id))
    local online = #staffOnline()
    notifyStaff(('[ff8800][Report #%d][-] %s (id %d): %s'):format(id, name(source), source, text))
    log('report', ('#%d by %s (%s): %s%s'):format(id, name(source), GetPlayerSteamId(source) or '?', text,
        online == 0 and ' (no staff online)' or ''))
end, { help = 'Sends a message to the staff', params = { { name = 'text', help = 'what happened' } } })

RegisterCommand('reports', function(source)
    local list = openReports()
    if #list == 0 then return reply(source, 'No open reports.') end
    for i = 1, math.min(10, #list) do
        local r = list[i]
        reply(source, ('#%d %s (id %s): %s'):format(r.id, r.name, tostring(r.source), r.text))
    end
    if #list > 10 then reply(source, ('... and %d more'):format(#list - 10)) end
end, { ace = 'orp.staff', help = 'Lists open reports' })

RegisterCommand('closereport', function(source, args)
    local id = tonumber(args[1])
    if not id then return reply(source, 'Usage: /closereport <number> [note]') end
    local r = closeReport(id)
    if not r then return reply(source, ('No open report #%d.'):format(id)) end
    local note = joinArgs(args, 2)
    reply(source, ('Report #%d closed.'):format(id))
    if type(r.source) == "number" and r.source > 0 and GetPlayer(r.source) and GetPlayerSteamId(r.source) == r.steamId then
        reply(r.source, ('Your report #%d was handled by %s.%s'):format(id, name(source), note ~= '' and (' ' .. note) or ''))
    end
    log('admin', ('%s closed report #%d%s'):format(name(source), id, note ~= '' and (': ' .. note) or ''))
end, { ace = 'orp.staff', help = 'Closes a report', params = { { name = 'number' }, { name = 'note', help = 'optional' } } })

-- ----------------------------------------------------------------- staff

RegisterCommand('staff', function(source)
    local list = staffOnline()
    if #list == 0 then return reply(source, 'No staff online. Use /report; they see it when they join.') end
    local names = {}
    for _, s in ipairs(list) do names[#names + 1] = name(s) end
    reply(source, 'Staff online: ' .. table.concat(names, ', '))
end, { help = 'Shows which staff members are online' })

RegisterCommand('announce', function(source, args)
    local text = joinArgs(args, 1)
    if text == '' then return reply(source, 'Usage: /announce <text>') end
    SendChatMessage(-1, Config.AnnouncePrefix .. text)
    log('admin', ('%s announced: %s'):format(name(source), text))
end, { ace = 'orp.staff', help = 'Sends an announcement to everyone', params = { { name = 'text' } } })

RegisterCommand('kick', function(source, args)
    local target = tonumber(args[1])
    if not target or not GetPlayer(target) then return reply(source, 'Usage: /kick <player id> <reason>') end
    local reason = joinArgs(args, 2)
    if reason == '' then reason = 'Kicked by the staff' end
    local who = name(target)
    DropPlayer(target, reason)
    reply(source, ('%s kicked.'):format(who))
    log('admin', ('%s kicked %s: %s'):format(name(source), who, reason))
end, { ace = 'orp.staff', help = 'Kicks a player', params = { { name = 'id' }, { name = 'reason' } } })

local DURATION = { ['permanent'] = true }
local function isDuration(s) return s and (DURATION[s] or s:match('^%d+[mhdw]$')) end

RegisterCommand('ban', function(source, args)
    local target = tonumber(args[1])
    if not target or not GetPlayer(target) then return reply(source, 'Usage: /ban <player id> [30m|12h|7d|2w|permanent] <reason>') end
    local duration, from = Config.DefaultBanDuration, 2
    if isDuration(args[2]) then duration, from = args[2], 3 end
    local reason = joinArgs(args, from)
    if reason == '' then return reply(source, 'Give a reason: /ban <id> [duration] <reason>') end
    local who, sid = name(target), GetPlayerSteamId(target)
    BanPlayer(target, reason, duration)
    reply(source, ('%s banned (%s).'):format(who, duration))
    log('admin', ('%s banned %s (%s) for %s: %s'):format(name(source), who, sid or '?', duration, reason))
end, { ace = 'orp.admin', help = 'Bans a player', params = { { name = 'id' }, { name = 'duration', help = '30m, 12h, 7d, 2w or permanent' }, { name = 'reason' } } })

RegisterCommand('unban', function(source, args)
    local sid = args[1]
    if not sid then return reply(source, 'Usage: /unban <SteamID64>') end
    local ok = UnbanIdentifier(sid)
    reply(source, ok and 'Unbanned.' or 'No ban found for that Steam id.')
    if ok then log('admin', ('%s unbanned %s'):format(name(source), sid)) end
end, { ace = 'orp.admin', help = 'Lifts a ban', params = { { name = 'steamid' } } })

RegisterCommand('bans', function(source)
    local bans = GetBans() or {}
    if #bans == 0 then return reply(source, 'No bans.') end
    for i = math.max(1, #bans - 4), #bans do
        local b = bans[i]
        reply(source, ('%s (%s): %s, %s'):format(b.name or '?', b.steamId or '?', b.reason or '', b.permanent and 'permanent' or ('until ' .. tostring(b.expires))))
    end
    reply(source, ('%d bans in total.'):format(#bans))
end, { ace = 'orp.admin', help = 'Shows the last bans' })

-- tell staff about open reports when they join
AddEventHandler('playerSpawned', function(player)
    if not isStaff(player.source) then return end
    local n = #openReports()
    if n > 0 then reply(player.source, ('[ff8800]%d open report(s).[-] /reports to see them.'):format(n)) end
end)

AddEventHandler('playerDropped', function(player) lastReport[player.source] = nil end)

exports('GetOpenReports', openReports)
exports('AddReport', function(source, text) return addReport(source, tostring(text):sub(1, Config.MaxReportLength)) end)
exports('CloseReport', closeReport)
