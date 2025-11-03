local rewards = {
    [9989] = {itemId = 39326, count = 1, message = "Voce ganhou 1 helmet set 1!", storage = 11099}, -- Baú 1
    [9990] = {itemId = 39319, count = 1, message = "Voce ganhou 1 armor set 1!", storage = 12099}, -- Baú 2
    [9991] = {itemId = 39323, count = 1, message = "Voce ganhou 1 legs set 1!", storage = 13099}, -- Baú 3
    [9992] = {itemId = 44189, count = 1, message = "Voce ganhou 1 boots set 1!", storage = 14099}, -- Baú 4
    [9993] = {itemId = 13877, count = 1, message = "Voce ganhou 1 ring set 1!", storage = 15099}, -- Baú 5
    [9994] = {itemId = 38179, count = 1, message = "Voce ganhou 1 amulet set 1!", storage = 16099}, -- Baú 6
    [9995] = {itemId = 24740, count = 1, message = "Voce ganhou 1 backpack set 1!", storage = 17099}, -- Baú 7
    [9896] = {itemId = 34287, count = 1, message = "Voce ganhou 1 coursed 1!", storage = 18099}, -- Baú 8
    [9897] = {itemId = 2160, count = 1000, message = "Voce ganhou acesso para proxima quest!", storage = 9017}, -- Baú 9
    [9898] = {itemId = 56722, count = 10, message = "Voce ganhou 10 dodge", storage = 9018}, -- Baú 10
    [9899] = {itemId = 56725, count = 10, message = "Voce ganhou o prêmio final e acesso à Quest Set 4!", storage = 9019}, -- Baú 11 (Final)
}

function onUse(player, item, fromPosition, target, toPosition)
    local reward = rewards[item.actionid]
    if not reward then
        return false
    end

    -- Verifica se o jogador já completou o baú anterior corretamente
    local previousStorage = nil
    for _, r in pairs(rewards) do
        if r.storage == reward.storage - 1000 then
            previousStorage = r.storage
            break
        end
    end
    if previousStorage and player:getStorageValue(previousStorage) ~= 1 then
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "Voce precisa completar o bau anterior antes de abrir este.")
        return true
    end

    -- Verifica se o jogador já abriu este baú
    if player:getStorageValue(reward.storage) == 1 then
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Voce ja abriu este bau.")
        return true
    end

    -- Dá a recompensa ao jogador
    player:sendTextMessage(MESSAGE_INFO_DESCR, reward.message)
    player:addItem(reward.itemId, reward.count)
    player:setStorageValue(reward.storage, 1)

    -- Libera o próximo baú corretamente
    local nextStorage = nil
    for _, r in pairs(rewards) do
        if r.storage == reward.storage + 1000 then
            nextStorage = r.storage
            break
        end
    end
    if nextStorage then
        player:setStorageValue(nextStorage, 0)
    end

    -- Libera acesso à Quest Set 4 após o último baú
    if reward.storage == 9019 then
        player:setStorageValue(9000, 1)
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce agora tem acesso a Quest Set 4!")
    end

    return true
end
