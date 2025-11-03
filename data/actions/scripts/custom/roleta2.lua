local effectReward = 56 -- Efeito em cima do prêmio
local effectSpin = 57 -- Efeito em todos os itens durante a roleta
local effectFireworksBlue = CONST_ME_FIREWORK_BLUE -- Efeito de fogos de artifício azul
local effectFireworksYellow = CONST_ME_FIREWORK_YELLOW -- Efeito de fogos de artifício amarelo

local storageValue = 55321523 -- Valor de armazenamento

local rouletteItems = {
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

local poss = {
    {x = 1046, y = 1020, z = 8},
    {x = 1047, y = 1020, z = 8},
    {x = 1048, y = 1020, z = 8},
    {x = 1049, y = 1020, z = 8},
    {x = 1050, y = 1020, z = 8}, -- Posição vencedora
    {x = 1051, y = 1020, z = 8},
    {x = 1052, y = 1020, z = 8},
    {x = 1053, y = 1020, z = 8},
    {x = 1054, y = 1020, z = 8},
}

local leverUniqueId = 1858 -- Unique ID da alavanca que ativa a roleta
local requiredItemId = 2091 -- ID do item que o jogador deve ter para usar a roleta
local isRouletteActive = false -- Controle para saber se a roleta está ativa
local lastLeverUse = 0 -- Variável para armazenar o último uso da alavanca
local cooldownTime = 3 -- Tempo de cooldown em segundos
local totalSpinTime = 5000 -- Tempo total da roleta em milissegundos (5 segundos)
local spinSpeed = 200 -- Velocidade inicial da roleta

-- Função para limpar todos os itens das posições
local function clearItems()
    for _, position in ipairs(poss) do
        local tile = Tile(position)
        if tile then
            for _, item in ipairs(tile:getItems()) do
                item:remove(1) -- Remove 1 item do tile
            end
        end
    end
end

-- Função para iniciar a roleta
function startRoulette(cid)
    local player = Player(cid)
    if not player then
        return
    end

    -- Verifica se já existe uma roleta ativa
    if isRouletteActive then
        return
    end

    -- Limpa os itens da roleta antes de começar uma nova
    clearItems()

    -- Verifica se o jogador tem o item necessário para jogar
    if not player:removeItem(requiredItemId, 1) then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Você não tem a rolete key para jogar a roleta.") -- Mensagem de aviso
        return
    end

    -- Define a roleta como ativa
    isRouletteActive = true

    local spinStartTime = os.clock()
    local elapsedTime = 0 -- Tempo decorrido

    -- Função para executar o giro da roleta
    local function spinRoulette()
        clearItems()

        -- Exibe itens na roleta e aplica o efeito a todos
        for i = 1, #poss do
            local randomItem = rouletteItems[math.random(#rouletteItems)]
            Game.createItem(randomItem.id, 1, poss[i]) -- Cria o item na posição
            Position(poss[i].x, poss[i].y, poss[i].z):sendMagicEffect(effectSpin) -- Aplica efeito em cada item
        end

        -- Atualiza o tempo decorrido
        elapsedTime = (os.clock() - spinStartTime) * 1000

        -- Verifica se o tempo total já foi alcançado
        if elapsedTime < totalSpinTime then
            addEvent(spinRoulette, spinSpeed) -- Chama a função novamente
            -- Acelera e desacelera a roleta
            if elapsedTime < totalSpinTime * 0.5 then
                spinSpeed = math.max(spinSpeed - 2, 50) -- Acelera a roleta
            else
                spinSpeed = math.min(spinSpeed + 2, 200) -- Desacelera a roleta
            end
        else
            -- Para a roleta na posição vencedora
            showWinningItem(cid)
        end
    end

    -- Inicia a roleta
    spinRoulette()
end

-- Função para mostrar o item vencedor
function showWinningItem(cid)
    local player = Player(cid)
    if not player then
        return
    end

    -- Limpa os itens antes de mostrar o vencedor
    clearItems()

    -- Escolher um prêmio aleatório entre os itens da roleta
    local winningItem = rouletteItems[math.random(#rouletteItems)]
    Game.createItem(winningItem.id, 1, poss[5]) -- Cria o item na posição vencedora

    -- Mostrar o efeito visual na posição do prêmio
    Position(poss[5].x, poss[5].y, poss[5].z):sendMagicEffect(effectReward)

    -- Dar o prêmio ao jogador
    player:addItem(winningItem.id, winningItem.quantity)

    -- Mensagem para o jogador informando o item ganho
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Você ganhou: " .. winningItem.name .. "!")

    -- Transformar todos os slots no item ganho e soltar fogos de artifício
    local fireworksDuration = 3000 -- Duração em milissegundos
    local endTime = os.clock() + fireworksDuration / 1000 -- Tempo final

    for i = 1, #poss do
        Game.createItem(winningItem.id, 1, poss[i]) -- Cria o item na posição
    end

    -- Função para liberar efeitos de fogos
    local function releaseFireworks()
        if os.clock() < endTime then
            for _, position in ipairs(poss) do
                Position(position.x, position.y, position.z):sendMagicEffect(effectFireworksBlue) -- Efeito azul
                Position(position.x, position.y, position.z):sendMagicEffect(effectFireworksYellow) -- Efeito amarelo
            end
            addEvent(releaseFireworks, 500) -- Chama novamente após 500 ms
        end
    end

    -- Inicia a liberação de fogos
    releaseFireworks()

    -- Define a roleta como inativa
    isRouletteActive = false
end

-- Função que controla o uso da alavanca
function onUse(cid, item, fromPosition, itemEx, toPosition)
    local player = Player(cid)

    if item.uid == leverUniqueId then
        -- Verifica o cooldown
        local currentTime = os.clock()
        if currentTime - lastLeverUse < cooldownTime then
            return true
        end

        -- Atualiza o último tempo de uso
        lastLeverUse = currentTime

        -- Inicia a roleta imediatamente
        startRoulette(cid)

        -- Alterna o ID da alavanca (movimento lateral)
        if item.itemid == 9825 then
            item:transform(9826) -- Troca para o outro ID
        elseif item.itemid == 9826 then
            item:transform(9825) -- Troca para o ID original
        end
    else
        return false
    end

    return true
end