-- Define BoostedCreature.messages.escolhida com uma mensagem padrão, se não estiver inicializada
BoostedCreature = BoostedCreature or {}
BoostedCreature.messages = BoostedCreature.messages or {}
BoostedCreature.messages.escolhida = BoostedCreature.messages.escolhida or "Criatura %s está com %d%% de experiência e %d%% de loot."

function onStartup()
    BoostedCreature:start()
    if BoostedCreature.db then
        db.query(string.format("UPDATE `boost_creature` SET `name` = '%s', `exp` = %d, `loot` = %d", firstToUpper(boostCreature[1].name), boostCreature[1].exp, boostCreature[1].loot))
    end
    return true
end

function onThink(interval)
    if BoostedCreature.messages and BoostedCreature.messages.escolhida then
        Game.broadcastMessage(
            BoostedCreature.messages.prefix .. 
            BoostedCreature.messages.escolhida:format(
                firstToUpper(boostCreature[1].name), 
                boostCreature[1].exp, 
                boostCreature[1].loot
            )
        )
    else
        print("Erro: 'BoostedCreature.messages.escolhida' está nil")
    end
    return true
end