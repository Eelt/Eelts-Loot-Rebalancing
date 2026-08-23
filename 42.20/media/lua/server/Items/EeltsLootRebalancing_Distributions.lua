-- Adds Eelt_PoliceStorageArmour to every policelocker/locker container, game-wide,
-- alongside the vanilla PoliceLockers entry. Does not modify vanilla Distributions.lua.
--
-- SuburbsDistributions[roomName][containerType] is what the game actually reads at
-- runtime to fill containers (confirmed via client/ISUI/AdminPanel/LootZed/
-- SpawnRateChecker.lua). Despite the name it isn't suburb-specific - Distributions.lua
-- aliases it directly to the same table that defines every room type game-wide:
--   table.insert(Distributions, 1, distributionTable)
--   SuburbsDistributions = distributionTable  -- "for mod compat"
-- Distributions.list is not a real API; nothing in vanilla ever reads it.
--
-- Mod lua loads after vanilla's Distributions.lua has already set SuburbsDistributions,
-- so this can mutate it directly at parse time - the same load-order guarantee that lets
-- EeltsLootRebalancing_ProceduralDistributions.lua assign into ProceduralDistributions.list
-- directly with no event wrapper.
--
-- Creates roomName/containerName in SuburbsDistributions if they don't already exist
-- (needed both for container keys vanilla never wired up, e.g. cardboardbox below, and
-- for whole rooms vanilla's Distributions.lua never defines, e.g. tailorstorage below).
local function addProcEntry(roomName, containerName, entry)
    if not SuburbsDistributions then
        print("Eelt's Loot Rebalancing: SuburbsDistributions not found - check load order")
        return
    end
    SuburbsDistributions[roomName] = SuburbsDistributions[roomName] or {}
    local room = SuburbsDistributions[roomName]
    room[containerName] = room[containerName] or {procedural = true, procList = {}}
    table.insert(room[containerName].procList, entry)
    print("Eelt's Loot Rebalancing: added " .. entry.name .. " to " .. roomName .. "." .. containerName)
end

addProcEntry("policelocker", "locker", {name="Eelt_PoliceStorageArmour", min=0, max=2})

-- Restores B42.19.1's CrateChestFreezer/CrateMannequins spawns, which B42.20 kept the
-- item definitions for but stopped referencing from any room (see
-- EeltsLootRebalancing_ProceduralDistributions.lua for the item definitions).
--
-- B42.20 no longer has a "cardboardbox" container key in either room (both were
-- restructured): storageunit's cardboardbox+crate were merged into "other", and
-- garagestorage's cardboardbox was dropped too - "crate" there is a separate, distinct
-- container type for actual crate objects, not cardboard boxes. The engine falls back to
-- a room's "other" container for any container type without its own explicit key (see
-- client/ISUI/AdminPanel/LootZed/SpawnRateChecker.lua fillContainerType_CalcChances), so
-- "other" is what actually governs real cardboard boxes in both rooms today (confirmed
-- in-game for garagestorage - manually checked cardboard boxes there route to "other",
-- not "crate").
--
-- weightChance=1 for storageunit matches CrateMannequins/CrateChestFreezer's original
-- B42.19.1 weight there (same tier as other rare finds like Antiques, Hunter, Trapper).
-- weightChance=10 for garagestorage.other matches CrateChestFreezer's original "rarer"
-- weight there, and still fits that list's own rare tier (Antiques/BurglarTools/
-- Chemistry/etc. are also weightChance=10 in garagestorage.other).
addProcEntry("storageunit", "other", {name="Eelt_ChestFreezer", min=0, max=1, weightChance=1})
addProcEntry("storageunit", "other", {name="Eelt_Mannequin", min=0, max=1, weightChance=1})
addProcEntry("garagestorage", "other", {name="Eelt_ChestFreezer", min=0, max=1, weightChance=10})
addProcEntry("garagestorage", "other", {name="Eelt_Mannequin", min=0, max=1, weightChance=10})

-- generalstorestorage only has an "other" container key (no crate/cardboardbox), which is
-- what actually governs real crates/cardboard boxes there via the engine's fallback (see
-- notes on storageunit above).
--
-- weightChance=40 for Eelt_Freezers is halfway between generalstore.shelves' vanilla
-- GigamartLightbulb (20) and GigamartHouseElectronics (60), used purely as a rarity
-- reference point - vanilla itself is untouched.
-- weightChance=20 for Eelt_Mannequin matches GigamartLightbulb's rarity directly.
addProcEntry("generalstorestorage", "other", {name="Eelt_Freezers", min=0, max=1, weightChance=40})
addProcEntry("generalstorestorage", "other", {name="Eelt_Mannequin", min=0, max=1, weightChance=20})

-- tailorstorage is a room type that exists in-map but has no entry in vanilla
-- Distributions.lua at all, so it gets junk loot today - addProcEntry builds the whole
-- room fresh here.
--
-- All entries below point at our own Eelt_* procedural lists (see
-- EeltsLootRebalancing_ProceduralDistributions.lua) - Eelt_TailoringTools is an in-house
-- clone of vanilla's TailoringTools, kept separate so nothing here reaches into the
-- shared vanilla list.
--
-- Real cardboard box objects don't report their container type as the literal string
-- "cardboardbox" (same finding as storageunit/garagestorage above) - they route through
-- the room's "other" key. tailorstorage cardboard boxes were always empty because we'd
-- only ever defined a "cardboardbox" key (never matched) with no "other" fallback to
-- catch them.
addProcEntry("tailorstorage", "metal_shelves", {name="Eelt_TailoringTools", min=0, max=99})
addProcEntry("tailorstorage", "shelves", {name="Eelt_TailoringFabricRolls", min=0, max=99, weightChance=50})
addProcEntry("tailorstorage", "shelves", {name="Eelt_Threads", min=0, max=15, weightChance=25})
addProcEntry("tailorstorage", "shelves", {name="Eelt_TailoringTools", min=0, max=1, weightChance=25})
addProcEntry("tailorstorage", "other", {name="Eelt_TailoringFabricRolls", min=0, max=99, weightChance=50})
addProcEntry("tailorstorage", "other", {name="Eelt_Threads", min=0, max=15, weightChance=50})
