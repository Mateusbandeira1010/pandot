local rewards = {
    [2015] = {itemId = 55704, count = 1}, -- Recompensa para o baú 1 (10 Crystal Coins)
    [2016] = {itemId = 55699, count = 1} -- Recompensa para o baú 2 (100 Platinum Coins)
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local reward = rewards[item.uid]
    if not reward then
        return false
    end

    local storageKey = 50000 -- Storage que será usado para rastrear a escolha
    if player:getStorageValue(storageKey) > 0 then
        player:sendCancelMessage("Voce ja escolheu um bau e nao pode pegar outra recompensa.")
        return true
    end

    if player:addItem(reward.itemId, reward.count) then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Voce escolheu sua recompensa e recebeu " .. reward.count .. "x " .. ItemType(reward.itemId):getName() .. ".")
        player:setStorageValue(storageKey, 1) -- Marca que o jogador escolheu
    else
        player:sendCancelMessage("Voce nao tem espaco suficiente para a recompensa.")
    end

    return true
end