-- Definição do objeto Castle48H
Castle48H = {}

-- Função para verificar o vencedor da guilda
function Castle48H:checkGuildWinner()
    -- Lógica para determinar o vencedor da guilda
    local winnerGuildId = 0 -- Substitua 0 pelo ID da guilda vencedora
    -- Você pode adicionar lógica aqui para calcular o vencedor baseado em critérios específicos
    return winnerGuildId
end

-- Função para carregar eventos
function loadEvent()
    -- Lógica da função loadEvent
    print("Eventos carregados com sucesso!")
end

function onStartup()
    -- Novo
    db.query("SET GLOBAL sql_mode='';")
    db.query("UPDATE `players` SET `online_time` = 0")
    
    -- Chamada da função loadEvent
    loadEvent()
    
    Game.setStorageValue(STORAGEVALUE_CASTLE_DOMINADO, CASTLE24H:getGuildIdFromCastle())
    Game.setStorageValue(STORAGEVALUE_CASTLE48_WINNER, Castle48H:checkGuildWinner())

    -- Sistema BomberMan
    BlockListBomberman = {}
    BombermanPortal = 0
    BomberTeam1 = {}
    BomberTeam2 = {}
    BombermanOutfit = {}

    -- Sistema de Leilão
    local days = 7
    local expires = os.time() - (days * 86400)
    local resultId = db.storeQuery("SELECT * FROM `auction_system` WHERE `date` <= " .. expires)
    if resultId ~= false then
        local offers_deleted = 0
        repeat
            local auctionId = result.getDataInt(resultId, "id")
            db.asyncQuery("DELETE FROM `auction_system` WHERE `id` = " .. auctionId)
            offers_deleted = offers_deleted + 1
        until not result.next(resultId)
        result.free(resultId)
        print("Auction system: " .. offers_deleted .. " offers deleted.")
    end

    -- Antigo
    db.query("TRUNCATE TABLE `players_online`")
    db.asyncQuery("DELETE FROM `guild_wars` WHERE `status` = 0")
    db.asyncQuery("DELETE FROM `players` WHERE `deletion` != 0 AND `deletion` < " .. os.time())
    db.asyncQuery("DELETE FROM `ip_bans` WHERE `expires_at` != 0 AND `expires_at` <= " .. os.time())

    -- Mover bans expirados para o histórico
    local resultId = db.storeQuery("SELECT * FROM `account_bans` WHERE `expires_at` != 0 AND `expires_at` <= " .. os.time())
    if resultId ~= false then
        repeat
            local accountId = result.getNumber(resultId, "account_id")
            db.asyncQuery("INSERT INTO `account_ban_history` (`account_id`, `reason`, `banned_at`, `expired_at`, `banned_by`) VALUES (" .. accountId .. ", " .. db.escapeString(result.getString(resultId, "reason")) .. ", " .. result.getNumber(resultId, "banned_at") .. ", " .. result.getNumber(resultId, "expires_at") .. ", " .. result.getNumber(resultId, "banned_by") .. ")")
            db.asyncQuery("DELETE FROM `account_bans` WHERE `account_id` = " .. accountId)
        until not result.next(resultId)
        result.free(resultId)
    end

    -- Verificar leilões de casas
    local resultId = db.storeQuery("SELECT `id`, `highest_bidder`, `last_bid`, (SELECT `balance` FROM `players` WHERE `players`.`id` = `highest_bidder`) AS `balance` FROM `houses` WHERE `owner` = 0 AND `bid_end` != 0 AND `bid_end` < " .. os.time())
    if resultId ~= false then
        repeat
            local house = House(result.getNumber(resultId, "id"))
            if house then
                local highestBidder = result.getNumber(resultId, "highest_bidder")
                local balance = result.getNumber(resultId, "balance")
                local lastBid = result.getNumber(resultId, "last_bid")
                if balance >= lastBid then
                    db.query("UPDATE `players` SET `balance` = " .. (balance - lastBid) .. " WHERE `id` = " .. highestBidder)
                    house:setOwnerGuid(highestBidder)
                end
                db.asyncQuery("UPDATE `houses` SET `last_bid` = 0, `bid_end` = 0, `highest_bidder` = 0, `bid` = 0 WHERE `id` = " .. house:getId())
            end
        until not result.next(resultId)
        result.free(resultId)
    end

    -- Armazenar cidades no banco de dados
    db.query("TRUNCATE TABLE `towns`")
    for i, town in ipairs(Game.getTowns()) do
        local position = town:getTemplePosition()
        db.query("INSERT INTO `towns` (`id`, `name`, `posx`, `posy`, `posz`) VALUES (" .. town:getId() .. ", " .. db.escapeString(town:getName()) .. ", " .. position.x .. ", " .. position.y .. ", " .. position.z .. ")")
    end
end