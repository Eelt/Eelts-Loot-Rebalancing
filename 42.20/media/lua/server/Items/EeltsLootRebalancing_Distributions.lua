-- Adds Eelt_PoliceStorageArmour to every policelocker/locker container, game-wide,
-- alongside the vanilla PoliceLockers entry. Does not modify vanilla Distributions.lua.
--
-- Distributions is an array of table fragments that the engine deep-merges into the
-- final room -> container -> procList map at startup, so pushing a fragment here adds
-- to the existing procList instead of replacing it. This is the same pattern vanilla's
-- own Distributions.lua / SuburbsDistributions.lua use internally.
--
-- Weight is set very high relative to vanilla's PoliceLockers (max=99) so it dominates
-- rolls for easy debugging; PoliceLockers stays reachable, just very unlikely. Tune down
-- once confirmed working in-game.

Distributions = Distributions or {}

table.insert(Distributions, {
    policelocker = {
        locker = {
            procedural = true,
            procList = {
                {name="Eelt_PoliceStorageArmour", min=0, max=999999999},
            },
        },
    },
})
