local action = Action()

function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local outfitId = 1710

    if player:hasOutfit(outfitId, 3) then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Você já possui este addon completo.")
        return true
    end

    player:addOutfitAddon(outfitId, 3) -- Adiciona os dois addons (full)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Parabéns! Você recebeu o addon completo da Lokytipe.")

    return true
end

action:aid(32395)
action:register()