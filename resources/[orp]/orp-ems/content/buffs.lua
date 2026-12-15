PatchXml('buffs.xml', 'append', '/buffs', { 'buff', name = 'buffOrpDowned', name_key = 'buffOrpDowned', description_key = 'buffOrpDownedDesc',
    icon = 'ui_game_symbol_add', icon_color = '229,72,77', remove_on_death = 'true',
    { 'stack_type', value = 'replace' },
    { 'duration', value = 0 },
    { 'effect_group',
        { 'passive_effect', name = 'DisableItem', operation = 'base_set', value = 1 },
        { 'passive_effect', name = 'DisableLoot', operation = 'base_set', value = 1 },
        { 'passive_effect', name = 'WalkSpeed', operation = 'perc_add', value = -0.85 },
        { 'passive_effect', name = 'RunSpeed', operation = 'perc_add', value = -1 },
        { 'passive_effect', name = 'JumpStrength', operation = 'base_set', value = 0 },
    },
})

Text('buffOrpDowned', { en = 'Downed', nl = 'Neergegaan' })
Text('buffOrpDownedDesc', { en = 'You are badly hurt. Wait for EMS, or respawn at the hospital when you can.', nl = 'Je bent zwaar gewond. Wacht op de ambulance, of kom terug in het ziekenhuis zodra dat kan.' })
