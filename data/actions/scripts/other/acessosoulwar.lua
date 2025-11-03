local config = {
    itemId = 56721, -- ID do item que será usado
    accessStorage = 50671, -- Storage que marca o acesso liberado
    accessValue = 1, -- Valor a ser salvo no storage
    successMessage = "Voce agora tem acesso a Soulwar!", -- Mensagem de sucesso
    errorMessage = "Nada aconteceu.", -- Mensagem caso algo dê errado
    itemConsumed = true -- Define se o item será consumido (true) ou não (false)
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    -- Verifica se o jogador já possui acesso
    if player:getStorageValue(config.accessStorage) >= config.accessValue then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce Ja Possui Acesso a Soulwar.")
        return true
    end

    -- Dá o acesso ao jogador
    player:setStorageValue(config.accessStorage, config.accessValue)
    player:sendTextMessage(MESSAGE_INFO_DESCR, config.successMessage)

    -- Remove o item, se necessário
    if config.itemConsumed then
        item:remove(1)
    end

    return true
end