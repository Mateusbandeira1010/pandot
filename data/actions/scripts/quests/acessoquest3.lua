function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local storage = 5001
    if player:getStorageValue(storage) == 1 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce ja completou essa quest!")
        return true
    end

    player:setStorageValue(storage, 1)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Parabens! Voce agora tem acesso a passagem para quest set 3.")
    item:remove(1) -- Remove o item clicado, opcional
    return true
end