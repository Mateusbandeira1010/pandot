-- Tabela de armas de treinamento
ExerciseWeaponsTable = {
    -- MELE
    [31208] = { skill = SKILL_SWORD },
    [31209] = { skill = SKILL_AXE },
    [31210] = { skill = SKILL_CLUB },

    -- ROD
    [31212] = { skill = SKILL_MAGLEVEL, effect = CONST_ANI_SMALLICE, allowFarUse = true },
    -- RANGE
    [31211] = { skill = SKILL_DISTANCE, effect = 3, allowFarUse = true },
    -- WAND
    [31213] = { skill = SKILL_MAGLEVEL, effect = CONST_ANI_FIRE, allowFarUse = true },
	-- SHIELD
    [56489] = { skill = SKILL_SHIELD }, -- Treinamento de shield
}

FreeDummies = {31216, 31219}
MonsterDummies = {"Demon", "Skeleton"}
MaxAllowedOnADummy = configManager.getNumber(configKeys.MAX_ALLOWED_ON_A_DUMMY)
HouseDummies = {28559, 28560, 28561, 28562, 28563, 28564}

local magicLevelRate = configManager.getNumber(configKeys.RATE_MAGIC)
local skillLevelRate = configManager.getNumber(configKeys.RATE_SKILL)

-- Função para parar o treinamento
function LeaveTraining(playerId)
    if onExerciseTraining[playerId] then
        if onExerciseTraining[playerId].event then
            stopEvent(onExerciseTraining[playerId].event)
        end
        onExerciseTraining[playerId] = nil
    end

    local player = Player(playerId)
    if player then
        -- Removendo qualquer lógica associada ao treinamento
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have stopped training.")
    else
        print("Erro: jogador não encontrado para o ID: " .. playerId)
    end
end

-- Função para verificar se a arma é permitida para a vocação do jogador
function isWeaponAllowedForClass(player, weaponId)
    local vocation = player:getVocation()
    
    -- Druid e Elder Druid (Somente Rod)
    if vocation:getId() == 2 or vocation:getId() == 6 then -- Druid (5) e Elder Druid (6)
        if weaponId ~= 56489 and weaponId ~= 31212 then  -- Rod
            return false
        end
    -- Sorcerer e Master Sorcerer (Somente Wand)
    elseif vocation:getId() == 1 or vocation:getId() == 5 then -- Sorcerer (1) e Master Sorcerer (2)
        if weaponId ~= 56489 and weaponId ~= 31213 then  -- Wand
            return false
        end
    -- Knight e Elite Knight (Somente Axe, Sword, Club)
    elseif vocation:getId() == 4 or vocation:getId() == 8 then -- Knight (3) e Elite Knight (4)
        if weaponId ~= 56489 and weaponId ~= 31209 and weaponId ~= 28552 and weaponId ~= 35279 and weaponId ~= 35285 and
           weaponId ~= 31208 and weaponId ~= 28541 and weaponId ~= 35280 and weaponId ~= 35286 and
           weaponId ~= 31210 and weaponId ~= 28542 and weaponId ~= 35281 and weaponId ~= 35287 then
            return false
        end
    -- Paladin (Somente Distance)
    elseif vocation:getId() == 3 or vocation:getId() == 7 then -- paladin (1) e royal paladin (2)
        if weaponId ~= 56489 and weaponId ~= 31211 then  -- Wand
            return false
        end
    end

    return true
end

-- Função para gerenciar o evento de treinamento
function ExerciseEvent(playerId, tilePosition, weaponId, dummyId)
    local player = Player(playerId)
    if not player then
        return LeaveTraining(playerId)
    end

    -- Verifica se a arma é permitida para a vocação do jogador
    if not isWeaponAllowedForClass(player, weaponId) then
        player:sendTextMessage(MESSAGE_FAILURE, "This weapon is not allowed for your vocation.")
        LeaveTraining(playerId)
        return false
    end

    -- Armazenando a posição inicial do jogador, se não for já armazenada
    if not onExerciseTraining[playerId].initialPosition then
        onExerciseTraining[playerId].initialPosition = player:getPosition()
    end

    -- Verifica se a posição do jogador mudou
    local currentPosition = player:getPosition()
    if currentPosition.x ~= onExerciseTraining[playerId].initialPosition.x or 
       currentPosition.y ~= onExerciseTraining[playerId].initialPosition.y or
       currentPosition.z ~= onExerciseTraining[playerId].initialPosition.z then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have moved, the training has been stopped.")
        return LeaveTraining(playerId)
    end

    -- Verificação do item
    if player:getItemCount(weaponId) <= 0 then
        player:sendTextMessage(MESSAGE_FAILURE, "You need the training weapon in the backpack, the training has stopped.")
        LeaveTraining(playerId)
        return false
    end

    local weapon = player:getItemById(weaponId, true)
    if not weapon:isItem() or not weapon:hasAttribute(ITEM_ATTRIBUTE_CHARGES) then
        player:sendTextMessage(MESSAGE_FAILURE, "The selected item is not a training weapon, the training has stopped.")
        LeaveTraining(playerId)
        return false
    end

    local weaponCharges = weapon:getAttribute(ITEM_ATTRIBUTE_CHARGES)
    if not weaponCharges or weaponCharges <= 0 then
        weapon:remove(1)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your training weapon has disappeared.")
        LeaveTraining(playerId)
        return false
    end

    local isMagic = ExerciseWeaponsTable[weaponId].skill == SKILL_MAGLEVEL
    local bonusDummy = table.contains(HouseDummies, dummyId) or nil

    if bonusDummy then bonusDummy = 1.1 else bonusDummy = 1 end

    if bonusDummy then
        if isMagic then
            player:addManaSpent(500 * bonusDummy)
        else
            player:addSkillTries(ExerciseWeaponsTable[weaponId].skill, 7 * bonusDummy)
        end
    end

    -- Atualizando as charges da arma
    weapon:setAttribute(ITEM_ATTRIBUTE_CHARGES, (weaponCharges - 1))
    tilePosition:sendMagicEffect(CONST_ME_HITAREA)

    -- Obtendo a posição do jogador corretamente
    local playerPosition = player:getPosition()

    -- Envia o efeito se houver
    if ExerciseWeaponsTable[weaponId].effect then
        playerPosition:sendDistanceEffect(tilePosition, ExerciseWeaponsTable[weaponId].effect)
    end

    -- Remove a arma se os charges acabarem
    if weapon:getAttribute(ITEM_ATTRIBUTE_CHARGES) <= 0 then
        weapon:remove(1)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your training weapon has disappeared.")
        LeaveTraining(playerId)
        return false
    end

    -- Adiciona um novo evento de treinamento
    local baseSpeed = player:getBaseSpeed()  -- Usando o método correto
    local trainingSpeed = configManager.getNumber(configKeys.RATE_EXERCISE_TRAINING_SPEED)  -- Usando getNumber em vez de getFloat
    onExerciseTraining[playerId].event = addEvent(ExerciseEvent, baseSpeed / trainingSpeed, playerId, tilePosition, weaponId, dummyId)
    return true
end
