# orp-gangs

Player-made gangs with a shared account, and turfs they take by holding them. A turf pays its gang
every hour. Everything is in chat.

## Gangs
| Command | Who | What |
|---|---|---|
| `/gang` | anyone | your gang: members, account, turfs |
| `/gang create <name>` | not in a gang | founds a gang (`CreateFee`, 5000 from the bank) |
| `/gang invite <id>` | leader | invites a player; they answer with `/gang join` within 5 minutes |
| `/gang leave` | member | leaves the gang |
| `/gang kick <id>` | leader | removes a member who is online |
| `/gang leader <id>` | leader | hands the gang to another member |
| `/gang deposit <amount>` | member | puts money in the gang account (from `Account`, cash) |
| `/gang withdraw <amount>` | leader | takes money out |
| `/gang disband confirm` | leader | ends the gang; the account goes to the leader, its turfs to nobody |

A gang has at most `MaxMembers` (12). A character is in one gang at a time.

## Turfs
Staff mark turfs: `/turf add <id> <radius> [label]` (a circle around where they stand),
`/turf remove <id>`, `/turf reset <id>`, `/turf list`. `/turfs` shows everyone who holds what.

- **Capture:** at least `MinMembersToCapture` (2) members of one gang stand on the turf, with no
  member of another gang there, for `CaptureMinutes` (5). Progress pauses while another gang is there
  and is lost when the attackers all leave. The holders get a warning when an attack starts.
- **Protection:** after a capture nobody can take the turf for `ProtectionMinutes` (60).
- **Income:** every full hour a turf pays `IncomePerHour` (250) into its gang's account, also while
  nobody is online (paid at the next check after a restart).
- Turfs are on the map with the name of the gang that holds them.

Staff: `/gangadmin` lists all gangs, `/gangadmin disband <gang id>` ends one (its account is lost).

## Settings
`Turfs`, `CreateFee`, `MaxMembers`, `NameMax`, `MinMembersToCapture`, `CaptureMinutes`,
`ProtectionMinutes`, `IncomePerHour`, `Account`, `TickSeconds` (15), `Blips`, `BlipIcon`.

## For resource developers
Exports: `GetGang(player)` (id, name, leader, money, members), `GetGangs()`, `GetTurfOwner(turfId)`,
`AddGangMoney(gangId, amount)` (negative takes money out; false when the account is too low). Event
`orp-gangs:captured (turfId, gangId, previousGangId)`. Everything goes to `orp:log` category `gangs`.

## How it stores data
Resource values `gangs` (all gangs with members and account), `turfs` and `turf:<id>` (owner,
capture, protection and income times). `orp:characterDeleted` removes the member, or disbands the gang
when it was the leader.

## Database
`sql/orp-gangs.sql`: `orp_gangs`, `orp_gangs_turfs`. See CONTRIBUTING.md, "Database".
