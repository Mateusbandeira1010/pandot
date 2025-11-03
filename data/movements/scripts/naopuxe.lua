local restrictedTileId = 11062 -- ID do chão onde o empurrão é bloqueado

function onMoveCreature(player, fromPosition, toPosition)
    if not player:isPlayer() then
        return true
    end

    local fromTile = Tile(fromPosition)
    if fromTile and fromTile:getGround() and fromTile:getGround():getId() == restrictedTileId then
        return false -- Bloqueia o empurrão se o jogador estiver no tile restrito
    end

    return true -- Permite movimentação normal
end