# orp-health

Injuries and illnesses for roleplay. They are the game's own (bleeding, a sprained or broken leg, a concussion, an
infection, dysentery, food poisoning) with the game's own cure items, reshaped for roleplay: caught from what
really happens to you, with symptoms everyone around you notices, cured by yourself or by a medic.

orp-health shows what a server can build in Lua alone. It switches the game's own injuries and illnesses off while it
runs (`SetWorldSystem('injuries', false)` and `'illnesses'`, undone when it stops), so the game no longer knocks
you over, makes you bleed or infects you by itself. Then it composes everything from Day8's building blocks:
`playerDamaged` (what hit you), `RagdollPlayer`, `DamagePlayer`, `PlayPlayerScreenEffect`, `PlayPlayerSound` and
`SetPlayerStatModifier`. It needs a Day8Core with A22; with an older one it says which natives it waits for.

## How you catch something
| Condition | Cause (config `Causes`) |
|---|---|
| Bleeding | a cutting or stabbing hit (claws, knives, bullets), certain on a critical hit |
| Sprained leg | a fall |
| Broken leg | a high fall, or a heavy blow to the legs |
| Concussion | a heavy blow to the head |
| Infection | a zombie's hit |
| Food poisoning | raw meat, rotting flesh, a sham sandwich |
| Dysentery | river water |

## What it does to you
- **Bleeding:** health drips away, the game's bleeding sound, a slower run. Stops by itself after a while.
- **Sprained leg:** limping (slower run, lower jumps), now and then a groan.
- **Broken leg:** you fall when it breaks, barely run, cannot jump, and running on it makes you fall again.
- **Concussion:** you drop, sight blurs, now and then you fall over.
- **Infection:** four stages, like the game's. Each stage the game's "Infected" screen gets stronger, stamina
  comes back slower and you cough (others hear it); from stage 3 it hurts.
- **Dysentery / food poisoning:** throwing up (others hear it), weaker stamina; food poisoning also makes the
  world sway.

All sounds use the female voice for female characters.

## Cures: the game's own items
Use the item yourself (eat, drink, apply), or a medic on duty uses it on you with `/treat <id>`:
| Condition | Items |
|---|---|
| Bleeding | bandage, first aid bandage, first aid kit |
| Sprained leg | splint (halves the time, eases the limp) |
| Broken leg | splint or plaster cast: it heals in 15 (cast: 7) minutes with a lighter limp; no more falling |
| Concussion | painkillers take the blur away |
| Infection | herbal antibiotics: one stage less and no worse for 10 minutes; antibiotics: cured in 2 minutes |
| Dysentery, food poisoning | goldenrod tea, antibiotics |

## Commands
- `/health`: your own conditions.
- `/diagnose <id>` and `/treat <id>` (EMS on duty, within `TreatDistance`): what the patient has, and treatment
  with the cure items the medic carries (one per condition). A treatment costs the patient `TreatFee` from the
  bank, paid to the EMS account.

## Saving
Conditions are kept per character (`GetPlayerData`), with their time left, and come back after a reconnect.
A death clears them (`ClearOnDeath`).

## For other resources
Server exports: `GetConditions(source)`, `HasCondition(source, name)`, `AddCondition(source, name)`,
`CureCondition(source, name)`, `TreatWithItem(source, item)`, `Treat(medic, patient)`, `Describe(source)`.
Server event `orp-health:changed (source, name, active)`.

## Settings
Everything is in `config.lua`: the chances and thresholds of every cause, and per condition its length, symptoms
(multipliers, screen effect and strength, sounds and their chances, damage), cure items and what they do.
