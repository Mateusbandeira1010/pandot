function onUse(player, item, fromPosition, target, toPosition)
    local actionId = 1921 -- Action ID da alavanca
    local tokenId = 9020 -- ID dos Event Tokens
    local tokenAmount = 100 -- Quantidade a ser removida
    local rewardItemId = 28388 -- ID do item de recompensa
    local rewardChance = 10 -- Porcentagem de chance para ganhar o item

    if item:getActionId() == actionId then
        if player:getItemCount(tokenId) >= tokenAmount then
            player:removeItem(tokenId, tokenAmount)
            player:sendTextMessage(MESSAGE_INFO_DESCR, "Você utilizou 100 Event Tokens.")
            
            -- Verifica a chance de ganhar o item
            if math.random(1, 800) <= rewardChance then
                player:addItem(rewardItemId, 1)
                player:sendTextMessage(MESSAGE_INFO_DESCR, "Parabéns! Você Craftou um item especial.")
            else
                player:sendTextMessage(MESSAGE_STATUS_WARNING, "Você não teve sorte desta vez. Tente novamente!")
            end
        else
            player:sendTextMessage(MESSAGE_STATUS_WARNING, "Você não possui Event Tokens suficientes!")
        end

        -- Alterna o estado da alavanca
        item:transform(item.itemid == 9825 and 9826 or 9825)
    else
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "Ação inválida.")
    end
    return true
end