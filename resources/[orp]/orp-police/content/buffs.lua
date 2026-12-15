-- The cuff buff orp-police puts on cuffed players (Config.CuffBuff). What each passive effect blocks in
-- 7 Days to Die 3.5 is in day8-core docs/PLAYER_EFFECTS.md. The player's game keeps the buff in its save,
-- so it survives a reconnect; orp-police also puts it back when a cuffed player joins.
-- Cuffed: no item at all (weapons, tools, food, medicine, placing, throwing, bare hands), no looting,
-- slow walking, no real running, no jumping. Death does not take the cuffs off.
PatchXml('buffs.xml', 'append', '/buffs', { 'buff', name = 'buffOrpCuffed', name_key = 'buffOrpCuffed', description_key = 'buffOrpCuffedDesc',
    icon = 'ui_game_symbol_lock', icon_color = '227,84,26', remove_on_death = 'false',
    { 'stack_type', value = 'replace' },
    { 'duration', value = 0 },
    { 'effect_group',
        { 'passive_effect', name = 'DisableItem', operation = 'base_set', value = 1 },
        { 'passive_effect', name = 'DisableLoot', operation = 'base_set', value = 1 },
        { 'passive_effect', name = 'WalkSpeed', operation = 'perc_add', value = -0.4 },
        { 'passive_effect', name = 'RunSpeed', operation = 'perc_add', value = -0.7 },
        { 'passive_effect', name = 'JumpStrength', operation = 'base_set', value = 0 },
    },
})

Text('buffOrpCuffed', { en = 'Cuffed', nl = 'Geboeid' })
Text('buffOrpCuffedDesc', { en = 'Your hands are cuffed: no items, no looting, no running.', nl = 'Je handen zijn geboeid: geen spullen, niet looten, niet rennen.' })
