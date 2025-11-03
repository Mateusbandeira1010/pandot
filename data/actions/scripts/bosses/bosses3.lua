local config = {
    ActionUniqueid = 2021,
    AlavancaItemIdFROM = 1946,
    AlavancaItemIdTO = 1945,
    requiredQuestLevel = 8,
    
    playerPositions = {
        {x = 1193, y = 1003, z = 7, stackpos = 253},
        {x = 1193, y = 1004, z = 7, stackpos = 253},
        {x = 1193, y = 1005, z = 7, stackpos = 253},
        {x = 1193, y = 1006, z = 7, stackpos = 253},
        {x = 1193, y = 1007, z = 7, stackpos = 253}
    },
    
    newPlayerPositions = {
        {x = 1453, y = 1011, z = 7},
        {x = 1453, y = 1011, z = 7},
        {x = 1453, y = 1011, z = 7},
        {x = 1453, y = 1011, z = 7},
        {x = 1453, y = 1011, z = 7}
    },
    
    bossSummonArea = {
        from = {x = 1453, y = 993, z = 7},
        to = {x = 1452, y = 993, z = 7}
    },
    
    bossClearArea = {
        from = {x = 1453, y = 993, z = 7},
        to = {x = 1452, y = 993, z = 7}
    },
    
    teleportTrashPosition = {x = 33193, y = 31689, z = 15}, -- Não mexer
    teleportTimePosition = {x = 1193, y = 1011, z = 7},        -- Posição para teletransporte após o tempo expirar = templo ou local dos bosses
    
    checkStartPosition = {x = 1193, y = 1003, z = 7, stackpos = 253}, -- Posição frente da alavanca
    checkEndPosition = {x = 1193, y = 1007, z = 7, stackpos = 253},   -- Ultimo piso de check 5 players
    
    monsterName = "Neutral deepling warrior",                           -- Nome do monstro a ser invocado
    leverCooldownHours = 24,                                  -- Tempo em horas pra poder puxar a alavanca novamente
    leverCooldownStorage = 523356,                            -- Storage para o tempo do último clique
    bossFightTimeLimit = 600,                                 -- Tempo limite em segundos (1 minuto) dentro da area. exemplo 60 + 60 = 120 no caso = 2 minutos
    teleportDelaySeconds = 3                                  -- Tempo em segundos para o teletransporte após matar o boss
}

local function formatRemainingTime(seconds)
    local hours = math.floor(seconds / 3600)
    local minutes = math.floor((seconds % 3600) / 60)
    local remainingSeconds = math.floor(seconds % 60)
    return string.format("%d horas, %d minutos e %d segundos", hours, minutes, remainingSeconds)
end

local function areAllQuestsNotStarted(players)
    for _, player in ipairs(players) do
        if getPlayerStorageValue(player.uid, config.ActionUniqueid) ~= -1 then
            return false
        end
    end
    return true
end

local function getRandomPosition(area)
    local x = math.random(area.from.x, area.to.x)
    local y = math.random(area.from.y, area.to.y)
    return {x = x, y = y, z = area.from.z}
end

function getCreaturesInArea(posi, posf)
    local creatures = {}
    for x = posi.x, posf.x do
        for y = posi.y, posf.y do
            local pos = {x = x, y = y, z = posi.z, stackpos = 253}
            local creature = getTopCreature(pos).uid
            if isCreature(creature) then
                table.insert(creatures, creature)
            end
        end
    end
    return creatures
end

local function teleportPlayersAfterDelay(players, position, delay, skipIfOutsideArea)
    addEvent(function()
        for _, player in ipairs(players) do
            if isCreature(player) then
                local playerPos = getCreaturePosition(player)
                if not skipIfOutsideArea or isInRange(playerPos, config.bossClearArea.from, config.bossClearArea.to) then
                    doTeleportThing(player, position)
                    doSendMagicEffect(position, 10)
                end
            end
        end
    end, delay * 1000)
end


local function checkBossDefeatedAndTeleport(players, boss)
    addEvent(function()
        local isBossDefeated = not isCreature(boss)

        if isBossDefeated then
            teleportPlayersAfterDelay(players, config.teleportTimePosition, config.teleportDelaySeconds)
        else
            checkBossDefeatedAndTeleport(players, boss)
        end
    end, 5000)
end

function onUse(cid, item, frompos, item2, topos)
    if item.uid == config.ActionUniqueid then
        local currentTime = os.time()

        local playerPos = getCreaturePosition(cid)
        if playerPos.x ~= config.checkStartPosition.x or playerPos.y ~= config.checkStartPosition.y or playerPos.z ~= config.checkStartPosition.z then
            doPlayerSendCancel(cid, "Você precisa estar na posição correta para acionar a alavanca.")
            return true
        end

        local creaturesInArea = getCreaturesInArea(config.bossClearArea.from, config.bossClearArea.to)
        for _, creature in ipairs(creaturesInArea) do
            if isPlayer(creature) then
                doPlayerSendCancel(cid, "Ainda há jogadores na área do chefe. Aguarde até que a área esteja vazia.")
                return true
            end
        end

        if item.itemid == config.AlavancaItemIdFROM then
            local lastLeverClick = getPlayerStorageValue(cid, config.leverCooldownStorage) or 0

            if currentTime - lastLeverClick >= config.leverCooldownHours * 3600 then
                local players = {}
                for _, pos in ipairs(config.playerPositions) do
                    local player = getThingfromPos(pos)
                    if isPlayer(player.uid) then
                        table.insert(players, player.uid)
                    end
                end

                local playerCount = #players
                if (config.requireFivePlayers and playerCount < 5) or (not config.requireFivePlayers and playerCount < 1) then
                    doPlayerSendCancel(cid, "É necessário " .. (config.requireFivePlayers and "5 jogadores" or "pelo menos 1 jogador") .. " na área para acionar a alavanca.")
                    return true
                end

                local creatures = getCreaturesInArea(config.bossClearArea.from, config.bossClearArea.to)
                for _, creature in ipairs(creatures) do
                    if isMonster(creature) then
                        doRemoveCreature(creature)
                    end
                end

                local summonPosition = getRandomPosition(config.bossSummonArea)
                local boss = doSummonCreature(config.monsterName, summonPosition)
                for i, playerUid in ipairs(players) do
                    if playerUid then
                        doSendMagicEffect(config.playerPositions[i], 2)
                        doTeleportThing(playerUid, config.newPlayerPositions[i])
                        doSendMagicEffect(config.newPlayerPositions[i], 10)
                        setPlayerStorageValue(playerUid, config.leverCooldownStorage, currentTime)
                    end
                end

                checkBossDefeatedAndTeleport(players, boss)
                
                doTransformItem(item.uid, config.AlavancaItemIdTO)

                addEvent(function()
                    if isCreature(boss) then
                        doRemoveCreature(boss)
                    end
                    teleportPlayersAfterDelay(players, config.teleportTimePosition, config.teleportDelaySeconds, true)
                end, config.bossFightTimeLimit * 1000)

            else
                local remainingCooldownSeconds = config.leverCooldownHours * 3600 - (currentTime - lastLeverClick)
                local remainingTimeFormatted = formatRemainingTime(remainingCooldownSeconds)
                doPlayerSendCancel(cid, "A alavanca está em cooldown. Por favor, espere mais " .. remainingTimeFormatted .. ".")
            end

        elseif item.itemid == config.AlavancaItemIdTO then
            local checking = {x = config.checkStartPosition.x, y = config.checkStartPosition.y, z = config.checkStartPosition.z, stackpos = config.checkStartPosition.stackpos}
            local ending = config.checkEndPosition
            local players = 0
            local totalmonsters = 0
            local monster = {}

            if players == 0 then
                local trash = config.teleportTrashPosition
                for i = 1, totalmonsters do
                    doTeleportThing(monster[i], trash)
                end
                doTransformItem(item.uid, config.AlavancaItemIdFROM)
            end
        end
    end
    return true
end
