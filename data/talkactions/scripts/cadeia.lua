-- Sistema adaptado por FreaksOT --
-- Tempo em segundos que alguém ficará na prisão --
local default_jail = 600
-- O group ID da permissão para alguém mandar o outro para a cadeia --
local grouprequired = 5
-- StorageValue que o jogador recebe --
local jailedstoragevalue_time = 1338
local jailedstoragevalue_bool = 1339
-- POSIÇÃO DA CADEIA --
local jailpos = {x = 1097, y = 983, z = 7}
-- POSIÇÃO DO LUGAR QUE ELE VOLTARÁ --
local unjailpos = {x = 241, y = 133, z = 7}
-- Lista de jogadores na cadeia --
local jail_list = {}

local function checkJailList()
    for targetID, player in pairs(jail_list) do
        if isPlayer(player) then
            if getPlayerStorageValue(player, jailedstoragevalue_time) < os.time() then
                doTeleportThing(player, unjailpos)
                setPlayerStorageValue(player, jailedstoragevalue_time, 0)
                setPlayerStorageValue(player, jailedstoragevalue_bool, 0)
                jail_list[targetID] = nil
                doPlayerSendTextMessage(player, MESSAGE_STATUS_CONSOLE_ORANGE, 'Você foi solto!')
            end
        else
            jail_list[targetID] = nil
        end
    end
    addEvent(checkJailList, 1000)
end

function onSay(cid, words, param)
    if not jail_list_work or jail_list_work == 0 then
        jail_list_work = 1
        addEvent(checkJailList, 1000)
    end

    if param == '' and (words == '!liberdade' or words == '/liberdade') then
        if getPlayerStorageValue(cid, jailedstoragevalue_time) > os.time() then
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'Você está preso até ' .. os.date("%H:%M:%S", getPlayerStorageValue(cid, jailedstoragevalue_time)) .. ' (Agora são: ' .. os.date("%H:%M:%S", os.time()) .. ').')
        else
            if getPlayerStorageValue(cid, jailedstoragevalue_bool) == 1 then
                table.insert(jail_list, cid)
                doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'Você vai ser expulso da prisão em um segundo.')
            else
                doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'Você não está preso.')
            end
        end
        return true
    end

    local jail_time = -1
    for word in param:gmatch("%w+") do
        if tonumber(word) then
            jail_time = tonumber(word)
        end
    end

    local isplayer = getPlayerByName(param)
    if not isPlayer(isplayer) then
        isplayer = getPlayerByName(param:sub(#tostring(jail_time) + 1))
        if not isPlayer(isplayer) then
            isplayer = getPlayerByName(param:sub(#tostring(jail_time) + 2))
            if not isPlayer(isplayer) then
                isplayer = getPlayerByName(param:sub(#tostring(jail_time) + 3))
            end
        end
    end

    if jail_time ~= -1 then
        jail_time = jail_time * 60
    else
        jail_time = default_jail
    end

    if words == '!jail' or words == '/jail' then
        if getPlayerGroupId(cid) >= grouprequired then
            if isPlayer(isplayer) then
                doTeleportThing(isplayer, jailpos)
                setPlayerStorageValue(isplayer, jailedstoragevalue_time, os.time() + jail_time)
                setPlayerStorageValue(isplayer, jailedstoragevalue_bool, 1)
                table.insert(jail_list, isplayer)
                doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'Você prendeu ' .. getCreatureName(isplayer) .. ' até ' .. os.date("%H:%M:%S", getPlayerStorageValue(isplayer, jailedstoragevalue_time)) .. ' (Agora são: ' .. os.date("%H:%M:%S", os.time()) .. ').')
                doPlayerSendTextMessage(isplayer, MESSAGE_INFO_DESCR, 'Você foi preso devido a má conduta por ' .. getCreatureName(cid) .. ' até ' .. os.date("%H:%M:%S", getPlayerStorageValue(isplayer, jailedstoragevalue_time)) .. ' (Agora são: ' .. os.date("%H:%M:%S", os.time()) .. ').')
                doPlayerSendTextMessage(isplayer, MESSAGE_INFO_DESCR, 'Quando a sua pena acabar, diga !liberdade ou /liberdade para voltar ao templo.')
                return true
            else
                doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "O player com este nome não existe ou está offline.")
                return true
            end
        else
            return false
        end
    elseif words == '!unjail' or words == '/unjail' then
        if getPlayerGroupId(cid) >= grouprequired then
            if isPlayer(isplayer) then
                doTeleportThing(isplayer, unjailpos)
                setPlayerStorageValue(isplayer, jailedstoragevalue_time, 0)
                setPlayerStorageValue(isplayer, jailedstoragevalue_bool, 0)
                jail_list[isplayer] = nil
                doPlayerSendTextMessage(isplayer, MESSAGE_STATUS_CONSOLE_ORANGE, getCreatureName(cid) .. ' vou deixar você sair da prisão!')
                doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'Você soltou ' .. getCreatureName(isplayer) .. '.')
            else
                doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "O player com este nome não existe ou está offline.")
            end
            return true
        else
            return false
        end
    end

    return false
end
