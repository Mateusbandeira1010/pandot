local rewards = {
    [3001] = {itemId = 31371, count = 1, message = "Voce ganhou 1 helmet set 5!", storage = 20001}, -- Baú 1
    [3002] = {itemId = 31375, count = 1, message = "Voce ganhou 1 armor set 5!", storage = 20002}, -- Baú 2
    [3003] = {itemId = 31376, count = 1, message = "Voce ganhou 1 legs set 5!", storage = 20003}, -- Baú 3
    [3004] = {itemId = 25429, count = 1, message = "Voce ganhou 1 boots set 5!", storage = 20004}, -- Baú 4
    [3005] = {itemId = 23666, count = 1, message = "Voce ganhou 1 backpack set 5!", storage = 20005}, -- Baú 5
    [3006] = {itemId = 2218, count = 1, message = "Voce ganhou 1 amulet set 5!", storage = 20006}, -- Baú 6
    [3007] = {itemId = 13877, count = 1, message = "Voce ganhou 1 ring set 5!", storage = 20007}, -- Baú 7
    [3008] = {itemId = 38504, count = 1, message = "voce ganhou 1 coursed 5!", storage = 20008}, -- Baú 8
    [3009] = {itemId = 9971, count = 100, message = "Voce ganhou acesso para proxima quest!", storage = 20009}, -- Baú 9
    [3010] = {itemId = 56722, count = 10, message = "Voce ganhou 10 dodge", storage = 20010}, -- Baú 10
    [3011] = {itemId = 56725, count = 10, message = "Voce ganhou o premio final e acesso a Quest Set 6!", storage = 20011}, -- Baú 11 (Final)
}

function onUse(player, item, fromPosition, target, toPosition)
    local reward = rewards[item.actionid]
    if not reward then
        return false
    end

    -- Verifica se o jogador já completou o baú anterior, exceto o primeiro que é livre
    if reward.storage and reward.storage > 20001 then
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
    if reward.storage == 200011 then
        player:setStorageValue(200012, 1) -- Libera a Quest Set 4
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce agora tem acesso a Quest Set 6!")
    end

    return true
end
