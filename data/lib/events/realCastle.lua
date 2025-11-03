realCastle = {
    open_storage = 100005,
    guild_storage = 100006,
    dateStorages = {100007, 100008, 100009},
    frompos = {x = 424, y = 1368, z = 7},
    topos = {x = 492, y = 1439, z = 7},
    storages = { -- só modifique os storages se necessário
        accessTime = 100010,
        running = 100013
    }
}

-- Função countTable para contar elementos na tabela
function countTable(t)
    local count = 0
    for _ in pairs(t) do
        count = count + 1
    end
    return count
end

-- Função para verificar se uma posição está dentro de uma área
local function isPositionInRange(pos, fromPos, toPos)
    return pos.x >= fromPos.x and pos.x <= toPos.x and
           pos.y >= fromPos.y and pos.y <= toPos.y and
           pos.z == fromPos.z and pos.z == toPos.z
end

function getPlayersInArea(frompos, topos)
    local players_ = {}
    for _, pid in pairs(Game.getPlayers()) do
        if isPositionInRange(pid:getPosition(), frompos, topos) then
            table.insert(players_, pid)
        end
    end
    return #players_ > 0 and players_ or false
end

function getTomorrowsDate()
    local info = {}
    local format = {"%d", "%m", "%y"}
    for i = 1, 3 do
        table.insert(info, tonumber(os.date(format[i], os.time() + 24 * 60 * 60)))
    end
    return info
end

local worldId = 0  -- Defina o ID do mundo, use 0 se houver apenas um mundo

realCastle.open = function()
    setGlobalStorageValue(realCastle.open_storage, 1)
    setGlobalStorageValue(realCastle.guild_storage, -1)
    setGlobalStorageValue(realCastle.storages.running, 1)
end

realCastle.close = function()
    setGlobalStorageValue(realCastle.open_storage, -1)
    local tomorrow = getTomorrowsDate()
    local tomorrowString = tomorrow[1].."/"..tomorrow[2].."/"..tomorrow[3]
    for i = 1, 3 do
        setGlobalStorageValue(realCastle.dateStorages[i], tomorrow[i])
    end
    local players = getPlayersInArea(realCastle.frompos, realCastle.topos)
    if players then
        for _, pid in pairs(players) do
            pid:teleportTo(getTownTemplePosition(1))  -- Corrigido para usar getTownTemplePosition(1)
            pid:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
        end
    end
    local guildId = getGlobalStorageValue(realCastle.guild_storage)
    local guildName = "Desconhecida"
    if guildId and guildId > 0 then
        local resultId = db.storeQuery("SELECT name FROM guilds WHERE id = " .. guildId)
        if resultId then
            guildName = result.getString(resultId, "name")
            result.free(resultId)
        end
    end
    if guildId == -1 then
        Game.broadcastMessage("[Real Castle] A batalha terminou e nenhuma guild conseguiu dominar o castelo!")
    else
        Game.broadcastMessage("[Real Castle] A batalha terminou e a guild vencedora foi "..guildName.."! Todos os jogadores dessa guild agora têm 30% a mais de experiência!")
    end
    local func = db.query or db.executeQuery
    func("DELETE FROM real_castle WHERE world_id = '"..worldId.."'")
    func("INSERT INTO real_castle (guild_name, guild_id, tomorrow, world_id) VALUES ('"..guildName.."', '"..guildId.."', '"..tomorrowString.."', '"..worldId.."')")
    setGlobalStorageValue(realCastle.storages.running, -1)
    saveServer()  -- Alterado para salvar o servidor corretamente com saveServer()
end

realCastle.broadcast = function(message)
    local players = getPlayersInArea(realCastle.frompos, realCastle.topos)
    if players then
        for _, pid in pairs(players) do
            pid:sendTextMessage(MESSAGE_STATUS_WARNING, message)
        end
    end
end

realCastle.domain = function(player)
    if not player or not player:isPlayer() then
        return
    end

    local guild = player:getGuild()
    if guild then
        local guild_id = guild:getId()
        setGlobalStorageValue(realCastle.guild_storage, guild_id)
        Game.broadcastMessage("[Real Castle] O jogador "..player:getName().." da guild "..guild:getName().." dominou o castelo! As outras guilds têm até às 22:00 para conseguir tirar o domínio deles, não desistam!")
    end
end

realCastle.isDominating = function(player)
    if not player or not player:isPlayer() then
        return false
    end

    local guild = player:getGuild()
    if not guild then
        return false
    end

    local guild_id = guild:getId()
    return guild_id == getGlobalStorageValue(realCastle.guild_storage)
end

realCastle.isOpen = function()
    return getGlobalStorageValue(realCastle.open_storage) == 1
end

realCastle.isRunning = function()
    return getGlobalStorageValue(realCastle.storages.running) ~= -1
end