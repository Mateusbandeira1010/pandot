local stamina_full = 42

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if player:getStamina() >= (stamina_full * 60) then
        player:sendCancelMessage("Your stamina is already full.")
    else
        local newStamina = stamina_full * 60
        -- Define a nova stamina do jogador
        player:setStamina(newStamina)
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "Sua Stamina Esta Regenerada Full!")
        
        -- Aplica um efeito visual com o ID 2 no jogador
        local playerPos = player:getPosition()
        playerPos:sendMagicEffect(2)
    end

    return true
end