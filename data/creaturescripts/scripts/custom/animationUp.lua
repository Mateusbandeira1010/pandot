function onAdvance(player, skill, oldLevel, newLevel)
    if skill ~= SKILL_LEVEL or newLevel <= oldLevel then
        return true
    end

    local position = player:getPosition()
    local efeito = 97
    local shot = 31

    if newLevel > oldLevel then
        position:sendMagicEffect(efeito)
        position:sendMagicEffect(40)
    end

    return true
end
