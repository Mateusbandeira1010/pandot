local config = {
    accessStorage = 50671, -- Storage que marca o acesso liberado
    accessValue = 1, -- Valor necessário para passar
    deniedMessage = "Voce nao tem acesso a Soulwar."
}

function onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end

    -- Verifica se o jogador tem o acesso
    if player:getStorageValue(config.accessStorage) < config.accessValue then
        player:teleportTo(fromPosition, true)
        player:sendTextMessage(MESSAGE_INFO_DESCR, config.deniedMessage)
        return true
    end

    return true
end








