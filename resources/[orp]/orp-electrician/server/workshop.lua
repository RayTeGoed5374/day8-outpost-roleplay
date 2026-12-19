-- Ingredients already taken for a craft that has not finished yet: given back if the resource stops first
-- (the craft timer dies with it).
local inFlight = {}

AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    local giveItem = Electrician.native('GiveItem')
    if not giveItem then return end
    for src, taken in pairs(inFlight) do
        if GetPlayer(src) then
            for _, ing in ipairs(taken) do pcall(giveItem, src, ing.item, ing.count) end
        end
    end
end)

local function findRecipe(recipeId)
    for _, r in ipairs(Config.WorkshopRecipes or {}) do
        if r.id == recipeId then return r end
    end
    return nil
end

function Electrician.nearWorkshop(source)
    if Electrician.isStaff(source) then return true end
    local ws = Config.Workshop
    if not ws or not ws.pos then return true end
    local p = GetPlayer(source)
    if not p or not p.position then return false end
    local reach = (ws.radius or 3.5) + 4.0
    return Electrician.dist3(p.position, ws.pos) <= reach
end

function Electrician.buildWorkshopList(source, counts)
    local job = Electrician.getJob(source)
    local isElec = Electrician.hasJob(source)
    local onDuty = Electrician.isOnDuty(source)
    local grade = isElec and (job.grade or 0) or -1
    local staff = Electrician.isStaff(source)
    local near = Electrician.nearWorkshop(source)
    local out = {}

    for _, r in ipairs(Config.WorkshopRecipes or {}) do
        local minGrade = tonumber(r.minGrade) or 0
        local unlocked = staff or (isElec and grade >= minGrade)
        local ings = {}
        local hasAll = true
        for _, ing in ipairs(r.ingredients or {}) do
            local have = counts and (counts[string.lower(ing.item)] or 0) or 0
            if have < ing.count then hasAll = false end
            ings[#ings + 1] = {
                item = ing.item,
                need = ing.count,
                have = have,
            }
        end
        out[#out + 1] = {
            id = r.id,
            item = r.item,
            label = r.label or r.item,
            category = r.category or 'Parts',
            count = r.count or 1,
            minGrade = minGrade,
            timeMs = r.timeMs or 3000,
            unlocked = unlocked,
            ingredients = ings,
            canCraft = unlocked and (staff or onDuty) and near and hasAll and not Electrician.craftingBusy[source],
        }
    end
    return out
end

function Electrician.withInventoryCounts(source, done)
    local getInv = Electrician.native('GetInventory')
    if not getInv then
        done({})
        return
    end
    getInv(source, function(items)
        local counts = {}
        for _, it in ipairs(items or {}) do
            local key = string.lower(it.name or '')
            counts[key] = (counts[key] or 0) + (it.count or 0)
        end
        done(counts)
    end)
end

function Electrician.craftRecipe(source, recipeId, onDone)
    if Electrician.craftingBusy[source] then
        if onDone then onDone(false, 'Already crafting an electrical component.') end
        return
    end
    local staff = Electrician.isStaff(source)
    if not staff and not Electrician.isOnDuty(source) then
        if onDone then onDone(false, 'Clock on duty as an electrician to use the workshop.') end
        return
    end
    if not Electrician.nearWorkshop(source) then
        if onDone then onDone(false, 'Stand at the Navezgane Electrical Workshop bench to craft.') end
        return
    end
    local recipe = findRecipe(recipeId)
    if not recipe then
        if onDone then onDone(false, 'unknown recipe') end
        return
    end
    local job = Electrician.getJob(source)
    local minGrade = tonumber(recipe.minGrade) or 0
    if not staff and (job.grade or 0) < minGrade then
        if onDone then onDone(false, ('Requires Electrician grade %d.'):format(minGrade)) end
        return
    end

    Electrician.craftingBusy[source] = true
    local ingredients = recipe.ingredients or {}
    local taken = {}
    local takeItem = Electrician.native('RemoveItem')
    local giveItem = Electrician.native('GiveItem')

    local function rollback()
        if giveItem then
            for _, prev in ipairs(taken) do
                pcall(giveItem, source, prev.item, prev.count)
            end
        end
        Electrician.craftingBusy[source] = nil
    end

    if not staff and takeItem then
        for _, ing in ipairs(ingredients) do
            local ok, res = pcall(takeItem, source, ing.item, ing.count)
            if not ok or res ~= true then
                rollback()
                if onDone then onDone(false, ('Missing %dx %s.'):format(ing.count, ing.item)) end
                return
            end
            taken[#taken + 1] = ing
        end
    end

    inFlight[source] = taken
    local ms = tonumber(recipe.timeMs) or 3000
    TriggerClientEvent('orp-electrician:craftProgress', source, recipe.label or recipe.item, ms)

    SetTimeout(ms, function()
        Electrician.craftingBusy[source] = nil
        inFlight[source] = nil
        if not GetPlayer(source) then return end
        if giveItem then
            local ok, gave = pcall(giveItem, source, recipe.item, recipe.count or 1)
            if not ok or gave == false then
                rollback()
                if onDone then onDone(false, 'Inventory full — ingredients returned.') end
                return
            end
        end
        Electrician.log('job', ('%s crafted %dx %s (%s)'):format(
            Electrician.nameOf(Electrician.charId(source)),
            recipe.count or 1,
            recipe.label or recipe.item,
            recipe.item
        ))
        if onDone then
            onDone(true, ('Crafted %dx %s.'):format(recipe.count or 1, recipe.label or recipe.item))
        end
    end)
end
