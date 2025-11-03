local aura = Action()

function aura.onUse(player, item)
    -- Verifica se o jogador já possui a aura
    if player:getStorageValue(76015) == 1 then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You already have this aura.")
    else
        -- Adiciona o efeito visual ou "aura" (você pode definir um efeito ou lógica específica aqui)
        local auraEffect = 261 -- Substitua pelo ID do efeito que deseja exibir
        player:getPosition():sendMagicEffect(auraEffect) -- Mostra o efeito no jogador

        -- Marca que o jogador já tem a aura permanentemente
        player:setStorageValue(76015, 1)

        -- Adiciona a aura permanentemente ao jogador
        player:addCondition(createAuraCondition())

        -- Remove o item usado
        item:remove(1)

        -- Envia uma mensagem de confirmação ao jogador
        player:sendTextMessage(MESSAGE_INFO_DESCR, "A new aura cosmetic has been added to your clothes.")
    end
    return true
end

-- Função para criar a condição da aura permanente
function createAuraCondition()
    local condition = Condition(CONDITION_GLOW)  -- Usando a condição glow como exemplo
    condition:setTicks(-1)  -- O efeito vai durar permanentemente
    condition:setSubId(1)   -- Para garantir que a aura seja única para o jogador
    condition:setParam(CONDITION_PARAM_EFFECT, 261)  -- Define o efeito visual da aura
    return condition
end

-- Define o ID do item que ativa a aura
aura:id(56722)
aura:register()
