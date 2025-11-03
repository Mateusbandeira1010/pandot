function onSay(cid, words, param)
    local itemId = 2553
    local player = Player(cid)
    
    if player then
        player:addItem(itemId, 1)
        return false -- Não exibir mensagem
    end

    return true -- Exibir mensagem padrão (não deve chegar aqui)
end