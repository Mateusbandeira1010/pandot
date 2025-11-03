local backpackId = 1988  -- Defina o ID da backpack (ID da backpack comum)

function onSay(player, words, param)
    -- Adicionar a backpack no inventário do jogador
    local backpack = player:addItem(backpackId, 1)

    -- Se a backpack foi adicionada, aplica o efeito azul no jogador
    if backpack then
        player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
    end

    return false
end