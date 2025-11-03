function onKill(player, target)
    -- Verificar se o alvo é um jogador (target deve ser um jogador, não um monstro)
    if not target:isPlayer() then
        return false
    end

    -- Verificar se ambos, o player e o target, estão em uma guilda
    local playerGuild = player:getGuild()
    local targetGuild = target:getGuild()

    if not playerGuild or not targetGuild then
        return false
    end

    -- Verificar os níveis mínimos de bônus
    if player:getLevel() < GuildLevel.minLevelBonus or target:getLevel() < GuildLevel.minLevelBonus then
        return false
    end

    -- Verificar se ambos os jogadores pertencem à mesma guilda
    if playerGuild:getId() == targetGuild:getId() then
        return false
    end

    -- Calcular a experiência
    local max = math.max(5, targetGuild:getLevel() - playerGuild:getLevel() + (isInWar(player, target) and 20 or 16))
    local xp = math.random(4, max)
    
    -- Adicionar ou remover experiência da guilda
    playerGuild:addExperience(xp)
    targetGuild:addExperience(-math.ceil(xp / 1.25))

    -- Enviar mensagem de feedback ao jogador
    player:sendTextMessage(MESSAGE_STATUS_DEFAULT, "You have added ".. xp .." experience to your guild for killing ".. target:getName() ..".")
    
    return true
end