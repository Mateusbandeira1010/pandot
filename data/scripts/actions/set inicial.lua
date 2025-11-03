local STORAGE_CHEST_CHOICE = 112322 -- Storage para rastrear a escolha do jogador

local function claimReward(player, storageValue, rewardItems)
    if player:getStorageValue(STORAGE_CHEST_CHOICE) > 0 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce ja escolheu um bau! Nao pode pegar outro.")
        return false
    end

    local bag = player:addItem(1987, 1) -- Cria uma bag (ID 1987)
    if bag then
        for _, item in pairs(rewardItems) do
            bag:addItem(item[1], item[2]) -- Adiciona os itens à bag
        end
        player:setStorageValue(STORAGE_CHEST_CHOICE, storageValue) -- Marca que o jogador já escolheu um baú
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce recebeu sua bag com varios itens.")
    end

    return true
end

local action1 = Action()
function action1.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    return claimReward(player, 1, {
        {2152, 50},  -- 50 moedas
        {2376, 1},   -- 1 espada
        {2490, 1},   -- 1 machado
        {7459, 5}    -- 5 poções
    })
end
action1:aid(39496)
action1:register()

local action2 = Action()
function action2.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    return claimReward(player, 2, {
        {2152, 100}, -- 100 moedas
        {2512, 1},   -- 1 machado de prata
        {2385, 1},   -- 1 clava
        {7620, 3}    -- 3 poções de vida
    })
end
action2:aid(39497)
action2:register()

local action3 = Action()
function action3.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    return claimReward(player, 3, {
        {2152, 200}, -- 200 moedas
        {2383, 2},   -- 2 espadas
        {7890, 1},   -- 1 arco
        {7618, 10}   -- 10 poções de mana
    })
end
action3:aid(39498)
action3:register()
