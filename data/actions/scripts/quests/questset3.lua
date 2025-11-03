local rewards = {
    [5051] = {itemId = 18398, count = 1, message = "Voce ganhou 1 helmet set 3!", storage = 9009}, -- Baú 1
    [5052] = {itemId = 18399, count = 1, message = "Voce ganhou 1 armor set 3!", storage = 9010}, -- Baú 2
    [5053] = {itemId = 18400, count = 1, message = "Voce ganhou 1 legs set 3!", storage = 9011}, -- Baú 3
    [5054] = {itemId = 38176, count = 1, message = "Voce ganhou 1 boots set 3!", storage = 9012}, -- Baú 4
    [5055] = {itemId = 44745, count = 1, message = "Voce ganhou 1 backpack set 3!", storage = 9013}, -- Baú 5
    [5056] = {itemId = 18402, count = 1, message = "Voce ganhou 1 amulet set 3!", storage = 9014}, -- Baú 6
    [5057] = {itemId = 44219, count = 1, message = "Voce ganhou 1 ring set 3!", storage = 9015}, -- Baú 7
    [5058] = {itemId = 38180, count = 1, message = "voce ganhou 1 coursed 3!", storage = 9016}, -- Baú 8
    [5059] = {itemId = 2160, count = 1000, message = "Voce ganhou acesso para proxima quest!", storage = 9017}, -- Baú 9
    [5060] = {itemId = 56722, count = 10, message = "Voce ganhou 10 dodge", storage = 9018}, -- Baú 10
    [5061] = {itemId = 56725, count = 10, message = "Voce ganhou o prêmio final e acesso à Quest Set 4!", storage = 9019}, -- Baú 11 (Final)
}

function onUse(player, item, fromPosition, target, toPosition)
    local reward = rewards[item.actionid]
    if not reward then
        return false
    end

    -- Verifica se o jogador já completou o baú anterior, exceto o primeiro que é livre
    if reward.storage and reward.storage > 9009 then
        if player:getStorageValue(reward.storage - 1) ~= 1 then
            player:sendTextMessage(MESSAGE_STATUS_WARNING, "Voce precisa completar o bau anterior antes de abrir este.")
            return true
        end
    end

    -- Verifica se o jogador já abriu este baú
    if player:getStorageValue(reward.storage) == 1 then
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Voce ja abriu este bau.")
        return true
    end

    -- Dá a recompensa ao jogador
    player:sendTextMessage(MESSAGE_INFO_DESCR, reward.message)
    player:addItem(reward.itemId, reward.count)  -- Aqui é onde você adiciona o item ao inventário
    player:setStorageValue(reward.storage, 1)

    -- Desbloqueia o próximo baú se houver
    if reward.storage and rewards[item.actionid + 1] then
        player:setStorageValue(rewards[item.actionid + 1].storage, 0) -- Desbloqueia o próximo baú
    end

    -- Libera acesso à Quest Set 4 após o último baú
    if reward.storage == 9019 then
        player:setStorageValue(9000, 1) -- Libera a Quest Set 4
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce agora tem acesso a Quest Set 4!")
    end

    return true
end
