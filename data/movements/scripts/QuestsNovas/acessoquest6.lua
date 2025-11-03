function onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end

    -- Verifica se o jogador completou o baú 11
    if player:getStorageValue(20011) ~= 1 then
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Voce precisa completar a quest do set 5 todo.")
        player:teleportTo(fromPosition, true) -- Teleporta de volta
        return true
    end

    -- Permite passagem
    player:sendTextMessage(MESSAGE_STATUS_SMALL, "bem vindo quest set 6")
    return true
end
