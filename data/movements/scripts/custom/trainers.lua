local config = {
    first_room_pos = {x = 1267, y = 733, z = 6}, -- Posição da primeira sala (linha 1, coluna 1)
    distX = 16, -- Distância em X entre cada sala (mesma linha)
    distY = 15, -- Distância em Y entre cada sala (mesma coluna)
    rX = 10, -- Número de colunas
    rY = 8 -- Número de linhas
}

local function isBusyable(position)
    local tile = Tile(position)
    if not tile then
        return false
    end

    local player = tile:getTopCreature()
    if player and player:isPlayer() then
        return false
    end

    local ground = tile:getGround()
    if not ground or (ground.isWalkable and not ground:isWalkable()) then
        return false
    end

    local items = tile:getItems()
    if items then
        for i = 1, tile:getItemCount() do
            local item = items[i]
            if item and item:getType() and item:getType():isSolid() then
                if item.isMovable and not item:isMovable() then
                    return false
                end
            end
        end
    end

    return true
end

local function addTrainers(position, arrayPos)
    if not isBusyable(position) then
        for _, pos in ipairs(arrayPos) do
            local tile = Tile(pos)
            if tile and not tile:getTopCreature() then
                Game.createMonster("Trainer Fire", pos)
                local trainer = Tile(pos):getTopCreature()
                if trainer then
                    trainer:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
                end
            end
        end
    end
end

local function calculatingRoom(uid, position, coluna, linha)
    local player = Player(uid)
    if not player then
        return
    end

    if coluna >= config.rX then
        coluna = 0
        linha = linha < (config.rY - 1) and linha + 1 or false
    end

    if linha then
        local room_pos = {x = position.x + (coluna * config.distX), y = position.y + (linha * config.distY), z = position.z}
        if isBusyable(room_pos) then
            player:teleportTo(room_pos)
            player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
            addTrainers(room_pos, {
                {x = room_pos.x - 1, y = room_pos.y + 1, z = room_pos.z},
                {x = room_pos.x + 1, y = room_pos.y + 1, z = room_pos.z}
            })
        else
            calculatingRoom(uid, position, coluna + 1, linha)
        end
    else
        player:sendCancelMessage("Não foi possível encontrar uma posição adequada para você no momento.")
    end
end

function onStepIn(creature, item, position, fromPosition)
    if not creature:isPlayer() then
        return false
    end

    local player = creature:getPlayer()
    local STORAGEVALUE_TRAINERS = 95741 -- Valor de armazenamento

    if player:getStorageValue(STORAGEVALUE_TRAINERS) - os.time() > 0 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Você precisa esperar alguns segundos antes de entrar nos treinadores novamente.")
        player:teleportTo(fromPosition, true)
        return true
    end

    calculatingRoom(player.uid, config.first_room_pos, 0, 0)
    return true
end
