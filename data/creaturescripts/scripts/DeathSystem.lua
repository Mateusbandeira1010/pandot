exp_config = {
    {200, 299, 50000},
    {300, 399, 20000},
    {400, 499, 10000},
    {500, 599, 5000},
    {600, 9999999, 3000},
}

function onDeath(cid, corpse, killer)
    local pos = getCreaturePosition(cid)
    local level = getPlayerLevel(cid)
    local killerLevel = getPlayerLevel(killer)  -- Obtendo o nível do atacante

    if isPlayer(cid) and isPlayer(killer) then
        -- Verificando a diferença de IPs e níveis
        if getPlayerIp(cid) ~= getPlayerIp(killer) then
            if getPlayerLevel(killer) - level < 100 then -- Patente
                local patente = killua.getPatente(killer)
                killua.addKill(killer)
                local newPatente = killua.getPatente(killer)
                if patente ~= newPatente then
                    reward = killua.getPatenteReward(killer)
                    if reward then
                        doSendMagicEffect(getThingPos(killer), CONST_ME_MAGIC_BLUE)
                        doPlayerSendTextMessage(killer, MESSAGE_EVENT_ADVANCE, "Você evoluiu para a patente " .. newPatente .. " e recebeu " .. reward .. "kks no seu banco!")
                        doPlayerSetBalance(killer, getPlayerBalance(killer) + (reward * 1000000))
                    end
                end
            end
        else
            doPlayerSendTextMessage(killer, MESSAGE_STATUS_CONSOLE_ORANGE, "Fazer free kill é contra as regras e seu personagem pode ser deletado.")
        end

        -- Sistema de XP para níveis acima de 300
        if level >= 300 then
            local exp = 0
            for _, b in ipairs(exp_config) do
                if level >= b[1] and level <= b[2] then
                    exp = b[3]
                end
            end
            if getPlayerIp(cid) ~= getPlayerIp(killer) then
                local gained = math.random(exp - 1000, exp + 10000)
                doPlayerAddExp(killer, gained)
                gained = math.ceil(gained / 1000)
                doPlayerSendTextMessage(killer, MESSAGE_EVENT_ADVANCE, "+" .. gained .. "k EXP")
            end
        end

        -- Verificação de tops e premiação
        local tops = Game.getStorageValue(722351) -- Usando o valor global
        if type(tops) == "table" and tops[1] and tops[2] then
            if string.lower(tops[1]) == string.lower(getCreatureName(cid)) then
                doPlayerSendTextMessage(killer, MESSAGE_EVENT_ADVANCE, "Você matou o top 1 do servidor (" .. getCreatureName(cid) .. ") e ganhou 30kk!")
                doPlayerAddMoney(killer, 30000000)
            elseif string.lower(tops[2]) == string.lower(getCreatureName(cid)) then
                doPlayerSendTextMessage(killer, MESSAGE_EVENT_ADVANCE, "Você matou o top 2 do servidor (" .. getCreatureName(cid) .. ") e ganhou 20kk!")
                doPlayerAddMoney(killer, 20000000)
            end
        end
        
        -- Exibindo efeito visual e mensagem de morte
        doSendMagicEffect(getThingPos(cid), CONST_ME_POFF) -- Efeito de "desaparecimento" do corpo
        doSendMagicEffect(getThingPos(cid), CONST_ME_SMALLCLOUD) -- Efeito secundário

        -- Enviar mensagem de morte para todos os jogadores (sem aparecer no log do servidor)
        for _, pid in pairs(getPlayersOnline()) do
            doPlayerSendTextMessage(pid, MESSAGE_EVENT_ADVANCE, "O jogador " .. getCreatureName(killer) .. " [" .. killerLevel .. "] matou " .. getCreatureName(cid) .. " [" .. level .. "]!")
        end

        -- Enviar mensagem de morte no console para o atacante sem aparecer no log do servidor
        local DeathsMessage = getCreatureName(killer) .. " [" .. killerLevel .. "] matou " .. getCreatureName(cid) .. " [" .. level .. "]"
        doPlayerSendTextMessage(killer, MESSAGE_STATUS_CONSOLE_ORANGE, DeathsMessage) -- Mensagem de morte no console para o atacante
        -- Removido o print do servidor para não registrar a mensagem no log do servidor

    end

    return true
end

-- Evento de login
function onLogin(player)
    doSendTextMessage(player, MESSAGE_STATUS_CONSOLE_ORANGE, "Bem-vindo ao servidor!")
    return true
end