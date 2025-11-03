function onSay(player, words, param)
    local config = {
        bankSystemEnabled = getConfigInfo('bankSystem'),
        playerIsFighting = player:getCondition(CONDITION_INFIGHT)
    }

    if config.bankSystemEnabled then
        if not config.playerIsFighting then
            if param == "" then
                player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "O comando requer parâmetros. Exemplo: !transfer Lords 1000")
                return true
            end

            -- Separar os parâmetros por espaço
            local t = param:split(" ")
            local targetPlayerName = t[1]
            local amount = tonumber(t[2])

            if not amount then
                player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "Quantia de dinheiro não especificada ou inválida.")
                return true
            end

            amount = math.abs(amount)
            local balance = player:getBankBalance()

            if amount <= balance then
                -- Tentar buscar o targetPlayer pelo nome
                local targetPlayer = Player(targetPlayerName)
                
                if targetPlayer then
                    -- Subtrair o valor do banco do player
                    player:setBankBalance(balance - amount)

                    -- Adicionar o valor ao saldo bancário do jogador alvo
                    local targetBalance = targetPlayer:getBankBalance()
                    targetPlayer:setBankBalance(targetBalance + amount)

                    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "Voce transferiu " .. amount .. " gold para " .. targetPlayer:getName() .. ". Seu saldo bancario agora e de " .. player:getBankBalance() .. " gold.")
                    targetPlayer:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "Voce recebeu " .. amount .. " gold de " .. player:getName() .. ". Seu saldo bancario agora e de " .. targetPlayer:getBankBalance() .. " gold.")
                else
                    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "O jogador " .. targetPlayerName .. " nao esta online.")
                end
            else
                player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "Voce nao tem saldo suficiente. Seu saldo bancario e " .. balance .. " gold.")
            end
            return true
        else
            player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "Voce nao pode usar o banco enquanto está em combate.")
            return true
        end
    else
        return false
    end
end