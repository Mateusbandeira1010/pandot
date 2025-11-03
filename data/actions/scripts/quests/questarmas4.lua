-- Script de quest com 5 baús baseado em estouragem (TFS 1.5)

-- IDs dos itens e suas quantidades nos baús
local questRewards = {
    [7084] = {itemId = 31379, count = 1}, -- Baú com Action ID 1001 (10 platinas)
    [7085] = {itemId = 31380, count = 1},  -- Baú com Action ID 1002 (1 crystal coin)
    [7086] = {itemId = 31381, count = 1}
,  -- Baú com Action ID 1003 (5 ultimate health potions)
    [7087] = {itemId = 31373, count = 1},  -- Baú com Action ID 1004 (5 great mana potions)
    [7088] = {itemId = 56411, count = 1},  -- Baú com Action ID 1005 (1 Giant Sword)
}

-- Storage ID para verificar se o jogador já escolheu um baú
local questStorage = 13131

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    -- Verifica se o jogador já abriu algum baú da quest
    if player:getStorageValue(questStorage) > 0 then
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Voce ja escolheu um item desta quest. Nao pode abrir outro bau.")
        return true
    end

    -- Verifica se o Action ID do baú corresponde a uma recompensa
    local reward = questRewards[item:getActionId()]
    if not reward then
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Este bau nao faz parte da quest.")
        return true
    end

    -- Verifica capacidade do jogador
    if player:getFreeCapacity() < ItemType(reward.itemId):getWeight(reward.count) then
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Voce nao tem capacidade suficiente para pegar este item.")
        return true
    end

    -- Adiciona o item ao jogador e marca a quest como concluída
    player:addItem(reward.itemId, reward.count)
    player:setStorageValue(questStorage, 1)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce escolheu o item do bau e nao pode abrir outros.")
    return true
end