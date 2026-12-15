# orp-housing

Homes at real places on the map. Players rent a house or a room in a motel or apartment block, or buy
a house, and give keys to friends. Rent comes from the bank every period; after too many missed
payments the tenant is evicted. Who may build, break and open doors inside a house comes with Day8's
protected areas (day8-core#44).

## For players
| Command | Where | What |
|---|---|---|
| `/properties` | anywhere | every property: free or taken, rent, price, distance |
| `/rent` | on the property | pays the first period; rooms get a number |
| `/buyproperty` | on a house | paid from the bank |
| `/myproperties` | anywhere | your homes, rent paid until, missed payments |
| `/moveout <property>` | anywhere | ends a rent |
| `/sellproperty <property>` | anywhere | sells a bought house to the city for `SellBackPercent` (70%) |
| `/givekey <id> <property>`, `/takekey <id or SteamID64> <property>` | anywhere | houses only |

Walking onto a free property shows its prices. With `TrespassAlert` a resident who is online hears
when someone without a key walks onto their house (once per `TrespassCooldownMinutes` per visitor).
Admins (`orp.admin`): `/evict <id or SteamID64> <property>`.

## Rent
Rent is charged every `RentPeriodHours` (24 real hours) from the bank, also while the tenant is
offline (checked every 5 minutes, so nothing is lost over a restart). A missed payment counts as
arrears and the tenant is told; after more than `MaxArrears` (3) misses the tenant is evicted. A
payment that goes through resets the count.

## Properties (Navezgane)
- **South-west town** (bank, job centre, courthouse): six houses for rent or sale, rent 180 to 220,
  price 40000 to 55000.
- **East town** (hospital): four houses, rent 140 to 170, price 32000 to 42000.
- **Rooms:** Motel South by the dealer and Motel East by the hospital (6 rooms, 50), apartments on
  Station Street near the police station (4 rooms, 80).

Each property is its POI's plot with the basement (`box(x, y, z, sizeX, sizeY, sizeZ)` in the config,
from the map's prefabs.xml). On another map, list your own.

## What waits for Day8 (day8-core#44)
With `AddProtectedArea`, every house becomes a protected area. Only residents and key holders may build,
break or open anything inside, and keys given or taken update it at once. Rooms stay unprotected
until per-room shapes are configured. orp-housing switches this on by itself; the start line in the server log
says whether protection is on.

## For resource developers
`Rent(player, property)` (returns the room number for rooms), `Buy`, `MoveOut`, `Sell`,
`Evict(property, player, reason)`, `GiveKey(resident, target, property)`, `TakeKey`,
`HasAccess(player, property)`, `GetHoldings(player)`, `GetResidents(property)`, `GetProperties()`,
`CollectRent(now)` (charges everything due at `now`). Everything goes to `orp:log` category `housing`.

## How it stores data
One resource value per property, `prop:<id>`, with its residents (rent or own, room, paid until,
arrears) and keys. `orp:characterDeleted` moves a deleted character out and takes their keys.

## Database
`sql/orp-housing.sql`: `orp_housing_residents`, `orp_housing_keys`. See CONTRIBUTING.md, "Database".

## Testing
`resources/[orp-dev]/orp-housing-selftest`: 20 checks (renting, taken houses, numbered rooms, the
property limit, buying and selling, keys, rent collection, arrears and eviction, moving out, clean-up).
It uses real properties, so run it on a test server only.
