-- Define a table to store boost data for creatures
local BOOST_CREATURE = {}

-- Define a table to store loot potion data
local LOOT_POTION = {}

-- Definindo variáveis de armazenamento
local STORAGEVALUE_LOOT_TEMPO = 12345  -- Defina um valor único para o tempo de loot
local STORAGEVALUE_LOOT_ID = 12346      -- Defina um valor único para o ID de loot
local STORAGEVALUE_LOOT = 12347         -- Adicionando valor de armazenamento para loot

-- Function to register a reward on the corpse
function registerReward(corpse)
    -- Lógica para registrar a recompensa (exemplo)
    print("Recompensa registrada para o corpo.")
    -- Adicione aqui a lógica que você deseja implementar ao registrar a recompensa.
end

-- Function called when a monster's corpse is looted
function Monster:onDropLoot(corpse)
    local mType = self:getType()

    -- Remover o código de verificação do 'isRewardBoss' 
    -- Se quiser adicionar lógica para recompensa de boss, substitua com uma checagem customizada aqui
    -- Exemplo de checagem simples, substitua conforme a necessidade:
    if mType:getName():lower() == "boss_name" then
        registerReward(corpse)  -- Chamando a função sem precisar de 'Corpse'
        return
    end

    -- Check if loot rate is disabled
    if configManager.getNumber(configKeys.RATE_LOOT) == 0 then
        return
    end

    -- Get the player who owns the corpse
    local player = Player(corpse:getCorpseOwner())

    -- Check if the player exists and has sufficient stamina
    if player and player:getStamina() <= 840 then
        local monsterLoot = mType:getLoot()

        -- Boost Loot
        local percentLoot = 0
        if player:getStorageValue(STORAGEVALUE_LOOT_TEMPO) > os.time() then
            local potion = LOOT_POTION[player:getStorageValue(STORAGEVALUE_LOOT_ID)]
            if potion then
                percentLoot = potion.exp / 100
            end
        end

        -- Boost Creature
        local percent = 0
        if BOOST_CREATURE[1] and mType:getName():lower() == BOOST_CREATURE[1].name then
            percent = BOOST_CREATURE[1].loot / 100
        end

        -- Apply loot boost to each item in the loot table
        for i = 1, #monsterLoot do
            monsterLoot[i].chance = monsterLoot[i].chance + (monsterLoot[i].chance * percent) + (monsterLoot[i].chance * percentLoot)
            local item = corpse:createLootItem(monsterLoot[i])
            if not item then
                print(string.format('[Warning] DropLoot: Could not add loot item to corpse. [Monster: %s]', mType:getName()))
            end
        end

        -- Notify the player about the loot
        if player then
            local text = ("Loot de %s: %s"):format(mType:getNameDescription(), corpse:getContentDescription())
            local party = player:getParty()
            if party then
                party:broadcastPartyLoot(text)
            else
                if player:getStorageValue(STORAGEVALUE_LOOT) == 1 then
                    sendChannelMessage(11, TALKTYPE_CHANNEL_O, text)
                else
                    player:sendChannelMessage("", text, TALKTYPE_CHANNEL_R1, 11)
                end
            end
        end
    else
        -- Notify the player about low stamina
        local text = ("Loot de %s: nada (devido à baixa stamina)"):format(mType:getNameDescription())
        local party = player and player:getParty()
        if party then
            party:broadcastPartyLoot(text)
        else
            if player and player:getStorageValue(STORAGEVALUE_LOOT) == 1 then
                sendChannelMessage(11, TALKTYPE_CHANNEL_O, text)
            elseif player then
                player:sendChannelMessage("", text, TALKTYPE_CHANNEL_R1, 11)
            end
        end
    end

    -- Trigger the ONDROPLOOT event callback if available
    if hasEventCallback(EVENT_CALLBACK_ONDROPLOOT) then
        EventCallback(EVENT_CALLBACK_ONDROPLOOT, self, corpse)
    end
end

-- Function called when a monster spawns
function Monster:onSpawn(position, startup, artificial)
    -- Trigger the ONSPAWN event callback if available
    if hasEventCallback(EVENT_CALLBACK_ONSPAWN) then
        return EventCallback(EVENT_CALLBACK_ONSPAWN, self, position, startup, artificial)
    else
        return true
    end
end
