local worldBoss = GlobalEvent("Boss Demonic Oberon")

function worldBoss.onTime()
    if(os.date("%A") == "Monday") then 
        local bossPosition = Position(639, 905, 6)
        local topCreature = Tile(bossPosition):getTopCreature()
        
        if topCreature == nil or (topCreature:isMonster() and topCreature:getName() ~= "Boss Demonic Oberon") then
            Game.broadcastMessage("World Boss Boss Demonic Oberon has appeared!", MESSAGE_EVENT_ADVANCE)
            print("World Boss Boss Demonic Oberon has appeared!")
            Game.createMonster("Boss Demonic Oberon", bossPosition)
        end
    end
    return true
end

worldBoss:time("20:00:00")
worldBoss:register()


local worldBoss = GlobalEvent("Dragon")

function worldBoss.onTime()
    if(os.date("%A") == "Tuesday") then 
        local bossPosition = Position(639, 905, 6)
        local topCreature = Tile(bossPosition):getTopCreature()
        
        if topCreature == nil or (topCreature:isMonster() and topCreature:getName() ~= "Dragon") then
            Game.broadcastMessage("World Boss Dragon has merged!", MESSAGE_EVENT_ADVANCE)
            print("World Boss Dragon has merged!")
            Game.createMonster("Dragon", bossPosition)
        end
    end
    return true
end

worldBoss:time("20:00:00")
worldBoss:register()


local worldBoss = GlobalEvent("Dragon Lord")

function worldBoss.onTime()
    if(os.date("%A") == "Wednesday") then 
        local bossPosition = Position(639, 905, 6)
        local topCreature = Tile(bossPosition):getTopCreature()
        
        if topCreature == nil or (topCreature:isMonster() and topCreature:getName() ~= "Dragon Lord") then
            Game.broadcastMessage("World Boss Dragon Lord has appeared!", MESSAGE_EVENT_ADVANCE)
            print("World Boss Dragon Lord has appeared!")
            Game.createMonster("Dragon Lord", bossPosition)
        end
    end
    return true
end

worldBoss:time("20:00:00")
worldBoss:register()



local worldBoss = GlobalEvent("Frost Dragon")

function worldBoss.onTime()
    if(os.date("%A") == "Monday") then 
        local bossPosition = Position(639, 905, 6)
        local topCreature = Tile(bossPosition):getTopCreature()
        
        if topCreature == nil or (topCreature:isMonster() and topCreature:getName() ~= "Frost Dragon") then
            Game.broadcastMessage("World Boss Frost Dragon has emerged!", MESSAGE_EVENT_ADVANCE)
            print("World Boss Frost Dragon has emerged!")
            Game.createMonster("Frost Dragon", bossPosition)
        end
    end
    return true
end

worldBoss:time("16:00:00")
worldBoss:register()


local worldBoss = GlobalEvent("Hydra")

function worldBoss.onTime()
    if(os.date("%A") == "Thursday") then 
        local bossPosition = Position(639, 905, 6)
        local topCreature = Tile(bossPosition):getTopCreature()
        
        if topCreature == nil or (topCreature:isMonster() and topCreature:getName() ~= "Hydra") then
            Game.broadcastMessage("World Boss: Hydra blazes into existence!", MESSAGE_EVENT_ADVANCE)
            print("World Boss: Hydra blazes into existence!")
            Game.createMonster("Hydra", bossPosition)
        end
    end
    return true
end

worldBoss:time("20:00:00")
worldBoss:register()


local worldBoss = GlobalEvent("Warlock")

function worldBoss.onTime()
    if(os.date("%A") == "Friday") then 
        local bossPosition = Position(639, 905, 6)
        local topCreature = Tile(bossPosition):getTopCreature()
        
        if topCreature == nil or (topCreature:isMonster() and topCreature:getName() ~= "Warlock") then
            Game.broadcastMessage("World Boss: The skies darken as Warlock descends!", MESSAGE_EVENT_ADVANCE)
            print("World Boss: The oceans darken as Warlock descends!")
            Game.createMonster("warlock", bossPosition)
        end
    end
    return true
end

worldBoss:time("20:00:00")
worldBoss:register()


local worldBoss = GlobalEvent("Grim Reaper")

function spawnBoss(bossName, bossPosition)
    local topCreature = Tile(bossPosition):getTopCreature()
    if topCreature == nil or (topCreature:isMonster() and topCreature:getName() ~= bossName) then
        Game.broadcastMessage("World Boss: The realm trembles as " .. bossName .. " descend upon us!", MESSAGE_EVENT_ADVANCE)
        print("World Boss: The realm trembles as " .. bossName .. " descend upon us!")
        Game.createMonster(bossName, bossPosition)
    end
end

function worldBoss.onTime()
   if(os.date("%A") == "Saturday") then 
        local mortisPosition = Position(639, 905, 6)
        local dreadbonePosition = Position(638, 905, 6)
        
        spawnBoss("Grim Reaper", mortisPosition)
        spawnBoss("Grim Reaper", dreadbonePosition)
    end
    return true
end

worldBoss:time("12:00:00")
worldBoss:register()



local worldBoss = GlobalEvent("Fury")

function worldBoss.onTime()
    if(os.date("%A") == "Saturday") then 
        local bossPosition = Position(639, 905, 6)
        local topCreature = Tile(bossPosition):getTopCreature()
        
        if topCreature == nil or (topCreature:isMonster() and topCreature:getName() ~= "Fury") then
            Game.broadcastMessage("World Boss: Behold! Tymagron The Earthshaker has emerged with a thunderous roar!", MESSAGE_EVENT_ADVANCE)
            print("World Boss: Behold! Tymagron The Earthshaker has emerged with a thunderous roar!")
            Game.createMonster("Fury", bossPosition)
        end
    end
    return true
end

worldBoss:time("20:00:00")
worldBoss:register()



local worldBoss = GlobalEvent("FlyingBook")

function worldBoss.onTime()
    if(os.date("%A") == "Sunday") then 
        local bossPosition = Position(639, 905, 6)
        local topCreature = Tile(bossPosition):getTopCreature()
        
        if topCreature == nil or (topCreature:isMonster() and topCreature:getName() ~= "Flying Book") then
            Game.broadcastMessage("World Boss: Hear the thundering rage of Flying Book as he crashes into our realm, fueled by primal fury!", MESSAGE_EVENT_ADVANCE)
            print("World Boss: Bear the thundering rage of Gor'Gul The Frenzied as he crashes into our realm, fueled by primal fury!")
            Game.createMonster("Flying Book", bossPosition)
        end
    end
    return true
end

worldBoss:time("20:00:00")
worldBoss:register()