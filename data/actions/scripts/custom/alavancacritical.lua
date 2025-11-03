local config = {
    money = 5000000, -- Dinheiro que vai custar (50kk)
    item = 56727, -- ID do item que vai vender
    count = 1, -- Quantidade
    AlavancaItemIdFROM = 9825,
    AlavancaItemIdTO = 9826
}

function onUse(player, item, fromPosition, target, toPosition)
    local pos = player:getPosition()

    if item.itemid == config.AlavancaItemIdTO then
        -- Verifica se o jogador tem o dinheiro suficiente
        if player:removeMoney(config.money) then
            player:addItem(config.item, config.count)
            player:sendTextMessage(MESSAGE_STATUS_DEFAULT, "Você acaba de comprar Critical ".. config.count .." ".. getItemName(config.item) ..".")
            player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
        else
            player:sendTextMessage(MESSAGE_STATUS_DEFAULT, "Desculpe, você precisa de 50kk para comprar um CRITICAL.")
            player:getPosition():sendMagicEffect(CONST_ME_POFF)
        end
        -- Muda a alavanca para 1946 após a venda
        item:transform(config.AlavancaItemIdFROM)
    elseif item.itemid == config.AlavancaItemIdFROM then
        -- Apenas transforma a alavanca de volta para 1945
        item:transform(config.AlavancaItemIdTO)
    end

    return true
end