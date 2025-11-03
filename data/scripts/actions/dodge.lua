local dodge = Action()

function dodge.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if player:getDodgeLevel() < DODGE.LEVEL_MAX then
        item:remove(1)
        player:getPosition():sendMagicEffect(114)

        player:setDodgeLevel(player:getDodgeLevel() + 1)
        player:sendCancelMessage("You have increased your dodge skill to [" .. player:getDodgeLevel() .. "/" .. DODGE.LEVEL_MAX .. "].")
    else
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "You have reached the maximum Dodge level.")
        return false
    end
    return true
end

dodge:id(56728)
dodge:register()
