# orp-jobs

Work for the public jobs anyone can take at the job centre:
- **Truckers** deliver cargo across the map and are paid by distance.
- **Lumberjacks, miners and farmers** gather the game's own resources and sell them to a buyer.
- **Job lockers** give staff on duty supplies paid by their job account (mechanics: repair kits and gas).

## Truckers
| Command | Where | What |
|---|---|---|
| `/startdelivery` | the depot | `CargoCount` (3) cargo crates drop at your feet and you get a destination |
| `/route` | anywhere | destination, distance and direction, time left, pay |
| `/deliver` | the destination | hands in all crates (the game takes them from your bag) and pays you |
| `/canceldelivery` | anywhere | ends the route; the crates are worthless then |

Pay is `BasePay + PayPerKm` x the distance in km (straight line from the depot), into the bank. The
haulage job's account gets `SocietyPercent` (10%) on top for the owner. A delivery faster than
`MaxSpeed` (40 m/s) is refused and logged, and one after the time limit
(`SecondsPerKm` x km + `ExtraSeconds`) is not paid. Crates can be stolen on the way: a thief with
their own route can hand them in. Leaving the server ends the route.

**Navezgane:** the depot is the warehouse in the south-west town (next to the bank). The seven
destinations are the two industrial-park sites, the sawmill, the big farm, the auto parts store, the coal factory and the mine.

## Gathering jobs
| Command | Where | What |
|---|---|---|
| `/prices` | anywhere (at a buyer: only that buyer) | what each buyer pays per piece |
| `/sell <item> <count\|all>` | at a buyer | the game takes the items, the money goes to your bank |

Each buyer buys from one job only (`job` in the config). A player earns at most `DailyCap` (5000) per
day from buyers, and one sale is at most `MaxPerSale` (2000) pieces.

| Buyer | Job | Buys |
|---|---|---|
| Lumber yard (sawmill, north-east) | lumberjack | wood 1 |
| Mine office (east) | miner | iron 1, lead 2, coal 1, nitrate 1, silver 20, gold 40, diamond 150 |
| Quarry office (west) | miner | iron 1, lead 2, coal 1, clay 1 |
| Farmers market (big farm, north) | farmer | corn 3, potato 3, blueberries 3, cotton 2 |

## Job lockers
`/locker` at a locker lists it; `/locker <number>` takes the supplies (members of the job on duty,
paid by the job account, once per `LockerCooldownMinutes`). Navezgane: the garage at the auto
mechanic (repair kits, gas cans) for mechanics.

## Content
`content/items.lua` adds `orpCargoCrate`, a crate with the cardboard box icon, no value at traders.

## For resource developers
`GetRoute(destination)` (distance, pay, minimum and limit seconds), `StartDelivery(player, destination?)`,
`GetActiveRoute(player)`, `SettleDelivery(player, destination, startedAt, now)`, `Quote(player, buyer,
item, count)` (true, count, amount: the count can be lowered by the caps), `Payout(player, buyer, item,
count, amount)` (after the items were taken), `TakeFromLocker(player, locker, index)`. Event
`orp:deliveryDone` (SteamID64, destination, metres, seconds, pay); everything goes to `orp:log`
category `jobs`.

## Database
`sql/orp-jobs.sql`: `orp_jobs_deliveries`, `orp_jobs_sales`. See CONTRIBUTING.md, "Database".

## Testing
`resources/[orp-dev]/orp-jobs-selftest`: 18 checks (route pay, who may start, too fast, too late, pay
and the job account share, buyer rules, quotes, payout, the daily cap, the most per sale, lockers).
