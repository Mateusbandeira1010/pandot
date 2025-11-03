function onStepIn(cid, item, position, fromPosition)
    local guildId = getPlayerGuildId(cid) -- Armazena o ID da guilda em uma variável

    if guildId and type(guildId) == "number" and guildId > 0 then
        doPlayerSendTextMessage(cid, 27, "Você entrou, sua guild é a " .. getPlayerGuildName(cid) .. ".")
        return true
    else
        doPlayerSendTextMessage(cid, 27, "Você não possui guild, portanto não pode entrar no Castle24Horas.")
        doTeleportThing(cid, fromPosition)
        return false
    end
end