local FRASES = {"Afk!", "Ausente"}
local TEMPO = 3

local function doSendAutoMessage(cid, pos)
    if isCreature(cid) then
        local npos = getThingPos(cid)
        if pos.x == npos.x and pos.y == npos.y and pos.z == npos.z then
            doCreatureSay(cid, FRASES[math.random(#FRASES)], TALKTYPE_ORANGE_1)
            doSendMagicEffect(npos, CONST_ME_MAGIC_BLUE)
            -- Use uma função anônima para passar os argumentos necessários
            addEvent(function() doSendAutoMessage(cid, npos) end, TEMPO * 1000)
        end
    end
end

function onSay(cid, words, param)
    local pos = getThingPos(cid)
    doCreatureSay(cid, FRASES[math.random(#FRASES)], TALKTYPE_ORANGE_1)
    doSendMagicEffect(pos, CONST_ME_MAGIC_BLUE)
    doCreatureSay(cid, "Ausente Aki, Nao Incomoda, Pera.", TALKTYPE_ORANGE_1)
    doPlayerPopupFYI(cid, "Voce esta afk! Ande para sair!")
    addEvent(function() doSendAutoMessage(cid, pos) end, TEMPO * 1000)
    return true
end