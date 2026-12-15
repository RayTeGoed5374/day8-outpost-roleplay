-- orp-core settings. Day8 copies this file to config.lua on the first start; change config.lua,
-- never this file. Missing settings in config.lua fall back to these defaults.
Config = {
    -- Shown in front of amounts in chat messages
    Currency = '$',

    -- What a new character starts with
    StartMoney = { cash = 500, bank = 2500, black = 0 },

    -- Highest amount one call may add or remove (protects against typos such as 1e12)
    MaxAmount = 1000000000,

    -- /pay: the most distance (in metres) between the two players
    PayDistance = 5,

    -- Paychecks: every N minutes each player on duty gets the salary of their grade on the bank
    PaycheckMinutes = 15,
    -- true: salaries come out of the job's society account (and are skipped when it is empty);
    -- false: salaries are paid by the state
    SocietyPaysSalaries = false,

    -- The job a new character has, and the job someone gets when fired
    DefaultJob = 'unemployed',

    -- Jobs and grades. grade 0 is the lowest. salary is per paycheck. boss = true grades may use the
    -- society account. society = true gives the job a shared account.
    Jobs = {
        unemployed = { label = 'Unemployed', grades = {
            [0] = { name = 'unemployed', label = 'Unemployed', salary = 25 },
        } },
        police = { label = 'Police', society = true, grades = {
            [0] = { name = 'recruit', label = 'Recruit', salary = 150 },
            [1] = { name = 'officer', label = 'Officer', salary = 200 },
            [2] = { name = 'sergeant', label = 'Sergeant', salary = 250 },
            [3] = { name = 'lieutenant', label = 'Lieutenant', salary = 300 },
            [4] = { name = 'chief', label = 'Chief', salary = 400, boss = true },
        } },
        ambulance = { label = 'EMS', society = true, grades = {
            [0] = { name = 'emt', label = 'EMT', salary = 150 },
            [1] = { name = 'paramedic', label = 'Paramedic', salary = 200 },
            [2] = { name = 'doctor', label = 'Doctor', salary = 300 },
            [3] = { name = 'chief', label = 'Chief of Medicine', salary = 400, boss = true },
        } },
        mechanic = { label = 'Mechanic', society = true, grades = {
            [0] = { name = 'trainee', label = 'Trainee', salary = 100 },
            [1] = { name = 'mechanic', label = 'Mechanic', salary = 150 },
            [2] = { name = 'boss', label = 'Owner', salary = 250, boss = true },
        } },
        taxi = { label = 'Taxi', society = true, grades = {
            [0] = { name = 'driver', label = 'Driver', salary = 100 },
            [1] = { name = 'boss', label = 'Owner', salary = 200, boss = true },
        } },
    },
}
