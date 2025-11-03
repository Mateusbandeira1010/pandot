local chests = {
    [5080] = {itemId = 55706, count = 1}, -- 100 Platinum Coins
    [5081] = {itemId = 55727, count = 1}, -- 10 Crystal Coins
    [5082] = {itemId = 55728, count = 1}, -- Demon Helmet
    [5083] = {itemId = 55734, count = 1}, -- Magic Plate Armor
    [5084] = {itemId = 55740, count = 1}, -- Thunder Hammer
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local storageKey = 5006 -- ID único para a quest

    -- Verifica se o jogador já pegou a recompensa
    if player:getStorageValue(storageKey) > 0 then
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "Voce ja escolheu sua recompensa e nao pode abrir outro bau.")
        return true
    end

    -- Busca a recompensa correspondente ao uniqueId do item
    local reward = chests[item.uid]
    if not reward then
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "Este bau nao contem nada.")
        return true
    end

    -- Tenta adicionar o item ao inventário do jogador
    if player:addItem(reward.itemId, reward.count) then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce escolheu sua recompensa!")
        player:setStorageValue(storageKey, 1) -- Marca como recompensa recebida
    else
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "Voce nao tem espaco suficiente para carregar a recompensa.")
    end
    return true
end