function onPrepareDeath(cid)
    -- Verifica se o jogador está dentro do castelo e o remove
    if Castle48h:memberInside(cid) then
        Castle48h:memberInside(cid, false) -- Atualiza o estado do jogador como fora do castelo
    end

    -- Se o evento está ativo, remove o jogador da lista de invasores
    if Castle48h:eventState() == CASTLE48H_STATE_OPEN then
        Castle48h.invaders[getCreatureName(cid)] = nil -- Ajustado para getCreatureName
    end

    return true
end

function onLogin(cid)
    local guildId = getPlayerGuildId(cid)
    
    -- Verifica se o jogador ainda está registrado como membro e se sua guild é a dominante
    if Castle48h:memberInside(cid) and (guildId == 0 or guildId ~= Castle48h.dominant) then
        Castle48h:expulsePlayer(cid) -- Expulsa o jogador se ele não pertencer à guild dominante
    end

    registerCreatureEvent(cid, 'Castle48hDeath') -- Alterado para registerCreatureEvent para o TFS 1.5
    return true
end

function onThink(cid)
    -- Verifica se o evento está em andamento e atualiza a atividade dos jogadores invasores
    if Castle48h:eventState() == CASTLE48H_STATE_OPEN then
        if Castle48h.invaders[getCreatureName(cid)] then -- Ajustado para getCreatureName
            local id = getPlayerGUID(cid)
            
            -- Inicializa a contagem de jogadores ativos, se ainda não existir
            if not Castle48h.activePlayers[id] then
                Castle48h.activePlayers[id] = 0
            end
            
            -- Incrementa a atividade do jogador
            Castle48h.activePlayers[id] = Castle48h.activePlayers[id] + 1
        end
    end
    return true
end