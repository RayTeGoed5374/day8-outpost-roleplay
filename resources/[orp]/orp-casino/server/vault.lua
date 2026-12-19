local sessions = {}

local function cfg()
    return (Config.Games and Config.Games.Vault) or {}
end

local function multipliers()
    local m = cfg().Multipliers
    if type(m) == 'table' and #m > 0 then return m end
    return { 1.35, 1.95, 2.95, 4.75, 8.50 }
end

local function alarmChances()
    local a = cfg().AlarmChance
    if type(a) == 'table' and #a > 0 then return a end
    return { 0.22, 0.28, 0.34, 0.40, 0.48 }
end

local function getSession(source)
    local s = sessions[source]
    if not s then
        s = {
            phase = 'idle',
            bet = 0,
            stage = 0,
            maxStages = #(multipliers()),
            multiplier = 1.0,
            potentialPayout = 0,
            history = {},
            lastPayout = 0,
            lastJackpotBonus = 0,
            tripped = false,
            message = 'Set your stake and start cracking the vault.',
        }
        sessions[source] = s
    end
    return s
end

local function snapshot(sess)
    local c = cfg()
    local mults = multipliers()
    return {
        phase = sess.phase,
        bet = sess.bet,
        stage = sess.stage,
        maxStages = #mults,
        dialsPerTumbler = tonumber(c.DialsPerTumbler) or 4,
        multipliers = mults,
        currentMultiplier = sess.multiplier,
        potentialPayout = sess.potentialPayout,
        history = sess.history,
        lastPayout = sess.lastPayout,
        lastJackpotBonus = sess.lastJackpotBonus,
        tripped = sess.tripped,
        message = sess.message,
        minBet = c.MinBet or 50,
        maxBet = c.MaxBet or 5000,
        jackpotSharePercent = c.JackpotSharePercent or 15,
        jackpotMinBet = c.JackpotMinBet or 250,
        jackpot = Casino.getJackpot(),
    }
end

Casino.games.vault = {
    getState = function(source)
        return snapshot(getSession(source))
    end,

    handle = function(source, subAction, data)
        local sess = getSession(source)
        local c = cfg()
        local mults = multipliers()
        local alarms = alarmChances()
        local maxStages = #mults
        local dials = math.max(2, math.min(6, math.floor(tonumber(c.DialsPerTumbler) or 4)))

        if subAction == 'start' then
            if sess.phase == 'cracking' then
                return false, 'Finish or cash out your active vault run first.', snapshot(sess)
            end
            local bet, err = Casino.validateBet(data.bet, c.MinBet or 50, c.MaxBet or 5000)
            if not bet then return false, err, snapshot(sess) end

            local okRem = Casino.removeChips(source, bet, 'vault start')
            if not okRem then return false, 'Not enough chips.', snapshot(sess) end
            Casino.recordTurnover(bet)

            local contribPct = tonumber(c.JackpotContributionPercent) or 3
            local contrib = math.max(1, math.floor(bet * contribPct / 100))
            Casino.addJackpot(contrib)

            sess.phase = 'cracking'
            sess.bet = bet
            sess.stage = 0
            sess.maxStages = maxStages
            sess.multiplier = 1.0
            sess.potentialPayout = 0
            sess.history = {}
            sess.lastPayout = 0
            sess.lastJackpotBonus = 0
            sess.tripped = false
            sess.message = ('Tumbler 1/%d armed. Pick a dial (1-%d).'):format(maxStages, dials)
            return true, sess.message, snapshot(sess)

        elseif subAction == 'pick' then
            if sess.phase ~= 'cracking' then
                return false, 'Start a vault run first.', snapshot(sess)
            end
            local dial = math.floor(tonumber(data.dial) or 0)
            if dial < 1 or dial > dials then
                return false, ('Pick a dial between 1 and %d.'):format(dials), snapshot(sess)
            end

            local nextStage = sess.stage + 1
            local chance = tonumber(alarms[nextStage]) or 0.35
            chance = math.max(0.05, math.min(0.95, chance))

            local roll = Casino.randFloat()
            if roll < chance then
                sess.phase = 'done'
                sess.tripped = true
                sess.potentialPayout = 0
                sess.lastPayout = 0
                sess.history[#sess.history + 1] = { stage = nextStage, dial = dial, ok = false }
                sess.message = ('ALARM TRIPPED on tumbler %d! Vault locked.'):format(nextStage)
                return true, sess.message, snapshot(sess)
            end

            sess.stage = nextStage
            sess.multiplier = tonumber(mults[nextStage]) or 1.5
            sess.potentialPayout = math.floor(sess.bet * sess.multiplier)
            sess.history[#sess.history + 1] = { stage = nextStage, dial = dial, ok = true }

            if nextStage >= maxStages then
                local payout = sess.potentialPayout
                Casino.addChips(source, payout, 'vault cracked')
                local jpBonus = 0
                local jpShare = tonumber(c.JackpotSharePercent) or 15
                local jpMin = tonumber(c.JackpotMinBet) or 250
                if jpShare > 0 and sess.bet >= jpMin then
                    jpBonus = Casino.awardJackpot(source, jpShare, 'The Vault', sess.bet, 'VAULT CRACKED JACKPOT SHARE')
                else
                    Casino.recordBigWin(source, 'The Vault', payout, sess.bet, ('Vault Cracked %.2fx'):format(sess.multiplier), false)
                end
                sess.phase = 'done'
                sess.lastPayout = payout + jpBonus
                sess.lastJackpotBonus = jpBonus
                sess.message = jpBonus > 0
                    and ('VAULT CRACKED! Won %d chips + %d progressive bonus!'):format(payout, jpBonus)
                    or ('VAULT CRACKED! Won %d chips (%.2fx)!'):format(payout, sess.multiplier)
                return true, sess.message, snapshot(sess)
            end

            sess.message = ('Tumbler %d/%d unlocked! Current haul: %d chips (%.2fx). Push or Cash Out.'):format(
                nextStage, maxStages, sess.potentialPayout, sess.multiplier)
            return true, sess.message, snapshot(sess)

        elseif subAction == 'cashout' then
            if sess.phase ~= 'cracking' or sess.stage < 1 then
                return false, 'Unlock at least one tumbler before cashing out.', snapshot(sess)
            end
            local payout = sess.potentialPayout
            Casino.addChips(source, payout, 'vault cashout')
            if payout > sess.bet then
                Casino.recordBigWin(source, 'The Vault', payout, sess.bet, ('Vault Cashout %.2fx'):format(sess.multiplier), false)
            end
            sess.phase = 'done'
            sess.lastPayout = payout
            sess.message = ('Cashed out cleanly at stage %d/%d for %d chips!'):format(sess.stage, maxStages, payout)
            return true, sess.message, snapshot(sess)
        end

        return false, 'Unknown vault action.', snapshot(sess)
    end,

    cleanup = function(source)
        sessions[source] = nil
    end,

    -- A run in progress: what a cash out would pay now, or the stake when no tumbler is open yet
    openStake = function(source)
        local sess = sessions[source]
        if not sess or sess.phase ~= 'cracking' then return 0 end
        if sess.stage >= 1 then return tonumber(sess.potentialPayout) or 0 end
        return tonumber(sess.bet) or 0
    end,
}
