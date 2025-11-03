local config = {
    actionId = 42603,
    bossName = "the fear feaster",
    bossPosition = Position(1146, 1055, 8),
    bossArea = {
        fromPos = Position(1136, 1037, 8),
        toPos = Position(1156, 1060, 8),
        entrancePos = Position(1145, 1043, 8),
        exitPosition = Position(1147, 1016, 8)
    },
    participantsAllowAnyCount = true,
    participantsPos = {
        Position(1145, 1022, 8),
        Position(1146, 1022, 8),
        Position(1147, 1022, 8),
        Position(1148, 1022, 8),
        Position(1149, 1022, 8)
    },
    attempts = {
        level = 200,
        storage = 720023,
        seconds = 7200 -- 2h
    },
    createTeleportPos = Position(1154, 1048, 8),
    teleportToPosition = Position(1147, 1016, 8),
    teleportRemoveSeconds = 30,
    kickParticipantAfterSeconds = 30 * 15,
    leverIds = {9825, 9826}
}

local function getSpectators()
    if not config.centerPosition then
        config.diffX = math.ceil((config.bossArea.toPos.x - config.bossArea.fromPos.x) / 2)
        config.diffY = math.ceil((config.bossArea.toPos.y - config.bossArea.fromPos.y) / 2)
        config.centerPosition = config.bossArea.fromPos + Position(config.diffX, config.diffY, 0)
    end
    return Game.getSpectators(config.centerPosition, false, false, config.diffX, config.diffX, config.diffY, config.diffY)
end

local theFeardAction = Action()

function theFeardAction.onUse(player, item, fromPos, target, toPos, isHotkey)
    -- Verificar se o jogador está na posição específica
    if player:getPosition() ~= Position(1145, 1022, 8) then
        player:sendCancelMessage("Voce precisa estar na posicao exata para usar a alavanca.")
        return true
    end

    local participants = {}
    for index, pos in pairs(config.participantsPos) do
        local tile = Tile(pos)
        if not tile then error("[Warning - Tile not found]") end
        local participant = tile:getTopVisibleCreature(player)
        if participant and participant:isPlayer() then
            if index == 1 and participant ~= player then
                player:sendCancelMessage("Somente o primeiro participante pode puxar a alavanca.")
                return true
            end

            if participant:getStorageValue(config.attempts.storage) >= os.time() then
                player:sendCancelMessage(string.format("O jogador %s precisa esperar 2 horas antes de poder entrar novamente.", participant:getName()))
                return true
            elseif participant:getLevel() < config.attempts.level then
                player:sendCancelMessage(string.format("O jogador %s não possui o nível mínimo de %d.", participant:getName(), config.attempts.level))
                return true
            end
            participants[#participants + 1] = participant
        end
    end

    local spectators = getSpectators()
    for _, spectator in pairs(spectators) do
        if spectator:isPlayer() then
            player:sendCancelMessage("No momento, a sala está ocupada. Tente novamente mais tarde.")
            return true
        end
    end

    for _, spectator in pairs(spectators) do spectator:remove() end
    local boss = Game.createMonster(config.bossName, config.bossPosition)
    if not boss then error(Game.getReturnMessage(RETURNVALUE_NOTENOUGHROOM)) end
    boss:registerEvent("theFearSystemDeath")
    for index, participant in pairs(participants) do
        config.participantsPos[index]:sendMagicEffect(CONST_ME_POFF)
        participant:teleportTo(config.bossArea.entrancePos, false)
        config.bossArea.entrancePos:sendMagicEffect(CONST_ME_TELEPORT)
        participant:setStorageValue(config.attempts.storage, os.time() + config.attempts.seconds)
    end

    config.kickEventId = addEvent(function()
        for _, spectator in pairs(getSpectators()) do
            if spectator:isPlayer() then
                spectator:getPosition():sendMagicEffect(CONST_ME_POFF)
                spectator:teleportTo(config.bossArea.exitPosition, false)
                config.bossArea.exitPosition:sendMagicEffect(CONST_ME_TELEPORT)
                spectator:sendTextMessage(MESSAGE_INFO_DESCR, "O tempo acabou e você não conseguiu derrotar o chefe.")
            else
                spectator:remove()
            end
        end
    end, config.kickParticipantAfterSeconds * 1000)

    item:transform(item:getId() == config.leverIds[1] and config.leverIds[2] or config.leverIds[1])
    return true
end

theFeardAction:aid(config.actionId)
theFeardAction:register()

local creatureEvent = CreatureEvent("theFearSystemDeath")

function creatureEvent.onDeath()
    stopEvent(config.kickEventId)
    local teleport = Game.createItem(1387, 1, config.createTeleportPos)
    if teleport then
        teleport:setDestination(config.teleportToPosition)
        addEvent(function()
            local tile = Tile(config.createTeleportPos)
            if tile then
                local teleport = tile:getItemById(1387)
                if teleport then
                    teleport:remove()
                    config.teleportToPosition:sendMagicEffect(CONST_ME_POFF)
                end
            end

            for _, spectator in pairs(getSpectators()) do
                if spectator:isPlayer() then
                    spectator:getPosition():sendMagicEffect(CONST_ME_POFF)
                    spectator:teleportTo(config.teleportToPosition, false)
                    config.teleportToPosition:sendMagicEffect(CONST_ME_TELEPORT)
                end
            end
        end, config.teleportRemoveSeconds * 1000)
    end
    return true
end

creatureEvent:register()
