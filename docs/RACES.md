# orp-races

Street races. Staff build tracks in the game; players join at the start line, race through the
checkpoints and win the pot. Every track keeps its best times.

## For players
1. Go to a start line (a red ring, and a blip on the map) and press the key. You pay `EntryFee` cash;
   it goes into the pot.
2. The first who joined leads the lobby and types `/race start` when everyone is there (at least
   `MinRacers`).
3. After the countdown only you see your next checkpoint: a red tube and a blip; the finish is green.
   Checkpoints only count from a vehicle (`RequireVehicle`).
4. When everyone finished (or `MaxMinutes` passed) the pot is paid out by `Payout`. When nobody
   finished, everyone gets the entry back.

| Command | What |
|---|---|
| `/race` | your lobby or race |
| `/race start` | the lobby leader starts the race |
| `/race leave` | leave; in the lobby you get the entry back |
| `/races [track]` | all tracks with their record, or the best times of one track |

## For staff: building a track
| Command | What |
|---|---|
| `/track new <id> [label]` | starts a track; the start line is where you stand |
| `/track cp` | adds a checkpoint where you stand; drive the route and add them in order, the last is the finish |
| `/track undo` | removes the last checkpoint |
| `/track laps <1-20>` | the number of laps |
| `/track save` | saves the track on the server; it is ready at once |
| `/track delete <id>` | removes a track and its times |

Staff are players with the ace `orp.admin`. Tracks in `config.lua` (`Tracks`) are added to the ones
built in the game and cannot be changed with `/track`.

## Settings
- `Tracks` ({}), `CheckpointRadius` (12 m), `RequireVehicle` (true).
- `MinRacers` (2), `MaxRacers` (8), `EntryFee` (100), `Payout` ({ 70, 20, 10 }, percent of the pot for
  the first places; what is left leaves the economy).
- `CountdownSeconds` (5), `MaxMinutes` (15), `BestTimes` (10), `Blips` (true), `BlipIcon` (nil = default).

## For resource developers
`GetTracks()`, `GetRace(trackId)`, `JoinRace(player, trackId)` (returns `ok, reason`),
`LeaveRace(player)`, `GetBestTimes(trackId)`. Events `orp:raceStarted` (trackId, racers) and
`orp:raceEnded` (trackId, winner characterId, finishers); results go to `orp:log` category `races`.

Checkpoints are zones (`AddZone`, checked by Day8), markers and blips are shown only to the racer
(`visibleTo`), and the clock is `GetGameTimer`; nothing runs per frame.

## How it stores data
Resource values `tracks` (the tracks built in the game) and `best:<track>` (best time per character,
written with `UpdateResourceKvp`).

## Database
`sql/orp-races.sql`: `orp_races_best`. See CONTRIBUTING.md, "Database".
