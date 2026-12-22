# orp-taximeter

A meter for the taxi job. The driver starts it with passengers aboard; the distance the taxi drives sets
the fare, and when the meter stops every passenger gets an invoice from orp-billing (paid with
`/paybill`, into the taxi job's account with the driver's commission). Everything is in chat.

## For drivers
On duty as a taxi driver, behind the wheel:

| Command | What |
|---|---|
| `/meter start` | starts the meter for everyone in the taxi |
| `/meter` | distance and fare so far |
| `/meter stop` | stops the meter and sends the invoices |

The meter also stops by itself when the driver leaves the taxi or the server, or when no passenger is
left aboard. A passenger who gets out on the way still gets their invoice when the meter stops.
Passengers are found by orp-dispatch's `/taxi` call; orp-taximeter only does the fare.

## For passengers
`/fare` shows the running fare. The invoice arrives when the meter stops: `/bills`, `/paybill`.

## Settings
`Job` ('taxi'), `RequireDuty`, `BaseFare` (20), `PerKm` (40), `MaxFare` (1000; keep it at or below the
taxi line in orp-billing's `BillingJobs`), `SplitFare` (passengers share the fare), `SampleSeconds`
(5: how often the meter reads the position) and `MaxSpeed` (60 m/s: faster jumps, such as a teleport,
are not counted).

## For resource developers
Exports: `StartMeter(driver)` (returns ok, passengers or reason), `StopMeter(driver)`,
`GetMeter(driver)` (metres, fare, started), `GetStats(player)` (fares, metres, billed). Everything goes
to `orp:log` category `taxi`.

## How it stores data
Player data `taximeter` on the driver (fares, metres, billed). Running meters live in memory only.

## Database
`sql/orp-taximeter.sql`: `orp_taximeter_stats`. See CONTRIBUTING.md, "Database".
