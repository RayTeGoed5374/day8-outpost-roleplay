-- orp-hud settings
Config = {
    -- true: hide the game's own HUD (stat bars, compass with day and time, location box, quest tracker,
    -- tooltips) and show the ORP HUD instead. Needs Day8Core 0.7.42 or newer.
    HideVanillaHud = true,
    -- Vanilla parts that stay visible while the rest is hidden.
    -- Names: toolbelt, statbars, itemStats (ammo, vehicle), compass, location, questTracker, party, tooltips
    -- The toolbelt and the ammo display (itemStats) are orp-inventory's toolbelt bar now. Without it (orp-inventory
    -- not running, its Toolbelt = false, or a Day8Core without toolbelt natives) the game's toolbelt and itemStats
    -- come back by themselves.
    KeepVanilla = {},

    -- Turn off the vanilla challenges (list, tracker, popups) and the intro tutorial on this server
    DisableChallenges = true,
    DisableTutorial = true,

    -- Parts of the ORP HUD
    ShowVitals = true,      -- health, stamina, food and water, bottom left
    ShowCompass = true,     -- compass with location, day and time, top centre
    ShowMoney = true,       -- cash, bank, black money, job and duty, top right
    ShowTemperature = true, -- temperature next to the time

    -- Clock: 24 (14:05) or 12 (2:05 PM)
    ClockFormat = 24,
    -- Temperature in 'C' or 'F'
    TemperatureUnit = 'C',
    -- Below this share (0-1) a vital bar warns
    LowVital = 0.25,
    -- true: the HUD appears only once the player is in the world with a character (orp-identity says so); false without orp-identity
    WaitForCharacter = true,
    -- Key that switches between first and third person (players can change it in the key settings); false: no key
    ViewKey = 'F5',
}
