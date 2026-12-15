-- orp-logs: listens to 'orp:log' (category, message, data) from every ORP resource and sends batches
-- of Discord embeds. Webhook addresses come from day8.cfg convars, never from config.lua (players get
-- config.lua). Other resources can also call exports['orp-logs']:Log(category, message).

local queue = {}          -- category -> list of { text, time }
local backoffUntil = 0    -- os.time() before which nothing is sent (Discord rate limit)

local function webhook(category)
    local per = GetConvar('orp_logs_webhook_' .. category, '')
    if per ~= '' then return per end
    return GetConvar('orp_logs_webhook', '')
end

local function enqueue(category, message)
    local cat = Config.Categories[category]
    if not cat or not cat.enabled then return end
    queue[category] = queue[category] or {}
    local q = queue[category]
    if #q >= 200 then table.remove(q, 1) end      -- never grow without limit when Discord is down
    q[#q + 1] = { text = tostring(message):sub(1, 900), time = os.date('!%H:%M:%S') }
end

local function post(url, payload, category)
    local body = json.serialize(payload)
    if Config.DryRun then
        print(('dry run %s -> %s'):format(category, body))
        return
    end
    PerformHttpRequest(url, function(status, resp)
        if status == 429 then
            backoffUntil = os.time() + 15
            print(('Discord rate limit for %s; waiting 15 s'):format(category))
        elseif status == 0 or status >= 400 then
            print(('sending %s failed: HTTP %s %s'):format(category, tostring(status), tostring(resp):sub(1, 200)))
        end
    end, 'POST', body, { ['Content-Type'] = 'application/json' })
end

local function flush()
    if os.time() >= backoffUntil then
        for category, q in pairs(queue) do
            if #q > 0 then
                local url = webhook(category)
                if url == '' and not Config.DryRun then
                    queue[category] = {}     -- no webhook set: drop quietly (documented)
                else
                    -- one embed per batch, lines joined, at most 3800 characters; the rest waits
                    local lines, size, n = {}, 0, 0
                    for _, m in ipairs(q) do
                        local line = ('`%s` %s'):format(m.time, m.text)
                        if size + #line + 1 > 3800 then break end
                        lines[#lines + 1] = line; size = size + #line + 1; n = n + 1
                    end
                    for _ = 1, n do table.remove(q, 1) end
                    local cat = Config.Categories[category]
                    post(url, {
                        username = Config.Username,
                        embeds = { { title = cat.title, color = cat.color, description = table.concat(lines, '\n'),
                                     footer = { text = GetConvar('sv_hostname', 'Day8 server') } } },
                    }, category)
                end
            end
        end
    end
    SetTimeout(math.max(1, Config.BatchSeconds) * 1000, flush)
end

AddEventHandler('orp:log', function(category, message, data)
    enqueue(category, message)
end)

if Config.LogJoins then
    AddEventHandler('playerJoined', function(player)
        enqueue('player', ('%s joined (%s)'):format(player.name, player.steamId or '?'))
    end)
    AddEventHandler('playerDropped', function(player, reason)
        enqueue('player', ('%s left%s'):format(player.name, reason and reason ~= '' and (' (' .. reason .. ')') or ''))
    end)
end

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    local set = webhook('money') ~= '' or webhook('admin') ~= ''
    print(('started: %s, batches every %d s%s'):format(set and 'webhook set' or 'no webhook (set orp_logs_webhook in day8.cfg)',
        Config.BatchSeconds, Config.DryRun and ', DRY RUN' or ''))
    SetTimeout(math.max(1, Config.BatchSeconds) * 1000, flush)
end)

exports('Log', function(category, message) enqueue(category, message); return true end)
