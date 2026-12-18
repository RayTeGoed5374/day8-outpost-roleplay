# orp-licences

Exam centres. Players take a theory exam in a screen and, for the driver licence, a driving test along
checkpoints. Who passes gets the licence in orp-core (`AddLicense`), the same licence the police give
and take with `/givelicense` and `/revokelicense`, and that shops ask for.

## For players
1. Press the key at an exam centre (a blue tube and a blip). The screen lists the exams with their fee.
2. Start an exam: the fee is paid and not given back. Answer the questions (the order of the answers is
   different every time) and hand in before the time is up. Closing the screen during the theory
   counts as failed.
3. Driver licence: after the theory, get in a vehicle and drive through every checkpoint (blue, the
   finish is green) within `PracticalSeconds`. Only you see your checkpoints.
4. Failed? Try again after `retryMinutes`. When the police took a licence away, you wait
   `RevokedWaitHours` before you can take that exam again.

## For staff
| Command | What |
|---|---|
| `/exam add <id> [label]` | puts an exam centre where you stand (the same id again moves it) |
| `/exam route start <id>` | starts the driving route of a centre |
| `/exam route cp` | adds a checkpoint where you stand; the last is the finish |
| `/exam route undo`, `/exam route save` | remove the last checkpoint, save the route |
| `/exam remove <id>`, `/exam list` | remove a centre, list the centres and their routes |

Staff are players with the ace `orp.admin`. Without a route a centre does not offer exams with a
practical part.

## Settings
- `Centres` ({}), `Account` ('bank'), `TheoryMinutes` (10), `PracticalSeconds` (300),
  `RequireVehicle` (true), `CheckpointRadius` (8), `RevokedWaitHours` (24), `Blips` (true).
- `Exams`: per licence `kind` (from orp-core's `Licenses`), `fee`, `questions`, `pass`, `practical`,
  `retryMinutes`.
- `Questions`: the pools per kind; `right` is the number of the right answer in `a`.

## For resource developers
`GetExams()`, `GetCentres()`, `IsTakingExam(player)`, `CanTakeExam(player, kind)` (returns `ok, reason`).
Events `orp:examPassed` (characterId, kind, score) and `orp:examFailed` (characterId, kind, part, score);
results go to `orp:log` category `licences`.

The screen never gets the right answers: the server shuffles them, keeps the right positions and
scores the answers itself.

## How it stores data
Player data `licences` per character (`failed` and `revoked` times per kind); resource value `centres`
for the centres and routes placed in the game. `orp:characterDeleted` removes the player data.

## Database
`sql/orp-licences.sql`: `orp_licences_exams`. See CONTRIBUTING.md, "Database".
