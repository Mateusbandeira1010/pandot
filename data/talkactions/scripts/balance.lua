function onSay(player, words, param)
    local balance = player:getBankBalance()  -- Obtém o saldo bancário do jogador
    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "Seu saldo bancario e: " .. balance .. " gold coins.")
    return false
end