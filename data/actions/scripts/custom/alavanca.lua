local config = {
    AlavancaItemIdFROM = 1946,
    AlavancaItemIdTO = 1945
}

function onUse(player, item, fromPosition, target, toPosition)
    if item.itemid == config.AlavancaItemIdFROM then
        item:transform(config.AlavancaItemIdTO) -- Transforma a alavanca de 1946 para 1945
    elseif item.itemid == config.AlavancaItemIdTO then
        item:transform(config.AlavancaItemIdFROM) -- Transforma a alavanca de 1945 para 1946
    end
    return true
end