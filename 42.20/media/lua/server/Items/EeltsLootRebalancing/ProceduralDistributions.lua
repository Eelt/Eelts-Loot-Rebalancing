ProceduralDistributions.list["Eelt_PoliceStorageArmour"] = {
    rolls = 4,
    items = {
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
}

local function insertDistributions()

end

-- local eeltDistributions = {
--     Eelt_PoliceStorageArmour = {
--         rolls = 4,
--         items = {
--             "Bag_Police", 2,
--             "ElbowPad_Left_Tactical", 20,
--             "Hat_RiotHelmet", 20,
--             "Kneepad_Left_Tactical", 20,
--             "Vest_BulletPolice", 50,
--             "Vest_BulletPolice", 20,
--             "WalkieTalkie4", 20,
--         },
--         junk = {
--             rolls = 1,
--             items = {
--                 "Bag_DuffelBagTINT", 5,
--             }
--         }
--     }
-- }


-- -- Wiki says to do this caching for performance reasons
-- local ProceduralDistributions_list = ProceduralDistributions.list
-- local table_insert = table.insert

-- local function insertInDistribution(distrib)
--     -- iterate through every given distributions
--     for k,v in pairs(distrib) do
--         print("Hit distri " .. k .. " with payload " .. k)
--         -- cache this distribution list
--         local ProceduralDistributions_list_k = ProceduralDistributions_list[k]

--         -- insert items
--         local items = v.items
--         local ProceduralDistributions_list_k_items = ProceduralDistributions_list_k.items
--         if items then
--             for i = 1,#items do
--                 table_insert(ProceduralDistributions_list_k_items,items[i])
--             end
--         end

--         -- insert junk
--         local junk = v.junk
--         local ProceduralDistributions_list_k_junk = ProceduralDistributions_list_k.junk
--         if junk then
--             for i = 1,#junk do
--                 table_insert(ProceduralDistributions_list_k_junk,junk[i])
--             end
--         end
--     end
-- end

-- insertInDistribution(eeltDistributions)
