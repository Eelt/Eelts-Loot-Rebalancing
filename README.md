# Eelt's Loot Rebalancing

A Project Zomboid mod that restores loot distribution entries that were nerfed or
removed in the B42 unstable branch, and adds a few custom ones, without editing any
vanilla files directly.

**Targets Project Zomboid B42.20+.** Earlier B42 builds restructured some rooms
differently (e.g. `storageunit`/`garagestorage` container keys), so this mod's wiring
assumes B42.20's room layout.

## What it does

- **`policelocker` / `locker`** — adds `Eelt_PoliceStorageArmour` (riot gear, bullet-proof
  vests, tactical pads, walkie-talkies) alongside vanilla's `PoliceLockers`.
- **`storageunit` / `garagestorage`** (`other` container) — restores B42.19.1's chest
  freezer and mannequin moveable spawns (`CrateChestFreezer`/`CrateMannequins`), whose
  item definitions B42.20 kept but stopped wiring into any room.
- **`generalstorestorage` / `other`** — adds `Eelt_Freezers` (a 50/50 pick between a chest
  freezer and a popsicle freezer) and the mannequin spawn.

All additions are implemented as new, separately-named procedural distribution entries
(`Eelt_*`) appended to the game's existing loot tables at load time — vanilla's own
entries are never modified in place.

## Installation

Copy the `42.20/` folder into your Project Zomboid `mods/EeltsLootRebalancing/` workshop
or local mods directory, then enable "Eelt's Loot Rebalancing" from the in-game mod list.

Loot distribution changes only affect rooms/containers that haven't been generated yet,
so test with a fresh save or in an area you haven't visited before.

## License

MIT — see [LICENSE](LICENSE).
