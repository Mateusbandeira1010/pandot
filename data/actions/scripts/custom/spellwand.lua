local items = {
    [7386] = {value = 4800}, -- mercenary sword
    [2475] = {value = 6000}, -- warrior helmet
    [2536] = {value = 9000}, -- medusa shield 
    [2432] = {value = 10000}, -- fire axe
    [2514] = {value = 50000}, -- mastermind shield
    [7382] = {value = 10000}, -- demonrage sword
    [2472] = {value = 200000}, -- magic plate armor
    [2387] = {value = 400}, -- double axe
    [2462] = {value = 4000}, -- devil helmet 
    [2413] = {value = 480}, -- broadsword
    [2414] = {value = 10000}, -- dragon lance
    [2392] = {value = 3000}, -- fire sword
    [2498] = {value = 40000}, -- royal helmet 
    [2476] = {value = 5000}, -- knight armor
    [2195] = {value = 40000}, -- boots of haste
    [7456] = {value = 4800}, -- noble axe
    [2396] = {value = 4000}, -- ice rapier
    [2528] = {value = 4000}, -- tower shield
    [7402] = {value = 15000}, -- dragon slayer
    [2492] = {value = 40000}, -- dragon scale mail
    [2479] = {value = 20000}, -- stranger helmet
    [2520] = {value = 30000}, -- demon shield
    [2470] = {value = 80000}, -- golden legs
    [2488] = {value = 15000}, -- crown legs
    [2645] = {value = 15000}, -- steel boots
    -- Adicione o restante dos itens aqui...
}

local EXHAUSTION_TIME = 2000 -- Tempo de exaustão em milissegundos

function onUse(player, item, fromPosition, target, toPosition)
    if target.itemid == item.itemid then
        local str = ""
        for itemId, info in pairs(items) do
            local itemType = ItemType(itemId)
            if itemType then
                local itemName = itemType:getName():gsub("^%l", string.upper)
                str = str .. itemName .. ": " .. info.value .. " gold coins\n"
            end
        end
        player:showTextDialog(6533, "Item Name: Price\n-----------------------------\n" .. str)
        return true
    end

    local itemInfo = items[target.itemid]
    if itemInfo then
        local lastSellTime = player:getStorageValue(124514)
        local currentTime = os.time() * 1000

        if lastSellTime ~= -1 and (currentTime - lastSellTime < EXHAUSTION_TIME) then
            player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "Você precisa esperar antes de vender outro item!")
            return true
        end

        local count = player:getItemCount(target.itemid)
        if count > 0 then
            local itemType = ItemType(target.itemid)
            local itemName = itemType:getName()
            local pluralName = itemType:getPluralName() or itemName .. "s"
            player:removeItem(target.itemid, count)
            local totalValue = itemInfo.value * count

            local currentBalance = player:getBankBalance()
            player:setBankBalance(currentBalance + totalValue)

            player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "Voce vendeu " .. count .. " " .. (count == 1 and itemName or pluralName) .. " por " .. totalValue .. " gold coins. O valor foi depositado diretamente em sua conta bancaria.")

            player:setStorageValue(12345, currentTime)
        else
            player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "Voce nao possui esse item. Apenas itens no inventario podem ser vendidos; itens equipados nao serao vendidos!")
        end
    else
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "Nao foi possivel vender esse item. Confira a lista de itens disponiveis.")
        fromPosition:sendMagicEffect(CONST_ME_POFF)
    end
    return true
end