local critical = Action()

function critical.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if player:getCriticalLevel() < CRITICAL.LEVEL_MAX then
        item:remove(1)
        player:getPosition():sendMagicEffect(114)

        player:setCriticalLevel(player:getCriticalLevel() + 1)
        player:sendCancelMessage("You have increased your critical skill to [" .. player:getCriticalLevel() .. "/" .. CRITICAL.LEVEL_MAX .. "].")
    else
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "You have reached the maximum critical level.")
        return false
    end
    return true
end

critical:id(56727)
critical:register()
