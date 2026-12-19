local function ensureDepotRecord(depotId)
    local rec = Railways.depots[depotId]
    if not rec then
        rec = { slots = {} }
        Railways.depots[depotId] = rec
    end
    if type(rec.slots) ~= 'table' then rec.slots = {} end
    return rec
end

local function pruneExpiredRentals(depotId)
    local rec = Railways.depots[depotId]
    if not rec or type(rec.slots) ~= 'table' then return end
    local now = os.time()
    local changed = false
    for idx, slot in pairs(rec.slots) do
        if type(slot) == 'table' and slot.mode == 'rent' and slot.expiresAt and slot.expiresAt <= now then
            rec.slots[idx] = nil
            changed = true
        end
    end
    if changed then Railways.markDirty('depots') end
end

function Railways.getDepotOwner(depotId)
    pruneExpiredRentals(depotId)
    local rec = Railways.depots[depotId]
    if not rec or type(rec.slots) ~= 'table' then return nil end
    local owners = {}
    for idx, slot in pairs(rec.slots) do
        if type(slot) == 'table' and slot.owner then
            owners[idx] = {
                owner = slot.owner,
                ownerName = slot.ownerName or Railways.nameOf(slot.owner),
                mode = slot.mode,
                expiresAt = slot.expiresAt,
            }
        end
    end
    return owners
end

function Railways.playerHasDepotSlot(charId, depotId)
    pruneExpiredRentals(depotId)
    local rec = Railways.depots[depotId]
    if not rec or type(rec.slots) ~= 'table' then return nil end
    for idx, slot in pairs(rec.slots) do
        if type(slot) == 'table' and slot.owner == charId then
            return idx, slot
        end
    end
    return nil
end

function Railways.rentOrBuyDepotSlot(source, depotId, mode)
    local id = Railways.charId(source)
    if not id then return false, 'unknown character' end
    local cfg = Railways.getDepot(depotId)
    if not cfg then return false, 'unknown depot' end
    if mode ~= 'rent' and mode ~= 'buy' then return false, 'invalid mode' end

    pruneExpiredRentals(depotId)
    local rec = ensureDepotRecord(depotId)
    local existingIdx, existingSlot = Railways.playerHasDepotSlot(id, depotId)

    if mode == 'rent' then
        local price = cfg.rentPrice or 1200
        local hours = cfg.rentHours or 24
        if existingSlot then
            if existingSlot.mode == 'buy' then return false, 'you already own a slot at this depot' end
            local ok, err = Railways.chargePlayer(source, price, 'depot rent extend ' .. depotId, true)
            if not ok then return false, err end
            local base = math.max(os.time(), existingSlot.expiresAt or os.time())
            existingSlot.expiresAt = base + hours * 3600
            Railways.markDirty('depots')
            Railways.log('money', ('%s extended depot slot #%s at %s for %s'):format(Railways.nameOf(id), tostring(existingIdx), depotId, Railways.moneyStr(price)))
            return true, ('Extended depot slot #%s by %d hours.'):format(tostring(existingIdx), hours)
        end

        local freeIdx = nil
        for i = 1, (cfg.slots or 4) do
            if not rec.slots[i] then freeIdx = i; break end
        end
        if not freeIdx then return false, 'no free slots at this depot' end

        local ok, err = Railways.chargePlayer(source, price, 'depot rent ' .. depotId, true)
        if not ok then return false, err end

        rec.slots[freeIdx] = {
            owner = id,
            ownerName = Railways.nameOf(id),
            mode = 'rent',
            since = os.time(),
            expiresAt = os.time() + hours * 3600,
        }
        Railways.markDirty('depots')
        Railways.log('money', ('%s rented slot #%d at %s for %s'):format(Railways.nameOf(id), freeIdx, depotId, Railways.moneyStr(price)))
        return true, ('Rented slot #%d at %s for %s.'):format(freeIdx, cfg.label, Railways.moneyStr(price))
    end

    local buyPrice = cfg.buyPrice or 25000
    if existingSlot and existingSlot.mode == 'buy' then
        return false, 'you already own a slot at this depot'
    end

    local targetIdx = existingIdx
    if not targetIdx then
        for i = 1, (cfg.slots or 4) do
            if not rec.slots[i] then targetIdx = i; break end
        end
    end
    if not targetIdx then return false, 'no free slots at this depot' end

    local ok, err = Railways.chargePlayer(source, buyPrice, 'depot buy ' .. depotId, true)
    if not ok then return false, err end

    rec.slots[targetIdx] = {
        owner = id,
        ownerName = Railways.nameOf(id),
        mode = 'buy',
        since = os.time(),
        expiresAt = nil,
    }
    Railways.markDirty('depots')
    Railways.log('money', ('%s bought slot #%d at %s for %s'):format(Railways.nameOf(id), targetIdx, depotId, Railways.moneyStr(buyPrice)))
    return true, ('Purchased slot #%d at %s for %s.'):format(targetIdx, cfg.label, Railways.moneyStr(buyPrice))
end

function Railways.releaseDepotSlot(source, depotId)
    local id = Railways.charId(source)
    if not id then return false, 'unknown character' end
    local cfg = Railways.getDepot(depotId)
    if not cfg then return false, 'unknown depot' end
    local idx, slot = Railways.playerHasDepotSlot(id, depotId)
    if not idx or not slot then return false, 'you have no slot at this depot' end

    for _, unit in pairs(Railways.fleet) do
        if unit.owner == id and unit.depotId == depotId and unit.spawnedTrainId then
            return false, 'store your active train at this depot first'
        end
    end

    local refund = 0
    if slot.mode == 'buy' then
        refund = math.floor((cfg.buyPrice or 25000) * ((Config.RollingStock and Config.RollingStock.SellRefundPercent or 60) / 100))
        if refund > 0 then
            Railways.payPlayer(source, refund, 'depot sell ' .. depotId, 0)
        end
    end
    Railways.depots[depotId].slots[idx] = nil
    Railways.markDirty('depots')
    Railways.log('money', ('%s released slot #%d at %s (refund %s)'):format(Railways.nameOf(id), idx, depotId, Railways.moneyStr(refund)))
    return true, refund > 0 and ('Sold depot slot for %s.'):format(Railways.moneyStr(refund)) or 'Released rented depot slot.'
end

function Railways.buyTrainConsist(source, depotId, cartCount, label)
    local id = Railways.charId(source)
    if not id then return false, 'unknown character' end
    local cfg = Railways.getDepot(depotId)
    if not cfg then return false, 'unknown depot' end
    local slotIdx = Railways.playerHasDepotSlot(id, depotId)
    if not slotIdx then return false, 'rent or buy a slot at this depot first' end

    local rs = Config.RollingStock or {}
    local maxCarts = rs.MaxCartsPerTrain or 5
    cartCount = math.max(0, math.min(maxCarts, math.floor(tonumber(cartCount) or 1)))
    local cost = (rs.ShunterPrice or 12000) + cartCount * (rs.MineCartPrice or 2500)

    local ok, err = Railways.chargePlayer(source, cost, 'buy train consist', true)
    if not ok then return false, err end

    local consist = { 'shunter' }
    for _ = 1, cartCount do
        consist[#consist + 1] = 'minecart'
    end

    local fid = Railways.nextFleetId
    Railways.nextFleetId = fid + 1
    local cleanLabel = type(label) == 'string' and label:gsub('%c', ''):sub(1, 32) or ''
    if cleanLabel == '' then cleanLabel = ('Unit #%d (%d carts)'):format(fid, cartCount) end

    Railways.fleet[fid] = {
        id = fid,
        owner = id,
        ownerName = Railways.nameOf(id),
        depotId = depotId,
        label = cleanLabel,
        consist = consist,
        fuel = 500,
        maxFuel = 1000,
        condition = 100.0,
        spawnedTrainId = nil,
    }
    Railways.markDirty('fleet')
    Railways.log('money', ('%s bought consist #%d (%s, %d carts) at %s for %s'):format(Railways.nameOf(id), fid, cleanLabel, cartCount, depotId, Railways.moneyStr(cost)))
    return true, ('Purchased %s for %s.'):format(cleanLabel, Railways.moneyStr(cost))
end

function Railways.modifyConsistCarts(source, fleetId, delta)
    local id = Railways.charId(source)
    local unit = Railways.fleet[tonumber(fleetId)]
    if not id or not unit or unit.owner ~= id then return false, 'you do not own this train' end
    if unit.spawnedTrainId then return false, 'store the train in the depot before changing carts' end

    local rs = Config.RollingStock or {}
    local maxCarts = rs.MaxCartsPerTrain or 5
    local currentCarts = math.max(0, #unit.consist - 1)
    if delta > 0 then
        if currentCarts >= maxCarts then return false, 'maximum carts reached' end
        local price = rs.MineCartPrice or 2500
        local ok, err = Railways.chargePlayer(source, price, 'buy mine cart', true)
        if not ok then return false, err end
        unit.consist[#unit.consist + 1] = 'minecart'
        Railways.markDirty('fleet')
        return true, ('Added mine cart for %s.'):format(Railways.moneyStr(price))
    elseif delta < 0 then
        if currentCarts <= 0 then return false, 'no mine carts to remove' end
        table.remove(unit.consist, #unit.consist)
        local refund = math.floor((rs.MineCartPrice or 2500) * ((rs.SellRefundPercent or 60) / 100))
        if refund > 0 then Railways.payPlayer(source, refund, 'sell mine cart', 0) end
        Railways.markDirty('fleet')
        return true, ('Removed mine cart (refund %s).'):format(Railways.moneyStr(refund))
    end
    return false, 'invalid cart change'
end

function Railways.spawnFleetTrain(source, fleetId)
    local id = Railways.charId(source)
    local unit = Railways.fleet[tonumber(fleetId)]
    if not id or not unit or unit.owner ~= id then return false, 'you do not own this train' end
    if unit.spawnedTrainId then
        local live = GetTrain(unit.spawnedTrainId)
        if live then return false, 'train is already out on the network (#' .. tostring(unit.spawnedTrainId) .. ')' end
        unit.spawnedTrainId = nil
    end

    local drvLic = Config.Licenses and Config.Licenses.Driver
    if drvLic and drvLic.requiredForDriving and not Railways.hasLicense(source, drvLic.id) then
        return false, 'you need a ' .. (drvLic.label or 'train driver licence') .. ' to operate locomotives'
    end

    local depot = Railways.getDepot(unit.depotId)
    if not depot then return false, 'depot not found' end
    local sp = depot.spawnPos or depot.pos
    local radius = (Config.RollingStock and Config.RollingStock.SpawnTrackRadius) or 20.0
    local tp = FindTrack(vector3(sp.x, sp.y, sp.z), radius)
    if not tp then
        return false, 'no railway track found near ' .. depot.label .. ' spawn point'
    end

    local tid, err = Railways.d8Call('SpawnManagedTrain', unit.consist, tp, {
        owner = GetPlayerSteamId(source),
        fuel = unit.fuel or 500,
        maxFuel = unit.maxFuel or 1000,
        handbrake = true,
        persist = false,
        meta = {
            orpFleetId = unit.id,
            depotId = unit.depotId,
            ownerCharId = id,
            label = unit.label,
        },
    })
    if not tid then
        return false, tostring(err or 'failed to spawn train')
    end

    unit.spawnedTrainId = tid
    Railways.activeTrains[tid] = {
        trainId = tid,
        fleetId = unit.id,
        depotId = unit.depotId,
        owner = id,
        label = unit.label,
    }
    Railways.trainCondition[tid] = unit.condition or 100.0
    local live = GetTrain(tid)
    if live and live.front then
        Railways.trainLastPos[tid] = { x = live.front.x, y = live.front.y, z = live.front.z }
    end
    Railways.markDirty('fleet')
    Railways.log('job', ('%s spawned %s (train #%d) at %s'):format(Railways.nameOf(id), unit.label, tid, depot.label))
    return true, ('Spawned %s as Train #%d.'):format(unit.label, tid), tid
end

function Railways.storeFleetTrain(source, fleetId)
    local id = Railways.charId(source)
    local unit = Railways.fleet[tonumber(fleetId)]
    if not id or not unit or unit.owner ~= id then return false, 'you do not own this train' end
    local tid = unit.spawnedTrainId
    if not tid then return false, 'train is already stored' end

    local depot = Railways.getDepot(unit.depotId)
    local live = GetTrain(tid)
    if live and live.front and depot then
        local sp = depot.spawnPos or depot.pos
        local maxRange = (Config.RollingStock and Config.RollingStock.StoreRange) or 35.0
        if Railways.dist3(live.front, sp) > maxRange then
            return false, ('bring Train #%d within %d m of %s to store it'):format(tid, math.floor(maxRange), depot.label)
        end
    end

    local fuel, maxFuel = Railways.d8Call('GetTrainFuel', tid)
    if type(fuel) == 'number' then unit.fuel = fuel end
    if type(maxFuel) == 'number' then unit.maxFuel = maxFuel end
    if Railways.trainCondition[tid] ~= nil then
        unit.condition = Railways.trainCondition[tid]
    end

    Railways.d8Call('DeleteManagedTrain', tid)
    unit.spawnedTrainId = nil
    Railways.activeTrains[tid] = nil
    Railways.trainCondition[tid] = nil
    Railways.trainLastPos[tid] = nil
    Railways.markDirty('fleet')
    return true, ('Stored %s in %s.'):format(unit.label, depot and depot.label or unit.depotId)
end

function Railways.findNearestTrainForPlayer(source, maxRange)
    local p = GetPlayer(source)
    if not p or not p.position then return nil end
    local bestTid, bestD = nil, maxRange or 25.0
    for _, tid in ipairs(GetTrains() or {}) do
        local drv = Railways.d8Call('GetTrainDriver', tid)
        if drv == source then return tid, 0 end
        local live = GetTrain(tid)
        if live and live.front then
            local d = Railways.dist3(p.position, live.front)
            if d < bestD then bestTid, bestD = tid, d end
        end
    end
    return bestTid, bestD
end

function Railways.nearFuelPump(pos)
    local range = (Config.Fuel and Config.Fuel.PumpRange) or 25.0
    for _, d in ipairs(Config.Depots or {}) do
        if d.fuelPos and Railways.dist3(pos, d.fuelPos) <= range then return d.label end
    end
    for _, st in ipairs(Config.Stations or {}) do
        if st.fuelPos and Railways.dist3(pos, st.fuelPos) <= range then return st.label end
    end
    return nil
end

function Railways.nearRepairBay(pos)
    local range = (Config.Maintenance and Config.Maintenance.RepairRange) or 30.0
    for _, d in ipairs(Config.Depots or {}) do
        local rp = d.repairPos or d.pos
        if rp and Railways.dist3(pos, rp) <= range then return d.label end
    end
    return nil
end

function Railways.refuelTrainPaid(source, trainId, units)
    local p = GetPlayer(source)
    if not p or not p.position then return false, 'player position unavailable' end
    local tid = tonumber(trainId) or Railways.findNearestTrainForPlayer(source, (Config.Fuel and Config.Fuel.PumpRange) or 25.0)
    if not tid then return false, 'no locomotive nearby' end

    local live = GetTrain(tid)
    if not live or not live.front then return false, 'train not found' end
    local pumpLabel = Railways.nearFuelPump(live.front) or Railways.nearFuelPump(p.position)
    if not pumpLabel then return false, 'move locomotive near a depot or station fuel pump' end

    local curFuel, maxFuel = Railways.d8Call('GetTrainFuel', tid)
    if type(curFuel) ~= 'number' then return false, 'could not read locomotive fuel' end
    maxFuel = tonumber(maxFuel) or 1000
    local missing = math.max(0, maxFuel - curFuel)
    if missing < 1 then return false, 'fuel tank is already full' end

    local want = tonumber(units)
    if not want or want <= 0 then
        want = math.min(missing, (Config.Fuel and Config.Fuel.DefaultRefuelUnits) or 250)
    else
        want = math.min(missing, want)
    end
    want = math.ceil(want)
    local pricePer = (Config.Fuel and Config.Fuel.PricePerUnit) or 2
    local cost = math.max(1, math.floor(want * pricePer))

    local ok, err = Railways.chargePlayer(source, cost, 'rail refuel', Config.Fuel and Config.Fuel.UseBankFirst ~= false)
    if not ok then return false, err end

    local newFuel = math.min(maxFuel, curFuel + want)
    Railways.d8Call('SetTrainFuel', tid, newFuel)
    local rec = Railways.activeTrains[tid]
    if rec and rec.fleetId and Railways.fleet[rec.fleetId] then
        Railways.fleet[rec.fleetId].fuel = newFuel
        Railways.markDirty('fleet')
    end

    Railways.log('money', ('%s refuelled Train #%d (+%d units) at %s for %s'):format(Railways.nameOf(Railways.charId(source)), tid, want, pumpLabel, Railways.moneyStr(cost)))
    return true, ('Refuelled Train #%d (+%d units, now %d/%d) for %s.'):format(tid, want, math.floor(newFuel), math.floor(maxFuel), Railways.moneyStr(cost))
end

function Railways.repairTrainPaid(source, trainId)
    local p = GetPlayer(source)
    if not p or not p.position then return false, 'player position unavailable' end
    local tid = tonumber(trainId) or Railways.findNearestTrainForPlayer(source, (Config.Maintenance and Config.Maintenance.RepairRange) or 30.0)
    if not tid then return false, 'no locomotive nearby' end

    local live = GetTrain(tid)
    if not live or not live.front then return false, 'train not found' end
    local bayLabel = Railways.nearRepairBay(live.front) or Railways.nearRepairBay(p.position)
    if not bayLabel then return false, 'move locomotive near a depot maintenance bay' end

    local cond = Railways.trainCondition[tid] or 100.0
    local damage = math.max(0, 100.0 - cond)
    if damage < 1.0 then return false, 'locomotive is already in top condition' end

    local costPer = (Config.Maintenance and Config.Maintenance.RepairCostPerPercent) or 35
    local cost = math.max(10, math.floor(damage * costPer))
    local ok, err = Railways.chargePlayer(source, cost, 'rail maintenance', true)
    if not ok then return false, err end

    Railways.trainCondition[tid] = 100.0
    local rec = Railways.activeTrains[tid]
    if rec and rec.fleetId and Railways.fleet[rec.fleetId] then
        Railways.fleet[rec.fleetId].condition = 100.0
        Railways.markDirty('fleet')
    end

    if live.derailed then
        RerailTrain(tid)
    end

    Railways.log('money', ('%s repaired Train #%d (+%.0f%%) at %s for %s'):format(Railways.nameOf(Railways.charId(source)), tid, damage, bayLabel, Railways.moneyStr(cost)))
    return true, ('Serviced Train #%d to 100%% condition for %s.'):format(tid, Railways.moneyStr(cost))
end

function Railways.applyTrainWear(trainId, amount, reason)
    if not trainId or (amount or 0) <= 0 then return end
    local cur = Railways.trainCondition[trainId]
    if cur == nil then cur = 100.0 end
    local nextCond = math.max(0.0, cur - amount)
    Railways.trainCondition[trainId] = nextCond

    local rec = Railways.activeTrains[trainId]
    if rec and rec.fleetId and Railways.fleet[rec.fleetId] then
        Railways.fleet[rec.fleetId].condition = nextCond
        Railways.markDirty('fleet')
    end

    local warnAt = (Config.Maintenance and Config.Maintenance.WarningThreshold) or 35
    local breakAt = (Config.Maintenance and Config.Maintenance.BreakdownThreshold) or 5
    local drv = Railways.d8Call('GetTrainDriver', trainId)
    if nextCond <= breakAt then
        SetTrainControl(trainId, { throttle = 0, brake = 1, handbrake = true, cruiseKmh = false })
        if drv and cur > breakAt then
            Railways.notify(drv, ('Train #%d broke down (%.0f%% condition)! Repair at a depot.'):format(trainId, nextCond), 'error')
        end
        if Railways.broadcastDispatchAlert then
            Railways.broadcastDispatchAlert(('Train #%d mechanical breakdown (%s, %.0f%%).'):format(trainId, tostring(reason or 'wear'), nextCond))
        end
    elseif nextCond <= warnAt and cur > warnAt and drv then
        Railways.notify(drv, ('Train #%d condition low (%.0f%%). Schedule depot maintenance.'):format(trainId, nextCond), 'warning')
    end
end

function Railways.buyLicense(source, which)
    local licCfg = nil
    if which == 'driver' then
        licCfg = Config.Licenses and Config.Licenses.Driver
    elseif which == 'dispatcher' then
        licCfg = Config.Licenses and Config.Licenses.Dispatcher
    end
    if not licCfg then return false, 'unknown licence type' end

    if which == 'dispatcher' and licCfg.minGrade then
        local j = Railways.getJob(source)
        if j.name ~= (Config.Job or 'railways') or (j.grade or 0) < licCfg.minGrade then
            return false, ('requires %s grade %d or higher'):format(Config.Job or 'railways', licCfg.minGrade)
        end
    end

    if Railways.hasLicense(source, licCfg.id) then
        return false, 'you already hold this licence'
    end

    local cost = licCfg.cost or 1500
    local ok, err = Railways.chargePlayer(source, cost, 'licence ' .. licCfg.id, true)
    if not ok then return false, err end

    local gok, gerr = Railways.grantLicense(source, licCfg.id, 'depot_office')
    if not gok then
        Railways.payPlayer(source, cost, 'licence refund', 0)
        return false, gerr
    end

    Railways.log('job', ('%s purchased %s for %s'):format(Railways.nameOf(Railways.charId(source)), licCfg.label, Railways.moneyStr(cost)))
    return true, ('Issued %s for %s.'):format(licCfg.label, Railways.moneyStr(cost))
end

CreateThread(function()
    while true do
        Wait(2000)
        local wearPerKm = (Config.Maintenance and Config.Maintenance.WearPerKm) or 3.5
        local breakAt = (Config.Maintenance and Config.Maintenance.BreakdownThreshold) or 5
        for _, tid in ipairs(GetTrains() or {}) do
            local live = GetTrain(tid)
            if live and live.front then
                if Railways.trainCondition[tid] == nil then
                    Railways.trainCondition[tid] = 100.0
                end
                local prev = Railways.trainLastPos[tid]
                if prev then
                    local moved = Railways.dist3(prev, live.front)
                    if moved > 0.5 and moved < 200.0 then
                        Railways.applyTrainWear(tid, (moved / 1000.0) * wearPerKm, 'distance')
                    end
                end
                Railways.trainLastPos[tid] = { x = live.front.x, y = live.front.y, z = live.front.z }
                if (Railways.trainCondition[tid] or 100.0) <= breakAt and ((live.throttle or 0) > 0.05 or (live.cruiseKmh and live.cruiseKmh > 0)) then
                    SetTrainControl(tid, { throttle = 0, brake = 1, handbrake = true, cruiseKmh = false })
                end
            end
        end
    end
end)
