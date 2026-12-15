# orp-bank

Banks and ATMs at real places on the map. Money moves through orp-core in one atomic step, so a crash
never leaves money between cash and bank.

## For players
| Command | Where | What |
|---|---|---|
| `/deposit <amount\|all>` | bank or ATM | cash to the bank |
| `/withdraw <amount\|all>` | bank or ATM | bank to cash (ATM: at most `AtmMaxWithdraw` at a time) |
| `/transfer <player id> <amount>` | bank | bank money to another player |
| `/statement` | bank | your last 8 transactions |

Walking into a bank or an ATM zone shows what you can do there. Outside one, the commands tell you
the nearest location and its distance.

## Locations (Navezgane)
- **Navezgane Bank**: the `bank_02` building at (-1629, 81, 1810), 25 x 25 blocks with its basement.
- **ATMs** at the five traders (Bob, Hugh, Jen, Joel, Rekt), a 20 m sphere around each compound's centre.

On another map, put your own locations in `config.lua` (box or sphere). Proper ATM blocks with a
"press E" prompt come with NUI (ORP 0.2).

## Settings
`TransferFeePercent` (a fee that leaves the economy), `AtmMaxWithdraw`, `StatementLines`.

## For resource developers
Exports without a location check (for phones, NUI and ATMs later): `Deposit(player, amount, where)`,
`Withdraw(player, amount, where)`, `Transfer(from, to, amount, where)`, `GetStatement(player)`,
`GetLocations()`, `ClearStatement(player)`. A deleted character's statement is removed too
(`orp:characterDeleted`). orp-core gained `MoveMoney(player, fromAccount, toAccount, amount, reason)` for this.

## Database
`sql/orp-bank.sql`: `orp_bank_transactions` (the statement). See CONTRIBUTING.md, "Database".
