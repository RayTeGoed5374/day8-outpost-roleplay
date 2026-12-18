# orp-casino

Casino tables with a slot machine and roulette. Staff place the tables in the game; players press the
key at a table and play in a screen. Every spin is decided and paid on the server.

## For players
Press the key at a casino table (a red tube and a blip). The screen shows your money, the bet field and
two games:
- **Slots:** three reels. Three of a kind pay the symbol's `pay` times the bet; two cherries pay
  `TwoCherries` times the bet. The pay table is in the screen.
- **Roulette:** one zero. A number pays 35 to 1 (36 back), red, black, odd, even, 1-18 and 19-36 pay
  1 to 1.

You can lose at most `DailyLossLimit` per day; the screen shows what is left. Esc closes the screen.

## For staff: placing tables
| Command | What |
|---|---|
| `/casino add <id> [label]` | puts a table where you stand (placing the same id again moves it) |
| `/casino remove <id>` | removes a table |
| `/casino list` | all tables |

Staff are players with the ace `orp.admin`. Tables in `config.lua` (`Casinos`) are added to the ones
placed in the game.

## Settings
- `Casinos` ({}), `Account` ('cash' or 'bank'), `MinBet` (10), `MaxBet` (1000).
- `DailyLossLimit` (5000, 0 = none) and `ResetHour` (6): the loss per character per day.
- `Slots`: symbols with `weight` (how often) and `pay` (three in a row). With the defaults the machine
  pays back about 83% over time; roulette about 97%.
- `TwoCherries` (2), `Roulette` (true), `SpinCooldownSeconds` (2), `Blips` (true).

## For resource developers
`Play(player, game, bet, kind, value)` plays one round with the same checks as the screen and returns
`ok, result` (`payout`, `balance`, and `reels` or `number` and `color`). `GetLossToday(player)`,
`GetCasinos()`. Event `orp:casinoSpin` (characterId, game, bet, payout); wins of 20 times the bet or
more go to `orp:log` category `casino`.

The screen only asks. The server checks the character, that the player stands at the table, the bet
range, the bet kind, the cooldown and the daily limit, takes the bet first and only then draws the
result.

## How it stores data
Player data `casino` per character for the current day (`wagered`, `won`, `spins`); resource value
`casinos` for the tables placed in the game. `orp:characterDeleted` removes the player data.

## Database
`sql/orp-casino.sql`: `orp_casino_stats`. See CONTRIBUTING.md, "Database".
