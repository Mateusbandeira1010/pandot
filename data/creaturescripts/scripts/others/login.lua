function onLogin(player)
    -- Inicializa a mensagem de boas-vindas
    local serverName = configManager.getString(configKeys.SERVER_NAME) or "IglanOd"
    local loginStr = "Welcome to {" .. serverName .. "}!"

    -- Verifica se é o primeiro login do jogador
    if player:getLastLoginSaved() <= 0 then
        loginStr = loginStr .. " Please choose your outfit."
        player:sendOutfitWindow()
    else
        -- Exibe a data da última visita
        local lastVisit = os.date("%a %b %d %X %Y", player:getLastLoginSaved()) or "Unknown"
        loginStr = string.format("Bem Vindo Baiak Iglan was on %s.", lastVisit)
    end

    -- Envia a mensagem inicial
    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, loginStr)

    -- Guild Leaders Highlight
    if configManager.getBoolean(configKeys.GUILD_LEADER_SQUARE) and player:getAccountType() < ACCOUNT_TYPE_GAMEMASTER then
        Game.guildLeaderSquare(player:getId())
    end

    -- Eventos
    if player:getStorageValue(STORAGEVALUE_EVENTS) >= 1 then
        player:teleportTo(player:getTown():getTemplePosition())
        player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
        player:setStorageValue(STORAGEVALUE_EVENTS, 0)
    end

      -- Dodge/Critical System
    if player:getDodgeLevel() == -1 then
        player:setDodgeLevel(0)
    end
    if player:getCriticalLevel() == -1 then
        player:setCriticalLevel(0)
    end


    local rate = 1.0  -- Define a taxa base de experiência como 1.0

    -- Verifique se o jogador tem uma guilda
    local guild = player:getGuild()
    if guild then
        local storage_guild = getGlobalStorageValue(123123)
        if guild:getId() == storage_guild then
            rate = rate + 0.1
            player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Sua guild domina o castelo, por isso você vai receber 10% a mais de EXP.")
        end
    end
  
    if realCastle.isDominating(player) then 
        rate = rate + 0.2
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Sua guild domina o PvP Castle, por isso você vai receber 30% a mais de EXP.")
    end

    -- Monster Hunt
    if Game.getStorageValue(MONSTER_HUNT.storages.monster) == nil then
        player:setStorageValue(MONSTER_HUNT.storages.player, 0)
    end

    -- Mining
    if player:getStorageValue(configMining.level.storageTentativas) == -1 or player:getStorageValue(configMining.level.storageNivel) == -1 then
        player:setStorageValue(configMining.level.storageTentativas, 0) -- Attempts
        player:setStorageValue(configMining.level.storageNivel, 1) -- Level
    end

    -- PVP Balance
    if configManager.getBoolean(configKeys.PVP_BALANCE) then
        player:registerEvent("PvpBalance")
        player:registerEvent("PvpBalanceMA")
    end

    player:loadSpecialStorage()

    -- XP Potion
    if player:getStorageValue(STORAGEVALUE_POTIONXP_ID) ~= -1 and player:getStorageValue(STORAGEVALUE_POTIONXP_TEMPO) <= os.time() then
        player:setStorageValue(STORAGEVALUE_POTIONXP_ID, -1)
        player:setStorageValue(STORAGEVALUE_POTIONXP_TEMPO, -1)
        player:sendCancelMessage("Your bonus experience time from the experience potion has ended!")
        player:getPosition():sendMagicEffect(CONST_ME_POFF)
    elseif player:getStorageValue(STORAGEVALUE_POTIONXP_ID) ~= -1 and player:getStorageValue(STORAGEVALUE_POTIONXP_TEMPO) > os.time() then
        local idPlayer = player:getId()
        addEvent(function()
            local player = Player(idPlayer)
            if player then
                player:setStorageValue(STORAGEVALUE_POTIONXP_ID, -1)
                player:setStorageValue(STORAGEVALUE_POTIONXP_TEMPO, -1)
                player:sendCancelMessage("Your bonus experience time from the experience potion has ended!")
                player:getPosition():sendMagicEffect(CONST_ME_POFF)
            end
        end, (player:getStorageValue(STORAGEVALUE_POTIONXP_TEMPO) - os.time()) * 1000)
    end

    -- Loot Potion
    if player:getStorageValue(STORAGEVALUE_LOOT_ID) ~= -1 and player:getStorageValue(STORAGEVALUE_LOOT_TEMPO) <= os.time() then
        player:setStorageValue(STORAGEVALUE_LOOT_ID, -1)
        player:setStorageValue(STORAGEVALUE_LOOT_TEMPO, -1)
        player:sendCancelMessage("Your bonus loot time from the potion has ended!")
        player:getPosition():sendMagicEffect(CONST_ME_POFF)
    elseif player:getStorageValue(STORAGEVALUE_LOOT_ID) ~= -1 and player:getStorageValue(STORAGEVALUE_LOOT_TEMPO) > os.time() then
        local idPlayer = player:getId()
        addEvent(function()
            local player = Player(idPlayer)
            if player then
                player:setStorageValue(STORAGEVALUE_LOOT_ID, -1)
                player:setStorageValue(STORAGEVALUE_LOOT_TEMPO, -1)
                player:sendCancelMessage("Your bonus loot time from the potion has ended!")
                player:getPosition():sendMagicEffect(CONST_ME_POFF)
            end
        end, (player:getStorageValue(STORAGEVALUE_LOOT_TEMPO) - os.time()) * 1000)
    end

    -- Eventos adicionais
    player:registerEvent("playerFrag")
    player:registerEvent("DropLoot")
    player:registerEvent("DeathSystem")
    player:registerEvent("BossKilled")
    player:registerEvent("DodgeCriticalSystem")
    player:registerEvent("DodgeManaSystem")
    player:registerEvent("MonsterHunt")
    player:registerEvent("AutoLoot")
    player:registerEvent("Exiva")
    player:registerEvent("Events")
    player:registerEvent("Tasks")
    player:registerEvent("SuperUP")
    player:registerEvent("GuildLevel")
    player:registerEvent("TaskSystemWindow")
    player:registerEvent("TaskSystemKill")

    return true
end
