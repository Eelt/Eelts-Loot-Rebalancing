-- Defines the custom procedural loot list that spawns alongside vanilla PoliceLockers.
-- This file is loaded after the base game's ProceduralDistributions.lua, so
-- ProceduralDistributions.list already exists here.

ProceduralDistributions.list["Eelt_PoliceStorageArmour"] = {
    rolls = 4,
    items = {
        "Bag_Police", 2,
        "ElbowPad_Left_Tactical", 20,
        "Hat_RiotHelmet", 20,
        "Kneepad_Left_Tactical", 20,
        "Vest_BulletPolice", 50,
        "Vest_BulletPolice", 20,
        "WalkieTalkie4", 20,
    },
    junk = {
        rolls = 1,
        items = {
            "Bag_DuffelBagTINT", 5,
        }
    }
}

-- Verbatim copy of vanilla B42.19.1's CrateChestFreezer (ProceduralDistributions.lua),
-- which is still defined identically in B42.20 but no longer referenced by any room.
ProceduralDistributions.list["Eelt_ChestFreezer"] = {
    rolls = 1,
    items = {
        "Mov_ChestFreezer", 200,
    },
    junk = {
        rolls = 1,
        items = {
        }
    }
}

-- Verbatim copy of vanilla B42.19.1's CrateMannequins (ProceduralDistributions.lua),
-- which is still defined identically in B42.20 but no longer referenced by any room.
ProceduralDistributions.list["Eelt_Mannequin"] = {
    rolls = 4,
    items = {
        "Mov_MannequinFemale", 50,
        "Mov_MannequinMale", 50,
    },
    junk = {
        rolls = 1,
        items = {
            "Mov_MannequinFemale", 50,
        }
    }
}

ProceduralDistributions.list["Eelt_Freezers"] = {
    rolls = 1,
    items = {
        "Mov_ChestFreezer", 50,
        "Mov_PopsicleFreezer", 50,
    },
    junk = {
        rolls = 1,
        items = {
            "Mov_PopsicleFreezer", 200,
        }
    }
}

-- The 100/20/40/20 weights match vanilla's tailoringworkshop.shelves proportions
-- (Distributions.lua) between its cotton/denim CrateFabric_* room-procList entries.
--
-- Those CrateFabric_* names are themselves named ProceduralDistributions.list entries
-- (each just resolving to rolls of the real FabricRoll_* item) - vanilla only ever
-- references them as room-level procList names, never nested inside another named
-- list's items{}. Nesting "CrateFabric_Cotton" etc. directly in items{} here was asking
-- the engine to spawn an inventory item literally called "CrateFabric_Cotton", which
-- doesn't exist - that's why fabric rolls never spawned. Using the real FabricRoll_*
-- item ids directly fixes it.
ProceduralDistributions.list["Eelt_TailoringFabricRolls"] = {
    rolls = 1,
    items = {
        "FabricRoll_Cotton", 100,
        "FabricRoll_DenimBlack", 20,
        "FabricRoll_DenimBlue", 40,
        "FabricRoll_DenimDarkBlue", 20,
    },
    junk = {
        rolls = 1,
        items = {
            "FabricRoll_DenimBlack", 20,
            "FabricRoll_DenimBlue", 40,
            "FabricRoll_DenimDarkBlue", 20,
        }
    }
}

-- Thread-only subset of vanilla's TailoringTools (ProceduralDistributions.lua) - same
-- Thread_Aramid/Thread_Sinew weights, but "Thread" itself is bumped (50 -> 70/70/40/40/
-- 20/20) since this list has no tools/misc competing for rolls, so its own thread yield
-- goes up to match being a dedicated thread source. rolls=8 (up from 4, matching vanilla
-- TailoringTools) - reported as yielding too few threads at rolls=4.
ProceduralDistributions.list["Eelt_Threads"] = {
    rolls = 8,
    items = {
        "Thread_Aramid", 10,
        "Thread_Sinew", 20,
        "Thread_Sinew", 10,
        "Thread", 70,
        "Thread", 70,
        "Thread", 40,
        "Thread", 40,
        "Thread", 20,
        "Thread", 20,
    },
    junk = {
        rolls = 1,
        items = {
            "Thread", 70,
        }
    }
}

-- In-house clone of vanilla's TailoringTools (ProceduralDistributions.lua) - identical
-- Awl/Needle/Thread*/MeasuringTape/Scissors/Thimble items and weights, kept under our
-- own Eelt_ name so tailorstorage's loot doesn't reach into the vanilla shared list (see
-- EeltsLootRebalancing_Distributions.lua). junk gets a couple of Thread picks too, unlike
-- vanilla's own empty junk table, per the "junk should have something in it" ask.
ProceduralDistributions.list["Eelt_TailoringTools"] = {
    rolls = 4,
    items = {
        "Awl", 20,
        "Needle", 50,
        "Needle", 20,
        "Thread_Aramid", 10,
        "Thread_Sinew", 20,
        "Thread_Sinew", 10,
        "Thread", 50,
        "Thread", 20,
        "Thread", 20,
        "Thread", 10,
        "MeasuringTape", 20,
        "Scissors", 20,
        "Thimble", 20,
    },
    junk = {
        rolls = 1,
        items = {
            "Thread", 50,
            "Needle", 20,
        }
    }
}
