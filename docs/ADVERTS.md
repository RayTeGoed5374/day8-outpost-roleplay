# orp-adverts

Paid adverts in everyone's chat. A player places one from the bank; the boss of a job places one for
the job, paid from the job account. Cooldowns keep the chat readable, a word filter keeps links out,
and staff can ban a player from adverts for some hours.

## For players
| Command | What |
|---|---|
| `/ad <text>` | an advert under your character's name, `Price` (50) from your bank |
| `/jobad <text>` | bosses of a job with a job account: an advert under the job's name, paid from that account |
| `/ads` | the latest adverts |

One advert per character (and per job) every `CooldownMinutes` (5), and one on the whole server every
`GlobalCooldownSeconds` (30). Colour codes in the text are removed, so an advert cannot pass for a
server message.

## For staff
`/adban <id> <hours>` and `/adunban <id>` (`orp.admin`, or the server console).

## Settings
`Price`, `Society` (a job account that receives the money, or nil), `MaxLength` (150),
`CooldownMinutes`, `GlobalCooldownSeconds`, `BlockedWords` (links by default), `Format` (how the
advert looks, with `{name}` and `{text}`), `Recent` (how many `/ads` shows).

## For resource developers
Exports: `PlaceAdvert(player, text)` and `PlaceJobAdvert(player, text)` (return ok, price or reason),
`GetRecent()`, `IsBanned(player)`. Event `orp-adverts:placed (source, name, text)`. Everything goes to
`orp:log` category `adverts`.

## How it stores data
Player data `adban`; resource values `recent` and `cooldown:<char or job>`. `orp:characterDeleted`
removes the ban.

## Database
`sql/orp-adverts.sql`: `orp_adverts`. See CONTRIBUTING.md, "Database".
