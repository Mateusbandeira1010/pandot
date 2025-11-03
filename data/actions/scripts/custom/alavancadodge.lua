local config = {
    money = 5000000, -- Dinheiro que vai custar (50kk)
    item = 56728, -- ID do item que vai vender (Dodge)
    count = 1, -- Quantidade
    AlavancaItemIdFROM = 9825, -- ID inicial da alavanca
    AlavancaItemIdTO = 9826 -- ID da alavanca após puxar
}

function onUse(player, item, fromPosition, target, toPosition)
    local pos = player:getPosition()

    -- Verifica se a alavanca está no estado inicial (1945)
    if item.itemid == config.AlavancaItemIdFROM then
        -- Verifica se o jogador tem dinheiro suficiente
        if player:removeMoney(config.money) then
            player:addItem(config.item, config.count) -- Adiciona o item ao jogador
            player:sendTextMessage(MESSAGE_STATUS_DEFAULT, "Você acaba de comprar Dodge " .. config.count .. " " .. getItemName(config.item) .. ".")
            pos:sendMagicEffect(CONST_ME_MAGIC_BLUE)
        else
            player:sendTextMessage(MESSAGE_STATUS_DEFAULT, "Desculpe, você precisa de 50kk para comprar um Dodge.")
            pos:sendMagicEffect(CONST_ME_POFF)
        end
        -- Muda a alavanca para o outro estado (1946)
        item:transform(config.AlavancaItemIdTO)

    -- Se a alavanca estiver no estado 1946, muda de volta para 1945
    elseif item.itemid == config.AlavancaItemIdTO then
        item:transform(config.AlavancaItemIdFROM)
    end

    return true
end
