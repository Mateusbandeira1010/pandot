function onTime()
    -- Código do fechamento do castelo
    realCastle.close()
end

-- Registrar o evento no global events
function onStartup()
    -- Definindo o tempo que o evento deve ser executado (exemplo: a cada 24 horas)
    addEvent(onTime, 24 * 60 * 60 * 1000)  -- O tempo está em milissegundos, ou seja, 24 horas.
end