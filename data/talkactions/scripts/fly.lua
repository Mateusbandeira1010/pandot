function onSay(cid, words, param)

    -- Verificar eventos que impedem o uso do fly
    if getPlayerStorageValue(cid, 71) == 1 or getPlayerStorageValue(cid, 72) == 1 or getPlayerStorageValue(cid, 82) == 1 or getPlayerStorageValue(cid, 83) == 1 then
        return doPlayerSendCancel(cid, "Não pode usar fly no Capture the Flag event.")
    end

    if getPlayerStorageValue(cid, 1236664) == 1 then
        return doPlayerSendCancel(cid, "Não pode usar fly no Acerte o Alvo.")
    end

    local config = {
        pz = false, -- players precisam estar em protection zone para usar? (true ou false)
        battle = true -- players deve estar sem battle (true ou false)
    }

    local templo = { -- posição do templo
        pos = {x=1033, y=1026, z=7}
    }

    -- Verificar se o jogador está em uma Protection Zone
    if config.pz and not getTilePzInfo(getCreaturePosition(cid)) then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "Você precisa estar em protection zone para poder teleportar.")
        return TRUE
    -- Verificar se o jogador está em batalha
    elseif config.battle and getCreatureCondition(cid, CONDITION_INFIGHT) then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "Você precisa estar sem battle para poder teleportar.")
        return TRUE
    end

    -- Checar cooldown
    local lastFly = getPlayerStorageValue(cid, 25786) -- Usando um storage seguro (mude o 99999 para outro valor se necessário)
    local cooldownTime = 60 -- Tempo de cooldown em segundos (ajuste para o tempo desejado)

    -- Se o player nunca usou o fly, o storage vai ser -1, então precisa ser tratado
    if lastFly ~= -1 then
        local currentTime = os.time()
        local timeDifference = currentTime - lastFly
        if timeDifference < cooldownTime then
            local remainingTime = cooldownTime - timeDifference
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "Voce precisa esperar " .. remainingTime .. " segundos para usar o fly novamente.")
            return TRUE
        end
    end

    -- Atualizar o tempo do último uso
    setPlayerStorageValue(cid, 25786, os.time()) -- Atualizando com um valor de storage seguro

    -- Teleportar o jogador
    doTeleportThing(cid, templo.pos)
    doSendMagicEffect(templo.pos, CONST_ME_TELEPORT)
    return TRUE
end
