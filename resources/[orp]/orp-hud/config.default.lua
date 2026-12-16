-- orp-hud settings
Config = {
    -- true: hide the game's own HUD (stat bars, compass, day/time box, XP bar, buffs, quest tracker,
    -- tooltips) and show the ORP HUD instead. Needs Day8Core with SetHudHidden.
    HideVanillaHud = true,
    -- Vanilla parts that stay visible while the rest is hidden.
    -- Names: toolbelt, statbars, compass, crosshair, dayTime, xpBar, buffs, questTracker, tooltips, damage
    -- ORP has no inventory screen of its own yet, so the toolbelt and the crosshair stay.
    KeepVanilla = { 'toolbelt', 'crosshair', 'damage' },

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
}
