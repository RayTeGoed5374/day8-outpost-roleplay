# orp-heist

Bank heists. A robber cracks a vault with lockpicks, the police get an alarm, and the crew has to hold
the bank until the vault opens. The take is black money, shared with everyone in the crew.

## For players
1. Stand at the vault and hold the key (`CrackSeconds`). You need `RequiredItem` (2 lockpicks); they are
   used up.
2. The police get a dispatch call with the bank's position. Stay inside the bank for `Seconds`; you get a
   countdown every minute.
3. When the vault opens, the take is split between you and every player in the bank who is not police or
   EMS and not cuffed.

The heist fails when the robber leaves the bank, is cuffed (orp-police) or leaves the server. A vault
can only be cracked when enough police are on duty (`MinPolice`) and its cooldown has passed.

| Command | What |
|---|---|
| `/heists` | staff and jobs on duty: the state of every vault (quiet, being robbed, emptied) |

## Settings
- `Vaults`: `id`, `label`, `point` (where to crack), `shape` (the bank, a box or sphere) and `take`
  (`{ min, max }`). The default is the bank of Navezgane; on another map put your own banks here.
- `MinPolice` (3), `RequiredItem` (`resourceLockPick` x2; count 0 needs nothing), `CrackSeconds` (10),
  `Seconds` (300).
- `CooldownMinutes` (240) per vault and `GlobalCooldownMinutes` (60) for all vaults together.
- `BlockedJobs` (police, ambulance): jobs that can never rob or share.
- `ShareWithCrew` (true), `Marker` (true).

## For resource developers
`CanRob(player, vaultId)` returns `ok, reason`. `StartHeist(player, vaultId)` starts one without the
item, `StopHeist(vaultId, reason)` ends one as failed (for example when the police clear the bank),
`GetHeists()` lists the running ones. Events `orp:heistStarted` (characterId, vaultId),
`orp:heistDone` (characterId, vaultId, take, crew) and `orp:heistFailed` (characterId, vaultId, reason);
everything goes to `orp:log` category `heist`.

Everything runs on the server: the vault is a declared interaction and zone, the countdown is a timer
every 5 seconds, and nothing runs per frame on the client.

## How it stores data
Resource values `robbed:<vault>` and `lastHeist` (time of the last heist) for the cooldowns. No player
data.

## Database
`sql/orp-heist.sql`: `orp_heist_log`. See CONTRIBUTING.md, "Database".
