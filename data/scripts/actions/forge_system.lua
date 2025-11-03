
local config_tiers = {
    fatal = {
        -- Aqui vai até o tier 10 para o fatal, value é o valor que será adicionado no item, e success é o sucesso de forjamento.
        [1] = { value = 0.50, success = 100 },
        [2] = { value = 1.35, success = 80 },
        [3] = { value = 2.40, success = 70 },
        [4] = { value = 3.65, success = 50 },
        [5] = { value = 4.80, success = 40 },
        [6] = { value = 6.05, success = 20 },
        [7] = { value = 7.45, success = 10 },
        [8] = { value = 8.70, success = 8 },
        [9] = { value = 10.15, success = 5 },
        [10] = { value = 12.05, success = 2 },
        items = {55626, 55628, 55627, 55643, 55652} -- Aqui são os itens que aceitarão o forjamento de fatal.
    },
    lifeleech = {
        -- Aqui vai até o tier 10 para o lifeleech, value é o valor que será adicionado no item, e success é o sucesso de forjamento.
        [1] = { value = 1.00, success = 100 },
        [2] = { value = 1.75, success = 100 },
        [3] = { value = 2.85, success = 100 },
        [4] = { value = 4.00, success = 100 },
        [5] = { value = 5.25, success = 100 },
        [6] = { value = 6.75, success = 100 },
        [7] = { value = 8.45, success = 100 },
        [8] = { value = 10.80, success = 100 },
        [9] = { value = 13.25, success = 100 },
        [10] = { value = 15.80, success = 100 },
        items = {55624, 55629, 55645} -- Aqui são os itens que aceitarão o forjamento de lifeleech.
    },
    manaleech = {
        -- Aqui vai até o tier 10 para o manaleech, value é o valor que será adicionado no item, e success é o sucesso de forjamento.
        [1] = { value = 0.50, success = 100 },
        [2] = { value = 1.05, success = 80 },
        [3] = { value = 1.70, success = 70 },
        [4] = { value = 2.45, success = 50 },
        [5] = { value = 3.30, success = 40 },
        [6] = { value = 5.25, success = 20 },
        [7] = { value = 6.30, success = 10 },
        [8] = { value = 7.45, success = 8 },
        [9] = { value = 8.70, success = 5 },
        [10] = { value = 10.05, success = 2 },
        items = {55620, 55637, 55646} -- Aqui são os itens que aceitarão o forjamento de manaleech.
    },

    reflect = {
        -- Aqui vai até o tier 10 para o reflect, value é o valor que será adicionado no item, e success é o sucesso de forjamento.
        [1] = { value = 0.50, success = 100 },
        [2] = { value = 1.05, success = 80 },
        [3] = { value = 1.70, success = 70 },
        [4] = { value = 2.45, success = 50 },
        [5] = { value = 3.30, success = 40 },
        [6] = { value = 5.25, success = 20 },
        [7] = { value = 6.30, success = 10 },
        [8] = { value = 7.45, success = 8 },
        [9] = { value = 8.70, success = 5 },
        [10] = { value = 10.05, success = 2 },
        items = {55621, 55638, 55647} -- Aqui são os itens que aceitarão o forjamento de reflect.
    }
}

-- Posições das caixas.
local boxs_positions = {
    Position(1040, 1029, 8),
    Position(1043, 1029, 8),
    Position(1049, 1029, 8),
    Position(1052, 1029, 8),
    Position(1036, 1025, 6),
    Position(1036, 1022, 6),
    Position(1036, 1019, 6),
}
    
local actionid = 7777 -- ActionID das alavancas dos forjamentos.
local itemBox = 56941 -- Substitua pelo ID da caixa.
local forgingLimit = 10 -- Limite de forjamentos.
local chanceBeingFatal = 30 -- 30% de chance de acontecer fatal.

-- Nome mexer nessas partes.
local FORGE_TIER = "FORGE_TIER"
local FORGE_FATAL = "FORGE_FATAL"
local FORGE_LIFE_LEECH = "FORGE_LIFE_LEECH"
local FORGE_MANA_LEECH = "FORGE_MANA_LEECH"
local FORGE_REFLECT = "FORGE_REFLECT"

local action = Action()

-- Função para verificar se uma posição contém uma caixa válida.
local function getValidBox(position, boxId)
    local tile = Tile(position)
    if not tile then return nil end
    return tile:getItemById(boxId)
end

-- Função para buscar o tier ao qual o item pertence.
local function getTier(itemId, tiers)
    for tierName, tierData in pairs(tiers) do
        if table.contains(tierData.items, itemId) then
            return tierName
        end
    end
    return nil
end

function handleTierName(tierName)
    if tierName == "fatal" then
        tierName = FORGE_FATAL
    elseif tierName == "lifeleech" then
        tierName = FORGE_LIFE_LEECH
    elseif tierName == "manaleech" then
        tierName = FORGE_MANA_LEECH
    elseif tierName == "reflect" then
        tierName = FORGE_REFLECT
    end
    return tierName
end

-- Função para realizar a tentativa de forja.
local function attemptForge(item1, item2, player, tierName, tier)
    local successChance = config_tiers[tierName][tier].success
    local value = config_tiers[tierName][tier].value
    local rand = math.random(100)

    if rand <= successChance then
        item1:addForgeTier(FORGE_TIER, item1:getForgeTier(FORGE_TIER) + 1)
        item1:addForgePercent(handleTierName(tierName), value)
        item2:remove()
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Congratulations, the forge was a success!\nUpgrade to Tier: [" .. item1:getForgeTier(FORGE_TIER) .. "]")
        player:getPosition():sendMagicEffect(115)
    else
        item2:remove()
        player:sendTextMessage(MESSAGE_STATUS_WARNING, "It wasn't this time, your forge failed, try again.")
        player:getPosition():sendMagicEffect(116)
    end
end

-- Função principal de validação da caixa.
local function validateBox(player, boxTile)
    local items = boxTile:getItems()
    if #items ~= 2 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "The box must contain exactly 2 items.")
        return false
    end

    local items = boxTile:getItems()
    
    -- Pega os dois itens diretamente sem verificar índice.
    local item1 = items[1]
    local item2 = items[2]

    -- Se os itens são idênticos.
    if item1:getId() == item2:getId() then
        local tierName = getTier(item1:getId(), config_tiers)
        if not tierName then
            player:sendTextMessage(MESSAGE_INFO_DESCR, "These items cannot be forged.")
            return false
        end

        -- Verifica se o item tem um Forge Tier válido.
        local forgeTier1 = item1:getForgeTier(FORGE_TIER)
        local forgeTier2 = item2:getForgeTier(FORGE_TIER)

        -- Não forjar enquanto os dois itens tiverem forjamentos.
        if forgeTier1 ~= forgeTier2 then
            player:sendTextMessage(MESSAGE_INFO_DESCR, "Need two items with the same tiers.")
            player:getPosition():sendMagicEffect(CONST_ME_POFF)
            return true
        end

        -- Não ultrapassar o limite de 10 forjamentos.
        if forgeTier1 >= forgingLimit or forgeTier2 >= forgingLimit then
            player:sendTextMessage(MESSAGE_INFO_DESCR, "The forging limit has been reached.")
            player:getPosition():sendMagicEffect(CONST_ME_POFF)
            return true
        end

        -- Fazer a primeira forja em items que não possui nenhum forjamento.
        if forgeTier1 == 0 and forgeTier2 == 0 then
            attemptForge(item1, item2, player, tierName, 1)
            return false
        end

        -- Fazer a forja da segunda em diante.
        if forgeTier1 == forgeTier2 then
            local nextTier = item1:getForgeTier(FORGE_TIER) + 1
            attemptForge(item1, item2, player, tierName, nextTier)
            return false
        end
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "The box must contain 2 identical items.")
    end
    return true
end

function action.onUse(player, item, fromPosition, target, toPosition)
    local playerPosition = player:getPosition()
    for _, position in ipairs(boxs_positions) do
        if playerPosition:getDistance(position) <= 1 then
            local boxTile = getValidBox(position, itemBox)
            if not boxTile then
                player:sendTextMessage(MESSAGE_INFO_DESCR, "There is no box at the specified position.")
                return true
            end

            validateBox(player, boxTile)
            return true
        end
    end

    player:sendTextMessage(MESSAGE_INFO_DESCR, "You are far from the lever or box.")
    return true
end

action:aid(actionid)
action:register()

local ec = EventCallback
function ec.onLook(player, thing, position, distance, description)
    local attributes = {}

    if thing:isItem() then
        if thing:getForgeTier(FORGE_FATAL) > 0.0 then
            table.insert(attributes, string.format("Fatal: %.2f%%", thing:getForgePercent(FORGE_FATAL)))
        end
        if thing:getForgeTier(FORGE_LIFE_LEECH) > 0.0 then
            table.insert(attributes, string.format("Life Leech: %.2f%%", thing:getForgePercent(FORGE_LIFE_LEECH)))
        end
        if thing:getForgeTier(FORGE_MANA_LEECH) > 0.0 then
            table.insert(attributes, string.format("Mana Leech: %.2f%%", thing:getForgePercent(FORGE_MANA_LEECH)))
        end
        if thing:getForgeTier(FORGE_REFLECT) > 0.0 then
            table.insert(attributes, string.format("Reflect: %.2f%%", thing:getForgePercent(FORGE_REFLECT)))
        end

        if #attributes > 0 then
            local set_description = {
                "Tier: [".. thing:getForgeTier(FORGE_TIER).."]",
                string.format("[%s]", table.concat(attributes, " - "))
            }
            description = string.format("%s\n%s", description, table.concat(set_description, "\n"))
        end
    end
    return description
end
ec:register(7)

function Item.getForgePercent(item, imbue) return item:getCustomAttribute(imbue) or 0 end
function Item.addForgePercent(item, imbue, value) item:setCustomAttribute(imbue, value) return true end
function Item.removeForgePercent(item, imbue) item:removeCustomAttribute(imbue) return true end
function Item.getForgeTier(item, imbue) return item:getCustomAttribute(imbue) or 0 end
function Item.addForgeTier(item, imbue, value) item:setCustomAttribute(imbue, value) return true end
function Item.removeForgeTier(item, imbue) item:removeCustomAttribute(imbue) return true end

local forge_onHealth = CreatureEvent("forge_onHealth")
function forge_onHealth.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
    if not creature or not attacker then
        return primaryDamage, primaryType, secondaryDamage, secondaryType 
    end

    if primaryType == COMBAT_HEALING then
    	return primaryDamage, primaryType, secondaryDamage, secondaryType 
    end

    if (attacker:isMonster() or attacker:isPlayer()) and creature:isPlayer() then
        local weapon = creature:getSlotItem(CONST_SLOT_LEGS)
        if weapon and weapon:getForgePercent(FORGE_REFLECT) > 0.0 then
            Game.sendAnimatedText(math.floor(math.abs(primaryDamage) * weapon:getForgePercent(FORGE_REFLECT) / 100), attacker:getPosition(), TEXTCOLOR_ORANGE)
            attacker:addHealth(-math.floor(math.abs(primaryDamage) * weapon:getForgePercent(FORGE_REFLECT) / 100))
            -- Game.sendAnimatedText("REFLECT!", creature:getPosition(), TEXTCOLOR_ORANGE)
        end
    end
    
    if attacker:isPlayer() then
        if math.random(1, 100) <= chanceBeingFatal then
            local weapon = attacker:getSlotItem(CONST_SLOT_LEFT)
            if weapon and weapon:getForgePercent(FORGE_FATAL) > 0.0 then
                primaryDamage = math.abs(primaryDamage) + math.floor(math.abs(primaryDamage) * (weapon:getForgePercent(FORGE_FATAL) / 100))
                doSendMagicEffect(attacker:getPosition(), 230)
            end
        end

        local weapon = attacker:getSlotItem(CONST_SLOT_HEAD)
        if weapon and weapon:getForgePercent(FORGE_LIFE_LEECH) > 0.0 then
            attacker:addHealth(math.floor(math.abs(primaryDamage) * weapon:getForgePercent(FORGE_LIFE_LEECH) / 100))
        end

        local weapon = attacker:getSlotItem(CONST_SLOT_ARMOR)
        if weapon and weapon:getForgePercent(FORGE_MANA_LEECH) > 0.0 then
            attacker:addMana(math.floor(math.abs(primaryDamage) * weapon:getForgePercent(FORGE_MANA_LEECH) / 100))
        end
    end
    return primaryDamage, primaryType, secondaryDamage, secondaryType
end
forge_onHealth:register()

local forge_onMana = CreatureEvent("forge_onMana")
function forge_onMana.onManaChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
    if not creature or not attacker then
        return primaryDamage, primaryType, secondaryDamage, secondaryType 
    end

    if (attacker:isMonster() or attacker:isPlayer()) and creature:isPlayer() then
        local weapon = creature:getSlotItem(CONST_SLOT_LEGS)
        if weapon and weapon:getForgePercent(FORGE_REFLECT) > 0.0 then
            Game.sendAnimatedText(math.floor(math.abs(primaryDamage) * weapon:getForgePercent(FORGE_REFLECT) / 100), attacker:getPosition(), TEXTCOLOR_ORANGE)
            attacker:addHealth(-math.floor(math.abs(primaryDamage) * weapon:getForgePercent(FORGE_REFLECT) / 100))
            -- Game.sendAnimatedText("REFLECT!", creature:getPosition(), TEXTCOLOR_ORANGE)
        end
    end
    
    if attacker:isPlayer() then
        if math.random(1, 100) <= chanceBeingFatal then
            local weapon = attacker:getSlotItem(CONST_SLOT_LEFT)
            if weapon and weapon:getForgePercent(FORGE_FATAL) > 0.0 then
                primaryDamage = math.abs(primaryDamage) + math.floor(math.abs(primaryDamage) * (weapon:getForgePercent(FORGE_FATAL) / 100))
                doSendMagicEffect(attacker:getPosition(), 230) 
            end
        end

        local weapon = attacker:getSlotItem(CONST_SLOT_HEAD)
        if weapon and weapon:getForgePercent(FORGE_LIFE_LEECH) > 0.0 then
            attacker:addHealth(math.floor(math.abs(primaryDamage) * weapon:getForgePercent(FORGE_LIFE_LEECH) / 100))
        end

        local weapon = attacker:getSlotItem(CONST_SLOT_ARMOR)
        if weapon and weapon:getForgePercent(FORGE_MANA_LEECH) > 0.0 then
            attacker:addMana(math.floor(math.abs(primaryDamage) * weapon:getForgePercent(FORGE_MANA_LEECH) / 100))
        end
    end
    return primaryDamage, primaryType, secondaryDamage, secondaryType
end
forge_onMana:register()

local ec = EventCallback
function ec.onTargetCombat(creature, target)
    if creature and target then
        if creature:isPlayer() then
            target:registerEvent("forge_onHealth")
            target:registerEvent("forge_onMana")
        end
    end
    return RETURNVALUE_NOERROR
end
ec:register(7) 

local creatureEvent = CreatureEvent('forge_onLogin')
function creatureEvent.onLogin(player)
    player:registerEvent("forge_onHealth")
    player:registerEvent("forge_onMana")
    return true
end
creatureEvent:register()