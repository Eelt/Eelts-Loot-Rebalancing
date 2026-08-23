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
