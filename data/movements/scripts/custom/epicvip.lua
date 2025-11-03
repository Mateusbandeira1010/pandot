function onStepIn(cid, item, position, fromPosition)


local config = {

msgDenied = "Você não é VIP DONATE para ser VIP DONATE fale com o ADM do OTserver que ira mandar os dados da conta para depositar !",

msgWelcome = "Sejá bem-vindo a área VIP DONATE!"
}

local pos = {x = 1033, y = 1026, z = 7}

if getPlayerStorageValue(cid, 23510) - os.time() <= 0 then

doTeleportThing(cid, pos)

doPlayerPopupFYI(cid, config.msgDenied)

doSendMagicEffect(getThingPos(cid), CONST_ME_MAGIC_BLUE)
return TRUE
end

doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, config.msgWelcome)
return TRUE
end