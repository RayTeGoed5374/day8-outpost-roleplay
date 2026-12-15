# orp-identity

Character registration: first name, last name and date of birth. For now with a chat command; the
HTML character creator (and several characters per player) comes with NUI in ORP 0.2 and uses the same
checks.

## For players
- On your first join you get a message: `/register <first name> <last name> <YYYY-MM-DD>`, for example
  `/register Mia Kowalski 1990-04-12`. The reminder comes back every few minutes until you register.
- `/id` shows your character's name, date of birth and age.
- You register once. To change it, ask the staff.

## Rules (config.lua)
- Names: letters, `-` and `'`; 2 to 20 characters; one word each (so no spaces in a last name yet; the
  HTML creator will allow them). Capitals are set for you: `mIA-lOUISE o'neil` becomes `Mia-Louise O'Neil`.
  Letters with accents are not accepted yet.
- Date of birth: a real date (leap years included), age `MinAge` to `MaxAge` (18 to 90).
- `UniqueNames = true`: every full name exists only once on the server (claimed atomically, so two
  players cannot take the same name at the same moment).

## Staff
`/resetidentity <player id>` (`orp.admin`): clears name and date of birth so the player registers
again. Money and job stay. The old name becomes free again.

## For resource developers
| Export | Returns |
|---|---|
| `IsRegistered(player)` | true when the character has a name and date of birth |
| `Register(player, first, last, dob)` | `true, full name` or `false, reason` |
| `ResetIdentity(player)` | `true` or `false, reason` |
| `CheckName(s)`, `CheckDateOfBirth(s)` | the cleaned value, or `nil, reason` (for the HTML creator) |

Event: `orp:identityRegistered` (player, full name, date of birth). The data itself is stored by
orp-core (`UpdateCharacterInfo`, `ClearCharacterInfo`).
