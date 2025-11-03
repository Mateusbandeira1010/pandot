local action = Action()

function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local mounts = {7, 12, 16, 25, 39} -- IDs das montarias disponíveis
    local storageId = 26754 -- Storage para evitar múltiplos usos

    if player:getStorageValue(storageId) == 1 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce ja recebeu uma montaria antes.")
        return true
    end

    local randomMount = mounts[math.random(#mounts)] -- Escolhe uma montaria aleatória

    if player:hasMount(randomMount) then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce je possui essa montaria--.")
    else
        player:addMount(randomMount)
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Parabens! Voce ganhiu uma montaria.")
        player:setStorageValue(storageId, 1) -- Marca que já pegou a montaria

        fromPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE) -- Efeito visual
    end

    return true
end

action:aid(35015)
action:register()
