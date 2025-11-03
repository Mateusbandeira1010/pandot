local action = Action()

function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local price = 10000000  -- 50kk
    local itemID = 31209  -- Substitua pelo ID do item que você deseja entregar
    local quantity = 500  -- Quantidade do item a ser entregue
    
    -- Verifica se o jogador tem dinheiro suficiente
    if player:getMoney() >= price then
        -- Remove o dinheiro do jogador
        player:removeMoney(price)

        -- Dá o item ao jogador
        player:addItem(itemID, quantity)

        -- Mensagem de sucesso
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce recebeu " .. quantity .. " unidades do item " .. getItemNameById(itemID) .. "!")

        -- Move a alavanca visualmente
        if item.itemid == 9825 then
            item:transform(9826) -- Muda para o estado ativado
        else
            item:transform(9825) -- Muda para o estado desativado
        end
    else
        -- Mensagem de erro caso não tenha dinheiro suficiente
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Voce nao tem dinheiro suficiente para usar esta alavanca!")
    end
    return true
end

action:aid(34935)  -- ID da alavanca
action:register()
