-- Configurações
local uniqueId = 18725 -- ID da alavanca que ativa a roleta
local requiredItemId = 56766 -- ID do item que o jogador deve ter
local requiredItemCount = 1 -- Quantidade de itens necessários para jogar

-- Itens que podem ser sorteados
local items = vector(48935, 48922, 48926, 48924, 48938) 

-- Posições da roleta
local positions = {
    Position(1017, 1027, 9), 
    Position(1017, 1026, 9),
    Position(1017, 1025, 9)
}

-- Efeitos de posição
local positionEffectDice = {
    Position(1017, 1026, 7),
    Position(1017, 1025, 7),
}

-- Dados da roleta
local slotMachineData = {
    needItem = {id = requiredItemId, count = requiredItemCount},
    items = items,
    positions = positions,
    positionEffectDice = positionEffectDice,
    rolled = vector(),
    owner = nil
}

local function drawEffects()
    local n = 0
    local function decrease()
        if slotMachineData.owner then
            return
        end
        local t = 20 - n
        if t > 0 then
            n = n + 1
            for _, position in ipairs(slotMachineData.positions) do
                position:sendMagicEffect(math.random(234, 234))
            end
            addEvent(decrease, 850)
        end
    end
    decrease()
end

local function checkEquals(itemVec)
    local ret = true
    for i = 1, itemVec:size() do
        if itemVec:get(i) ~= itemVec:get(math.min(itemVec:size(), i + 1)) then
            ret = false
            break
        end
    end
    return ret, itemVec:front()
end

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if item.uid ~= uniqueId then
        player:sendCancelMessage('This lever cannot be used.')
        return false
    end

    local name = player:getName()

    if slotMachineData.owner then
        player:sendCancelMessage('Wait your turn.')
        return true
    else
        local itemRequirement = slotMachineData.needItem
        if not player:removeItem(itemRequirement.id, itemRequirement.count) then
            player:sendCancelMessage(('You don\'t have %dx %s.'):format(itemRequirement.count, ItemType(itemRequirement.id):getName()))
            return true
        end
        slotMachineData.owner = name
    end

    item:transform(item.itemid + 1)
    player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
    fromPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
    slotMachineData.positionEffectDice[1]:sendMagicEffect(CONST_ME_CRAPS)
    slotMachineData.positionEffectDice[2]:sendMagicEffect(CONST_ME_CRAPS)

    -- Limpar itens
    for index, position in ipairs(slotMachineData.positions) do
        local tile = Tile(position)
        if tile then
            local itemOnTile = tile:getTopDownItem()
            if itemOnTile then
                itemOnTile:remove()
            end
        end

        addEvent(function()
            position:sendMagicEffect(CONST_ME_MAGIC_GREEN)
        end, index * 100)
    end

    local rolledVec = slotMachineData.rolled
    rolledVec:reset()

    for index, position in ipairs(slotMachineData.positions) do
        addEvent(function()
            local item = Game.createItem(slotMachineData.items:rand(), 1, position)
            rolledVec:emplace_back(item:getId())
            position:sendMagicEffect(CONST_ME_FIREATTACK)
        end, index * 1000)
    end

    -- Verificar o resultado
    addEvent(function(name)
        local win, rewardId = checkEquals(rolledVec)
        local player = Player(name)
        if player then
            if win then
                -- Dar o prêmio ao jogador
                player:addItem(rewardId, 1)
                local rewardName = ItemType(rewardId):getName()  -- Nome do item ganho
                player:sendTextMessage(MESSAGE_INFO_DESCR, ('Congratulations, you won 1x %s!'):format(rewardName)) -- Mensagem para o jogador
                Game.broadcastMessage(('[Slot Machine]: %s found 1x %s, how lucky!'):format(name, rewardName), MESSAGE_EVENT_ADVANCE)
            else
                player:sendTextMessage(MESSAGE_INFO_DESCR, 'Unfortunately, you did not win this time.') -- Mensagem para o jogador em caso de derrota
            end
        end

        item:transform(item.itemid - 1)
        rolledVec:reset()
        slotMachineData.owner = nil

        local centerPosition = slotMachineData.positions[math.ceil(#slotMachineData.positions / 2)]
        if win then
            Game.sendAnimatedText('WIN!', centerPosition, 30)
            for _, position in ipairs(slotMachineData.positions) do
                position:sendMagicEffect(CONST_ME_ENERGYAREA)
            end
            drawEffects()
        else
            Game.sendAnimatedText('LOSE!', centerPosition, 180)
            for _, position in ipairs(slotMachineData.positions) do
                position:sendMagicEffect(CONST_ME_POFF)
            end
        end
    end, (#slotMachineData.positions + 1) * 1000, name)

    return true
end
