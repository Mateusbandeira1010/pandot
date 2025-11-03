function onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end

    local questAccessStorage = 2000 -- Storage único da Quest 2
    local accessStatus = player:getStorageValue(questAccessStorage)

    -- Mensagens de Debug usando o log do servidor
    doBroadcastMessage("DEBUG: Player " .. player:getName() .. " tentando passar pela barreira.", MESSAGE_STATUS_CONSOLE_ORANGE)
    doBroadcastMessage("DEBUG: Storage Value da Quest 2 para " .. player:getName() .. ": " .. accessStatus, MESSAGE_STATUS_CONSOLE_ORANGE)

    -- Verifica se o jogador tem o storage correto
    if accessStatus ~= 1 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Você ainda não tem acesso à Quest 2!")
        player:teleportTo(fromPosition, true) -- Retorna o jogador para a posição anterior
        doBroadcastMessage("DEBUG: O jogador " .. player:getName() .. " não tem acesso à Quest 2. Teleportando de volta.", MESSAGE_STATUS_CONSOLE_ORANGE)
        return false -- Impede que o jogador passe
    end

    -- Permite passar
    doBroadcastMessage("DEBUG: O jogador " .. player:getName() .. " tem acesso à Quest 2. Permitindo a passagem.", MESSAGE_STATUS_CONSOLE_ORANGE)
    return true
end