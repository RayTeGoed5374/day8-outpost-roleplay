local core = exports['orp-core']
local feedPosts = {}
local lastPostAt = {}

local function charId(source)
    local byChar = rawget(_G, 'GetPlayerCharacterId')
    local id = byChar and byChar(source) or GetPlayerSteamId(source)
    return id and tostring(id) or tostring(source)
end

local function phoneNumberFor(cid)
    local hash = 0
    for i = 1, #cid do hash = (hash * 31 + string.byte(cid, i)) % 900000 end
    return string.format('555-%04d', (hash % 9000) + 1000)
end

local function loadInbox(cid)
    local raw = GetResourceKvp('sms:' .. cid)
    if raw and raw ~= '' then
        local ok, t = pcall(json.decode, raw)
        if ok and type(t) == 'table' then return t end
    end
    return {}
end

local function saveInbox(cid, inbox)
    while #inbox > 30 do table.remove(inbox, 1) end
    SetResourceKvp('sms:' .. cid, json.encode(inbox))
end

local function withPhone(source, done)
    if Config.RequirePhoneItem ~= true then return done(true) end
    GetItemCount(source, Config.PhoneItem or 'resourceElectricParts', function(n) done((n or 0) > 0) end)
end

local function buildState(source)
    local cid = charId(source)
    local ch = core:GetCharacter(source) or {}
    local job = core:GetJob(source) or { label = 'Unemployed' }
    local contacts = {}
    for _, pid in ipairs(GetPlayers()) do
        if pid ~= source then
            local oc = core:GetCharacter(pid)
            contacts[#contacts + 1] = {
                id = pid,
                name = (oc and oc.name) or GetPlayerName(pid) or ('Player ' .. tostring(pid)),
                number = phoneNumberFor(charId(pid)),
            }
        end
    end
    return {
        name = ch.name or GetPlayerName(source) or 'Citizen',
        number = phoneNumberFor(cid),
        job = job.label or 'Unemployed',
        onDuty = core:IsOnDuty(source) == true,
        cash = core:GetMoney(source, 'cash') or 0,
        bank = core:GetMoney(source, 'bank') or 0,
        inbox = loadInbox(cid),
        contacts = contacts,
        feed = feedPosts,
    }
end

local lastAt = {}

local function tooSoon(src, what, seconds)
    local key = what .. ':' .. tostring(src)
    local now = os.time()
    if lastAt[key] and now - lastAt[key] < (tonumber(seconds) or 0) then return true end
    lastAt[key] = now
    return false
end

AddEventHandler('playerDropped', function(player)
    if not player or not player.source then return end
    for _, what in ipairs({ 'sms', 'call', 'transfer' }) do lastAt[what .. ':' .. tostring(player.source)] = nil end
end)

RegisterNetEvent('orp-phone:open', function()
    local source = source
    withPhone(source, function(has)
        if not has then
            Notify(source, 'You need a phone first.', { type = 'error' })
            return
        end
        TriggerClientEvent('orp-phone:state', source, buildState(source), true)
    end)
end)

RegisterNetEvent('orp-phone:transfer', function(targetId, amount)
    local source = source
    if tooSoon(source, 'transfer', Config.SmsCooldownSec) then return end
    targetId = tonumber(targetId)
    amount = math.floor(tonumber(amount) or 0)
    if not targetId or targetId == source or amount <= 0 then
        Notify(source, 'Enter a valid player ID and amount.', { type = 'error' })
        return
    end
    if not GetPlayer(targetId) then
        Notify(source, 'That player is not online.', { type = 'error' })
        return
    end
    local ok, err = core:TransferMoney(source, targetId, 'bank', amount, 'phone transfer')
    if not ok then
        Notify(source, 'Transfer failed: ' .. tostring(err), { type = 'error' })
        return
    end
    Notify(source, string.format('Sent $%d to #%d', amount, targetId), { type = 'success' })
    Notify(targetId, string.format('Received $%d via bank transfer from #%d', amount, source), { type = 'success' })
    TriggerClientEvent('orp-phone:state', source, buildState(source), false)
end)

RegisterNetEvent('orp-phone:sms', function(targetId, text)
    local source = source
    if tooSoon(source, 'sms', Config.SmsCooldownSec) then return Notify(source, 'Wait a moment before the next message.', { type = 'info' }) end
    targetId = tonumber(targetId)
    text = tostring(text or ''):gsub('^%s+', ''):gsub('%s+$', '')
    if not targetId or text == '' or #text > 200 then return end
    if not GetPlayer(targetId) then
        Notify(source, 'Recipient is offline.', { type = 'error' })
        return
    end
    local fromChar = core:GetCharacter(source)
    local fromName = (fromChar and fromChar.name) or GetPlayerName(source) or 'Unknown'
    local msg = { from = fromName, fromId = source, text = text, time = os.date('%H:%M') }
    local targetCid = charId(targetId)
    local inbox = loadInbox(targetCid)
    inbox[#inbox + 1] = msg
    saveInbox(targetCid, inbox)
    Notify(source, 'SMS sent.', { type = 'success' })
    Notify(targetId, string.format('SMS from %s: %s', fromName, text:sub(1, 60)), { type = 'info' })
    TriggerClientEvent('orp-phone:state', source, buildState(source), false)
end)

RegisterNetEvent('orp-phone:callService', function(service, message)
    local source = source
    service = tostring(service or 'police'):sub(1, 32)
    message = tostring(message or ''):sub(1, 200):gsub('^%s+', ''):gsub('%s+$', '')
    if message == '' then message = 'Assistance requested' end
    if not (core:GetJobs() or {})[service] then return end
    if tooSoon(source, 'call', Config.CallCooldownSec) then return Notify(source, 'You just called; wait a little.', { type = 'info' }) end
    local p = GetPlayer(source)
    local ch = core:GetCharacter(source)
    local caller = (ch and ch.name) or (p and p.name) or 'Citizen'
    local okDisp, dispatch = pcall(function() return exports['orp-dispatch'] end)
    if okDisp and dispatch and dispatch.AddCall then
        pcall(function() dispatch:AddCall(service, source, message, p and p.position or nil) end)
    else
        for _, pid in ipairs(core:GetPlayersOnDuty(service) or {}) do
            Notify(pid, string.format('[%s CALL] %s: %s', string.upper(service), caller, message), { type = 'info' })
        end
    end
    Notify(source, 'Sent call to ' .. service .. '.', { type = 'success' })
end)

RegisterNetEvent('orp-phone:postFeed', function(text)
    local source = source
    text = tostring(text or ''):gsub('^%s+', ''):gsub('%s+$', '')
    if text == '' or #text > 180 then return end
    local now = os.time()
    local cd = tonumber(Config.PostCooldownSec) or 15
    if lastPostAt[source] and (now - lastPostAt[source]) < cd then
        Notify(source, 'Please wait a moment before posting again.', { type = 'info' })
        return
    end
    lastPostAt[source] = now
    local ch = core:GetCharacter(source)
    table.insert(feedPosts, 1, {
        author = (ch and ch.name) or GetPlayerName(source) or 'Citizen',
        text = text,
        time = os.date('%H:%M'),
    })
    local cap = tonumber(Config.FeedMaxPosts) or 25
    while #feedPosts > cap do table.remove(feedPosts) end
    TriggerClientEvent('orp-phone:state', source, buildState(source), false)
end)

-- The city feed only lives in memory: keep it over an ensure of this resource, start empty after a server start.
AddEventHandler('onResourceStop', function(name)
    if name == GetCurrentResourceName() then SetResourceKvp('feed', feedPosts) end
end)

AddEventHandler('onResourceStart', function(name, restarted)
    if name ~= GetCurrentResourceName() then return end
    local saved = GetResourceKvp('feed')
    DeleteResourceKvp('feed')
    if restarted and type(saved) == 'table' then
        for _, post in ipairs(saved) do feedPosts[#feedPosts + 1] = post end
    end
end)
