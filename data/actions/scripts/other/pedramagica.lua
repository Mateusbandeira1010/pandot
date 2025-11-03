function onUse(player, item, fromPosition, target, isHotkey)
    -- Verifica se o jogador já tem o efeito visual
    if player:hasCondition(CONDITION_GLOW) then
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Você já tem o efeito visual da Pedra Mágica.")
        return true
    end

    -- Aplica o efeito visual permanente (ID 261)
    local condition = Condition(CONDITION_GLOW)
    condition:setParameter(CONDITION_PARAM_TICKS, -1)  -- Define como permanente
    condition:setParameter(CONDITION_PARAM_GLOWCOLOR, 261)  -- ID do efeito visual (261)

    -- Aplica o efeito de brilho (ou aura) permanente ao jogador
    player:addCondition(condition)

    -- Exibe uma mensagem para o jogador
    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Você agora tem uma aura brilhante permanente!")

    -- Exibe um efeito visual de uso da pedra
    player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)

    -- Verifica se o item tem quantidade suficiente para ser removido
    if item:getCount() > 0 then
        -- Tenta remover o item
        if not item:remove(1) then
            player:sendTextMessage(MESSAGE_STATUS_SMALL, "Não foi possível remover o item!")
        else
            player:sendTextMessage(MESSAGE_STATUS_SMALL, "O item foi removido com sucesso.")
        end
    else
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Erro ao tentar remover o item!")
    end

    return true
end
