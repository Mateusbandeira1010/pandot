-- Definir tempo de cooldown em segundos (5 segundos)
local logoutCooldown = 5
local lastLogoutTime = {}

function onLogout(player)
    local playerId = player:getId()

    -- Verificar se o jogador tem cooldown de logout
    local currentTime = os.time()
    if lastLogoutTime[playerId] and currentTime - lastLogoutTime[playerId] < logoutCooldown then
        local remainingTime = logoutCooldown - (currentTime - lastLogoutTime[playerId])
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Você precisa esperar " .. remainingTime .. " segundos antes de sair.")
        return false -- Bloqueia o logout
    end

    -- Impedir logout durante evento
    if player:getStorageValue(STORAGEVALUE_EVENTS) >= 1 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You cannot log out while inside an event.")
        player:getPosition():sendMagicEffect(CONST_ME_POFF)
        return false
    end

    -- Mensagem ao sair do jogo
    player:say("We fly high, witches!", TALKTYPE_MONSTER_SAY)

    -- Salvar status especiais do jogador
    player:saveSpecialStorage()

    -- Remover tempo de uso de stamina
    if nextUseStaminaTime[playerId] then
        nextUseStaminaTime[playerId] = nil
    end

    -- Atualizar o tempo do último logout
    lastLogoutTime[playerId] = currentTime

    return true
end
