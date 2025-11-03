-- Script de Concessão de Acesso à Quest 2 --

function onUse(cid, item, fromPosition, target, toPosition)
    local config = {
        msgAlreadyGotAccess = "Voce ja tem acesso a Quest 2!",
        msgAccessGranted = "Voce agora tem acesso a Quest 2!"
    }

    -- Verifique se o jogador já tem a storage configurada
    if getPlayerStorageValue(cid, 34935) == 1 then
        -- Se já tiver, avise o jogador
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, config.msgAlreadyGotAccess)
        return true
    end

    -- Se o jogador não tiver o acesso, conceda o acesso à Quest 2
    setPlayerStorageValue(cid, 34935, 1)  -- Armazena que o jogador tem acesso à Quest 2
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, config.msgAccessGranted)

    -- Efeito visual (opcional)
    doSendMagicEffect(getThingPos(cid), CONST_ME_MAGIC_BLUE)
    
    return true
end