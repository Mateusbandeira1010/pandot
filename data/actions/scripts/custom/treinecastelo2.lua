local config = {
    doorId = 1229, -- ID da porta
    northPosition = Position(552, 947, 7), -- Substitua por x, y, z corretos para o tile do norte
    southPosition = Position(552, 949, 7), -- Substitua por x, y, z corretos para o tile do sul
    storageKey = 50001 -- Chave de armazenamento para alternar entre norte e sul
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item:getId() ~= config.doorId then
        return false
    end

    local destination

    -- Alterna entre o norte e o sul com base no storage
    if player:getStorageValue(config.storageKey) ~= 1 then
        destination = config.northPosition -- Teletransporta para o norte
        player:setStorageValue(config.storageKey, 1) -- Define que o próximo clique será para o sul
    else
        destination = config.southPosition -- Teletransporta para o sul
        player:setStorageValue(config.storageKey, 0) -- Define que o próximo clique será para o norte
    end

    -- Teletransporta o jogador
    if Tile(destination) and not Tile(destination):hasFlag(TILESTATE_BLOCKSOLID) then
        player:teleportTo(destination)
        destination:sendMagicEffect(CONST_ME_TELEPORT)
    else
        player:sendCancelMessage("O destino está bloqueado ou é inválido.")
    end

    return true
end