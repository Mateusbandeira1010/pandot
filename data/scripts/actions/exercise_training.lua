local exerciseTraining = Action()

onExerciseTraining = onExerciseTraining or {}  -- Inicializa a tabela de treinamento, caso não exista

function exerciseTraining.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local playerId = player:getId()
    local targetId = target:getId()
    local targetMonster = target:getName()

    -- Verificação se o jogador já está treinando (não permite treinar em múltiplos alvos simultaneamente)
    if onExerciseTraining[playerId] then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You are already training. Finish your current training before starting a new one.")
        return true
    end

    -- Verificação se o alvo é um dummy válido ou monstro para treino
    if (target:isItem() and (table.contains(HouseDummies, targetId) or table.contains(FreeDummies, targetId))) 
    or (target:isMonster() and (table.contains(MonsterDummies, targetMonster))) then

        -- Verifica se o jogador está perto o suficiente para usar o dummy
        local playerPos = player:getPosition()
        if not ExerciseWeaponsTable[item.itemid].allowFarUse and (playerPos:getDistance(target:getPosition()) > 1) then
            player:sendTextMessage(MESSAGE_FAILURE, "Get closer to the dummy.")
            return true
        end

        -- Verifica se o jogador está na casa do dummy (se for um dummy de casa)
        local playerHouse = player:getTile():getHouse()
        local targetPos = target:getPosition()
        local targetHouse = Tile(targetPos):getHouse()

        if table.contains(HouseDummies, targetId) then
            if playerHouse ~= targetHouse then
                player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You must be inside the house to use this dummy.")
                return true
            end
            local playersOnDummy = 0
            for _, playerTraining in pairs(onExerciseTraining) do
                if playerTraining.dummyPos == targetPos then
                    playersOnDummy = playersOnDummy + 1
                end
                if playersOnDummy == MaxAllowedOnADummy then
                    player:sendTextMessage(MESSAGE_FAILURE, "That exercise dummy is busy.")
                    return true
                end
            end
        end

        -- Marca o jogador para iniciar o treinamento
        onExerciseTraining[playerId] = {}
        if not onExerciseTraining[playerId].event then
            -- Inicia o evento de treinamento
            onExerciseTraining[playerId].event = addEvent(ExerciseEvent, 0, playerId, targetPos, item.itemid, targetId)
            -- Armazena a posição do dummy para esse jogador
            onExerciseTraining[playerId].dummyPos = targetPos
            -- Marca o jogador como treinando
            player:setStorageValue(88856, os.time())  -- Valor indicando que o jogador está treinando
        end

        return true
    end
    return false
end

-- Loop para configurar as armas de treinamento
for weaponId, weapon in pairs(ExerciseWeaponsTable) do
    exerciseTraining:id(weaponId)
    if weapon.allowFarUse then
        exerciseTraining:allowFarUse(true)
    end
end

exerciseTraining:register()
