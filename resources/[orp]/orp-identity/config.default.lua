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

    -- true: new players get the character screen (players with the Day8 Launcher, Day8Core 0.7.38+);
    -- /register keeps working for everyone else
    UseScreen = true,
    -- Minutes a player must wait after switching character before they can switch again (/character)
    SwitchCooldownMinutes = 5,

    -- What players can pick on the character screen. Remove entries to limit the choice.
    -- id = the game's own name; label = what players see; color = the swatch colour
    Appearance = {
        races = {
            { id = 'White', label = 'Light', color = '#e8c4a8' }, { id = 'Asian', label = 'Warm', color = '#d9ad7c' },
            { id = 'Native', label = 'Tan', color = '#a86e48' }, { id = 'Black', label = 'Deep', color = '#5b3a29' },
        },
        variants = { 1, 2, 3, 4 },
        eyeColors = {
            { id = 'Blue02', label = 'Light blue', color = '#7aa6d6' }, { id = 'Blue05', label = 'Blue', color = '#4a7fbd' },
            { id = 'Gray02', label = 'Grey', color = '#8a959d' }, { id = 'Green05', label = 'Green', color = '#5f8a5a' },
            { id = 'Green07', label = 'Dark green', color = '#43684a' }, { id = 'Hazel02', label = 'Hazel', color = '#8c6a3f' },
            { id = 'Brown02', label = 'Light brown', color = '#7a5232' }, { id = 'Brown05', label = 'Brown', color = '#5e3b23' },
            { id = 'Brown07', label = 'Dark brown', color = '#3a2416' },
        },
        hair = {
            { id = 'buzzcut', label = 'Buzz cut' }, { id = 'small_fro', label = 'Small fro' }, { id = 'afro_curly', label = 'Curly afro' },
            { id = 'comb_over', label = 'Comb over' }, { id = 'dreads', label = 'Dreads' }, { id = 'pixie_cut', label = 'Pixie cut' },
            { id = 'ponytail', label = 'Ponytail' }, { id = 'midpart_short', label = 'Middle part, short' },
            { id = 'midpart_mid', label = 'Middle part' }, { id = 'midpart_shoulder', label = 'Shoulder length' },
            { id = 'midpart_long', label = 'Long' }, { id = 'midpart_karen_messy', label = 'Messy bob' },
            { id = 'sidepart_short', label = 'Side part, short' }, { id = 'sidepart_mid', label = 'Side part' },
            { id = 'sidepart_long', label = 'Side part, long' }, { id = 'slicked_back', label = 'Slicked back' },
            { id = 'slicked_back_long', label = 'Slicked back, long' },
        },
        hairColors = {
            { id = '02 Dark Blond', label = 'Dark blond', color = '#a8864f' }, { id = '03 LightBrown', label = 'Light brown', color = '#7a5634' },
            { id = '04 Brown', label = 'Brown', color = '#5b3d24' }, { id = '05 DarkBrown', label = 'Dark brown', color = '#3b2717' },
            { id = '06 Black', label = 'Black', color = '#17130f' }, { id = '07 Gray', label = 'Grey', color = '#8f8f8f' },
            { id = '08 White', label = 'White', color = '#e3e0da' }, { id = '10 Red 1', label = 'Red', color = '#8e3a1e' },
        },
        mustache = { 0, 1, 2, 3, 5 },
        chops = { 0, 1, 3, 4 },
        beard = { 0, 1, 2, 3, 4 },
        outfits = {
            body = {
                { id = 'LumberJack', label = 'Lumberjack' }, { id = 'Nerd', label = 'Nerd' }, { id = 'Ranger', label = 'Ranger' },
                { id = 'Fiber', label = 'Fiber' }, { id = 'Commando', label = 'Commando' }, { id = 'Miner', label = 'Miner' },
                { id = 'Biker', label = 'Biker' }, { id = 'Scavenger', label = 'Scavenger' }, { id = 'Nomad', label = 'Nomad' },
                { id = 'Fitness', label = 'Fitness' },
            },
            hands = {
                { id = 'LumberJack', label = 'Work gloves' }, { id = 'Commando', label = 'Tactical gloves' }, { id = 'Biker', label = 'Biker gloves' },
            },
            feet = {
                { id = 'LumberJack', label = 'Work boots' }, { id = 'Fitness', label = 'Trainers' }, { id = 'Biker', label = 'Biker boots' },
                { id = 'Ranger', label = 'Ranger boots' },
            },
        },
    },
}
