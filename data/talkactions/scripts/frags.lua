local exhaustion = {}
local useFragHandler = true -- Substitua por sua configuração real
local advancedFragList = true -- Substitua por sua configuração real

function onSay(cid, words, param, channel)
    -- Verifica se o jogador está em cooldown
    if exhaustion[cid] and os.time() < exhaustion[cid] then
        return false
    end

    -- Define o tempo de cooldown
    exhaustion[cid] = os.time() + 10  -- 10 segundos de cooldown

    -- Verifica se o sistema de frag está habilitado
    if not useFragHandler then
        return false
    end

    local time = os.time()
    local times = {today = (time - 86400), week = (time - (7 * 86400))}

    local contents = {day = {}, week = {}, month = {}}
    local query = string.format("SELECT `pd`.`date`, `pd`.`level`, `p`.`name` FROM `player_killers` pk LEFT JOIN `killers` k ON `pk`.`kill_id` = `k`.`id` LEFT JOIN `player_deaths` pd ON `k`.`death_id` = `pd`.`id` LEFT JOIN `players` p ON `pd`.`player_id` = `p`.`id` WHERE `pk`.`player_id` = %d AND `k`.`unjustified` = 1 AND `k`.`war` = 0 AND `pd`.`date` >= %d ORDER BY `pd`.`date` DESC", getPlayerGUID(cid), time - (30 * 86400))

    local result = db.query(query)
    if result then
        for _, row in ipairs(result) do
            local content = {
                name = row.name,
                level = row.level,
                date = row.date
            }
            if content.date > times.today then
                table.insert(contents.day, content)
            elseif content.date > times.week then
                table.insert(contents.week, content)
            else
                table.insert(contents.month, content)
            end
        end
        db.free(result) -- Libera o resultado
    end

    local size = {
        day = #contents.day,
        week = #contents.week,
        month = #contents.month
    }

    if advancedFragList then
        local resultMessage = "Frags gained today: " .. size.day .. "."
        if size.day > 0 then
            for _, content in ipairs(contents.day) do
                resultMessage = resultMessage .. "\n* " .. os.date("%d %B %Y %X at ", content.date) .. content.name .. " on level " .. content.level
            end
            resultMessage = resultMessage .. "\n"
        end

        resultMessage = resultMessage .. "\nFrags gained this week: " .. (size.day + size.week) .. "."
        if size.week > 0 then
            for _, content in ipairs(contents.week) do
                resultMessage = resultMessage .. "\n* " .. os.date("%d %B %Y %X at ", content.date) .. content.name .. " on level " .. content.level
            end
            resultMessage = resultMessage .. "\n"
        end

        resultMessage = resultMessage .. "\nFrags gained this month: " .. (size.day + size.week + size.month) .. "."
        if size.month > 0 then
            for _, content in ipairs(contents.month) do
                resultMessage = resultMessage .. "\n* " .. os.date("%d %B %Y %X at ", content.date) .. content.name .. " on level " .. content.level
            end
            resultMessage = resultMessage .. "\n"
        end

        -- Removendo a verificação de skullEnd
        local skullType = getCreatureSkullType(cid)
        if skullType > 0 then
            resultMessage = resultMessage .. "\nYou have a " .. (skullType == SKULL_RED and "red" or "black") .. " skull."
        end

        doPlayerPopupFYI(cid, resultMessage)
    else
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You currently have " .. size.day .. " frags today, " .. (size.day + size.week) .. " this week and " .. (size.day + size.week + size.month) .. " this month.")
        if size.day > 0 then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Last frag at " .. os.date("%d %B %Y %X", contents.day[1].date) .. " on level " .. contents.day[1].level .. " (" .. contents.day[1].name .. ").")
        end

        -- Removendo a verificação de skullEnd
        local skullType = getCreatureSkullType(cid)
        if skullType > 0 then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You have a " .. (skullType == SKULL_RED and "red" or "black") .. " skull.")
        end
    end

    return true
end