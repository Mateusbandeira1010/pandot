-- =========================================
-- Pedra Mágica - Aura Permanente
-- Compatível com TFS 1.5
-- =========================================

local AURA_STORAGE = 55660      -- storage que marca a aura ativa
local AURA_INTERVAL = 2000      -- tempo entre efeitos (2 segundos)
local AURA_EFFECT = CONST_ME_HOLYAREA  -- efeito visual da aura

-- Função para repetir o efeito visual continuamente
local function repeatAuraEffect(playerId)
    local player = Player(playerId)
    if not player or not player:isPlayer() then
        return
    end

    if player:getStorageValue(AURA_STORAGE) == 1 then
        player:getPosition():sendMagicEffect(AURA_EFFECT)
        addEvent(repeatAuraEffect, AURA_INTERVAL, playerId)
    end
end

function onUse(player, item, fromPosition, target, isHotkey)
    -- Se já tem aura ativa
    if player:getStorageValue(AURA_STORAGE) == 1 then
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Você já está com a aura da Pedra Mágica ativa.")
        return true
    end

    -- Ativa a aura
    player:setStorageValue(AURA_STORAGE, 1)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "Você agora está cercado por uma aura mágica permanente!")
    player:getPosition():sendMagicEffect(AURA_EFFECT)
    item:remove(1)

    -- Inicia o loop do efeito visual
    addEvent(repeatAuraEffect, AURA_INTERVAL, player:getId())

    return true
end
