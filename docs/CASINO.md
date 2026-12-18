# orp-casino

Casino tables with five games: slot machine, roulette, blackjack, dice and a wheel of fortune. Staff place the tables in the game; players press the
key at a table and play in a screen. Every spin is decided and paid on the server.

## For players
Press the key at a casino table (a red tube and a blip). The screen shows your money, the bet field and
the games:
- **Slots:** three reels. Three of a kind pay the symbol's `pay` times the bet; two cherries pay
  `TwoCherries` times the bet. The pay table is in the screen.
- **Roulette:** one zero. A number pays 35 to 1 (36 back), red, black, odd, even, 1-18 and 19-36 pay
  1 to 1.
- **Blackjack:** against the dealer with an endless deck. Hit, stand, or double on your first two cards.
  The dealer draws to 17. A win pays 1 to 1, a blackjack `BlackjackPays` (3 to 2), a tie gives the bet
  back. Close the screen during a hand and you stand on what you have.
- **Dice:** two dice. Bet under 7, on 7 or over 7; `Dice` says what comes back.
- **Wheel of fortune:** the wheel stops on a segment that pays its multiplier; the screen lists them.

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
- `Blackjack` (true), `BlackjackPays` (1.5): about 95% back with sensible play.
- `Dice` ({ under = 2, seven = 5, over = 2 }, false = off): about 83% back.
- `Wheel` (segments with `mult` and `count`, false = off): the defaults pay back about 94%.

## For resource developers
`Play(player, game, bet, kind, value)` plays one round with the same checks as the screen and returns
`ok, result` (`payout`, `balance`, and `reels`, `number` and `color`, `dice` and `sum`, or `mult`). For
blackjack, `kind` is `deal` (with a bet), `hit`, `stand` or `double`; the result has `player`, `dealer`,
the totals, `state` (`playing` or `done`) and `outcome`. `GetLossToday(player)`,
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
