-- -- This file is to act as the Distributions file, a file in which we actually insert the lists that we have created to
-- -- actually spawn into rooms in the game

-- local function addEeltLootRoomDistributions()
--     local list = Distributions.list
--     if not list then
--         print("Eelt's Loot Rebalancing: Distributions.list still not ready! Event timing is wrong!")
--         return
--     end
--     print("Continuing inside distributions.lua")

--     local function extendLockerProcList(roomName)
--         local room = list[roomName]
--         if not room or not room.locker then
--             print("Eelt's Loot Rebalancing: no locker found for room " .. tostring(roomName))
--             return
--         end

--         if room.locker.procedural and room.locker.procList then
--             table.insert(room.locker.procList, {name = "Eelt_PoliceStorageArmour", min = 0, max = 2})
--             print("Eelt's Loot Rebalancing: added Eelt_PoliceStorageArmour to " .. roomName .. ".locker")
--         end
--     end

--     extendLockerProcList("policelocker")
-- end

-- -- Events.OnPreDistributionMerge.Add(addEeltLootRoomDistributions)

-- Events.OnPostDistributionMerge.Add(addEeltLootRoomDistributions)
