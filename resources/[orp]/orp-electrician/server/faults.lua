local function activeFaultCount()
    local n = 0
    for _, f in pairs(Electrician.faults) do
        if f.status ~= 'resolved' then n = n + 1 end
    end
    return n
end

Electrician.countActiveFaults = activeFaultCount

local function findActiveFaultAt(kind, targetId)
    for _, f in pairs(Electrician.faults) do
        if f.status ~= 'resolved' and f.kind == kind and f.targetId == targetId then
            return f
        end
    end
    return nil
end

local function faultBlipId(id)
    return 'orpe:fault:' .. tostring(id)
end

local function clearFaultWorldMarkers(id)
    local rmInt = Electrician.native('RemoveInteraction')
    local rmBlip = Electrician.native('RemoveBlip')
    if rmInt then pcall(rmInt, faultBlipId(id)) end
    if rmBlip then pcall(rmBlip, faultBlipId(id)) end
end

local function addFaultWorldMarkers(fault)
    AddInteraction(faultBlipId(fault.id), {
        pos = { x = fault.pos.x, y = fault.pos.y + 1.0, z = fault.pos.z },
        radius = (Config.Faults and Config.Faults.RepairDistance) or 6.0,
        text = 'Press {key} to repair: ' .. fault.label,
        cooldownMs = 1000,
    })
    local addBlip = Electrician.native('AddBlip')
    if Config.Blips and addBlip then
        pcall(addBlip, faultBlipId(fault.id), {
            pos = fault.pos,
            label = 'Grid Fault: ' .. fault.label,
            sprite = Config.FaultBlipSprite or 'ui_game_symbol_exclamation',
        })
    end
end

function Electrician.createFault(spec)
    if type(spec) ~= 'table' or not spec.pos then return nil end
    if spec.targetId and findActiveFaultAt(spec.kind, spec.targetId) then
        return nil
    end
    local cfgTypes = Config.Faults and Config.Faults.Types or {}
    local tdef = cfgTypes[spec.kind] or {}
    local id = Electrician.nextFaultId
    Electrician.nextFaultId = id + 1

    local fault = {
        id = id,
        kind = spec.kind or 'substation_fuse',
        label = spec.label or tdef.label or 'Grid Fault',
        description = spec.description or tdef.description or 'Inspect and repair the electrical fault.',
        district = spec.district or 'Navezgane',
        targetId = spec.targetId,
        pos = { x = spec.pos.x, y = spec.pos.y, z = spec.pos.z },
        fromPos = spec.fromPos,
        reward = tonumber(spec.reward) or tonumber(tdef.reward) or 250,
        repairItem = spec.repairItem ~= nil and spec.repairItem or tdef.repairItem,
        repairItemCount = tonumber(spec.repairItemCount) or tonumber(tdef.repairItemCount) or 0,
        status = 'open',
        claimedBy = nil,
        claimedName = nil,
        createdAt = os.time(),
    }
    Electrician.faults[id] = fault

    if Electrician.gridEnabled and spec.tripNode then
        local setSw = Electrician.native('SetPowerSwitch')
        if setSw then pcall(setSw, fault.pos, false) end
        fault.tripped = true
        if fault.targetId and Electrician.substations[fault.targetId] then
            Electrician.substations[fault.targetId].tripped = true
        end
    end

    addFaultWorldMarkers(fault)

    Electrician.notifyElectricians(('GRID ALERT [%s]: %s — open F8 tablet for GPS.'):format(fault.district, fault.label), 'warning')
    Electrician.log('job', ('Fault #%d created (%s at %s)'):format(id, fault.label, fault.district))
    TriggerEvent('orp-electrician:faultCreated', id, fault)
    if spec.causesOutage then
        TriggerEvent('orp-electrician:gridOutage', {
            faultId = id,
            substationId = fault.targetId,
            district = fault.district,
            reason = fault.kind,
        })
    end
    return fault
end

function Electrician.claimFault(source, faultId)
    if not Electrician.isOnDuty(source) and not Electrician.isStaff(source) then
        return false, 'Clock on duty as an electrician first.'
    end
    local f = Electrician.faults[tonumber(faultId)]
    if not f or f.status == 'resolved' then return false, 'fault not found' end
    local cid = Electrician.charId(source)
    if f.claimedBy and f.claimedBy ~= cid and not Electrician.isStaff(source) then
        return false, 'Already claimed by ' .. tostring(f.claimedName or f.claimedBy)
    end
    f.claimedBy = cid
    f.claimedName = Electrician.nameOf(cid)
    f.status = 'claimed'
    TriggerClientEvent('orp-electrician:waypoint', source, f.pos, f.label)
    return true, ('Claimed fault #%d — GPS waypoint set to %s.'):format(f.id, f.district)
end

function Electrician.repairFault(source, faultId)
    if not Electrician.isOnDuty(source) and not Electrician.isStaff(source) then
        return false, 'Clock on duty as an electrician to perform repairs.'
    end
    local f = Electrician.faults[tonumber(faultId)]
    if not f or f.status == 'resolved' then return false, 'fault already resolved' end
    local p = GetPlayer(source)
    local maxDist = (Config.Faults and Config.Faults.RepairDistance) or 8.0
    if not Electrician.isStaff(source) and (not p or not p.position or Electrician.dist3(p.position, f.pos) > maxDist + 2.0) then
        return false, 'You must be at the fault site to repair it.'
    end

    if f.kind == 'low_plant_fuel' then
        return Electrician.refuelPowerPlant(source)
    end

    if f.repairItem and f.repairItemCount and f.repairItemCount > 0 and not Electrician.isStaff(source) then
        local takeItem = Electrician.native('RemoveItem')
        if takeItem then
            local ok, took = pcall(takeItem, source, f.repairItem, f.repairItemCount)
            if not ok or took ~= true then
                return false, ('Need %dx %s to complete this repair.'):format(f.repairItemCount, f.repairItem)
            end
        end
    end

    if Electrician.gridEnabled then
        local resetW = Electrician.native('ResetPowerWire')
        local setSw = Electrician.native('SetPowerSwitch')
        if resetW and f.fromPos then
            pcall(resetW, f.fromPos, f.pos)
        end
        if setSw then
            pcall(setSw, f.pos, true)
        end
    end

    if f.targetId and Electrician.substations[f.targetId] then
        Electrician.substations[f.targetId].tripped = false
        Electrician.substations[f.targetId].on = true
    end
    if f.targetId and Electrician.transformers[f.targetId] then
        Electrician.transformers[f.targetId].tripped = false
        Electrician.transformers[f.targetId].condition = 100
        Electrician.markDirty('grid')
    end

    f.status = 'resolved'
    f.resolvedAt = os.time()
    f.resolvedBy = Electrician.charId(source)
    clearFaultWorldMarkers(f.id)

    Electrician.payElectrician(source, f.reward, 'Grid repair: ' .. f.label)
    local actor = Electrician.nameOf(f.resolvedBy)
    Electrician.log('job', ('%s resolved fault #%d (%s, %s) — paid %s'):format(actor, f.id, f.label, f.district, Electrician.moneyStr(f.reward)))
    Electrician.notifyElectricians(('GRID RESTORED: %s resolved %s in %s.'):format(actor, f.label, f.district), 'success')
    TriggerEvent('orp-electrician:faultResolved', f.id, f.resolvedBy, f)
    return true, ('Fault repaired! Earned %s.'):format(Electrician.moneyStr(f.reward))
end

function Electrician.resolveFaultsByKind(kind, source)
    for _, f in pairs(Electrician.faults) do
        if f.status ~= 'resolved' and f.kind == kind then
            f.status = 'resolved'
            f.resolvedAt = os.time()
            f.resolvedBy = source and Electrician.charId(source) or 'system'
            clearFaultWorldMarkers(f.id)
            TriggerEvent('orp-electrician:faultResolved', f.id, f.resolvedBy, f)
        end
    end
end

function Electrician.repairNearestFault(source)
    local p = GetPlayer(source)
    if not p or not p.position then return false, 'position unavailable' end
    local best, bestDist = nil, 999999
    for _, f in pairs(Electrician.faults) do
        if f.status ~= 'resolved' then
            local d = Electrician.dist3(p.position, f.pos)
            if d < bestDist then
                best = f
                bestDist = d
            end
        end
    end
    if not best then return false, 'no active grid faults' end
    local maxDist = (Config.Faults and Config.Faults.RepairDistance) or 8.0
    if bestDist > maxDist + 2.0 and not Electrician.isStaff(source) then
        return false, ('Nearest fault (%s) is %dm away.'):format(best.label, math.floor(bestDist))
    end
    return Electrician.repairFault(source, best.id)
end

function Electrician.getActiveFaults()
    local list = {}
    for _, f in pairs(Electrician.faults) do
        if f.status ~= 'resolved' then
            list[#list + 1] = {
                id = f.id,
                kind = f.kind,
                label = f.label,
                description = f.description,
                district = f.district,
                targetId = f.targetId,
                pos = f.pos,
                reward = f.reward,
                repairItem = f.repairItem,
                repairItemCount = f.repairItemCount,
                status = f.status,
                claimedBy = f.claimedBy,
                claimedName = f.claimedName,
                createdAt = f.createdAt,
            }
        end
    end
    table.sort(list, function(a, b) return a.id < b.id end)
    return list
end

function Electrician.maybeGenerateFault()
    if not (Config.Faults and Config.Faults.Enabled) then return end
    if #Electrician.getOnlineElectricians(true) == 0 then return end
    if activeFaultCount() >= (Config.Faults.MaxActive or 4) then return end
    if math.random() > (Config.Faults.ChancePerCheck or 0.45) then return end

    local candidates = {}
    for _, sub in pairs(Electrician.substations) do
        candidates[#candidates + 1] = {
            kind = 'substation_fuse',
            targetId = sub.id,
            district = sub.district,
            pos = sub.pos,
            fromPos = Electrician.plant and Electrician.plant.pos or nil,
            tripNode = true,
            causesOutage = true,
        }
    end
    for _, xf in pairs(Electrician.transformers) do
        local sub = Electrician.substations[xf.substation]
        candidates[#candidates + 1] = {
            kind = 'transformer_overheat',
            targetId = xf.id,
            district = sub and sub.district or 'Distribution',
            pos = xf.pos,
            fromPos = sub and sub.pos or nil,
            tripNode = false,
            causesOutage = false,
        }
        candidates[#candidates + 1] = {
            kind = 'downed_feeder',
            targetId = xf.id,
            district = sub and sub.district or 'Feeder Line',
            pos = xf.pos,
            fromPos = sub and sub.pos or nil,
            tripNode = true,
            causesOutage = false,
        }
    end
    for _, sl in pairs(Electrician.streetlights) do
        local sub = Electrician.substations[sl.substation]
        candidates[#candidates + 1] = {
            kind = 'streetlight_relay',
            targetId = sl.id,
            district = sub and sub.district or 'Streetlights',
            pos = sl.pos,
            fromPos = sub and sub.pos or nil,
            tripNode = true,
            causesOutage = false,
        }
    end
    if #candidates == 0 then return end
    local pick = candidates[math.random(1, #candidates)]
    Electrician.createFault(pick)
end

function Electrician.handlePowerBreakerTripped(pos)
    if type(pos) ~= 'table' then return end
    local key = Electrician.posKey(pos)
    for _, sub in pairs(Electrician.substations) do
        if Electrician.posKey(sub.pos) == key then
            sub.tripped = true
            Electrician.createFault({
                kind = 'substation_fuse',
                targetId = sub.id,
                district = sub.district,
                pos = sub.pos,
                fromPos = Electrician.plant and Electrician.plant.pos or nil,
                causesOutage = true,
            })
            return
        end
    end
    for _, xf in pairs(Electrician.transformers) do
        if Electrician.posKey(xf.pos) == key then
            xf.tripped = true
            local sub = Electrician.substations[xf.substation]
            Electrician.createFault({
                kind = 'downed_feeder',
                targetId = xf.id,
                district = sub and sub.district or 'Feeder',
                pos = xf.pos,
                fromPos = sub and sub.pos or nil,
            })
            return
        end
    end
end

function Electrician.handlePowerSourceEmpty(pos)
    if type(pos) ~= 'table' or not Electrician.plant then return end
    if Electrician.posKey(pos) == Electrician.posKey(Electrician.plant.pos) then
        Electrician.plant.storedWh = 0
        Electrician.markDirty('grid')
        Electrician.createFault({
            kind = 'low_plant_fuel',
            targetId = Electrician.plant.id,
            district = 'Power Plant',
            pos = Electrician.plant.pos,
            causesOutage = true,
        })
    end
end

function Electrician.handlePowerPartChanged(part)
    if type(part) ~= 'table' then return end
    if part.shedding == true then
        Electrician.notifyElectricians(('GRID BROWNOUT: Serving %dW of %dW demand — check load in F8 tablet.'):format(
            math.floor(part.served or 0), math.floor(part.demand or 0)
        ), 'warning')
    end
end

function Electrician.createWorkOrder(spec)
    if type(spec) ~= 'table' then return nil, 'invalid work order' end
    local openCount = 0
    local citizenCount = 0
    for _, o in pairs(Electrician.workOrders) do
        if o.status == 'open' or o.status == 'claimed' then
            openCount = openCount + 1
            if spec.requesterId and o.requesterId == spec.requesterId then
                citizenCount = citizenCount + 1
            end
        end
    end
    local maxOpen = (Config.WorkOrders and Config.WorkOrders.MaxOpen) or 20
    local maxPer = (Config.WorkOrders and Config.WorkOrders.MaxPerCitizen) or 3
    if openCount >= maxOpen then return nil, 'work order queue is full' end
    if spec.requesterId and citizenCount >= maxPer then return nil, 'you already have the maximum open work orders' end

    local types = Config.WorkOrders and Config.WorkOrders.Types or {}
    local tdef = types[spec.type] or types.install_panel or { label = 'Electrical Service', suggestedFee = 350 }
    local id = Electrician.nextOrderId
    Electrician.nextOrderId = id + 1

    local order = {
        id = id,
        type = spec.type or 'install_panel',
        typeLabel = tdef.label or 'Electrical Service',
        requesterId = spec.requesterId,
        requesterName = spec.requesterName or (spec.requesterId and Electrician.nameOf(spec.requesterId)) or 'City Dispatch',
        propertyId = spec.propertyId,
        notes = Electrician.cleanText(spec.notes, 140, tdef.label),
        pos = spec.pos,
        fee = math.max(0, math.floor(tonumber(spec.fee) or tonumber(tdef.suggestedFee) or (Config.WorkOrders and Config.WorkOrders.DefaultFee) or 350)),
        status = 'open',
        claimedBy = nil,
        claimedName = nil,
        createdAt = os.time(),
    }
    Electrician.workOrders[id] = order
    Electrician.markDirty('workOrders')

    Electrician.notifyElectricians(('NEW WORK ORDER #%d: %s (%s) — %s'):format(
        id, order.typeLabel, order.requesterName, Electrician.moneyStr(order.fee)
    ), 'info')
    Electrician.log('job', ('Work order #%d submitted by %s: %s'):format(id, order.requesterName, order.typeLabel))
    return order
end

function Electrician.claimWorkOrder(source, orderId)
    if not Electrician.isOnDuty(source) and not Electrician.isStaff(source) then
        return false, 'Clock on duty as an electrician to claim work orders.'
    end
    local o = Electrician.workOrders[tonumber(orderId)]
    if not o or o.status == 'completed' or o.status == 'cancelled' then return false, 'work order unavailable' end
    local cid = Electrician.charId(source)
    if o.claimedBy and o.claimedBy ~= cid and not Electrician.isStaff(source) then
        return false, 'Already claimed by ' .. tostring(o.claimedName or o.claimedBy)
    end
    o.claimedBy = cid
    o.claimedName = Electrician.nameOf(cid)
    o.status = 'claimed'
    Electrician.markDirty('workOrders')
    if o.pos then
        TriggerClientEvent('orp-electrician:waypoint', source, o.pos, 'Work Order #' .. o.id)
    end
    local reqSrc = o.requesterId and Electrician.sourceOf(o.requesterId) or nil
    if reqSrc then
        Electrician.notify(reqSrc, ('Electrician %s accepted your work order #%d.'):format(o.claimedName, o.id), 'info')
    end
    return true, ('Claimed work order #%d.'):format(o.id)
end

function Electrician.completeWorkOrder(source, orderId, billAmount)
    if not Electrician.isOnDuty(source) and not Electrician.isStaff(source) then
        return false, 'Clock on duty as an electrician.'
    end
    local o = Electrician.workOrders[tonumber(orderId)]
    if not o or o.status == 'completed' or o.status == 'cancelled' then return false, 'work order unavailable' end
    local cid = Electrician.charId(source)
    if o.claimedBy and o.claimedBy ~= cid and not Electrician.isStaff(source) then
        return false, 'This work order is claimed by another electrician.'
    end

    local amount = math.max(0, math.floor(tonumber(billAmount) or o.fee or 0))
    local billedMsg = ''
    if amount > 0 and o.requesterId and o.requesterId ~= cid then
        local b = Electrician.billing()
        local sent = false
        if b then
            local ok, res = pcall(function()
                return b:SendBill(source, o.requesterId, amount, ('Work Order #%d: %s'):format(o.id, o.typeLabel))
            end)
            if ok and res == true then
                sent = true
                billedMsg = (' Invoice of %s sent to %s.'):format(Electrician.moneyStr(amount), o.requesterName)
            end
        end
        if not sent then
            local okCharge = Electrician.chargePlayer(o.requesterId, amount, 'Electrical work order #' .. o.id)
            if okCharge then
                Electrician.payElectrician(source, amount, 'Work order #' .. o.id)
                billedMsg = (' Charged %s directly.'):format(Electrician.moneyStr(amount))
            end
        end
    elseif amount > 0 then
        Electrician.payElectrician(source, amount, 'City work order #' .. o.id)
        billedMsg = (' Paid %s.'):format(Electrician.moneyStr(amount))
    end

    o.status = 'completed'
    o.completedAt = os.time()
    o.completedBy = cid
    Electrician.markDirty('workOrders')

    local reqSrc = o.requesterId and Electrician.sourceOf(o.requesterId) or nil
    if reqSrc then
        Electrician.notify(reqSrc, ('Work order #%d (%s) has been completed.'):format(o.id, o.typeLabel), 'success')
    end
    Electrician.log('job', ('%s completed work order #%d (%s)'):format(Electrician.nameOf(cid), o.id, o.typeLabel))
    TriggerEvent('orp-electrician:workOrderCompleted', o.id, cid, o)
    return true, ('Work order #%d completed.%s'):format(o.id, billedMsg)
end

function Electrician.cancelWorkOrder(source, orderId)
    local o = Electrician.workOrders[tonumber(orderId)]
    if not o or o.status == 'completed' or o.status == 'cancelled' then return false, 'work order unavailable' end
    local cid = Electrician.charId(source)
    local isOwner = o.requesterId == cid
    local isBoss = Electrician.canControlGrid(source)
    if not isOwner and not isBoss then
        return false, 'Only the requester or Grid Chief can cancel this work order.'
    end
    o.status = 'cancelled'
    Electrician.markDirty('workOrders')
    return true, ('Work order #%d cancelled.'):format(o.id)
end

function Electrician.getOpenWorkOrders()
    local list = {}
    for _, o in pairs(Electrician.workOrders) do
        if o.status == 'open' or o.status == 'claimed' then
            list[#list + 1] = o
        end
    end
    table.sort(list, function(a, b) return a.id < b.id end)
    return list
end

-- Open faults kept through an ensure (state.lua saves them on stop): back on the map, claims kept, and a node the
-- fault had switched off goes off again (the grid was rebuilt switched on).
function Electrician.restoreFaults()
    local saved = Electrician.savedFaults
    Electrician.savedFaults = nil
    if type(saved) ~= 'table' or type(saved.items) ~= 'table' then return end
    local setSw = Electrician.native('SetPowerSwitch')
    for _, f in pairs(saved.items) do
        local id = type(f) == 'table' and tonumber(f.id) or nil
        if id and f.status ~= 'resolved' and type(f.pos) == 'table' and not Electrician.faults[id] then
            f.id = id
            Electrician.faults[id] = f
            Electrician.nextFaultId = math.max(Electrician.nextFaultId, id + 1)
            if f.tripped and Electrician.gridEnabled then
                if setSw then pcall(setSw, f.pos, false) end
                if f.targetId and Electrician.substations[f.targetId] then
                    Electrician.substations[f.targetId].tripped = true
                end
            end
            addFaultWorldMarkers(f)
        end
    end
    Electrician.nextFaultId = math.max(Electrician.nextFaultId, tonumber(saved.nextId) or 1)
end
