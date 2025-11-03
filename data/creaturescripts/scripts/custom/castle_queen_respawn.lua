local respawnRadius = 5 -- Distância em que verifica jogadores próximos
local respawnTime = 300 -- Tempo de respawn em segundos

function onDeath(creature, corpse, lastHitKiller, mostDamageKiller)
    local position = creature:getPosition()

    -- Agendar o respawn verificando jogadores próximos
    addEvent(function()
        if not isPlayerNearby(position, respawnRadius) then
            Game.createMonster(creature:getName(), position)
        end
    end, respawnTime * 1000)

    return true
end

-- Função auxiliar para checar a presença de jogadores na área
function isPlayerNearby(centerPosition, radius)
    local spectators = Game.getSpectators(centerPosition, false, true, radius, radius, radius, radius)
    for _, spectator in ipairs(spectators) do
        if spectator:isPlayer() then
            return true
        end
    end
    return false
end