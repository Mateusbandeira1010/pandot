local bosses = {
    ["goshnar's malice"] = {storage = 720029},
    ["goshnar's hatred"] = {storage = 720030},
    ["goshnar's spite"] = {storage = 720031},
    ["goshnar's cruelty"] = {storage = 720032},
    ["goshnar's greed"] = {storage = 720033},
    ["goshnar's megalomania"] = {storage = 720034},
}

-- Evento que lida com a morte dos bosses
local bossesSoulWar = CreatureEvent("soulWarBossesKill")

function bossesSoulWar.onKill(creature, target)
    -- Verifica se o alvo é válido e se é um monstro
    if not target or not target:isMonster() then
        return true
    end

    local targetMonster = target
    if not targetMonster or targetMonster:getMaster() then
        return true
    end

    -- Obtém a configuração do boss com base no nome do monstro
    local bossConfig = bosses[targetMonster:getName():lower()]
    if not bossConfig then
        return true
    end

    -- Aplica a recompensa para todos os jogadores que causaram dano
    for key, value in pairs(targetMonster:getDamageMap()) do
        local attackerPlayer = Player(key)
        if attackerPlayer then
            if bossConfig.storage then
                attackerPlayer:setStorageValue(bossConfig.storage, 1)
            end
        end
    end
    return true
end

bossesSoulWar:register()

-- Evento que registra o sistema ao logar
local loginSoulBosses = CreatureEvent("soulWarBossesOnDeath")

function loginSoulBosses.onLogin(player)
    player:registerEvent("soulWarBossesKill")
    return true
end

loginSoulBosses:register()