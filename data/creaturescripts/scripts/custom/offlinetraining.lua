function onLogin(player)
    local lastLogout = player:getLastLogout()
    local offlineTime = lastLogout ~= 0 and math.min(os.time() - lastLogout, 86400 * 21) or 0
    
    -- Verifica se o jogador está apto a treinar offline
    local offlineTrainingSkill = player:getStorageValue(1001)  -- Usando storage para determinar a skill treinada offline
    if offlineTrainingSkill == -1 then
        -- Aqui, em vez de usar addOfflineTrainingTime, vamos ajustar a skill diretamente
        player:setStorageValue(1002, offlineTime * 1000)  -- Armazena o tempo de treinamento offline
        return true
    end

    -- Define o valor de skill de treinamento offline como -1 para garantir que o jogador não comece novo treinamento offline
    player:setStorageValue(1001, -1)

    -- Checa se o tempo de offline é menor que 10 minutos
    if offlineTime < 600 then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You must be logged out for more than 10 minutes to start offline training.")
        return true
    end

    -- Calcula o tempo de treinamento offline
    local trainingTime = math.max(0, math.min(offlineTime, math.min(43200, player:getStorageValue(1002) / 1000)))
    player:setStorageValue(1002, player:getStorageValue(1002) - trainingTime * 1000)  -- Atualiza o tempo restante de treinamento offline

    -- Lida com o restante do tempo de treinamento offline
    local remainder = offlineTime - trainingTime
    if remainder > 0 then
        player:setStorageValue(1002, player:getStorageValue(1002) + remainder * 1000)  -- Armazena o tempo restante
    end

    -- Se o tempo de treinamento for muito curto, não faça nada
    if trainingTime < 60 then
        return true
    end

    -- Construa a mensagem sobre o tempo de treinamento offline
    local text = "During your absence you trained for"
    local hours = math.floor(trainingTime / 3600)
    if hours > 1 then
        text = string.format("%s %d hours", text, hours)
    elseif hours == 1 then
        text = string.format("%s 1 hour", text)
    end

    local minutes = math.floor((trainingTime % 3600) / 60)
    if minutes ~= 0 then
        if hours ~= 0 then
            text = string.format("%s and", text)
        end

        if minutes > 1 then
            text = string.format("%s %d minutes", text, minutes)
        else
            text = string.format("%s 1 minute", text)
        end
    end

    text = string.format("%s.", text)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, text)

    -- Determina a vocação do jogador
    local vocation = player:getVocation()
    -- local promotion = vocation:getPromotion()
    local topVocation = not promotion and vocation or promotion

    -- Variável para saber se as skills foram atualizadas
    local updateSkills = false
    
    -- Atualiza as skills com base na skill treinada offline
    if isInArray({SKILL_CLUB, SKILL_SWORD, SKILL_AXE, SKILL_DISTANCE}, offlineTrainingSkill) then
        local modifier = topVocation:getAttackSpeed() / 1000
        updateSkills = player:addOfflineTrainingTries(offlineTrainingSkill, (trainingTime / modifier) / (offlineTrainingSkill == SKILL_DISTANCE and 4 or 2))
    elseif offlineTrainingSkill == SKILL_MAGLEVEL then
        local gainTicks = topVocation:getManaGainTicks() * 2
        if gainTicks == 0 then
            gainTicks = 1
        end

        updateSkills = player:addOfflineTrainingTries(SKILL_MAGLEVEL, trainingTime * (vocation:getManaGainAmount() / gainTicks))
    end

    -- Atualiza a skill de shield, se necessário
    if updateSkills then
        player:addOfflineTrainingTries(SKILL_SHIELD, trainingTime / 4)
    end

    return true
end
