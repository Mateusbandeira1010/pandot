local statues = {
    [18488] = SKILL_SWORD,
    [18489] = SKILL_AXE,
    [18490] = SKILL_CLUB,
    [56999] = SKILL_DISTANCE,
    [18492] = SKILL_MAGLEVEL
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local skill = statues[item:getId()]
    
    -- Verificar se o jogador está em PZ
    if player:isPzLocked() then
        return false
    end

    -- Verificar se o item é válido
    if skill then
        -- Armazenar o tempo de início do treinamento offline
        player:setStorageValue(1001, os.time())  -- Armazenando o tempo de início (ID do armazenamento pode ser qualquer valor livre)

        -- Iniciar o treinamento offline
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Seu treinamento offline foi iniciado!")
        
        -- Você pode definir a skill do jogador para começar o treinamento offline.
        -- Aqui, você pode adicionar um sistema para iniciar o treinamento ou aumentar o skill enquanto o jogador estiver offline.

        player:remove()  -- Remover o jogador após iniciar o treinamento offline
    else
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Este item não é válido para treinamento.")
    end

    return true
end