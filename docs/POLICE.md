# orp-police

The police job: duty at the station, cuffs, searching and confiscating, fines that go to the police
account, jail with time served, and 911 calls. Police are hired through `orp-jobcenter` (`/hire` by the
chief); the jobs that count as police are in `PoliceJobs`.

## For players
| Command | What |
|---|---|
| `/911 <what is happening>` | calls every officer on duty, with your position (once per `CallCooldown` seconds) |
| `/cops` | how many police are on duty |
| `/fines`, `/payfine <number\|all>` | your unpaid fines, paid from your bank |
| `/jailtime` | time left in jail; it only counts while you are online |

## For officers
| Command | Where | What |
|---|---|---|
| `/duty` | station | on or off duty; everything below needs duty |
| `/cuff <id>`, `/uncuff <id>` | within `InteractDistance` | |
| `/search <id>` | within `InteractDistance`, suspect cuffed | lists their bag and toolbelt |
| `/confiscate <id> <item> [count]` | within `InteractDistance`, suspect cuffed | takes items into evidence |
| `/fine <id> <amount> <reason>` | within `FineDistance` | writes a fine (at most `MaxFine`) |
| `/cancelfine <id> <number>` | anywhere | cancels a wrong fine |
| `/jail <id> <minutes> <reason>` | suspect inside the jail zone | at most `MaxJailMinutes`; takes the cuffs off |
| `/unjail <id>` | anywhere | releases a prisoner (also `orp.admin`) |
| `/records <id or SteamID64>` | anywhere | unpaid fines, jail, cuffs and the last 8 record lines |
| `/calls`, `/respond <call>` | anywhere | open calls with distance and direction; tells the caller you are coming |
| `/panic` | anywhere | alerts every officer on duty to your position |

Officers go off duty when they leave the server or the police job.

## What waits for Day8 (day8-core#42)
Day8 cannot teleport players or put a buff on them yet. Until it can:
- **Jail** is a record with a timer. The officer brings the prisoner to the jail zone; a prisoner who
  leaves it is reported to every officer on duty and gets an `escape` line on their record.
- **Cuffs** are a state that `/search`, `/confiscate` and the record use; the cuffed player can still move.

orp-police looks for `SetPlayerPosition`, `AddPlayerBuff` and `RemovePlayerBuff` at runtime. Once Day8
has them, prisoners are put in `JailCell`, brought back if they walk out, released at `ReleasePoint`,
and cuffs apply `CuffBuff` (also again after a reconnect). No config change is needed besides checking
the two positions in game. The start line in the server log says which natives it is still waiting for.

## Location (Navezgane)
`police_station_03` at (-452, 76, 1742), 60 x 60 blocks, in the south-west town. The jail is the same
building by default; `prison_01` (683, 76, 1836, 100 x 100) is an option once its zombies are cleared.

## For resource developers
A player is a source or a SteamID64; officer actions need the officer on duty; no distance checks.
`IsPolice`, `SetDuty(player, on)`, `IsOnDuty`, `GetOnDuty()`, `CountOnDuty()`, `Cuff(officer, target)`,
`Uncuff`, `IsCuffed`, `Fine(officer, target, amount, reason)` (returns the fine number), `GetFines`,
`PayFine(player, number|'all')`, `CancelFine(officer, target, number)`, `Jail(officer, target, minutes,
reason)`, `Release(player, reason)`, `GetJail`, `GetRecord`, `AddCall(caller, message, pos, kind)` (for
robberies, alarms or zombie incidents: every officer on duty gets it), `GetCalls()`.

Event `orp:policeDuty` (SteamID64, onDuty). Everything goes to `orp:log` category `police`, so
orp-logs can send it to a Discord channel (`orp_logs_webhook_police`).

## How it stores data
Player data `fines`, `jail`, `cuffed`, `record` (the last `RecordLines`); resource values `nextFine`
and `evidence` (the last 200). Duty and calls live in memory. `orp:characterDeleted` removes a
player's police data.

## Database
`sql/orp-police.sql`: `orp_police_fines`, `orp_police_jail`, `orp_police_cuffs`, `orp_police_records`,
`orp_police_evidence`. See CONTRIBUTING.md, "Database".

## Testing
`resources/[orp-dev]/orp-police-selftest`: 26 checks with three made-up offline players (duty, fines and
payment to the police account, refusals, cuffs, jail and release, the record, calls, duty ending with
the job, clean-up on character deletion).
