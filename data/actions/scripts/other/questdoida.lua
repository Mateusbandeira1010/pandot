-- Script de Quest com 4 Baús (Actions) para TFS 1.5
-- O jogador só pode escolher um baú para pegar a recompensa, e só pode pegar se tiver level 400 ou superior

local chests = {56411, 56412, 56413, 56414} -- IDs dos baús (4 baús diferentes)
local storage = 50001 -- Storage para verificar se já pegou recompensa
local requiredLevel = 400 -- Nível necessário para pegar a recompensa

function onUse(player, item, fromPosition, target, toPosition)
    if player:getStorageValue(storage) > 0 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Você já pegou sua recompensa!")
        return true
    end

    -- Verificar se o jogador tem level suficiente
    if player:getLevel() < requiredLevel then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Você precisa ser nível " .. requiredLevel .. " ou superior para pegar a recompensa!")
        return true
    end
    
    -- Recompensas associadas a cada baú
    local rewards = {
        [56411] = {itemid = 2160, count = 10},  -- 10 Crystal Coins
        [56412] = {itemid = 2492, count = 1},   -- Demon Helmet
        [56413] = {itemid = 2520, count = 1},   -- Magic Plate Armor
        [56414] = {itemid = 2472, count = 1}    -- Soft Boots
    }
    
    -- Verificar qual baú foi usado
    local reward = rewards[item:getId()]
    if reward then
        player:addItem(reward.itemid, reward.count)
        player:setStorageValue(storage, 1)
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Você pegou sua recompensa e não pode pegar outra!")
    end
    
    return true
end
