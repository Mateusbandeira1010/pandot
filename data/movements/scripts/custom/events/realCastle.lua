function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
    local eventArea = {from = {x = 2141, y = 524, z = 6}, to = {x = 2294, y = 612, z = 6}} -- Área do evento

    -- Função auxiliar para verificar se o jogador está na área
    local function isPlayerInRange(pos, area)
        return pos.x >= area.from.x and pos.x <= area.to.x and
               pos.y >= area.from.y and pos.y <= area.to.y and
               pos.z == area.from.z
    end

    if item.actionid == 61465 then
        if not isPlayer(cid) then 
            return true 
        end

        local playerIp = getPlayerIp(cid) -- IP do jogador atual para comparação

        -- Definindo uma posição de fallback caso `fromPosition` esteja `nil`
        local safePosition = fromPosition or getTownTemplePosition(getPlayerTown(cid)) -- posição segura para o teleport

        for _, pid in ipairs(getPlayersOnline()) do
            if isPlayer(pid) then
                -- Verifica se é o mesmo IP na área do evento (evita múltiplos personagens por IP)
                if (cid ~= pid) and (playerIp == getPlayerIp(pid)) and isPlayerInRange(getCreaturePosition(pid), eventArea) then
                    doTeleportThing(cid, safePosition, false)
                    doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, "[ANTI-MC] Não é permitido entrar com 2 personagens no mesmo IP!")
                    return true
                end
            end
        end

        -- Garante que realCastle.isOpen() não seja nil e que seja um booleano
        if realCastle.isOpen() == true then
            if (getPlayerGuildId(cid) or 0) > 0 then
                if getPlayerLevel(cid) >= 180 then
                    doSendMagicEffect(getCreaturePosition(cid), CONST_ME_MAGIC_BLUE)
                    setPlayerStorageValue(cid, 730003, 1)
                else
                    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Somente jogadores de nível 180+ podem tentar dominar o castelo.")
                    doTeleportThing(cid, safePosition)
                    doSendMagicEffect(safePosition, CONST_ME_POFF)
                    return true
                end
            else
                doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Somente jogadores com guild podem tentar dominar o castelo.")
                doTeleportThing(cid, safePosition)
                doSendMagicEffect(safePosition, CONST_ME_POFF)
                return true
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "O castelo não está aberto para invasões.")
            doTeleportThing(cid, safePosition)
            doSendMagicEffect(safePosition, CONST_ME_POFF)
            return true
        end
    end

    return true
end
