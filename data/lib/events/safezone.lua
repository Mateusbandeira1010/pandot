SAFEZONE = {
    teleportTimeClose = 5, -- Tempo para o teleporte fechar
    eventTimeTotal = 30, -- Tempo total do evento
    positionTeleportOpen = Position(1127, 980, 7), -- Posição do teleporte de entrada
    positionEnterEvent = Position(310, 450, 7), -- Posição de entrada no evento
    storage = 12149, -- Armazenamento de evento
    actionId = 6412, -- ID da ação para o teleporte
    protectionTileId = {9562, 9563, 9564, 9565}, -- IDs dos tiles de proteção
    levelMin = 150, -- Nível mínimo para participar
    minPlayers = 1, -- Número mínimo de jogadores
    maxPlayers = 50, -- Número máximo de jogadores
    reward = {9020, 5}, -- Recompensa (item e quantidade)
    players = {}, -- Tabela de jogadores
    days = {
        ["Sunday"] = {"20:00"},
        ["Monday"] = {"20:00"},
        ["Tuesday"] = {"15:49"},
        ["Wednesday"] = {"20:00"},
        ["Thursday"] = {"20:00"},
        ["Friday"] = {"20:00"},
        ["Saturday"] = {"20:00"},
    },
    messages = {
        prefix = "[SafeZone] ",
        messageStart = "The event will start now with %d participants! Good luck!",
        messageNoStart = "The event was not started due to lack of participants!",
        messageTime = "The event was finished for exceeding the time limit!",
        messageOpen = "The event has been opened, you have %d minutes to enter the event portal located in the temple!",
        messageWait = "The teleport to the event is open, you have %d minute(s) to enter!",
        messageFinish = "The event has finished and the winner was %s! Congratulations!",
        messageWinner = "You won %d %s as a prize for the first place!",
    },
    lifeColor = {
        [1] = 94, -- Vermelho
        [2] = 77, -- Laranja
        [3] = 79 -- Amarelo
    },
    positionEvent = {firstTile = {x = 302, y = 444, z = 7}, tilesX = 16, tilesY = 12} --  
}

function SAFEZONE:teleportCheck()
    local tile = Tile(SAFEZONE.positionTeleportOpen)
    if tile then
        local item = tile:getItemById(1387)
        if item then
            item:remove()

            local totalPlayers = SAFEZONE:totalPlayers()
            if totalPlayers >= SAFEZONE.minPlayers then
                Game.broadcastMessage(SAFEZONE.messages.prefix .. SAFEZONE.messages.messageStart:format(totalPlayers), MESSAGE_STATUS_WARNING)
                SAFEZONE:createProtectionTiles()
                addEvent(function()
                    if totalPlayers > 0 then
                        Game.broadcastMessage(SAFEZONE.messages.prefix .. SAFEZONE.messages.messageTime, MESSAGE_STATUS_WARNING)
                        SAFEZONE:removePlayers()
                    end
                end, SAFEZONE.eventTimeTotal * 60 * 1000)
            else
                Game.broadcastMessage(SAFEZONE.messages.prefix .. SAFEZONE.messages.messageNoStart, MESSAGE_STATUS_WARNING)
                SAFEZONE:removePlayers()
            end
        else
            Game.broadcastMessage(SAFEZONE.messages.prefix .. SAFEZONE.messages.messageOpen:format(SAFEZONE.teleportTimeClose), MESSAGE_STATUS_WARNING)
            addEvent(Game.broadcastMessage, (SAFEZONE.teleportTimeClose - 3) * 60 * 1000, SAFEZONE.messages.prefix .. (SAFEZONE.messages.messageWait):format(SAFEZONE.teleportTimeClose - 2))
            addEvent(Game.broadcastMessage, (SAFEZONE.teleportTimeClose - 1) * 60 * 1000, SAFEZONE.messages.prefix .. (SAFEZONE.messages.messageWait):format(SAFEZONE.teleportTimeClose - 4))
            
            local teleport = Game.createItem(1387, 1, SAFEZONE.positionTeleportOpen)
            if teleport then
                teleport:setActionId(SAFEZONE.actionId)
            end
            addEvent(function()
                SAFEZONE:teleportCheck()
            end, SAFEZONE.teleportTimeClose * 60000)
        end
    end
end

function SAFEZONE:removePlayers()
    for a in pairs(SAFEZONE.players) do
        local player = Player(a)
        player:setStorageValue(SAFEZONE.storage, 0)
        player:setStorageValue(STORAGEVALUE_EVENTS, 0)
        player:teleportTo(player:getTown():getTemplePosition())
        player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
        SAFEZONE.players[player:getId()] = nil
    end
end

function SAFEZONE:insertPlayer(playerId)
    SAFEZONE.players[playerId] = {}
end

function SAFEZONE:removePlayer(playerId)
    SAFEZONE.players[playerId] = nil
end

function SAFEZONE:totalPlayers()
    local x = 0
    for a in pairs(SAFEZONE.players) do
        x = x + 1
    end
    return x
end

function SAFEZONE:totalProtectionTile()
    local totalPlayers = SAFEZONE:totalPlayers()
    if totalPlayers >= 10 then
        return totalPlayers - 3
    else
        return totalPlayers - 1
    end
end

function SAFEZONE:createProtectionTiles()
    local totalPlayers = SAFEZONE:totalPlayers()
    if SAFEZONE:totalPlayers() == 1 then
        for a in pairs(SAFEZONE.players) do
            local player = Player(a)
            if player:getStorageValue(SAFEZONE.storage) > 0 then
                player:setStorageValue(SAFEZONE.storage, 0)
                SAFEZONE.players[a] = nil
                player:setStorageValue(STORAGEVALUE_EVENTS, 0)
                player:teleportTo(player:getTown():getTemplePosition())
                player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)

                local itemType = ItemType(SAFEZONE.reward[1])
                if itemType:getId() ~= 0 then
                    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, SAFEZONE.messages.prefix .. SAFEZONE.messages.messageWinner:format(SAFEZONE.reward[2],itemType:getName()))
                    player:addItem(itemType:getId(), SAFEZONE.reward[2])
                end
                Game.broadcastMessage(SAFEZONE.messages.prefix .. SAFEZONE.messages.messageFinish:format(player:getName()), MESSAGE_STATUS_WARNING)
            end
        end

    elseif totalPlayers >= SAFEZONE.minPlayers then
        local createTiles, totalTiles = 0, SAFEZONE:totalProtectionTile()
        local tileX = SAFEZONE.positionEvent.firstTile.x
        local tileY = SAFEZONE.positionEvent.firstTile.y
        local tileZ = SAFEZONE.positionEvent.firstTile.z
        local tilesX = SAFEZONE.positionEvent.tilesX
        local tilesY = SAFEZONE.positionEvent.tilesY
        local protectionTileId = SAFEZONE.protectionTileId
        while createTiles < totalTiles do
            local randomX = math.random(tileX, tileX + tilesX)
            local randomY = math.random(tileY, tileY + tilesY)
            local newPosition = Position({x = randomX, y = randomY, z = tileZ})
            local tile = Tile(newPosition)
            if tile then
                local item1 = tile:getItemById(protectionTileId[1])
                local item2 = tile:getItemById(protectionTileId[2])
                local item3 = tile:getItemById(protectionTileId[3])
                local item4 = tile:getItemById(protectionTileId[4])
                if not item1 and not item2 and not item3 and not item4 then
                    local randomTile = math.random(protectionTileId[1], protectionTileId[4])
                    local tileProtection = Game.createItem(randomTile, 1, newPosition)
                    if tileProtection then
                        tileProtection:getPosition():sendMagicEffect(CONST_ME_ENERGYHIT)
                        addEvent(function()
                            SAFEZONE:deleteProtectionTiles(newPosition, randomTile)
                        end, 5000)
                        createTiles = createTiles + 1
                    end
                end
            end
        end
    end
end

function SAFEZONE:deleteProtectionTiles(position, tileId)
    local tile = Tile(position)
    if tile then
        local item = tile:getItemById(tileId)
        if item then
            item:getPosition():sendMagicEffect(CONST_ME_ENERGYAREA)
            item:remove()
        end
    end
end

function SAFEZONE:checkPlayersinProtectionTiles()
    for a in pairs(SAFEZONE.players) do
        local player = Player(a)
        local position = player:getPosition()
        if position then
            local tile = Tile(position)
            if tile then
                local item = tile:getItemById(SAFEZONE.protectionTileId[1])
                local item2 = tile:getItemById(SAFEZONE.protectionTileId[2])
                local item3 = tile:getItemById(SAFEZONE.protectionTileId[3])
                local item4 = tile:getItemById(SAFEZONE.protectionTileId[4])
                if not item and not item2 and not item3 and not item4 then
                    -- Se o jogador não estiver em um tile de proteção
                    player:teleportTo(player:getTown():getTemplePosition())
                    player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
                else
                    -- Adiciona vida ao jogador se ele estiver no tile de proteção
                    player:addHealth(20)  -- Exemplo de adicionar 20 pontos de vida
                end
            end
        end
    end
end
