
print("Eelt's Loot Rebalancing Mod: file loaded (parse time)")

local function onGameStart()
    print("Eelt's Loot Rebalancing Mod: OnGameStart fired, Hello World!")
end
Events.OnGameStart.Add(onGameStart)

local function onMainMenuEnter()
    print("Eelt Loot Rebalancing Mod: main menu reached, Hello World!")
end
Events.OnMainMenuEnter.Add(onMainMenuEnter)