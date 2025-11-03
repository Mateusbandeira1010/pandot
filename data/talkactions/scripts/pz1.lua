function onSay(player, words, param)
    local pzLock = player:getCondition(CONDITION_INFIGHT, CONDITIONID_DEFAULT) -- Verifica se o jogador está com PZ lock

    if (Tile(player:getPosition()):hasFlag(TILESTATE_PROTECTIONZONE)) or not pzLock then
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Voce esta sem PZ.")
        return false
    end

    -- Obtém o tempo restante em segundos
    local remainingTime = pzLock:getTicks() / 1000
    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, 
        string.format("Voce ainda tem %.0f segundos de PZ.", remainingTime)
    )

    return false
end
