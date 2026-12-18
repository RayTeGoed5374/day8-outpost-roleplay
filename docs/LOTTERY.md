# orp-lottery

A daily lottery. Players buy tickets at a kiosk; every day at `DrawHour` one ticket wins the whole pot.
With too few tickets or players the pot and the tickets stay for the next day. Everything is in chat.

## For players
| Command | Where | What |
|---|---|---|
| `/lottery` or Press E | anywhere / a kiosk | the pot, the tickets sold, your tickets and the time of the draw |
| `/lottery buy <count>` | a lottery kiosk | buys tickets (`TicketPrice` each, at most `MaxTickets` per draw) |
| `/lottery history` | anywhere | the last ten draws |

Every ticket is one chance: three tickets win three times as often as one. The draw is announced to
everyone. A winner who is offline gets the prize in their account all the same.

## For staff
`/lotterykiosk add <id> [label]`, `/lotterykiosk remove <id>`, `/lotterykiosk list`. `/lottery draw`
(`orp.admin`, or the server console) draws now. Kiosks are saved on the server; kiosks in `config.lua`
are added as well.

## Settings
`Kiosks`, `Account` ('bank'), `TicketPrice` (100), `MaxTickets` (10), `HousePercent` (10: not in the
pot) and `HouseSociety` (the job account that gets it, or nil), `DrawHour` (20), `MinTickets` and
`MinPlayers` (2), `SeedPot` (added to every new pot), `Blips`, `BlipIcon`.

## For resource developers
Exports: `GetPot()`, `GetRound()` (number, pot, tickets, players, nextDraw), `GetTickets(player)`,
`BuyTickets(player, count)` (at a kiosk; returns ok, count or reason), `Draw()` (returns the winner's
character id and the prize, or nil). Event `orp-lottery:drawn (characterId, prize, number)`. Everything
goes to `orp:log` category `lottery`.

## How it stores data
Resource values `round` (number, pot, tickets per character, time of the next draw), `history` (the
last ten draws) and `kiosks`. A draw missed while the server was down happens within a minute of the
next start. `orp:characterDeleted` removes that character's tickets.

## Database
`sql/orp-lottery.sql`: `orp_lottery_draws`. See CONTRIBUTING.md, "Database".
