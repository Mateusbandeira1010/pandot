function onLogin(cid)
    registerCreatureEvent(cid, "fraglook")
    registerCreatureEvent(cid, "playerFrag")
    
    local storageKey = 722380
    local defaultVocationID = getPlayerVocation(cid) -- Define a vocação padrão se necessário

    if getPlayerStorageValue(cid, storageKey) == -1 then
        setPlayerStorageValue(cid, storageKey, defaultVocationID)
    end

    return true
end

local vocs = {
    [9] = "Elder Druid",
    [10] = "Druid",
    [11] = "Royal Paladin",
    [12] = "Elite Knight",
    [13] = "Sorcerer",
    [14] = "Master Sorcerer"
}

-- Função para pegar as mortes e kills de um jogador
function getDeathsAndKills(cid, killType) 
    local tableName = (killType == "kill") and "player_killers" or "player_deaths"

    -- Consulta no banco de dados
    local query = db.getResult("SELECT `player_id` FROM " .. tableName .. " WHERE `player_id` = " .. getPlayerGUID(cid))
    local count = 0
    if query:getID() ~= -1 then 
        repeat
            count = count + 1
        until not query:next()
        query:free()
    end
    return count
end

function onLook(cid, thing, position, lookDistance)
    if isPlayer(thing.uid) then
        -- Impede que jogadores com acesso maior que 3 vejam detalhes
        if getPlayerAccess(cid) > 3 then
            return true
        end

        -- Determina o pronome baseado no sexo do jogador
        local artigo = getPlayerSex(thing.uid) == 0 and "Ela" or "Ele"
        
        -- Obtém a vocação do jogador
        local storageValue = getPlayerStorageValue(thing.uid, 722380)
        local voc = (storageValue ~= -1 and vocs[storageValue]) or getPlayerVocationName(thing.uid)
        
        -- Mensagem de detalhes adicionais
        local str = ""
        
        -- Verifica se o jogador está em uma guilda
        if getPlayerGuildId(thing.uid) > 0 then
            local guildNick = getPlayerGuildNick(thing.uid) ~= "" and " ("..getPlayerGuildNick(thing.uid)..")" or ""
            local guildRank = getPlayerGuildRank(thing.uid)
            local guildName = getPlayerGuildName(thing.uid)
            if thing.uid ~= cid then
                str = " "..artigo.." é "..guildRank.." da guild "..guildName..guildNick.."."
            else
                str = " Você é "..guildRank.." da guild "..guildName..guildNick.."."
            end
        end

        -- Envia a mensagem para o jogador
        if thing.uid ~= cid then
            local kills = getDeathsAndKills(thing.uid, "kill")
            local deaths = getDeathsAndKills(thing.uid, "death")
            doPlayerSendTextMessage(cid, 25, "Você vê "..getCreatureName(thing.uid).." (Level "..getPlayerLevel(thing.uid).."). "..artigo.." é "..voc..".\nTem o ping ["..ping.CheckPing(thing.uid).."]."..str.."\n"..artigo.." matou ["..kills.."] players e morreu ["..deaths.."] vezes. Sua patente é {"..killua.getPatente(thing.uid).." - "..killua.getKills(thing.uid).." kills}.")
        else
            local kills = getDeathsAndKills(cid, "kill")
            local deaths = getDeathsAndKills(cid, "death")
            doPlayerSendTextMessage(cid, 25, "Você se vê. Você é "..voc..".\nSeu ping é ["..ping.CheckPing(cid).."].\nVocê matou ["..kills.."] players e morreu ["..deaths.."] vezes. Sua patente é {"..killua.getPatente(cid).." - "..killua.getKills(cid).." kills}.")
        end
        return false
    end
    
    return true
end