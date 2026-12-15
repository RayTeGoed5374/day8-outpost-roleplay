-- orp-identity settings
Config = {
    -- Youngest and oldest age a character may have (years, counted from the real date)
    MinAge = 18,
    MaxAge = 90,
    -- Length of a first or last name
    MinNameLength = 2,
    MaxNameLength = 20,
    -- true: every full name (first + last) may exist only once on this server
    UniqueNames = true,
    -- Message for players who have not registered yet (sent when they join and every few minutes)
    ReminderMinutes = 3,
}
