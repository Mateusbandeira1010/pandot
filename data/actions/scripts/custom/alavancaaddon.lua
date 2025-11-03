local config = {
    money = 3000000, -- Dinheiro que vai custar (30kk)
    item = 9693, -- ID do item que vai vender
    count = 1, -- Quantidade
    AlavancaItemIdFROM = 9825, -- ID inicial da alavanca
    AlavancaItemIdTO = 9826 -- ID para a qual a alavanca irá se transformar
}

function onUse(player, item, fromPosition, target, toPosition)
    local pos = player:getPosition()

    -- Verifica se a alavanca está no estado inicial (1945)
    if item.itemid == config.AlavancaItemIdFROM then
        -- Verifica se o jogador tem dinheiro suficiente
        if player:removeMoney(config.money) then
            player:addItem(config.item, config.count) -- Adiciona o item ao jogador
            player:sendTextMessage(MESSAGE_STATUS_DEFAULT, "Você comprou " .. config.count .. " " .. getItemName(config.item) .. ".")
            pos:sendMagicEffect(CONST_ME_MAGIC_BLUE)
        else
            player:sendTextMessage(MESSAGE_STATUS_DEFAULT, "Você precisa de 30kk para comprar este item.")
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