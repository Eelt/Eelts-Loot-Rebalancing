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
-- Weight is proportional to max (both entries start at min=0). Vanilla PoliceLockers is
-- max=99, so max=49 here gives Eelt_PoliceStorageArmour roughly a 1-in-3 chance per roll
-- (49 / (49 + 99) =~ 33%), leaving PoliceLockers picked the other ~2-in-3.

if not SuburbsDistributions or not SuburbsDistributions.policelocker or not SuburbsDistributions.policelocker.locker or not SuburbsDistributions.policelocker.locker.procList then
    print("Eelt's Loot Rebalancing: SuburbsDistributions.policelocker.locker.procList not found - check load order")
else
    table.insert(SuburbsDistributions.policelocker.locker.procList, {name="Eelt_PoliceStorageArmour", min=0, max=49})
    print("Eelt's Loot Rebalancing: added Eelt_PoliceStorageArmour to policelocker.locker")
end
