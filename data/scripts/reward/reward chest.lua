local function addRewardLoot(uid, bossName, rewardTable)
    local money = math.random(10, 40)
    local msg = "The following items are available in your reward chest:"
    local player = Player(uid)
    local chest = Game.createItem(REWARDCHEST.rewardBagId)

    if not player or not chest then return end

    chest:setAttribute("description", "Reward System has kill the boss " .. bossName .. ".")

    for _, reward in ipairs(rewardTable) do
        if math.random(100) <= reward[3] then
            local count = math.random(1, reward[2])
            chest:addItem(reward[1], count)
            msg = msg .. " " .. (count > 1 and count or "") .. " " .. ItemType(reward[1]):getName() .. ","
        end
    end

    chest:addItem(2152, money)
    local depotChest = player:getDepotChest(REWARDCHEST.town_id, true)
    chest:moveTo(depotChest)
    player:sendTextMessage(MESSAGE_INFO_DESCR, msg .. " and " .. money .. " platinum coins.")
 
    local boss = REWARDCHEST.bosses[bossName]
    player:setStorageValue(boss.storage, 0)
    player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
end

local function addLoot(lootTable, rewardTable, allLoot)
    if allLoot then
        for _, loot in ipairs(lootTable) do
            table.insert(rewardTable, loot)
        end
    else
        table.insert(rewardTable, lootTable[math.random(#lootTable)])
    end
end

local function rewardChestSystem(bossName)
    local players = {}
    local boss = REWARDCHEST.bosses[bossName]

    for _, player in ipairs(Game.getPlayers()) do
        local points = player:getStorageValue(boss.storage)
        if points > 0 then
            table.insert(players, {player = player, points = points})
        end
    end

    table.sort(players, function(a, b) return a.points > b.points end)

    local topPoints = players[1] and players[1].points or 0

    for i, playerData in ipairs(players) do
        local player = playerData.player
        local points = playerData.points
        local rewardTable = {}

        if i == 1 then
            addLoot(boss.common, rewardTable, false)
            addLoot(boss.semiRare, rewardTable, false)
            addLoot(boss.rare, rewardTable, false)
            addLoot(boss.always, rewardTable, true)
        elseif points >= math.ceil(topPoints * 0.8) then
            addLoot(boss.common, rewardTable, false)
            addLoot(boss.semiRare, rewardTable, false)
            addLoot(boss.rare, rewardTable, false)
            addLoot(boss.veryRare, rewardTable, false)
        elseif points >= math.ceil(topPoints * 0.6) then
            addLoot(boss.common, rewardTable, false)
            addLoot(boss.semiRare, rewardTable, false)
            addLoot(boss.rare, rewardTable, false)
        elseif points >= math.ceil(topPoints * 0.4) then
            addLoot(boss.common, rewardTable, false)
            addLoot(boss.semiRare, rewardTable, false)
        elseif points >= math.ceil(topPoints * 0.1) then
            addLoot(boss.common, rewardTable, false)
        end

        addRewardLoot(player:getId(), bossName, rewardTable)
    end
end

local RewardChestDeath = CreatureEvent("RewardChestDeath")
function RewardChestDeath.onDeath(creature, corpse, killer)
    local boss = REWARDCHEST.bosses[creature:getName():lower()]
    if boss then
        addEvent(rewardChestSystem, 1000, creature:getName():lower())
    end
    return true
end
RewardChestDeath:register()

local RewardChestMonster = CreatureEvent("RewardChestMonster")
function RewardChestMonster.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
    if creature:isMonster() and primaryType == COMBAT_PHYSICALDAMAGE and attacker:isPlayer() then
        local boss = REWARDCHEST.bosses[creature:getName():lower()]
        if boss then
            local currentPoints = attacker:getStorageValue(boss.storage)
            local newPoints = currentPoints + math.ceil(primaryDamage / REWARDCHEST.formula.hit)
            attacker:setStorageValue(boss.storage, newPoints)
        end
    end
    return primaryDamage, primaryType
end
RewardChestMonster:register()

local LoginPlayer = CreatureEvent("LoginPlayer")
function LoginPlayer.onLogin(player)
    for _, value in pairs(REWARDCHEST.bosses) do
        if player:getStorageValue(value.storage) > 0 then
            player:setStorageValue(value.storage, 0)
        end
    end
    player:registerEvent("RewardChestStats")
    return true
end
LoginPlayer:register()

local RewardChestStats = CreatureEvent("RewardChestStats")
function RewardChestStats.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
    if attacker and attacker:isMonster() and (primaryType == COMBAT_PHYSICALDAMAGE or secondaryType == COMBAT_PHYSICALDAMAGE) then
        local boss = REWARDCHEST.bosses[attacker:getName():lower()]
        if boss then
            local currentPoints = creature:getStorageValue(boss.storage)
            local newPoints = currentPoints + math.ceil(math.abs(primaryDamage) / REWARDCHEST.formula.block)
            creature:setStorageValue(boss.storage, newPoints)
            creature:setStorageValue(REWARDCHEST.storageExaust, os.time() + 5)
        end
    elseif attacker and attacker:isPlayer() and (primaryType == COMBAT_HEALING or secondaryType == COMBAT_HEALING) and (creature:getHealth() < creature:getMaxHealth()) and (creature:getStorageValue(REWARDCHEST.storageExaust) >= os.time()) then
        for _, valor in pairs(REWARDCHEST.bosses) do
            if creature:getStorageValue(valor.storage) > 0 then
                local add = math.min(primaryDamage, creature:getMaxHealth() - creature:getHealth())
                local currentPoints = attacker:getStorageValue(valor.storage)
                local newPoints = currentPoints + math.ceil(add / REWARDCHEST.formula.suport)
                attacker:setStorageValue(valor.storage, newPoints)
            end
        end
    end
    return primaryDamage, primaryType
end
RewardChestStats:register()