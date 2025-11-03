local berserk = Condition(CONDITION_ATTRIBUTES)
berserk:setParameter(CONDITION_PARAM_TICKS, 10 * 60 * 1000)
berserk:setParameter(CONDITION_PARAM_SKILL_MELEE, 5)
berserk:setParameter(CONDITION_PARAM_SKILL_SHIELD, -10)
berserk:setParameter(CONDITION_PARAM_BUFF_SPELL, true)

local mastermind = Condition(CONDITION_ATTRIBUTES)
mastermind:setParameter(CONDITION_PARAM_TICKS, 10 * 60 * 1000)
mastermind:setParameter(CONDITION_PARAM_STAT_MAGICPOINTS, 3)
mastermind:setParameter(CONDITION_PARAM_BUFF_SPELL, true)

local bullseye = Condition(CONDITION_ATTRIBUTES)
bullseye:setParameter(CONDITION_PARAM_TICKS, 10 * 60 * 1000)
bullseye:setParameter(CONDITION_PARAM_SKILL_DISTANCE, 5)
bullseye:setParameter(CONDITION_PARAM_SKILL_SHIELD, -10)
bullseye:setParameter(CONDITION_PARAM_BUFF_SPELL, true)

local exhaustionCondition = Condition(CONDITION_EXHAUST_HEAL)
exhaustionCondition:setParameter(CONDITION_PARAM_TICKS, 950) -- Exaustão de 2 segundos

local potions = {
    -- PALA OU KNIGHT POTION FRACA
    [7588] = {health = {250, 350}, vocations = {3, 4, 7, 8}, level = 50, flask = 7634, description = "Only knights and paladins of level 50 or higher can drink this potion."},
    -- DRUID E SOCERER POTION FRACA
    [7589] = {mana = {700, 800}, vocations = {1, 2, 3, 5, 6, 7}, level = 50, flask = 7634, description = "Only sorcerers, druids, and paladins of level 50 or higher can drink this potion."},
    -- DRUID E SOCERER POTION PADRAO
    [7590] = {mana = {900, 1200}, vocations = {1, 2, 5, 6}, level = 80, flask = 7635, description = "Only druids and sorcerers of level 80 or higher can drink this liquid."},
	-- DRUID E SOCERER SUPER POTION
    [26029] = {mana = {1300, 1300}, vocations = {1, 2, 5, 6}, level = 300, flask = 7635, description = "Only druids and sorcerers of level 300 or higher can drink this liquid."},
    --KNIGHT POTION
    [7591] = {health = {425, 575}, vocations = {4, 8}, level = 80, flask = 7635, description = "Only knights of level 80 or higher can drink this liquid."},
    -- KNIGHT SUPER POTION
    [26031] = {health = {1200, 1300}, vocations = {4, 8}, level = 300, flask = 7635, description = "Only knights of level 300 or higher can drink this liquid."},
    --POTION LIFE INICIAL
    [7618] = {health = {125, 175}, flask = 7636},
    --POTION MANA INICIAL
    [7620] = {mana = {75, 125}, flask = 7636},
    --PALADIN POTION PADRAO
    [8472] = {mana = {700, 950}, vocations = {3, 7}, level = 80, flask = 7635, description = "Only paladins of level 80 or higher can drink this liquid."},
	--PALADIN SUPER POTION
    [26030] = {mana = {1300, 1300}, vocations = {3, 7}, level = 300, flask = 7635, description = "Only paladins of level 300 or higher can drink this liquid."},
    --KNIGHT POTION PADRAO
    [8473] = {health = {650, 850}, vocations = {4, 8}, level = 130, flask = 7635, description = "Only knights of level 130 or higher can drink this liquid."},
    --POTION ANTIDOTE
    [8474] = {antidote = true, flask = 7636},
    --POTION SMALLPOTION
    [8704] = {health = {60, 90}, flask = 7636},
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if type(target) == "userdata" and not target:isPlayer() then
        return false
    end

    local potion = potions[item:getId()]
    if potion.level and player:getLevel() < potion.level or potion.vocations and not table.contains(potion.vocations, player:getVocation():getId()) then
        player:say(potion.description, TALKTYPE_MONSTER_SAY)
        return true
    end

    -- Aplicar a condição de exaustão antes de usar a poção
    if player:getCondition(CONDITION_EXHAUST_HEAL) then
        player:sendCancelMessage("You are exhausted.")
        return false
    end

    player:addCondition(exhaustionCondition)

    if potion.condition then
        player:addCondition(potion.condition)
        player:say(potion.text, TALKTYPE_MONSTER_SAY)
        player:getPosition():sendMagicEffect(potion.effect)
    elseif potion.transform then
        item:transform(potion.transform[math.random(#potion.transform)])
        item:getPosition():sendMagicEffect(potion.effect)
        return true
    else
        if potion.health then
            doTargetCombat(player, target, COMBAT_HEALING, potion.health[1], potion.health[2])
        end

        if potion.mana then
            doTargetCombat(player, target, COMBAT_MANADRAIN, potion.mana[1], potion.mana[2])
        end

        if potion.antidote then
            target:removeCondition(CONDITION_POISON)
        end

        target:say("Aaaah...", TALKTYPE_MONSTER_SAY)
        target:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
    end
    
    if not configManager.getBoolean(configKeys.REMOVE_POTION_CHARGES) then
        return true
    end

    item:remove(1)
    return true
end
