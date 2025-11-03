function onThink()
    -- Mensagem que será enviada
    local message = "Está preso?\nSem saída?\nPreguiça de andar?\nEntão diga\n!fly"
    
    -- Envia a mensagem para todos os jogadores
    for _, player in ipairs(Game.getPlayers()) do
        player:sendTextMessage(MESSAGE_STATUS_WARNING, message)
    end
    
    return true
end