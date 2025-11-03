-- Armazenamento de contadores de mortes e kills.
local KILL_STORAGE_KEY = 324733
local DEATH_STORAGE_KEY = 324734

-- Evento para registrar as mortes e os kills.
local creatureEvent = CreatureEvent("KD_System")
function creatureEvent.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
    -- Certifique-se de que o alvo é um jogador.
    if not creature:isPlayer() then return true end

    -- Atualiza os contadores de kills.
    if killer and killer:isPlayer() then
        local killerKills = killer:getStorageValue(KILL_STORAGE_KEY)
        if killerKills == -1 then
            killerKills = 0
        end
        killer:setStorageValue(KILL_STORAGE_KEY, killerKills + 1)

        -- Atualiza o contador de mortes do jogador.
        local creatureDeaths = creature:getStorageValue(DEATH_STORAGE_KEY)
        if creatureDeaths == -1 then
            creatureDeaths = 0
        end
        creature:setStorageValue(DEATH_STORAGE_KEY, creatureDeaths + 1)
    end
    return true
end
creatureEvent:register()

local ec = EventCallback
function ec.onLook(player, thing, position, distance, description)
    if thing:isPlayer() and not thing:getGroup():getAccess() then
        -- Recupera os valores de kills e deaths do alvo.
        local kills = thing:getStorageValue(KILL_STORAGE_KEY)
        local deaths = thing:getStorageValue(DEATH_STORAGE_KEY)

        -- Se os valores forem -1 (não definidos), define como 0.
        if kills == -1 then kills = 0 end
        if deaths == -1 then deaths = 0 end

        -- Atualiza a descrição com as informações de kills e deaths.
       description = description .. '\nKills: [' .. kills .. '] Deaths: [' .. deaths .. ']'
    end
    return description
end
ec:register(7)

-- Evento de login para registrar o evento de contagem de kills e mortes.
local creatureEvent = CreatureEvent("KD_onLogin")
function creatureEvent.onLogin(player)
    player:registerEvent("KD_System")
    return true
end
creatureEvent:register()