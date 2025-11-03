local teleportPosition = Position(1000, 1000, 7) -- Posição para onde o jogador será teleportado
local demonPosition = Position(1002, 1002, 7) -- Posição onde o Demon nascerá
local portalPosition = Position(1004, 1004, 7) -- Posição onde o portal aparecerá
local exitPosition = Position(1020, 1020, 7) -- Posição para onde o jogador será expulso se não entrar no portal
local portalItemId = 1387 -- ID do portal
local demonName = "Demon"

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local player = Player(player)
    if not player then
        return true
    end
    
    player:teleportTo(teleportPosition)
    teleportPosition:sendMagicEffect(CONST_ME_TELEPORT)
    
    -- Criar o demon
    local demon = Game.createMonster(demonName, demonPosition, true, true)
    if demon then
        demon:say("You dare challenge me?", TALKTYPE_MONSTER_SAY)
    end
    
    -- Monitorar a morte do Demon
    addEvent(function()
        if demon and demon:isRemoved() then
            local portal = Game.createItem(portalItemId, 1, portalPosition)
            if portal then
                portalPosition:sendMagicEffect(CONST_ME_TELEPORT)
                player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "O portal apareceu! Você tem 30 segundos para entrar.")
                
                -- Expulsar o jogador caso ele não entre no portal em 30 segundos
                addEvent(function()
                    if player:getPosition() == teleportPosition then
                        player:teleportTo(exitPosition)
                        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "O tempo acabou! Você foi expulso.")
                        exitPosition:sendMagicEffect(CONST_ME_TELEPORT)
                        portal:remove()
                    end
                end, 30 * 1000)
            end
        end
    end, 1000) -- Verifica a morte do demon rapidamente
    
    return true
end
