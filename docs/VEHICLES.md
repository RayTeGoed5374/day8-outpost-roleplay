# orp-vehicles

Buying, owning and fuelling vehicles. The vehicles are the game's own: the dealer hands over the
placeable item (bicycle, minibike, motorcycle, 4x4 truck, gyrocopter), the buyer places it and drives.
orp-vehicles keeps the registration papers: owner and plate. Keys, locks, garages and plates on the
vehicle itself come with Day8's vehicle natives (day8-core#43).

## For players
| Command | Where | What |
|---|---|---|
| `/dealer` | anywhere | the catalog with prices |
| `/buyvehicle <model>` | dealer | paid from the bank; the vehicle drops at your feet with a plate on the papers |
| `/sellvehicle <plate>` | dealer | pick the vehicle up first; the dealer pays `SellBackPercent` (50%) of the price |
| `/myvehicles` | anywhere | your registered vehicles and plates |
| `/transfervehicle <id> <plate>` | next to the new owner | hands the papers over |
| `/fuel <cans>` | gas station | gas cans (`ammoGasCan`) for cash, at most `FuelMaxPerPurchase` |

Police on duty: `/runplate <plate>` shows the model and the registered owner.
Admins (`orp.admin`): `/givevehicle <id> <model>` gives and registers a vehicle.

## Locations (Navezgane)
- **Navezgane Motors:** `carlot_02` at (913, 61, -1812), south, near Trader Bob.
- **Gas stations:** the nine `gas_station` POIs, each a sphere of 25 to 30 m.

## Settings
`Catalog` (model, label, item, price), `SellBackPercent`, `DealerSociety` (a job account that receives
sales, or nil), `MaxVehicles` (5), `PlatePrefix` ('NAV': plates like NAV-0042), `FuelItem`,
`FuelPrice` (4 per can), `FuelMaxPerPurchase`, `FuelAccount` ('cash'), `GasStations`.

## What waits for Day8 (day8-core#43)
Once Day8 has the `vehiclePlaced` event and `SetVehicleOwner` / `SetVehiclePlate`, a placed vehicle is
bound to its registration (owner and plate on the vehicle). Locks with keys for other players,
garages (`StoreVehicle` / `RestoreVehicle`), impound and fuel stations that fill the tank directly
follow on the same natives. The start line in the server log says which natives it still waits for.

## For resource developers
`BuyVehicle(player, model)`, `SellVehicle(player, plate)` (returns the result, or `true, 'pending'`
followed by the event `orp:vehicleSold` (SteamID64, plate, ok, amountOrReason), because Day8 exports
cannot carry functions), `RegisterVehicle(player, model, price)`, `TransferVehicle(from, to, plate)`,
`GetVehicles(player)`, `FindPlate(plate)`, `BuyFuel(player, cans)`, `GetCatalog()`. Everything goes to
`orp:log` category `vehicles`.

## How it stores data
Player data `vehicles` (plate, model, label, price, time, later the entity id); resource values
`plateCounter` and `plate:<plate>` (owner and model, for `/runplate`). `orp:characterDeleted` frees a
player's plates.

## Database
`sql/orp-vehicles.sql`: `orp_vehicles` (with room for the entity id and the garage blob). See
CONTRIBUTING.md, "Database".

## Testing
`resources/[orp-dev]/orp-vehicles-selftest`: 13 checks (refund when the vehicle cannot be handed over,
registration, plate format and lookup, transfers, the vehicle limit, fuel checks, clean-up).
