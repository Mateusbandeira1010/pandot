function onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end

    -- Verifica se o jogador completou o baú 11
    if player:getStorageValue(2000) ~= 1 then
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Voce precisa da quest do set 4 para passa aqui.")
        player:teleportTo(fromPosition, true) -- Teleporta de volta
        return true
    end

    -- Permite passagem
    player:sendTextMessage(MESSAGE_STATUS_SMALL, "Bem vindo a Quest set 5")
    return true
end
