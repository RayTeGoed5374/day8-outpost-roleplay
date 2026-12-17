-- orp-dispatch settings
Config = {
    -- One chat command per job that can be called. The job must exist in orp-core. Calls go to
    -- everyone of that job who is on duty (jobs without a duty place: everyone of that job online).
    CallCommands = {
        { command = '911',      job = 'police',    label = 'Police',   help = 'Calls the police' },
        { command = 'ems',      job = 'ambulance', label = 'EMS',      help = 'Calls an ambulance' },
        { command = 'mechanic', job = 'mechanic',  label = 'Mechanic', help = 'Calls a mechanic' },
        { command = 'taxi',     job = 'taxi',      label = 'Taxi',     help = 'Calls a taxi' },
    },
    -- /panic: which jobs may press it, and which jobs it alerts
    PanicJobs = { police = true, ambulance = true },
    PanicAlerts = { 'police', 'ambulance' },

    -- Calls are kept this many minutes; at most this many open per job
    CallMinutes = 30,
    MaxCalls = 20,
    -- Seconds between two calls of the same player
    CallCooldown = 60,

    -- A map and compass blip per open call, for the job on duty; the icon per kind of call (game UI sprites)
    CallBlips = true,
    CallBlipIcons = { down = 'ui_game_symbol_medical', PANIC = 'ui_game_symbol_skull', default = 'ui_game_symbol_exclamation' },
}
