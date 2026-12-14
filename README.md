# Outpost Roleplay (ORP)

The roleplay framework for [Day8](https://day8.steelhullstudio.nl), the platform for modded 7 Days to Die servers. ORP is a set of Lua resources with the `orp-` prefix, like ESX or QBCore on FiveM:
- identity and characters, money, jobs, permissions;
- its own HTML interface: HUD, inventory, phone.

It runs on the Day8 bare preset and brings all its own systems.

## Status
Early development. The roadmap is in this repository's [milestones](https://github.com/RuisSoftware/day8-outpost-roleplay/milestones):
- **ORP 0.1:** orp-core, plus bridges for the Feel mods.
- **ORP 0.2:** the ORP UI.

## Configuration
Each ORP resource has a `config.lua` with commented settings: prices, jobs, cooldowns, texts. Server owners change those and never the code. See day8-core `docs/RESOURCES.md` for how config files work.

## License
MIT, see [LICENSE](LICENSE). Everyone may change ORP for their own server, also privately.
