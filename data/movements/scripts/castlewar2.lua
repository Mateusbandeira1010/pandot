function onStepIn(cid, item, position, fromPosition)
    local status, err = pcall(function()
        local castle_one_name = "Castle24Hrs"
        local storages = {154154, 54321, 123123}
        
        local sto_ativ = getGlobalStorageValue(storages[2])
        position = getCreaturePosition(cid)

        -- Verifica se o jogador tem guilda
        if isPlayerInGuild(cid) then
            if sto_ativ == 1 or sto_ativ == -1 then
                local guildname = getPlayerGuildName(cid)
                local guild = getPlayerGuildId(cid)
                local guild_sto = getGlobalStorageValue(storages[3])

                if guild ~= guild_sto then
                    -- Certifica-se de que `guildname` é válido antes de usar
                    if guildname and type(guildname) == "string" then
                        doBroadcastMessage("Aviso aos atuais donos do ["..castle_one_name.."], o Jogador ["..getCreatureName(cid).."] da guild [\""..guildname.."\"] está invadindo o castelo.", MESSAGE_STATUS_WARNING)
                    else
                        doSilentPlayerMessage(cid, "Erro ao obter o nome da guild.")
                    end
                else
                    doSilentPlayerMessage(cid, "Avance Guerreiro, vá defender seu castle!!!")
                end
            else
                doSilentPlayerMessage(cid, "Avance Guerreiro, vá defender seu castle!!!")
            end
        else
            doSilentPlayerMessage(cid, "Você não faz parte de uma guilda. Você não pode entrar.")
        end
    end)

    if not status then
        -- Evita que mensagens de erro de Lua apareçam no console
        return false
    end

    return true
end

-- Função para verificar se o jogador está em uma guilda
function isPlayerInGuild(cid)
    local guildname = getPlayerGuildName(cid)
    return guildname and guildname ~= "" -- Retorna true se o jogador tiver uma guilda
end

-- Função silenciosa para enviar mensagens ao jogador
function doSilentPlayerMessage(cid, message)
    pcall(function()
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, message)
    end)
end