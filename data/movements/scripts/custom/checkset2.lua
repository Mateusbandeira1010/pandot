-- Script Vip System 1.0 --
function onStepIn(cid, item, position, fromPosition)

    local config = {
        msgDenied = "Você não fez a quest do set 1 completo, por isso não pode entrar na Quest Set 2!",
        msgWelcome = "Seja bem-vindo à área da Quest Set 2!"
    }

    -- Verifique se o jogador tem a storage com o valor 1 (significando que fez a Quest 1)
    if getPlayerStorageValue(cid, 34935) ~= 1 then
        -- Se não tiver, teletransporta o jogador para a posição anterior e envia uma mensagem
        doTeleportThing(cid, fromPosition, true)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, config.msgDenied)
        doSendMagicEffect(getThingPos(cid), CONST_ME_MAGIC_BLUE)
        return true
    end

    -- Se o jogador tiver a storage igual a 1, ele pode passar
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, config.msgWelcome)
    return true
end