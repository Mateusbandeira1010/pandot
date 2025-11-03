local cfg = {
    [10079] = {x = 312, y = 651, z = 13},
    [10080] = {x = 312, y = 649, z = 13}
}

local function recreateStone(pos)
    local itemId = 8538 -- ID do pilar
    Game.createItem(itemId, 1, pos)
    pos:sendMagicEffect(CONST_ME_CRAPS)
end

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local actionId = item:getActionId()
    if cfg[actionId] then
        local pos = Position(cfg[actionId])
        local tile = Tile(pos)
        if not tile then
            player:sendCancelMessage("Erro interno: posição do tile inválida.")
            return true
        end

        local stone = tile:getItemById(8538)
        if stone then
            pos:sendMagicEffect(CONST_ME_BLOCKHIT)
            stone:remove()
            addEvent(recreateStone, 120000, pos) -- Recria o pilar após 120 segundos
            player:sendTextMessage(MESSAGE_INFO_DESCR, "Você ouve algo se movendo por perto...")
        else
            player:sendCancelMessage("O pilar não está em seu lugar...")
            player:getPosition():sendMagicEffect(CONST_ME_POFF)
        end
    else
        player:sendCancelMessage("Este item não está configurado corretamente.")
        player:getPosition():sendMagicEffect(CONST_ME_POFF)
    end
    return true
end
