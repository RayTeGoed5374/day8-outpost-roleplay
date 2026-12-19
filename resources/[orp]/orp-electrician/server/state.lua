local RES = GetCurrentResourceName()

Electrician = {
    gridEnabled = false,
    gridMode = 'unknown',
    plant = nil,
    substations = {},
    transformers = {},
    streetlights = {},
    windFeeds = {},
    links = {},
    faults = {},
    workOrders = {},
    properties = {},
    nextFaultId = 1,
    nextOrderId = 1,
    dirty = {},
    panelOpen = {},
    craftingBusy = {},
}

function Electrician.native(name)
    return rawget(_G, name)
end

function Electrician.isPowerGridAvailable()
    local getMode = Electrician.native('GetPowerMode')
    if getMode then
        local ok, mode = pcall(getMode)
        if ok and type(mode) == 'string' then
            Electrician.gridMode = mode
            if mode ~= 'day8' then
                return false
            end
        end
    else
        Electrician.gridMode = 'day8'
    end
    return Electrician.native('AddPowerNode') ~= nil
        and Electrician.native('LinkPower') ~= nil
        and Electrician.native('GetPowerNode') ~= nil
end

function Electrician.core()
    local ok, c = pcall(function() return exports['orp-core'] end)
    return ok and c or nil
end

function Electrician.housing()
    local ok, h = pcall(function() return exports['orp-housing'] end)
    return ok and h or nil
end

function Electrician.power()
    local ok, p = pcall(function() return exports['orp-power'] end)
    return ok and p or nil
end

function Electrician.billing()
    local ok, b = pcall(function() return exports['orp-billing'] end)
    return ok and b or nil
end

function Electrician.charId(player)
    if type(player) == 'string' then
        return (player:match('^%d+$') or player:match('^%d+#%d+$')) and player or nil
    end
    if type(player) ~= 'number' or player <= 0 then return nil end
    local byChar = Electrician.native('GetPlayerCharacterId')
    if byChar then return byChar(player) end
    local s = GetPlayerSteamId(player)
    return s and (s:gsub('^Steam_', '')) or nil
end

function Electrician.sourceOf(id)
    local c = Electrician.core()
    if not c then return nil end
    local ok, list = pcall(function() return c:GetOnlinePlayers() end)
    if not ok or type(list) ~= 'table' then return nil end
    for _, p in ipairs(list) do
        if p.id == id then return p.source end
    end
    return nil
end

function Electrician.nameOf(id)
    local c = Electrician.core()
    if not c or not id then return tostring(id or 'Unknown') end
    local ok, ch = pcall(function() return c:GetCharacter(id) end)
    if ok and type(ch) == 'table' and ch.name then return ch.name end
    return tostring(id)
end

function Electrician.moneyStr(n)
    return (Config.Currency or '$') .. tostring(math.floor(tonumber(n) or 0))
end

function Electrician.posKey(p)
    if type(p) ~= 'table' then return '' end
    return ('%d_%d_%d'):format(math.floor(p.x or 0), math.floor(p.y or 0), math.floor(p.z or 0))
end

function Electrician.dist3(a, b)
    if type(a) ~= 'table' or type(b) ~= 'table' then return 999999 end
    local dx = (a.x or 0) - (b.x or 0)
    local dy = (a.y or 0) - (b.y or 0)
    local dz = (a.z or 0) - (b.z or 0)
    return math.sqrt(dx * dx + dy * dy + dz * dz)
end

function Electrician.dist2d(a, b)
    if type(a) ~= 'table' or type(b) ~= 'table' then return 999999 end
    local dx = (a.x or 0) - (b.x or 0)
    local dz = (a.z or 0) - (b.z or 0)
    return math.sqrt(dx * dx + dz * dz)
end

function Electrician.log(category, message)
    local cat = category or 'job'
    local text = '[orp-electrician] ' .. tostring(message)
    local ok = pcall(function()
        exports['orp-logs']:Log(cat, text)
    end)
    if not ok then
        TriggerEvent('orp:log', cat, text, {})
    end
end

function Electrician.notify(source, text, kind)
    if type(source) ~= 'number' or source <= 0 then return end
    local n = Electrician.native('Notify')
    if n then
        n(source, tostring(text), { type = kind or 'info' })
    else
        SendChatMessage(source, tostring(text))
    end
end

function Electrician.isStaff(source)
    if type(source) ~= 'number' or source <= 0 then return false end
    local ace = Electrician.native('IsPlayerAceAllowed')
    if not ace then return false end
    return ace(source, 'orp.staff') or ace(source, 'orp.admin')
end

function Electrician.getJob(player)
    local c = Electrician.core()
    if not c then
        return { name = 'unemployed', grade = 0, boss = false, label = 'Unemployed', gradeLabel = 'Unemployed' }
    end
    local ok, j = pcall(function() return c:GetJob(player) end)
    if ok and type(j) == 'table' then return j end
    return { name = 'unemployed', grade = 0, boss = false, label = 'Unemployed', gradeLabel = 'Unemployed' }
end

function Electrician.hasJob(player)
    local j = Electrician.getJob(player)
    return j.name == (Config.Job or 'electrician')
end

function Electrician.isOnDuty(player)
    if not Electrician.hasJob(player) then return false end
    local c = Electrician.core()
    if not c then return false end
    local ok, on = pcall(function() return c:IsOnDuty(player) end)
    return ok and on == true
end

function Electrician.canControlGrid(source)
    if Electrician.isStaff(source) then return true end
    if not Electrician.isOnDuty(source) then return false end
    local j = Electrician.getJob(source)
    return j.boss == true or (j.grade or 0) >= (Config.GridControlMinGrade or 4)
end

function Electrician.canControlProperty(source)
    if Electrician.isStaff(source) then return true end
    if not Electrician.isOnDuty(source) then return false end
    local j = Electrician.getJob(source)
    return j.boss == true or (j.grade or 0) >= (Config.PropertyControlMinGrade or 2)
end

function Electrician.getOnlineElectricians(dutyOnly)
    local c = Electrician.core()
    if not c then return {} end
    local ok, list = pcall(function() return c:GetOnlinePlayers() end)
    if not ok or type(list) ~= 'table' then return {} end
    local out = {}
    for _, p in ipairs(list) do
        if Electrician.hasJob(p.source) and (not dutyOnly or Electrician.isOnDuty(p.source)) then
            out[#out + 1] = p
        end
    end
    return out
end

function Electrician.notifyElectricians(text, kind)
    for _, p in ipairs(Electrician.getOnlineElectricians(true)) do
        Electrician.notify(p.source, text, kind or 'info')
    end
end

function Electrician.payElectrician(source, amount, reason)
    amount = math.floor(tonumber(amount) or 0)
    if amount <= 0 then return false end
    local c = Electrician.core()
    if not c then return false end
    pcall(function() c:AddMoney(source, 'bank', amount, reason or 'electrician') end)
    local pct = tonumber(Config.SocietyCutPercent) or 0
    if pct > 0 then
        local cut = math.floor(amount * pct / 100)
        if cut > 0 then
            pcall(function() c:AddSocietyMoney(Config.Job or 'electrician', cut, reason or 'electrician') end)
        end
    end
    return true
end

function Electrician.chargePlayer(player, amount, reason)
    amount = math.floor(tonumber(amount) or 0)
    if amount <= 0 then return true, 'free' end
    local c = Electrician.core()
    if not c then return false, 'orp-core unavailable' end
    local ok1, r1 = pcall(function() return c:RemoveMoney(player, 'bank', amount, reason or 'electrician') end)
    if ok1 and r1 == true then return true, 'bank' end
    local ok2, r2 = pcall(function() return c:RemoveMoney(player, 'cash', amount, reason or 'electrician') end)
    if ok2 and r2 == true then return true, 'cash' end
    return false, 'not enough money'
end

function Electrician.cleanText(s, maxLen, fallback)
    s = tostring(s or ''):gsub('[%c<>]', ''):gsub('^%s+', ''):gsub('%s+$', '')
    if #s == 0 then return fallback or '' end
    return s:sub(1, maxLen or 80)
end

function Electrician.markDirty(bucket)
    Electrician.dirty[bucket] = true
end

function Electrician.saveAll(force)
    if force or Electrician.dirty.properties then
        SetResourceKvp('orp_elec:properties', Electrician.properties)
        Electrician.dirty.properties = nil
    end
    if force or Electrician.dirty.workOrders then
        SetResourceKvp('orp_elec:workOrders', {
            nextId = Electrician.nextOrderId,
            items = Electrician.workOrders,
        })
        Electrician.dirty.workOrders = nil
    end
    if force or Electrician.dirty.grid then
        local plantFuel = Electrician.plant and Electrician.plant.storedWh or nil
        local conds = {}
        for id, xf in pairs(Electrician.transformers) do
            conds[id] = xf.condition
        end
        SetResourceKvp('orp_elec:grid', {
            plantFuel = plantFuel,
            transformerCondition = conds,
        })
        Electrician.dirty.grid = nil
    end
    -- Faults only live in memory; an ensure keeps the open ones through this key (read once by the next start).
    if force then
        local open = {}
        for _, f in pairs(Electrician.faults) do
            if f.status ~= 'resolved' then open[#open + 1] = f end
        end
        SetResourceKvp('orp_elec:faults', { nextId = Electrician.nextFaultId, items = open })
    end
end

function Electrician.loadAll()
    local props = GetResourceKvp('orp_elec:properties')
    if type(props) == 'table' then
        Electrician.properties = props
    end
    local wo = GetResourceKvp('orp_elec:workOrders')
    if type(wo) == 'table' then
        Electrician.nextOrderId = tonumber(wo.nextId) or 1
        if type(wo.items) == 'table' then
            Electrician.workOrders = wo.items
        end
    end
    local g = GetResourceKvp('orp_elec:grid')
    if type(g) == 'table' then
        Electrician.savedGrid = g
    end
    local f = GetResourceKvp('orp_elec:faults')
    DeleteResourceKvp('orp_elec:faults')
    if type(f) == 'table' then
        Electrician.savedFaults = f
    end
end

AddEventHandler('onResourceStop', function(name)
    if name ~= RES then return end
    Electrician.saveAll(true)
end)
