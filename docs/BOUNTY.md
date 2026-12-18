# orp-bounty

Bounty boards with zombie contracts. A player takes a contract at a board ("15 kills in 20 minutes"),
is paid for every kill while it runs, and gets the reward when the count is reached in time. Everything
is in chat; there is no screen.

## For players
| Command | Where | What |
|---|---|---|
| `/bounty` or Press E | a bounty board | the contracts, and what you can still earn today |
| `/bounty take <contract>` | a bounty board | starts the contract; the clock runs from now |
| `/bounty status` | anywhere | kills, minutes left, today's kills and earnings |
| `/bounty cancel` | anywhere | ends the contract; the kills so far stay paid |

Only kills by the player count, within `MaxKillDistance` (60 m) of the creature. Each kill pays by
the creature's class (`PerKill`: feral, radiated, charged and infernal pay more). A contract with
`match` counts only those classes (the default *Feral hunt* counts ferals only). After a contract
ends (done, failed, cancelled or leaving the server) the next one can start after `CooldownMinutes` (10).

## For staff
`/bountyboard add <id> [label]` puts a board where you stand, `/bountyboard remove <id>`,
`/bountyboard list`. Boards are saved on the server; boards in `config.lua` are added as well. Each
board has a Press E point, a marker and a blip.

## Settings
`Boards`, `Account` ('bank'), `PerKill` (first matching class pattern pays), `Contracts` (id, label,
kills, minutes, reward, optional match), `DailyCap` (5000, kills and rewards together, from
`ResetHour` to `ResetHour`), `CooldownMinutes`, `MaxKillDistance`, `Blips`, `BlipIcon`.

## For resource developers
Exports: `GetContracts()`, `GetBoards()`, `GetActive(player)` (contract, kills, needed, minutesLeft),
`GetEarnedToday(player)`, `TakeContract(player, contractId)` (at a board; returns ok, contract or
reason). Event `orp-bounty:completed (source, contractId, kills)`. Everything goes to `orp:log`
category `bounty`.

## How it stores data
Player data `bounty` (day, earned, kills, completed, total, cooldownUntil); resource value `boards`.
`orp:characterDeleted` removes the player data. A running contract lives in memory only.

## Database
`sql/orp-bounty.sql`: `orp_bounty_stats`. See CONTRIBUTING.md, "Database".
