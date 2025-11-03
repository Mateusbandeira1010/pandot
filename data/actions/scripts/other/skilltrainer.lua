local statues = {
    [18488] = SKILL_SWORD,      -- ID da estátua para treinamento de sword
    [18489] = SKILL_AXE,        -- ID da estátua para treinamento de axe
    [18490] = SKILL_CLUB,       -- ID da estátua para treinamento de club
    [18491] = SKILL_DISTANCE,   -- ID da estátua para treinamento de distância
    [18492] = SKILL_MAGLEVEL    -- ID da estátua para treinamento de magia
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local skill = statues[item:getId()]
    if not skill then
        player:sendCancelMessage("Esta estátua não está configurada corretamente.")
        return true
    end

    if player:isPzLocked() then
        player:sendCancelMessage("Você não pode usar isso enquanto estiver com PZ Lock.")
        return true
    end

    -- Pegando o nível atual da skill
    local currentSkill = player:getSkillLevel(skill)
    local trainingAmount = 10  -- Incrementa 10 pontos para o skill, ajuste conforme necessário

    -- Atualizando o nível da skill usando doPlayerAddSkillTry
    player:doPlayerAddSkillTry(skill, trainingAmount)

    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Seu treinamento foi aplicado com sucesso!")

    -- Excluir ou fazer outra ação, como remover o item
    player:remove()

    return true
end