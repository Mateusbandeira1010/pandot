local REWARD_STORAGE_KEY = 451363  -- Chave única para armazenar a verificação

local function giveMoney(player)
    -- Verifica se o jogador já recebeu a recompensa
    if player:getStorageValue(REWARD_STORAGE_KEY) > 0 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce ja recebeu a recompensa!")
        return false
    end

    -- Caso o jogador não tenha recebido a recompensa, atribui a recompensa
    local crystalCoins = 100  -- 100 crystal coins = 1kk
    if player:addItem(2160, crystalCoins) then  -- Adiciona ao inventário
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce recebeu 1kk!")
        player:setStorageValue(REWARD_STORAGE_KEY, 1)  -- Marca como recebido
    else
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "Espaco insuficiente no inventario!")
    end

    return true
end

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local actionId = item.actionid

    if actionId == 5090 then  -- Substitua 5090 pelo ID da alavanca
        return giveMoney(player)
    end

    return false
end
