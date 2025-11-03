local prison = {
    storage = 59999, -- Storage para tempo de prisão
    prisonTime = 30 * 60, -- 30 minutos em segundos
    position = Position(1097, 983, 7), -- Posição da prisão
    templePosition = Position(1033, 1026, 7) -- Posição do templo
}

local prisonTalkaction = TalkAction("/prison")

function prisonTalkaction.onSay(player, words, param)
    if player:getGroup():getAccess() and param ~= "" then
        local targetPlayer = Player(param)
        if not targetPlayer then
            player:sendCancelMessage("Player is offline or name is incorrect.")
            return false
        end
        
        targetPlayer:setStorageValue(prison.storage, os.time() + prison.prisonTime)
        targetPlayer:teleportTo(prison.position)
        targetPlayer:sendTextMessage(MESSAGE_GAME_HIGHLIGHT, "You have been jailed for 30 minutes by " .. player:getName() .. ".")
        player:sendTextMessage(MESSAGE_GAME_HIGHLIGHT, "You have jailed " .. targetPlayer:getName() .. " for 30 minutes.")
        
        -- Impede o jogador de falar e usar comandos enquanto estiver preso
        targetPlayer:setStorageValue(60000, 1) -- Storage para mutar o jogador
        
        -- Função para avisar o tempo restante e gerar o efeito "fire bomb"
        local function updatePrisonTime()
            local remainingTime = targetPlayer:getStorageValue(prison.storage) - os.time()
            if remainingTime > 0 then
                local minutes = math.floor(remainingTime / 60)
                local seconds = remainingTime % 60
                targetPlayer:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Time remaining in prison: " .. minutes .. "m " .. seconds .. "s.")
                
                -- Criar o efeito de "fire bomb" em torno do jogador e aplicar dano
                local effectPosition = targetPlayer:getPosition()
                local positions = {
                    Position(effectPosition.x + 1, effectPosition.y, effectPosition.z),
                    Position(effectPosition.x - 1, effectPosition.y, effectPosition.z),
                    Position(effectPosition.x, effectPosition.y + 1, effectPosition.z),
                    Position(effectPosition.x, effectPosition.y - 1, effectPosition.z)
                }
                
                -- Gerar o efeito de "fire bomb" e aplicar dano ao jogador
                for _, pos in ipairs(positions) do
                    pos:sendMagicEffect(CONST_ME_FIREAREA)
                end
                
                -- Aplicar dano ao jogador a cada 10 segundos
                if targetPlayer:getHealth() > 0 then
                    targetPlayer:addHealth(-1) -- Aplica 50 de dano (ajuste conforme necessário)
                end
                
                -- Reagendar para enviar novamente em 10 segundos
                addEvent(updatePrisonTime, 10 * 1000)
            end
        end
        
        -- Inicia a contagem regressiva
        updatePrisonTime()
        
        addEvent(function()
            if targetPlayer and targetPlayer:getStorageValue(prison.storage) > 0 then
                targetPlayer:teleportTo(prison.templePosition)
                targetPlayer:setStorageValue(prison.storage, -1)
                targetPlayer:setStorageValue(60000, -1) -- Remove a restrição de fala
                targetPlayer:sendTextMessage(MESSAGE_GAME_HIGHLIGHT, "Your prison time is over, you have been released!")
            end
        end, prison.prisonTime * 1000)
        
        return false
    end
end

prisonTalkaction:separator(" ")
prisonTalkaction:register()
