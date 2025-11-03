local function getTops()
    local tops = {}
    local query = db.storeQuery("SELECT `name` FROM `players` WHERE group_id < '2' ORDER BY `level` DESC LIMIT 2;")
    if query then
        local index = 0
        repeat
            local name = result.getDataString(query, "name")
            tops[index + 1] = name
            index = index + 1
        until not result.next(query)
        result.free(query)
    else
        print("Erro ao buscar o ranking de jogadores.")
    end
    return tops
end

local qry = db.query or db.executeQuery
local gp = function(kills)
    for i, v in pairs(patente) do
        if kills >= v[1] and kills < v[2] then
            return v[3]
        end
    end
end

-- Funções de serialização e desserialização
local function tableSerialize(tbl)
    local serialized = "{"
    for key, value in pairs(tbl) do
        if type(value) == "table" then
            value = tableSerialize(value)
        else
            value = string.format("%q", tostring(value))
        end
        serialized = serialized .. string.format("[%q]=%s,", tostring(key), value)
    end
    return serialized .. "}"
end

local function tableDeserialize(str)
    local func = loadstring("return " .. str)
    if func then
        return func()
    else
        return nil
    end
end

function onThink(interval, lastExecution, thinkInterval)
    local tops = getTops()
    if type(tops) == "table" then
        -- Serializar a tabela para armazená-la globalmente
        local serializedTops = tableSerialize(tops)
        setGlobalStorageValue(722351, serializedTops)
    end

    local rank, relate = {}, {}
    local query = db.storeQuery("SELECT `player_id`, `value` FROM `player_storage` WHERE `key` = 722500 AND `value` > 0 ORDER BY `value` DESC")
    if query then
        qry("DELETE FROM top_killers")
        repeat
            local playerId = result.getDataInt(query, "player_id")
            local value = result.getDataInt(query, "value")
            relate[playerId] = value
            table.insert(rank, value)
        until not result.next(query)
        result.free(query)

        table.sort(rank, function(a, b) return a > b end) -- Ordena em ordem decrescente

        local j = 1
        local comp = math.max(#rank - 30, 1)
        for i = #rank, comp, -1 do
            local guid = 0
            for playerId, kills in pairs(relate) do
                if kills == rank[i] then
                    guid = playerId
                    relate[playerId] = 0
                    break
                end
            end
            if guid > 0 then
                qry('INSERT INTO top_killers (player_id, kills, patente) VALUES (' .. guid .. ', ' .. rank[i] .. ', "' .. gp(rank[i]) .. '")')
                j = j + 1
            end
        end
    else
        print("Erro ao buscar dados de `player_storage`.")
    end

    return true
end