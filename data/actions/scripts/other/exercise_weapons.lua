Exercise_Training = Exercise_Training or {}
Exercise_Training.isTraining = 6631455  -- Substitua 6631455 pelo ID do storage desejado

local magicLevelStages = {
    {min = 1, max = 50, rate = 3},
    {min = 51, max = 100, rate = 2},
    {min = 101, max = 200, rate = 1},
}

local skillsStages = {
    {min = 1, max = 50, rate = 3},
    {min = 51, max = 100, rate = 2},
    {min = 101, max = 200, rate = 1},
}

function getRateFromTable(stageTable, level, defaultRate)
    for _, stage in ipairs(stageTable) do
        if level >= stage.min and level <= stage.max then
            return stage.rate
        end
    end
    return defaultRate
end

local skills = {
    [31208] = {id = SKILL_SWORD, voc = {8}}, -- Exercise Sword
    [31209] = {id = SKILL_AXE, voc = {4}}, -- Exercise Axe
    [31210] = {id = SKILL_CLUB, voc = {4}}, -- Exercise Club
    [56489] = {id = SKILL_SHIELD, voc = {4}}, -- Exercise Shield
    [27759] = {id = SKILL_SHIELD, voc = {4}}, -- Durable Exercise Shield
    [27760] = {id = SKILL_SHIELD, voc = {4}}, -- Lasting Exercise Shield
    [27738] = {id = SKILL_SWORD, voc = {4}}, -- Durable Exercise Sword
    [27739] = {id = SKILL_AXE, voc = {4}}, -- Durable Exercise Axe
    [27740] = {id = SKILL_CLUB, voc = {4}}, -- Durable Exercise Club
    [27744] = {id = SKILL_SWORD, voc = {4}}, -- Lasting Exercise Sword
    [27745] = {id = SKILL_AXE, voc = {4}}, -- Lasting Exercise Axe
    [27746] = {id = SKILL_CLUB, voc = {4}}, -- Lasting Exercise Club
    [31211] = {id = SKILL_DISTANCE, voc = {3, 9}, range = CONST_ANI_SIMPLEARROW}, -- Exercise Bow
    [31212] = {id = SKILL_MAGLEVEL, voc = {2, 9}, range = CONST_ANI_SMALLICE}, -- Exercise Rod
    [31213] = {id = SKILL_MAGLEVEL, voc = {1, 9}, range = CONST_ANI_FIRE}, -- Exercise Wand
    [27742] = {id = SKILL_MAGLEVEL, voc = {2, 9}, range = CONST_ANI_SMALLICE}, -- Durable Exercise Rod
    [27743] = {id = SKILL_MAGLEVEL, voc = {1, 9}, range = CONST_ANI_FIRE}, -- Durable Exercise Wand
    [27748] = {id = SKILL_MAGLEVEL, voc = {2, 9}, range = CONST_ANI_SMALLICE}, -- Lasting Exercise Rod
    [27749] = {id = SKILL_MAGLEVEL, voc = {1, 9}, range = CONST_ANI_FIRE}, -- Lasting Exercise Wand
}

local function removeExerciseWeapon(player, exercise, training)
    exercise:remove(1)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Your training weapon has been consumed.")
    stopEvent(training)
    player:setStorageValue(Exercise_Training.isTraining, 0)
end

function table.vocContains(tbl, element)
    for _, value in ipairs(tbl) do
        if value == element then
            return true
        end
    end
    return false
end

local function start_train(pid, start_pos, itemid, fpos, bonusDummy, dummyId, training)
    local player = Player(pid)
    if not player then
        stopEvent(training)
        return
    end

    if not Tile(fpos):getItemById(dummyId) then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Your training dummy is gone!")
        stopEvent(training)
        player:setStorageValue(Exercise_Training.isTraining, 0)
        return
    end

    if player:getPosition():getDistance(start_pos) > 0 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You moved too far from the training area.")
        stopEvent(training)
        player:setStorageValue(Exercise_Training.isTraining, 0)
        return
    end

    local exercise = player:getItemById(itemid, true)
    if exercise and exercise:isItem() and exercise:hasAttribute(ITEM_ATTRIBUTE_CHARGES) then
        local charges = exercise:getAttribute(ITEM_ATTRIBUTE_CHARGES)
        if charges <= 0 then
            removeExerciseWeapon(player, exercise, training)
            return
        end

        local skillInfo = skills[itemid]
        if not skillInfo or not table.vocContains(skillInfo.voc, player:getVocation():getId()) then
            player:sendTextMessage(MESSAGE_INFO_DESCR, "Your vocation cannot use this item.")
            stopEvent(training)
            return
        end

        if skillInfo.id == SKILL_MAGLEVEL then
            local magicRate = getRateFromTable(magicLevelStages, player:getMagicLevel(), 1)
            player:addManaSpent(math.ceil(500 * magicRate * (bonusDummy and 1.1 or 1.0)))
        else
            local skillRate = getRateFromTable(skillsStages, player:getEffectiveSkillLevel(skillInfo.id), 1)
            player:addSkillTries(skillInfo.id, math.ceil(7 * skillRate * (bonusDummy and 1.1 or 1.0)))
        end

        fpos:sendMagicEffect(CONST_ME_HITAREA)
        if skillInfo.range then
            player:getPosition():sendDistanceEffect(fpos, skillInfo.range)
        end

        exercise:setAttribute(ITEM_ATTRIBUTE_CHARGES, charges - 1)

        if charges - 1 <= 0 then
            removeExerciseWeapon(player, exercise, training)
        else
            training = addEvent(start_train, 300, pid, start_pos, itemid, fpos, bonusDummy, dummyId, training)
        end
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Training stopped. Weapon missing or invalid.")
        stopEvent(training)
    end
end

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    -- Removendo a verificação "You are already training"
    local targetPos = target:getPosition()
    local training = start_train(player:getId(), player:getPosition(), item.itemid, targetPos, false, target:getId(), nil)
    player:setStorageValue(Exercise_Training.isTraining, 1)
    return true
end