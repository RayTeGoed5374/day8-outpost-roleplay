-- orp-trader: stock per shop in the resource value 'stock:<shop>' = { t = last refill, items = { [item] = n } },
-- refilled lazily from the time passed (no timers). Player data: 'rep' = { [shop] = spent },
-- 'buyerSales' = { day, total } for the daily cap of job buyers. Robberies and their cooldowns: 'robbed:<shop>'.
-- Items move with Day8's GiveItem (drops at the feet for now) and TakeItem (all or nothing, async).
-- Prompts, blips, markers and notifications come from day8-core#45 and are used when they exist.
local core, dispatch = exports['orp-core'], exports['orp-dispatch']
local shops, order = {}, {}       -- id -> shop (with .entries, .index, .catalogOf), and the config order
local robberies = {}              -- shop id -> { robber = SteamID64, source, started }

local function native(name) return rawget(_G, name) end
local function cur(n, black) return (black and 'black $' or '$') .. tostring(math.floor(n)) end

local function steamId(player)
    if type(player) == 'string' then return player:match('^%d+$') and player or nil end
    if type(player) ~= 'number' or player <= 0 then return nil end
    local s = GetPlayerSteamId(player)
    return s and (s:gsub('^Steam_', '')) or nil
end

local function sourceOf(id)
    for _, p in ipairs(core:GetOnlinePlayers()) do if p.id == id then return p.source end end
    return nil
end

local function nameOf(id)
    local c = id and core:GetCharacter(id)
    return c and c.name or tostring(id)
end

local function say(s, t) if type(s) == 'number' and s > 0 then SendChatMessage(s, t) end end
-- A short message: the native top-left notification when Day8 has it, else chat
local function notify(s, t, kind)
    if type(s) ~= 'number' or s <= 0 then return end
    local n = native('Notify')
    if n then n(s, t, { type = kind or 'info' }) else SendChatMessage(s, t) end
end

local function log(message) TriggerEvent('orp:log', 'trader', message, {}) end

-- ----------------------------------------------------------- shops & stock

local function build()
    for _, def in ipairs(Config.Shops) do
        local s = {}
        for k, v in pairs(def) do s[k] = v end
        s.entries, s.index, s.catalogOf, s.buysIndex = {}, {}, {}, {}
        for _, cat in ipairs(def.sells or {}) do
            for _, e in ipairs(Config.Catalogs[cat] or {}) do
                if not s.index[e.item] then
                    local entry = { item = e.item, price = e.price, max = e.stock or Config.DefaultStock, catalog = cat }
                    s.entries[#s.entries + 1] = entry
                    s.index[e.item] = entry
                end
            end
        end
        -- what the shop buys: its own goods (traders, stores), extra catalogs, or job buyer lists
        for _, cat in ipairs(def.buys or {}) do
            for _, e in ipairs(Config.Catalogs[cat] or {}) do s.buysIndex[e.item] = { item = e.item, price = e.price, fixed = true } end
        end
        if def.kind == 'trader' or def.kind == 'store' then
            for item, entry in pairs(s.index) do s.buysIndex[item] = entry end
            for _, cat in ipairs(def.buysAlso or {}) do
                for _, e in ipairs(Config.Catalogs[cat] or {}) do
                    if not s.buysIndex[e.item] then s.buysIndex[e.item] = { item = e.item, price = e.price, max = e.stock or Config.DefaultStock, extra = true } end
                end
            end
        end
        shops[s.id] = s
        order[#order + 1] = s
    end
end

local function blackOnly(s) return s.kind == 'blackmarket' end

-- Refills the stock for the time passed and returns it (one atomic step)
local function stock(shopId)
    local s = shops[shopId]
    local now = os.time()
    local result
    UpdateResourceKvp('stock:' .. shopId, function(st)
        st = st or { t = now, items = {} }
        st.items = st.items or {}
        local hours = math.max(0, now - (st.t or now)) / 3600
        local rate = Config.RestockPercentPerHour / 100 * hours
        -- stock is kept with fractions, so a shop with one rifle refills too; shown and sold whole
        for _, e in ipairs(s.entries) do
            local n = st.items[e.item]
            if n == nil then n = e.max end
            if n < e.max then n = math.min(e.max, n + e.max * rate) end
            st.items[e.item] = n
        end
        -- goods a shop only buys (a pawn shop) leave again at the same pace
        for item, b in pairs(s.buysIndex) do
            if b.extra then
                local n = st.items[item] or b.max
                if n > b.max then n = math.max(b.max, n - b.max * rate) end
                st.items[item] = n
            end
        end
        st.t = now
        result = {}
        for item, n in pairs(st.items) do result[item] = math.floor(n) end
        return st
    end)
    return result
end

local function changeStock(shopId, item, delta, max)
    local ok, left = true, nil
    UpdateResourceKvp('stock:' .. shopId, function(st)
        st = st or { t = os.time(), items = {} }
        st.items = st.items or {}
        local n = (st.items[item] or max or 0) + delta
        if n < 0 then ok = false; return st end
        if max and n > max * Config.MaxStockFactor then n = max * Config.MaxStockFactor end
        st.items[item], left = n, n
        return st
    end)
    return ok, left
end

local function priceFactor(n, max)
    if max <= 0 then return 1 end
    local r = n / max
    if r <= 1 then return Config.PriceAtEmpty + (Config.PriceAtFull - Config.PriceAtEmpty) * r end
    local f = Config.PriceAtFull - (Config.PriceAtFull - Config.PriceFloor) * math.min(1, r - 1)
    return math.max(Config.PriceFloor, f)
end

local function hash(text)
    local h = 7
    for i = 1, #text do h = (h * 31 + text:byte(i)) % 1000003 end
    return h
end

local function dealOf(s)
    if #s.entries == 0 then return nil end
    return s.entries[hash(os.date('%Y-%m-%d') .. s.id) % #s.entries + 1].item
end

local function repTier(id, shopId)
    local rep = GetPlayerData(id, 'rep') or {}
    local spent, tier = rep[shopId] or 0, nil
    for _, t in ipairs(Config.Reputation) do if spent >= t.spent then tier = t end end
    return tier, spent
end

-- Every discount for this player, shop and item, in percent (capped)
local function discountFor(id, s, item)
    local total, parts = 0, {}
    local tier = repTier(id, s.id)
    if tier then total = total + tier.discount; parts[#parts + 1] = tier.label .. ' -' .. tier.discount .. '%' end
    if s.jobDiscounts and core:GetCharacter(id) then
        local j = core:GetJob(id)
        local d = s.jobDiscounts[j.name]
        if d and core:IsOnDuty(id) then total = total + d; parts[#parts + 1] = j.label .. ' -' .. d .. '%' end
    end
    if item and dealOf(s) == item then total = total + Config.DealPercent; parts[#parts + 1] = 'deal -' .. Config.DealPercent .. '%' end
    return math.min(total, Config.MaxDiscount), parts
end

local function unitPrice(s, entry, n, id)
    local base = entry.price * priceFactor(n, entry.max)
    local d = id and discountFor(id, s, entry.item) or 0
    return math.max(1, math.floor(base * (100 - d) / 100 + 0.5))
end

-- --------------------------------------------------------------- buying

local function quoteBuy(player, shopId, what, count)
    local id, s = steamId(player), shops[shopId]
    if not id or not core:GetCharacter(id) then return false, 'unknown player' end
    if not s then return false, 'unknown shop' end
    if s.kind == 'buyer' then return false, 'this place only buys' end
    local entry = s.entries[tonumber(what) or 0] or s.index[what]
    if not entry then return false, 'not sold here (/shop)' end
    local n = tonumber(count or 1)
    if not n or n < 1 or n ~= math.floor(n) then return false, 'a whole number' end
    if n > Config.MaxPerPurchase then return false, ('at most %d at a time'):format(Config.MaxPerPurchase) end
    local need = s.license and s.license[entry.catalog]
    if need and not core:HasLicense(id, need) then return false, ('you need a %s licence (police)'):format(need) end
    local have = stock(shopId)[entry.item] or 0
    if have < n then return false, ('only %d in stock'):format(have) end
    local unit = unitPrice(s, entry, have, id)
    return true, { item = entry.item, count = n, unit = unit, total = unit * n, entry = entry }
end

local function buy(player, shopId, what, count, account)
    local id = steamId(player)
    local ok, q = quoteBuy(id, shopId, what, count)
    if not ok then return false, q end
    local s = shops[shopId]
    local src = sourceOf(id)
    if not src then return false, 'the buyer must be online' end
    -- money first, then stock, then the item; every step is undone when a later one fails
    local acc = blackOnly(s) and 'black' or account
    if acc ~= 'black' then
        if acc ~= 'cash' and acc ~= 'bank' then acc = core:GetMoney(id, 'cash') >= q.total and 'cash' or 'bank' end
    end
    local paid, err = core:RemoveMoney(id, acc, q.total, ('%s at %s'):format(q.item, shopId))
    if not paid then return false, ('not enough %s money (%s)'):format(acc, tostring(err)) end
    if not changeStock(shopId, q.item, -q.count, q.entry.max) then
        core:AddMoney(id, acc, q.total, 'refund ' .. shopId)
        return false, 'sold out just now'
    end
    local given, gerr = GiveItem(src, q.item, q.count)
    if not given then
        changeStock(shopId, q.item, q.count, q.entry.max)
        core:AddMoney(id, acc, q.total, 'refund ' .. shopId)
        return false, 'could not hand it over: ' .. tostring(gerr)
    end
    UpdatePlayerData(id, 'rep', function(r) r = r or {}; r[shopId] = (r[shopId] or 0) + q.total; return r end)
    log(('%s bought %s x%d at %s for %s (%s)'):format(nameOf(id), q.item, q.count, shopId, cur(q.total), acc))
    TriggerEvent('orp:traderBuy', id, shopId, q.item, q.count, q.total, acc)
    q.account = acc
    q.entry = nil
    return true, q
end

-- -------------------------------------------------------------- selling

local function today() return os.date('%Y-%m-%d') end

local function quoteSell(player, shopId, item, count)
    local id, s = steamId(player), shops[shopId]
    if not id or not core:GetCharacter(id) then return false, 'unknown player' end
    if not s then return false, 'unknown shop' end
    if blackOnly(s) then return false, 'he does not buy' end
    local b = s.buysIndex[item]
    if not b then return false, 'not bought here (/prices)' end
    if s.job and core:GetJob(id).name ~= s.job then return false, ('only %s sell here (/jobs)'):format(s.job) end
    local n = tonumber(count)
    if not n or n < 1 or n ~= math.floor(n) then return false, 'a whole number' end
    n = math.min(n, Config.MaxPerSale)
    local unit
    if b.fixed then
        unit = b.price
        local st = GetPlayerData(id, 'buyerSales')
        local room = Config.BuyerDailyCap - ((st and st.day == today()) and st.total or 0)
        if room < unit then return false, 'you sold the most for today' end
        n = math.min(n, math.floor(room / unit))
    else
        local have = stock(shopId)[item] or b.max
        local space = b.max * Config.MaxStockFactor - have
        if space < 1 then return false, 'the shop has enough of that' end
        n = math.min(n, space)
        unit = math.floor(b.price * priceFactor(have, b.max) * Config.SellPercent / 100)
        if unit < 1 then return false, 'worth nothing here' end
    end
    return true, { item = item, count = n, unit = unit, total = unit * n, fixed = b.fixed == true }
end

-- Pays a sale after the items were taken: job buyers into the bank, traders in cash
local function payoutSell(player, shopId, q)
    local id, s = steamId(player), shops[shopId]
    if q.fixed then
        core:AddMoney(id, 'bank', q.total, ('sold %s x%d'):format(q.item, q.count))
        UpdatePlayerData(id, 'buyerSales', function(st)
            if not st or st.day ~= today() then st = { day = today(), total = 0 } end
            st.total = st.total + q.total
            return st
        end)
    else
        core:AddMoney(id, 'cash', q.total, ('sold %s x%d'):format(q.item, q.count))
        local b = s.buysIndex[q.item]
        changeStock(shopId, q.item, q.count, b.max)
    end
    log(('%s sold %s x%d at %s for %s'):format(nameOf(id), q.item, q.count, shopId, cur(q.total)))
    TriggerEvent('orp:traderSell', id, shopId, q.item, q.count, q.total)
    return true
end

-- ------------------------------------------------------------- robbery

local function policeOnDuty() return #core:GetPlayersOnDuty('police') end

local function canRob(player, shopId)
    local id, s = steamId(player), shops[shopId]
    if not id or not s then return false, 'unknown' end
    if not s.robbable then return false, 'this place cannot be robbed' end
    if robberies[shopId] then return false, 'already being robbed' end
    if policeOnDuty() < Config.Robbery.MinPolice then return false, 'the till is empty right now (not enough police on duty)' end
    local last = GetResourceKvp('robbed:' .. shopId)
    if last and os.time() - last < Config.Robbery.CooldownMinutes * 60 then return false, 'the till is empty, it was robbed not long ago' end
    return true
end

local function startRobbery(source, shopId)
    local ok, err = canRob(source, shopId)
    if not ok then return false, err end
    local s, id = shops[shopId], steamId(source)
    robberies[shopId] = { robber = id, source = source, started = os.time() }
    SetResourceKvp('robbed:' .. shopId, os.time())
    dispatch:AddCall('police', nil, ('Silent alarm: robbery at %s'):format(s.label), s.pos, 'ALARM')
    log(('%s started robbing %s'):format(nameOf(id), shopId))
    local ticks = math.ceil(Config.Robbery.Seconds / 5)
    local function tick(i)
        if not robberies[shopId] then return end
        if not GetPlayer(source) or not IsPlayerInZone(source, 'shop_' .. shopId) then
            robberies[shopId] = nil
            notify(source, 'You left: the robbery failed.', 'error')
            log(('robbery at %s failed (left)'):format(shopId))
            return
        end
        if i >= ticks then
            robberies[shopId] = nil
            local take = math.random(Config.Robbery.Take[1], Config.Robbery.Take[2])
            core:AddMoney(id, 'black', take, 'robbery ' .. shopId)
            notify(source, ('You got %s. Get out.'):format(cur(take, true)), 'success')
            log(('%s robbed %s for %s'):format(nameOf(id), shopId, cur(take, true)))
            TriggerEvent('orp:storeRobbed', id, shopId, take)
            return
        end
        if i % 3 == 0 then notify(source, ('Emptying the till... %d s'):format((ticks - i) * 5)) end
        SetTimeout(5000, function() tick(i + 1) end)
    end
    SetTimeout(5000, function() tick(1) end)
    return true
end

-- ------------------------------------------------------------- the menu

local function here(source, kind)
    for _, s in ipairs(order) do
        if (not kind or s.kind == kind) and IsPlayerInZone(source, 'shop_' .. s.id) then return s end
    end
    return nil
end

local function showMenu(source, s)
    local id = steamId(source)
    if s.kind == 'buyer' then
        local items = {}
        for item, b in pairs(s.buysIndex) do items[#items + 1] = ('%s %s'):format(item, cur(b.price)) end
        table.sort(items)
        say(source, ('[ffd200]%s[-] buys from %s: %s. /sell <item> <count|all>'):format(s.label, s.job or 'everyone', table.concat(items, ', ')))
        return
    end
    local st, deal = stock(s.id), dealOf(s)
    local tier, spent = repTier(id, s.id)
    local _, parts = discountFor(id, s, nil)
    say(source, ('[ffd200]%s[-]%s%s'):format(s.label, #parts > 0 and (' (' .. table.concat(parts, ', ') .. ')') or '',
        tier and '' or (Config.Reputation[1] and (' - spend %s more for %s'):format(cur(Config.Reputation[1].spent - spent), Config.Reputation[1].label) or '')))
    for i, e in ipairs(s.entries) do
        local n = st[e.item] or 0
        local need = s.license and s.license[e.catalog]
        say(source, ('%d. %s %s%s, %s%s'):format(i, e.item, cur(unitPrice(s, e, n, id), blackOnly(s)),
            e.item == deal and ' [ffd200]DEAL[-]' or '', n > 0 and (n .. ' in stock') or 'sold out',
            need and (' (' .. need .. ' licence)') or ''))
    end
    say(source, '/buy <number> [count] [cash|bank]' .. (s.kind ~= 'blackmarket' and ', /sell <item> <count|all>' or '') .. (s.robbable and ', /robstore' or ''))
end

-- ------------------------------------------------------------- commands

RegisterCommand('shop', function(source)
    local s = here(source)
    if not s then return say(source, 'Not at a shop. Shops show on the map; /shops lists them.') end
    showMenu(source, s)
end, { help = 'What the shop you stand in sells' })

RegisterCommand('shops', function(source)
    local p = GetPlayer(source)
    for _, s in ipairs(order) do
        if s.kind ~= 'blackmarket' then
            local d = p and math.sqrt((p.position.x - s.pos.x) ^ 2 + (p.position.z - s.pos.z) ^ 2) or 0
            say(source, ('%s (%s): %d m'):format(s.label, s.kind, math.floor(d)))
        end
    end
end, { help = 'Every trader, shop and buyer with its distance' })

RegisterCommand('buy', function(source, args)
    local s = here(source)
    if not s then return say(source, 'Not at a shop (/shops).') end
    if not args[1] then return showMenu(source, s) end
    local ok, q = buy(source, s.id, args[1], args[2] or 1, args[3])
    if not ok then return notify(source, 'Not bought: ' .. tostring(q), 'error') end
    notify(source, ('Bought %s x%d for %s (%s). It is at your feet.'):format(q.item, q.count, cur(q.total, q.account == 'black'), q.account), 'success')
end, { help = 'Buys at the shop you stand in', params = { { name = 'number', help = 'or item name' }, { name = 'count' }, { name = 'pay', help = 'cash or bank' } } })

RegisterCommand('sell', function(source, args)
    local s = here(source)
    if not s then return say(source, 'Sell at a trader, a shop or a job buyer (/shops).') end
    local item = args[1]
    if not item then return say(source, 'Usage: /sell <item> <count|all>') end
    local function sellCount(count)
        local ok, q = quoteSell(source, s.id, item, count)
        if not ok then return notify(source, 'Not sold: ' .. tostring(q), 'error') end
        TakeItem(source, item, q.count, function(taken, why)
            if not taken then return notify(source, 'Not sold: ' .. tostring(why), 'error') end
            payoutSell(source, s.id, q)
            notify(source, ('Sold %s x%d for %s (%s).'):format(item, q.count, cur(q.total), q.fixed and 'bank' or 'cash'), 'success')
        end)
    end
    if not args[2] or args[2] == 'all' then
        if not s.buysIndex[item] then return notify(source, 'Not bought here (/prices).', 'error') end
        GetItemCount(source, item, function(c)
            if not c or c < 1 then return notify(source, 'You carry none.', 'error') end
            sellCount(c)
        end)
    else
        sellCount(args[2])
    end
end, { help = 'Sells to the trader, shop or job buyer you stand in', params = { { name = 'item' }, { name = 'count', help = 'a number or all' } } })

RegisterCommand('prices', function(source)
    local s = here(source)
    if not s then return say(source, 'Not at a shop (/shops).') end
    local id = steamId(source)
    local list = {}
    for item in pairs(s.buysIndex) do
        local ok, q = quoteSell(id, s.id, item, 1)
        list[#list + 1] = ('%s %s'):format(item, ok and cur(q.unit) or '-')
    end
    table.sort(list)
    say(source, ('[ffd200]%s[-] buys: %s'):format(s.label, #list > 0 and table.concat(list, ', ') or 'nothing'))
end, { help = 'What the place you stand in pays per piece' })

RegisterCommand('robstore', function(source)
    local s = here(source, 'store')
    if not s then return say(source, 'Not in a store.') end
    local ok, err = startRobbery(source, s.id)
    if not ok then return notify(source, tostring(err), 'error') end
    notify(source, ('Robbing %s: stay inside %d s. The police got an alarm.'):format(s.label, Config.Robbery.Seconds), 'error')
end, { help = 'Robs the store you stand in' })

-- --------------------------------------------------------------- events

AddEventHandler('zoneEnter', function(player, zone)
    local id = zone:match('^shop_(.+)$')
    local s = id and shops[id]
    if not s then return end
    if native('AddInteraction') then return end   -- the prompt says it
    say(player.source, ('[ffd200]%s[-]: %s'):format(s.label, s.kind == 'buyer' and '/prices, /sell <item> <count|all>' or '/shop, /buy, /sell'))
end)

-- Day8 raises this when a player presses the use key at an interaction point (day8-core#45)
AddEventHandler('interactionPressed', function(player, iid)
    local id = type(iid) == 'string' and iid:match('^shop_(.+)$')
    local s = id and shops[id]
    if s then showMenu(player.source, s) end
end)

AddEventHandler('orp:characterDeleted', function(id)
    DeletePlayerData(id, 'rep')
    DeletePlayerData(id, 'buyerSales')
end)

AddEventHandler('onResourceStart', function(name)
    if name ~= GetCurrentResourceName() then return end
    build()
    local addI, addB, addM = native('AddInteraction'), native('AddBlip'), native('AddMarker')
    for _, s in ipairs(order) do
        AddZone('shop_' .. s.id, { type = 'sphere', center = s.pos, radius = s.radius })
        if addI then addI('shop_' .. s.id, { pos = s.pos, radius = 2.5, text = 'Press {key} to ' .. (s.kind == 'buyer' and 'sell to ' or 'open ') .. s.label }) end
        if addB and s.blip then addB('shop_' .. s.id, { pos = s.pos, icon = s.blip.icon, label = s.label }) end
        if addM then addM('shop_' .. s.id, { pos = s.pos, type = 'cylinder', color = { r = 255, g = 210, b = 0, a = 90 }, size = { x = 1.2, y = 0.4, z = 1.2 }, drawDistance = 25 }) end
    end
    -- ORP replaces the vanilla traders: switch them off (Day8 turns them back on when this resource stops)
    local off = native('DisableAllTraders')
    if Config.DisableVanillaTraders and off then off() end
    local items = 0
    for _, s in ipairs(order) do items = items + #s.entries end
    local function yn(f) return f and 'on' or 'not in this Day8' end
    print(('%d shops, %d items for sale; vanilla traders %s; prompts %s, blips %s, markers %s'):format(#order, items,
        not Config.DisableVanillaTraders and 'kept' or (off and 'switched off' or 'still on (this Day8 cannot switch them off yet)'),
        yn(addI), yn(addB), yn(addM)))
end)

-- --------------------------------------------------------------- exports
-- No location checks; a player is a source or a SteamID64.

exports('GetShops', function()
    local list = {}
    for _, s in ipairs(order) do list[#list + 1] = { id = s.id, label = s.label, kind = s.kind, pos = s.pos } end
    return list
end)
exports('GetStock', function(shopId) return shops[shopId] and stock(shopId) or nil end)
exports('QuoteBuy', function(player, shopId, what, count)
    local ok, q = quoteBuy(player, shopId, what, count)
    if ok then q.entry = nil end
    return ok, q
end)
exports('Buy', buy)
exports('QuoteSell', quoteSell)
exports('PayoutSell', payoutSell)
exports('GetDeal', function(shopId) return shops[shopId] and dealOf(shops[shopId]) or nil end)
exports('GetReputation', function(player, shopId) local id = steamId(player) local t, spent = repTier(id, shopId) return spent, t and t.label or nil end)
exports('CanRob', canRob)
exports('ChangeStock', function(shopId, item, delta)
    local s = shops[shopId]
    local e = s and (s.index[item] or s.buysIndex[item])
    if not e then return false end
    return changeStock(shopId, item, delta, e.max)
end)
