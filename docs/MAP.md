# Map (orp-map)

The world map on **M** (`Config.Key`; players can change it in the game's key settings, "Open the map"). The same key
or **Esc** closes it again.

- The real map of the world (roads, water, relief; a sharper version on request), every POI by tier with a filter and
  a search, the server's blips (banks, shops, calls of your job, ...) and your position. **C** centres on you.
- Click a spot for a waypoint: a blip on the map and the compass that only you see; it goes when you get within
  `WaypointReachedDistance` metres, or with Clear, on the map and on orp-minimap at once. An `ensure` of this resource
  keeps it.

## Settings (`config.lua`)

| Setting | Default | |
|---|---|---|
| `Key` | `'M'` | Key to open and close the map |
| `WaypointReachedDistance` | 20 | Metres at which a waypoint is reached |
| `ShowTiers` | 0 to 5 | POI tiers shown when the map opens |

Tests: `luajit resources/[orp]/orp-map/tests/stub_run.lua resources/[orp]/orp-map`.
