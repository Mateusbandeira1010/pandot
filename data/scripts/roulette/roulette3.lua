local config = {
    actionId = 185611, 
    lever = {
        left = 9825,
        right = 9826
    },
    playItem = {
        itemId = 28057, 
        count = 1
    },
    rouletteOptions = {
        rareItemChance_broadcastThreshold = 10000,
        ignoredItems = {18007, 18008}, 
        winEffects = {56, 303, 303, 303, 303}, 
        effectDelay = 302,
        spinTime = {min = 9, max = 9}, 
        spinSlowdownRamping = 3,
        rouletteStorage = 48552
    },
    prizePool = {
        {itemId = 26649, count = {1, 1},   chance = 9000}, 
        {itemId = 26652, count = {1, 1},    chance = 8500 }, 
        {itemId = 26651, count = {1, 1},    chance = 8000 }, 
        {itemId = 26650, count = {1, 1},    chance = 7500 }, 
        {itemId = 26653, count = {1, 1},   chance = 7000 }, 
        {itemId = 27975, count = {1, 1}, chance = 6500 }, 
        {itemId = 27978, count = {1, 1},    chance = 6000 }, 
        {itemId = 27980, count = {1, 1},    chance = 5500 }, 
        {itemId = 27982, count = {1, 1},    chance = 5000 }, 
        {itemId = 27983, count = {1, 1},    chance = 4500  },
        {itemId = 27984, count = {1, 1},    chance = 4000  },
        {itemId = 27981, count = {1, 1},    chance = 3500  },
        {itemId = 27977, count = {1, 1},    chance = 3000  },
        {itemId = 27976, count = {1, 1},    chance = 2500  }   
    },
    roulettePositions = { 
        Position(315, 1372, 7),
        Position(315, 1373, 7),
        Position(315, 1374, 7),
        Position(315, 1375, 7),
        Position(315, 1376, 7),
        Position(315, 1377, 7),
        Position(315, 1378, 7),
        Position(315, 1379, 7),
        Position(315, 1380, 7),
        Position(315, 1381, 7),
        Position(315, 1382, 7),
        Position(315, 1383, 7),
    }
}

local chancedItems = {} 

local function resetLever(position)
    local lever = Tile(position):getItemById(config.lever.right)
    lever:transform(config.lever.left)
end

local function updateRoulette(newItemInfo)
    for i = #config.roulettePositions, 1, -1 do
        local item = Tile(config.roulettePositions[i]):getTopVisibleThing()
        if item and item:getId() ~= Tile(config.roulettePositions[i]):getGround():getId() then
            if i ~= #config.roulettePositions then
                item:moveTo(config.roulettePositions[i + 1])
            else
                item:remove()
            end
        end
    end
    Game.createItem(newItemInfo.itemId, newItemInfo.count, config.roulettePositions[1])
end

local function chanceNewReward()
    local newItemInfo = {itemId = 0, count = 0}
    local rewardTable = {}
    
    while #rewardTable < 1 do
        for i = 1, #config.prizePool do
            if config.prizePool[i].chance >= math.random(10000) then
                rewardTable[#rewardTable + 1] = i
            end
        end
    end

    local rand = math.random(#rewardTable)
    newItemInfo.itemId = config.prizePool[rewardTable[rand]].itemId
    newItemInfo.count = math.random(config.prizePool[rewardTable[rand]].count[1], config.prizePool[rewardTable[rand]].count[2])
    chancedItems[#chancedItems + 1] = config.prizePool[rewardTable[rand]].chance

    return newItemInfo
end

local function initiateReward(leverPosition, effectCounter)
    if effectCounter < #config.rouletteOptions.winEffects then
        effectCounter = effectCounter + 1
        for i = 1, #config.roulettePositions do
            config.roulettePositions[i]:sendMagicEffect(config.rouletteOptions.winEffects[effectCounter])
        end
        addEvent(initiateReward, config.rouletteOptions.effectDelay, leverPosition, effectCounter)
        return
    end
    resetLever(leverPosition)
end

local function rewardPlayer(playerId)
    local player = Player(playerId)
    if not player then
        return
    end
    
    local item = Tile(config.roulettePositions[#config.roulettePositions]):getTopVisibleThing()
    player:addItem(item:getId(), item:getCount(), true)
end

local function roulette(playerId, leverPosition, spinTimeRemaining, spinDelay)
    local player = Player(playerId)
    if not player then
        resetLever(leverPosition)
        return
    end
    
    local newItemInfo = chanceNewReward()
    updateRoulette(newItemInfo)

    if spinTimeRemaining > 0 then
        spinDelay = spinDelay + config.rouletteOptions.spinSlowdownRamping
        addEvent(roulette, spinDelay, playerId, leverPosition, spinTimeRemaining - spinDelay, spinDelay)
        return
    end

    initiateReward(leverPosition, 0)
    rewardPlayer(playerId)
end

local casinoRoulette = Action()

function casinoRoulette.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getId() == config.lever.right then
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Roulette in progress. Please wait.")
        return true
    end

    if player:getItemCount(config.playItem.itemId) < config.playItem.count then
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "You need " .. config.playItem.count .. " " .. ItemType(config.playItem.itemId):getName() .. " to use the roulette.")
        return true
    end

    player:removeItem(config.playItem.itemId, config.playItem.count)
    item:transform(config.lever.right)
    local spinTime = math.random(config.rouletteOptions.spinTime.min * 1000, config.rouletteOptions.spinTime.max * 1000)
    roulette(player:getId(), toPosition, spinTime, 100)
    return true
end

casinoRoulette:aid(config.actionId)
casinoRoulette:register()