local portals = {
    [3001] = 0,    -- Portal 1 (Action ID = 2001) é livre, sem necessidade de storage (inicia a sequência)
    [3002] = 20001, -- Portal 2 (Action ID = 2002, precisa do storage 9009 - baú 1 completado)
    [3003] = 20002, -- Portal 3 (Action ID = 2003, precisa do storage 9010 - baú 2 completado)
    [3004] = 20003, -- Portal 4 (Action ID = 2004, precisa do storage 9011 - baú 3 completado)
    [3005] = 20004, -- Portal 5 (Action ID = 2005, precisa do storage 9012 - baú 4 completado)
    [3006] = 20005, -- Portal 6 (Action ID = 2006, precisa do storage 9013 - baú 5 completado)
    [3007] = 20006, -- Portal 7 (Action ID = 2007, precisa do storage 9014 - baú 6 completado)
    [3008] = 20007, -- Portal 8 (Action ID = 2008, precisa do storage 9015 - baú 7 completado)
    [3009] = 20008, -- Portal 9 (Action ID = 2009, precisa do storage 9016 - baú 8 completado)
    [3010] = 20009, -- Portal 10 (Action ID = 2010, precisa do storage 9017 - baú 9 completado)
	[3011] = 20010, -- Portal 10 (Action ID = 2010, precisa do storage 9017 - baú 9 completado)

}

function onStepIn(creature, item, position, fromPosition)
    local player = creature:getPlayer()
    if not player then
        return true
    end

    -- Obtém o storage necessário para o portal
    local requiredStorage = portals[item.actionid]

    -- Se não houver storage configurado para o portal, não faz nada
    if not requiredStorage then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Este portal nao esta configurado corretamente.")
        return true
    end

    -- Verifica se o portal é o primeiro (livre para atravessar)
    if requiredStorage == 0 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce pode iniciar a primeira quest.")
        -- Aqui você pode teleportar o jogador para o próximo destino ou outra ação
        return true
    end

    -- Verifica se o jogador completou o baú necessário para acessar o portal
    local questStorageValue = player:getStorageValue(requiredStorage)
    if questStorageValue ~= 1 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce precisa abrir o bau anterior para usar este portal.")
        player:teleportTo(fromPosition) -- Teleporta o jogador de volta à posição original
        return false
    end

    -- Permite atravessar o portal
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce pode seguir para o proximo desafio.")
    -- Aqui você pode teleportar o jogador para o novo destino
    return true
end
