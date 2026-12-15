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
