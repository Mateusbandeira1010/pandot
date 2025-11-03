function onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end

    -- Verifica se o jogador pertence a uma guilda
    if player:getGuild() then
        local guildName = player:getGuild():getName() -- Obtém o nome da guilda do jogador
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce pertence a guilda \"" .. guildName .. "\" Bem Vindo Ao Catle War.")
        return true
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce precisa fazer parte de uma guilda para passar.")
        player:teleportTo(fromPosition) -- Retorna o jogador para a posição anterior
        return false
    end
end
