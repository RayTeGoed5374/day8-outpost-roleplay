# The ORP screens: HUD, notifications and chat

On an ORP server the vanilla HUD makes way for ORP's own, in the orp-ui style. It needs Day8Core 0.7.42 or newer;
with an older Day8 nothing changes and the vanilla UI stays.

## orp-hud
- **Bottom left:** health, stamina, food and water. A bar blinks when it runs low (`LowVital`).
- **Top centre:** a compass, with the place (the POI you are in, or the biome), the day, the time and the
  temperature below it.
- **Top right:** cash, bank, black money (only when you have some), job, grade and duty, with money changes as
  they happen.
- **Above the vitals:** your injuries and illnesses from orp-health, with the game's icon of what cures them, the
  stage of an infection and the time left; green when treated.
- `/hud` hides or shows it.
- It hides the vanilla HUD, except what `KeepVanilla` keeps. By default that is the toolbelt and `itemStats` (ammo
  and vehicle bars), because ORP has no inventory or ammo display of its own yet. The vanilla challenges and the
  intro tutorial are switched off (`DisableChallenges`, `DisableTutorial`).
- Settings: `ShowVitals`, `ShowCompass`, `ShowMoney`, `ShowTemperature`, `ClockFormat` (24 or 12),
  `TemperatureUnit` ('C' or 'F').

## orp-notify
Every notification from any resource (Day8's `Notify`) and every "Press E to ..." prompt, drawn in the ORP style:
a coloured mark per type, an optional title, a line that runs down until it closes, the key in a chip, and a bar
that fills while you hold a key. Settings: `Notifications`, `Prompts`, `Position` ('top-left', 'top-right',
'bottom-right'), `MaxVisible`.

## orp-chat
The chat window, in place of the vanilla one.
- `T` (or `OpenKey`) opens it; players can change the key.
- Lines fade out after `FadeSeconds`; while the chat is open you can scroll back.
- Arrow up and down bring back what you typed before.
- Commands work as always.

Roleplay chat, on the server:
- **Normal lines** are only heard within `LocalRange` metres (20), under the character's name. `LocalChat = false`
  makes every line global again.
- **`/me <action>`** describes what your character does, and **`/do <description>`** describes the scene. Both are
  seen within `ActionRange`.
- **`/ooc <message>`** is out of character, to everyone, under the player's own name (`Ooc`).
- Colour codes that players type are removed. The colours of each kind of line are in `Colors`.
