function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local questStorage = 1000 -- O número de armazenamento que você usará para verificar se o jogador já pegou a recompensa
    local rewardItemId = 2160 -- ID do item de recompensa (ex: 2160 é uma Crystal Coin)
    local rewardAmount = 100   -- Quantidade de itens que o jogador receberá
    local chestUniqueId = 1604 -- Unique ID do baú que você configurou no mapa

    if item.uid == chestUniqueId then
        if player:getStorageValue(questStorage) == -1 then
            player:addItem(rewardItemId, rewardAmount) -- Adiciona o item ao inventário do jogador
            player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce recebeu sua recompensa!") -- Mensagem ao jogador
            player:setStorageValue(questStorage, 1) -- Marca o jogador como tendo completado a quest
        else
            player:sendTextMessage(MESSAGE_INFO_DESCR, "Este bau ja foi aberto.") -- Mensagem ao jogador se ele já pegou a recompensa
        end
    end
    return true
end