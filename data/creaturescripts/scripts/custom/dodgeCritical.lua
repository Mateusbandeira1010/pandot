-- Dodge & Critical atualizado para TFS 1.5
STORAGEVALUE_DODGE = 48900
STORAGEVALUE_CRITICAL = 48901

DODGE = { LEVEL_MAX = 100, PERCENT = 0.2 }
CRITICAL = { LEVEL_MAX = 100, PERCENT = 0.2 }

-- Getters e setters
function Player.getDodgeLevel(self) return self:getStorageValue(STORAGEVALUE_DODGE) end
function Player.setDodgeLevel(self, value) return self:setStorageValue(STORAGEVALUE_DODGE, value) end
function Player.getCriticalLevel(self) return self:getStorageValue(STORAGEVALUE_CRITICAL) end
function Player.setCriticalLevel(self, value) return self:setStorageValue(STORAGEVALUE_CRITICAL, value) end

-- Origens ofensivas (ignora curas e magias de mana)
local OFFENSIVE_ORIGINS = { ORIGIN_MELEE, ORIGIN_RANGED, ORIGIN_SPELL, ORIGIN_CONDITION }

local function isOffensive(origin)
    for _, o in ipairs(OFFENSIVE_ORIGINS) do
        if origin == o then return true end
    end
    return false
end

-- Função comum para aplicar Dodge/Critical
local function applyDodgeCritical(creature, attacker, primaryDamage)
    -- Dodge
    if creature:isPlayer() and creature:getDodgeLevel() > 0 then
        if math.random(0, 1000) <= creature:getDodgeLevel() * 3 then
            doSendMagicEffect(creature:getPosition(), 231) -- efeito azul
            -- Reduz ou zera dano
            primaryDamage = 0
        end
    end

    -- Critical
    if attacker and attacker:isPlayer() and attacker:getCriticalLevel() > 0 then
        if math.random(0, 1000) <= attacker:getCriticalLevel() * 3 then
            primaryDamage = primaryDamage + math.ceil(primaryDamage * CRITICAL.PERCENT)
            doSendMagicEffect(creature:getPosition(), 173) -- efeito vermelho
        end
    end

    return primaryDamage
end


-- Health change
function onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
    if not creature then return primaryDamage, primaryType, secondaryDamage, secondaryType end

    -- Ignora curas/mana potions
    if primaryType == COMBAT_HEALING or primaryType == COMBAT_MANADRAIN then
        return primaryDamage, primaryType, secondaryDamage, secondaryType
    end

    -- Ignora tudo que não for ataque real
    if not isOffensive(origin) then
        return primaryDamage, primaryType, secondaryDamage, secondaryType
    end

    primaryDamage = applyDodgeCritical(creature, attacker, primaryDamage)
    return primaryDamage, primaryType, secondaryDamage, secondaryType
end

-- Mana change
function onManaChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
    if not creature then return primaryDamage, primaryType, secondaryDamage, secondaryType end

    -- Ignora curas/mana potions
    if primaryType == COMBAT_HEALING or primaryType == COMBAT_MANADRAIN then
        return primaryDamage, primaryType, secondaryDamage, secondaryType
    end

    -- Ignora tudo que não for ataque real
    if not isOffensive(origin) then
        return primaryDamage, primaryType, secondaryDamage, secondaryType
    end

    primaryDamage = applyDodgeCritical(creature, attacker, primaryDamage)
    return primaryDamage, primaryType, secondaryDamage, secondaryType
end

