local portals = {
    [9989] = 0,    -- Portal 1 (Action ID = 2001) é livre, sem necessidade de storage (inicia a sequência)
    [9990] = 11099, -- Portal 2 (Action ID = 2002, precisa do storage 8001 - quest anterior completada)
    [9991] = 12099, -- Portal 3 (Action ID = 2003, precisa do storage 8002 - quest anterior completada)
    [9992] = 13099, -- Portal 4 (Action ID = 2004, precisa do storage 8003 - quest anterior completada)
    [9993] = 14099, -- Portal 5 (Action ID = 2005, precisa do storage 8004 - quest anterior completada)
    [9994] = 15099, -- Portal 6 (Action ID = 2006, precisa do storage 8005 - quest anterior completada)
    [9995] = 16099, -- Portal 7 (Action ID = 2007, precisa do storage 8006 - quest anterior completada)
    [9896] = 17099, -- Portal 8 (Action ID = 2008, precisa do storage 8007 - quest anterior completada)
    [9897] = 18099, -- Portal 9 (Action ID = 2009, precisa do storage 8008 - quest anterior completada)
    [9898] = 19099, -- Portal 10 (Action ID = 2010, precisa do storage 8009 - quest anterior completada)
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
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce pode iniciar a primeira quest .")
        return true
    end

    -- Verifica se o jogador completou a quest do portal anterior
    local questStorageValue = player:getStorageValue(requiredStorage)
    if questStorageValue ~= 1 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce precisa completar a quest anterior para usar este portal.")
        player:teleportTo(fromPosition)  -- Teleporta o jogador de volta à posição original
        return false
    end

    -- Permite atravessar o portal
    player:sendTextMessage(MESSAGE_INFO_DESCR, "pode seguir a quest se quizer.")
    return true
end