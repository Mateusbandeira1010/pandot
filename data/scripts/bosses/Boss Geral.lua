local config = {
    actionId = 22539, 
    bossName = "Neutral deepling warrior",
    bossPosition = Position(1151, 869, 7), 
    bossArea = {
        fromPos = Position(1149, 864, 7), 
        toPos = Position(1163, 875, 7), 
        entrancePos = Position(1156, 869, 7), 
        exitPosition = Position(1189, 886, 3) 
    },
    participantsAllowAnyCount = false, 
    requiredParticipants = 5,
    participantsPos = {
        Position(1190, 886, 2), 
        Position(1190, 889, 2), 
        Position(1187, 886, 2), 
        Position(1190, 883, 2), 
        Position(1193, 886, 2) 
    },
    attempts = {
        level = 400, 
        storage = 7291650, 
        seconds = 86400 
    },
    createTeleportPos = Position(1156, 869, 7), 
    teleportToPosition = Position(1189, 886, 3), 
    teleportRemoveSeconds = 60, 
    kickParticipantAfterSeconds = 60 * 25, 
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

local furiousScorpion = Action()

function furiousScorpion.onUse(player, item, fromPos, target, toPos, isHotkey)
    local participants = {}
    for index, pos in pairs(config.participantsPos) do
        local tile = Tile(pos)
        if not tile then error("[Warning - Tile not found]") end
        local participant = tile:getTopVisibleCreature(player)
        if participant and participant:isPlayer() then
            if index == 1 and participant ~= player then
                player:sendCancelMessage("Only the first participant can pull the lever.")
                return true
            end

            local timeLeft = participant:getStorageValue(config.attempts.storage) - os.time()
            if timeLeft > 0 then
                player:sendCancelMessage(string.format("The player %s must wait %d minutes before being able to enter again.", participant:getName(), math.ceil(timeLeft / 60)))
                return true
            elseif participant:getLevel() < config.attempts.level then
                participant:getPosition():sendMagicEffect(56)
                player:sendCancelMessage(string.format("The player %s is not level %d.", participant:getName(), config.attempts.level))
                return true
            end
            participants[#participants + 1] = participant    
        end
    end

    if #participants < config.requiredParticipants then
        player:sendCancelMessage("You need exactly 5 players to start the event.")
        return true
    end

    for _, participant in pairs(participants) do
        if participant:getLevel() < config.attempts.level then
            participant:getPosition():sendMagicEffect(56)
            player:sendCancelMessage("All players must be at least level 400 to participate.")
            return true
        end
    end

    local spectators = getSpectators()
    for _, spectator in pairs(spectators) do
        if spectator:isPlayer() then
            player:sendCancelMessage("At this time the room is occupied, please try again later.")
            return true
        end
    end

    for _, spectator in pairs(spectators) do spectator:remove() end
    local boss = Game.createMonster(config.bossName, config.bossPosition)
    if not boss then error(Game.getReturnMessage(RETURNVALUE_NOTENOUGHROOM)) end
    boss:registerEvent("NeutraldeeplingwarriorDeath")
    for index, participant in pairs(participants) do
        config.participantsPos[index]:sendMagicEffect(CONST_ME_POFF)
        participant:teleportTo(config.bossArea.entrancePos, false)
        config.bossArea.entrancePos:sendMagicEffect(CONST_ME_TELEPORT)
        participant:setStorageValue(config.attempts.storage, os.time() + config.attempts.seconds)
    end

    config.kickEventId = addEvent(function ()
        for _, spectator in pairs(getSpectators()) do
            if spectator:isPlayer() then
                spectator:getPosition():sendMagicEffect(CONST_ME_POFF)
                spectator:teleportTo(config.bossArea.exitPosition, false)
                config.bossArea.exitPosition:sendMagicEffect(CONST_ME_TELEPORT)
                spectator:sendTextMessage(MESSAGE_INFO_DESCR, "It's been a long time and you haven't managed to defeat the boss.")
            else
                spectator:remove()
            end
        end
    end, config.kickParticipantAfterSeconds * 1000)

    item:transform(item:getId() == config.leverIds[1] and config.leverIds[2] or config.leverIds[1])
    return true
end

furiousScorpion:aid(config.actionId)
furiousScorpion:register()

local creatureEvent = CreatureEvent("NeutraldeeplingwarriorDeath")

function creatureEvent.onDeath()
    stopEvent(config.kickEventId)
    local teleport = Game.createItem(1387, 1, config.createTeleportPos)
    if teleport then
        teleport:setDestination(config.teleportToPosition)
        addEvent(function ()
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
