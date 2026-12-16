-- orp-housing settings. Properties are Navezgane POIs; on another map, put your own here.
-- kind 'house': one tenant or owner, who can give keys. kind 'rooms': up to `slots` tenants (motel,
-- apartments), no keys. rent is per RentPeriodHours, from the bank; price = nil means rent only.
-- shape: { type = 'box', min = {x,y,z}, max = {x,y,z} } (a POI's plot, basement included)
-- point = { x, y, z }: where to press E (the middle of the plot when left out)
local function box(x, y, z, sx, sy, sz) return { type = 'box', min = { x = x, y = y - 12, z = z }, max = { x = x + sx, y = y + sy, z = z + sz } } end

Config = {
    -- Show the properties (with their rent) on the map and the compass (Day8Core 0.7.44+)
    Blips = true,
    Properties = {
        -- the south-west town, next to the bank and the job centre
        { id = 'sw_bungalow',   label = 'Bungalow, Bank Street',     kind = 'house', rent = 200, price = 45000, shape = box(-1693, 81, 1728, 42, 25, 42) },
        { id = 'sw_tudor',      label = 'Tudor house, West Lane',    kind = 'house', rent = 200, price = 50000, shape = box(-1745, 81, 1798, 42, 26, 42) },
        { id = 'sw_victorian',  label = 'Victorian, North Row',      kind = 'house', rent = 220, price = 55000, shape = box(-1746, 81, 1855, 42, 24, 42) },
        { id = 'sw_victorian2', label = 'Victorian, Courthouse Hill', kind = 'house', rent = 220, price = 55000, shape = box(-1581, 81, 1672, 42, 26, 42) },
        { id = 'sw_tudor2',     label = 'Tudor house, East Lane',    kind = 'house', rent = 200, price = 48000, shape = box(-1524, 81, 1673, 42, 20, 42) },
        { id = 'sw_mansard',    label = 'Mansard house, Far West',   kind = 'house', rent = 180, price = 40000, shape = box(-1870, 84, 1703, 42, 20, 42) },
        -- the east town, next to the hospital
        { id = 'e_bungalow',    label = 'Bungalow, Hospital Road',   kind = 'house', rent = 150, price = 35000, shape = box(1168, 61, 699, 42, 24, 42) },
        { id = 'e_victorian',   label = 'Victorian, Hospital Road',  kind = 'house', rent = 160, price = 38000, shape = box(1083, 61, 699, 42, 22, 42) },
        { id = 'e_cottage',     label = 'Cottage, Hospital Road',    kind = 'house', rent = 140, price = 32000, shape = box(1024, 61, 699, 42, 25, 42) },
        { id = 'e_gambrel',     label = 'Farmhouse, North Road',     kind = 'house', rent = 170, price = 42000, shape = box(1168, 61, 768, 42, 30, 42) },
        -- rooms
        { id = 'motel_south',   label = 'Motel South (by the dealer)', kind = 'rooms', slots = 6, rent = 50, shape = box(892, 61, -1888, 42, 15, 42) },
        { id = 'motel_east',    label = 'Motel East (by the hospital)', kind = 'rooms', slots = 6, rent = 50, shape = box(1379, 76, 697, 42, 14, 42) },
        { id = 'apartments',    label = 'Apartments, Station Street', kind = 'rooms', slots = 4, rent = 80, shape = box(-322, 76, 1889, 42, 13, 42) },
    },

    -- Real hours between two rent payments; the first period is paid when renting
    RentPeriodHours = 24,
    -- Missed payments before eviction (each miss is reported to the tenant)
    MaxArrears = 3,
    -- Part of the price paid back when selling a bought house to the city
    SellBackPercent = 70,
    -- Most properties per player (rented and owned together)
    MaxProperties = 2,
    -- Job account that receives rent and sales (nil: the city; the money leaves the economy)
    Society = nil,
    -- Tell the resident (when online) that someone without a key walked onto their property
    TrespassAlert = true,
    TrespassCooldownMinutes = 10,

    -- Break-in alarm (needs Day8Core with protected areas): when someone who has no key tries to build, break,
    -- dig or open something in a rented or owned house, the residents and key holders who are online get an alarm,
    -- and the police get a call (orp-dispatch) at most once per house every AlarmCooldownSeconds.
    BreakInAlarm = true,
    BreakInCallsPolice = true,
    AlarmCooldownSeconds = 120,
}
