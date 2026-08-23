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

-- Roughly a 50/50 coin flip between the two freezer moveables (each item rolls
-- independently at chance = weight/100, so weight 50 with rolls=1 is exactly a 50%
-- chance per item - matches how vanilla's own CrateMannequins represents a 50/50 pick).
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
