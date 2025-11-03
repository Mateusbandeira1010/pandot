local CHEST_STORAGE_KEY = 22527    -- Storage para o baú da quest
local REWARD_ITEM_ID = 26337       -- ID do item que será dado
local REWARD_QUANTITY = 1          -- Quantidade do item

local function giveVip2Reward(player)
    -- Verifica se já pegou
    if player:getStorageValue(CHEST_STORAGE_KEY) > 0 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voc� j� completou esta Quest VIP2!")
        return false
    end

    -- Pega a backpack do player
    local backpack = player:getSlotItem(CONST_SLOT_BACKPACK)
    if backpack then
        backpack:addItem(REWARD_ITEM_ID, REWARD_QUANTITY)
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voc� precisa ter uma backpack para receber o item!")
        return false
    end

    -- Mensagem de sucesso
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Parab�ns! Voc� completou a Quest VIP2 e recebeu seu item!")

    -- Efeito mágico
    doSendMagicEffect(player:getPosition(), CONST_ME_GIFT_WRAPS)

    -- Marca como recebido
    player:setStorageValue(CHEST_STORAGE_KEY, 1)

    return true
end

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local actionId = item.actionid
    if actionId == 65535 then  -- ID do baú VIP2
        return giveVip2Reward(player)
    end
    return false
end
