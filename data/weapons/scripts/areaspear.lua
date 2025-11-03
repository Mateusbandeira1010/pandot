combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_HOLYDAMAGE) -- Dano de holy

-- Remova o efeito de distância para evitar a animação duplicada
-- setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_ENCHANTEDSPEAR) -- Removido

-- Área de 5x5 ao redor do ponto de impacto
local area = createCombatArea{
    {0, 0, 1, 1, 0},
    {0, 1, 1, 1, 0},
    {1, 1, 1, 1, 1},
    {0, 1, 1, 1, 0},
    {0, 0, 1, 1, 0}
}
setCombatArea(combat, area)

-- Fórmula para calcular o dano baseado no level e na skill
function onGetFormulaValues(cid, level, skill, attack, factor)
    local min = (level / 5) + (skill * attack * 0.2) + 10
    local max = (level / 5) + (skill * attack * 0.4) + 20
    return -min, -max
end

setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

-- Função para aplicar dano em uma área 5x5 com efeito visual
function applyDamageInArea(cid, pos)
    local areaPositions = {
        {x = pos.x - 2, y = pos.y - 2, z = pos.z},
        {x = pos.x - 2, y = pos.y - 1, z = pos.z},
        {x = pos.x - 2, y = pos.y, z = pos.z},
        {x = pos.x - 2, y = pos.y + 1, z = pos.z},
        {x = pos.x - 2, y = pos.y + 2, z = pos.z},
        {x = pos.x - 1, y = pos.y - 2, z = pos.z},
        {x = pos.x - 1, y = pos.y - 1, z = pos.z},
        {x = pos.x - 1, y = pos.y, z = pos.z},
        {x = pos.x - 1, y = pos.y + 1, z = pos.z},
        {x = pos.x - 1, y = pos.y + 2, z = pos.z},
        {x = pos.x, y = pos.y - 2, z = pos.z},
        {x = pos.x, y = pos.y - 1, z = pos.z},
        {x = pos.x, y = pos.y, z = pos.z},
        {x = pos.x, y = pos.y + 1, z = pos.z},
        {x = pos.x, y = pos.y + 2, z = pos.z},
        {x = pos.x + 1, y = pos.y - 2, z = pos.z},
        {x = pos.x + 1, y = pos.y - 1, z = pos.z},
        {x = pos.x + 1, y = pos.y, z = pos.z},
        {x = pos.x + 1, y = pos.y + 1, z = pos.z},
        {x = pos.x + 1, y = pos.y + 2, z = pos.z},
        {x = pos.x + 2, y = pos.y - 2, z = pos.z},
        {x = pos.x + 2, y = pos.y - 1, z = pos.z},
        {x = pos.x + 2, y = pos.y, z = pos.z},
        {x = pos.x + 2, y = pos.y + 1, z = pos.z},
        {x = pos.x + 2, y = pos.y + 2, z = pos.z},
    }

    for _, position in pairs(areaPositions) do
        doAreaCombatHealth(cid, COMBAT_HOLYDAMAGE, position, 0, -800, -50, CONST_ME_ENERGYHIT) -- Aplica dano e efeito 12
    end
end

-- Função para lançar a spear
function onUseWeapon(cid, var)
    local target = getCreatureTarget(cid) -- Obtém o alvo da spear
    if target then
        local targetPos = getCreaturePosition(target) -- Posição do alvo

        -- Lança a spear com a animação original
        doSendDistanceShoot(getCreaturePosition(cid), targetPos, CONST_ANI_FLASHARROW) 

        -- Realiza o combate no alvo
        doCombat(cid, combat, var) -- Combate direto ao alvo

        -- Aplica dano em área rapidamente
        local interval = 50 -- Intervalo de 50 milissegundos
        local repetitions = 2.0 -- Aplica o dano 2 vezes
        for i = 1, repetitions do
            addEvent(function()
                applyDamageInArea(cid, targetPos) -- Chama a função com a posição do alvo
            end, i * interval) -- Passa a posição de forma segura
        end

        return true
    end
    return false
end