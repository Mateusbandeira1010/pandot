local rewards = {
    [6051] = {itemId = 25382, count = 1}, -- Baú 1: 10 Crystal Coins
    [6052] = {itemId = 15413, count = 1}, -- Baú 2: 50 Ultimate Healing Runes
    [6053] = {itemId = 18401, count = 1},  -- Baú 3: 1 Sword of Valor
}

local storageKey = 60000 -- Storage único para verificar se o jogador já escolheu uma recompensa

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    -- Verifica se o jogador já escolheu uma recompensa
    if player:getStorageValue(storageKey) > 0 then
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "Voce ja escolheu sua recompensa!")
        return true
    end

    -- Obtém a recompensa do baú atual
    local reward = rewards[item.actionid]
    if not reward then
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "Este bau nao tem recompensas configuradas.")
        return true
    end

    -- Dá a recompensa ao jogador
    if player:addItem(reward.itemId, reward.count) then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce recebeu sua recompensa!")
        player:setStorageValue(storageKey, 1) -- Marca que o jogador já pegou uma recompensa
    else
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "Voce nao tem espaco suficiente na sua mochila.")
    end

    return true
end