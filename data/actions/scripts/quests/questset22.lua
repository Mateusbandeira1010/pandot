local quests = {
    [1] = {itemId = 55702, questName = "quest helmet 2", storage = 8001, actionId = 2001},
    [2] = {itemId = 55701, questName = "quest helmet 2", storage = 8002, actionId = 2002},
    [3] = {itemId = 55700, questName = "quest leags 2", storage = 8003, actionId = 2003},
    [4] = {itemId = 55703, questName = "quest bota 2", storage = 8004, actionId = 2004},
    [5] = {itemId = 21252, questName = "quest ring 2", storage = 8005, actionId = 2005},
    [6] = {itemId = 10218, questName = "quest amuleto 2", storage = 8006, actionId = 2006},
    [7] = {itemId = 34281, questName = "quest backpack 2", storage = 8007, actionId = 2007},
    [8] = {itemId = 34332, questName = "quest coursed 2", storage = 8008, actionId = 2008},
    [9] = {itemId = 2160, questName = "acesso para proxima", storage = 8009, actionId = 2009},
    [10] = {itemId = 2160, questName = "quest armas 2", storage = 8010, actionId = 2010},
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    local playerId = getPlayerGUID(cid)
    local actionId = item.actionid  -- Ação do baú (Action ID)

    -- Procura na tabela qual quest corresponde ao actionId
    for questIndex, quest in pairs(quests) do
        if actionId == quest.actionId then
            -- Verifica se o jogador completou a quest anterior
            if questIndex > 1 then
                local previousQuest = questIndex - 1
                if getPlayerStorageValue(cid, quests[previousQuest].storage) ~= 1 then
                    -- Se não completou a quest anterior, retorna à posição anterior
                    local returnPosition = getCreaturePosition(cid)
                    doTeleportThing(cid, returnPosition)
                    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Você precisa completar a " .. quests[previousQuest].questName .. " antes de pegar esta.")
                    return true
                end
            end

            -- Verifica se o jogador já completou esta quest
            if getPlayerStorageValue(cid, quest.storage) == 1 then
                doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Voce ja completou esta quest.")
                return true
            end

            -- Dá o item e marca a quest como concluída
            doPlayerAddItem(cid, quest.itemId, 1)
            setPlayerStorageValue(cid, quest.storage, 1)

            -- Mensagem de sucesso
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Voce completou a " .. quest.questName .. " e recebeu um " .. getItemNameById(quest.itemId) .. ".")

            -- Se for a última quest, avisa que todas foram completadas
            if questIndex == 10 then
                doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Voce completou todas as quests! Parabens!")
            end
            return true
        end
    end

    -- Caso o actionId não corresponda a nenhum baú da lista
    return false
end