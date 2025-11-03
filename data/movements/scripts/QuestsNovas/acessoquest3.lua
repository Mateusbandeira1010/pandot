function onStepIn(creature, item, position, fromPosition)
    if not creature:isPlayer() then
        return true
    end

    local player = creature:getPlayer()
    local storage = 5001
    if player:getStorageValue(storage) ~= 1 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce precisa completar o final da quest 2 para passar por aqui.")
        player:teleportTo(fromPosition, true)
        return false
    end

    player:sendTextMessage(MESSAGE_INFO_DESCR, "seja vem vindo a quest 3.")
    return true
end