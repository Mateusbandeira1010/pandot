local effectReward2 = 56 -- Novo efeito em cima do prêmio
local effectSpin2 = 57 -- Novo efeito em todos os itens durante a roleta
local effectFireworksBlue2 = CONST_ME_FIREWORK_BLUE -- Fogos azuis
local effectFireworksYellow2 = CONST_ME_FIREWORK_YELLOW -- Fogos amarelos

local storageValue2 = 553216 -- Novo valor de armazenamento

local rouletteItems2 = {
    {id = 2160, name = "Crystal Coin", rare = false, quantity = 1},
    {id = 2472, name = "Magic Plate Armor", rare = false, quantity = 1},
    {id = 26190, name = "Iglan Mage Ring", rare = true, quantity = 1},
    {id = 39635, name = "Iglan Mage Hat", rare = true, quantity = 1},
    {id = 36923, name = "Iglan Mage Shield", rare = true, quantity = 1}, -- Posição vencedora
    {id = 12614, name = "Ddoge", rare = false, quantity = 1},
    {id = 12435, name = "crtical", rare = false, quantity = 1},
    {id = 2346, name = "Stamina", rare = false, quantity = 1},
    {id = 9693, name = "Addon Doll", rare = false, quantity = 1},
}

local poss2 = {
    {x = 1046, y = 1030, z = 7},
    {x = 1047, y = 1030, z = 7},
    {x = 1048, y = 1030, z = 7},
    {x = 1049, y = 1030, z = 7},
    {x = 1050, y = 1030, z = 7}, -- Posição vencedora
    {x = 1051, y = 1030, z = 7},
    {x = 1052, y = 1030, z = 7},
    {x = 1053, y = 1030, z = 7},
    {x = 1054, y = 1030, z = 7},
}

local leverUniqueId2 = 2831 -- Novo Unique ID da alavanca
local requiredItemId2 = 2091 -- Novo item necessário
local isRouletteActive2 = false
local lastLeverUse2 = 0
local cooldownTime2 = 3
local totalSpinTime2 = 5000
local spinSpeed2 = 200

-- Função para limpar os itens
local function clearItems2()
    for _, position in ipairs(poss2) do
        local tile = Tile(position)
        if tile then
            for _, item in ipairs(tile:getItems()) do
                item:remove(1)
            end
        end
    end
end

-- Função para iniciar a segunda roleta
function startRoulette2(cid)
    local player = Player(cid)
    if not player then
        return
    end

    if isRouletteActive2 then
        return
    end

    clearItems2()

    if not player:removeItem(requiredItemId2, 1) then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Você não tem a roleta key para jogar a roleta.")
        return
    end

    isRouletteActive2 = true

    local spinStartTime = os.clock()
    local elapsedTime = 0

    local function spinRoulette2()
        clearItems2()

        for i = 1, #poss2 do
            local randomItem = rouletteItems2[math.random(#rouletteItems2)]
            Game.createItem(randomItem.id, 1, poss2[i])
            Position(poss2[i].x, poss2[i].y, poss2[i].z):sendMagicEffect(effectSpin2)
        end

        elapsedTime = (os.clock() - spinStartTime) * 1000

        if elapsedTime < totalSpinTime2 then
            addEvent(spinRoulette2, spinSpeed2)
            if elapsedTime < totalSpinTime2 * 0.5 then
                spinSpeed2 = math.max(spinSpeed2 - 2, 50)
            else
                spinSpeed2 = math.min(spinSpeed2 + 2, 200)
            end
        else
            showWinningItem2(cid)
        end
    end

    spinRoulette2()
end

-- Função para mostrar o prêmio vencedor na segunda roleta
function showWinningItem2(cid)
    local player = Player(cid)
    if not player then
        return
    end

    clearItems2()

    local winningItem = rouletteItems2[math.random(#rouletteItems2)]
    Game.createItem(winningItem.id, 1, poss2[5])
    Position(poss2[5].x, poss2[5].y, poss2[5].z):sendMagicEffect(effectReward2)
    player:addItem(winningItem.id, winningItem.quantity)

    player:sendTextMessage(MESSAGE_INFO_DESCR, "Você ganhou: " .. winningItem.name .. "!")

    if winningItem.rare then
        -- Mensagem rara
    end

    local endTime = os.clock() + 3

    local function releaseFireworks2()
        if os.clock() < endTime then
            for _, position in ipairs(poss2) do
                Position(position.x, position.y, position.z):sendMagicEffect(effectFireworksBlue2)
                Position(position.x, position.y, position.z):sendMagicEffect(effectFireworksYellow2)
            end
            addEvent(releaseFireworks2, 500)
        end
    end

    releaseFireworks2()
    local lever = Item(leverUniqueId2)
    if lever then
        lever:transform(1945)
    end

    isRouletteActive2 = false
end

-- Função para usar a alavanca
function onUse(cid, item, fromPosition, itemEx, toPosition)
    if item.uid == leverUniqueId2 then
        local currentTime = os.clock()
        if currentTime - lastLeverUse2 < cooldownTime2 then
            return true
        end

        lastLeverUse2 = currentTime

        local lever = Item(leverUniqueId2)
        if lever then
            local currentId = lever:getId()
            if currentId == 1945 then
                lever:transform(1946)
                startRoulette2(cid)
            else
                lever:transform(1945)
            end
        end
    else
        return false
    end

    return true
end