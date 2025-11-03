local restrictedTileId = 11062 -- ID do chão onde o empurrão é bloqueado

function onMoveCreature(player, fromPosition, toPosition)
    local playerTile = player:getPosition():getTile()

    if playerTile and playerTile:getGround() and playerTile:getGround():getId() == restrictedTileId then
        return false -- Bloqueia o empurrão sem mostrar mensagem
    end

    return true -- Permite o movimento
end