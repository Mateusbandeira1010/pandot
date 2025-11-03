local doubleExp = Action()

function doubleExp.onUse(player, item)
    local playerStorage = player:getStorageValue(6000)
    local currentTime = os.time()
    
    -- Verifica se o tempo já expirou ou se nunca foi usado
    if playerStorage <= currentTime then
        player:setStorageValue(6000, currentTime + 3600)
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You have received 1 hour of double Exp, type: !exp to show the remaining time.")
        item:remove(1)
    else
        -- Caso o efeito ainda esteja ativo, impede o uso
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You already have double Exp active.")
    end
end

doubleExp:id(56415)
doubleExp:register()