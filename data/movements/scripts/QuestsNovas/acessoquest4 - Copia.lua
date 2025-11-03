function onStepIn(player, item, position, fromPosition)
    -- Verifica se o jogador completou o Baú 11 (Armazenado como 9019)
    if player:getStorageValue(100011) ~= 1 then  -- Baú 11 não completado
        -- Impede o jogador de passar e teleporta ele de volta à posição anterior
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "Voce precisa completar o Bau 11 para acessar a quest Set 4.")
        player:teleportTo(fromPosition)  -- Retorna à posição anterior
    else
        -- Se o jogador completou o Baú 11, libera o acesso à Quest Set 4
        player:setStorageValue(100012, 1)  -- Libera o acesso à Quest Set 4
        player:sendTextMessage(MESSAGE_INFO_DESCR, "bem vindo a quest set 4!")
    end

    return true
end