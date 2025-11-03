local tasks = {
    [1] = {questStarted = 1713, questStorage = 75001, killsRequired = 1000, raceName = "Donate Frost Dragon", rewards = {first = {enable = true, type = "exp", values = 400000}, second = {enable = true, type = "money", values = 10000000}, third = {enable = false, type = nil, values = {nil, nil}}}},
    [2] = {questStarted = 1714, questStorage = 75002, killsRequired = 600, raceName = "Triple Medusa", rewards = {first = {enable = true, type = "exp", values = 500000}, second = {enable = true, type = "money", values = 80000000}, third = {enable = false, type = nil, values = {nil, nil}}}},
    [3] = {questStarted = 1715, questStorage = 75003, killsRequired = 500, raceName = "Donate Grim Reaper", rewards = {first = {enable = true, type = "exp", values = 60000}, second = {enable = true, type = "money", values = 20000000}, third = {enable = false, type = nil, values = {nil, nil}}}},
    [4] = {questStarted = 1716, questStorage = 75004, killsRequired = 666, raceName = "Donate Demon", rewards = {first = {enable = true, type = "exp", values = 70000}, second = {enable = true, type = "money", values = 30000000}, third = {enable = false, type = nil, values = {nil, nil}}}},
    [5] = {questStarted = 1717, questStorage = 75005, killsRequired = 1400, raceName = "Champion Warlock", rewards = {first = {enable = true, type = "exp", values = 80000}, second = {enable = true, type = "money", values = 40000000}, third = {enable = false, type = nil, values = {nil, nil}}}},
    [6] = {questStarted = 1718, questStorage = 75006, killsRequired = 5000, raceName = "Draken Elite", rewards = {first = {enable = true, type = "exp", values = 90000}, second = {enable = true, type = "money", values = 100000000}, third = {enable = false, type = nil, values = {nil, nil}}}},
    [7] = {questStarted = 1719, questStorage = 75007, killsRequired = 8000, raceName = "Terramite", rewards = {first = {enable = true, type = "exp", values = 1000000}, second = {enable = true, type = "money", values = 130000000}, third = {enable = false, type = nil, values = {nil, nil}}}},
    [8] = {questStarted = 1720, questStorage = 75008, killsRequired = 15000, raceName = "Devil Flamebeast", rewards = {first = {enable = true, type = "exp", values = 1100000}, second = {enable = true, type = "money", values = 200000000}, third = {enable = false, type = nil, values = {nil, nil}}}},
    [9] = {questStarted = 1721, questStorage = 75009, killsRequired = 30000, raceName = "Spider Fiery", rewards = {first = {enable = true, type = "exp", values = 1200000}, second = {enable = true, type = "money", values = 300000000}, third = {enable = true, type = "boss", values = {x = 412, y = 426, z = 7}}}}
}

local storage = 74521

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)
local talkState = {}

-- Adiciona a palavra-chave "hi" para iniciar a conversa
function onGreet(cid)
    npcHandler:say("Hello, " .. Player(cid):getName() .. "! I can offer you tasks. Just ask me about {task} or {report}.", cid)
    return true
end

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

function creatureSayCallback(cid, type, msg)
    local s = Player(cid):getStorageValue(storage)

    if not npcHandler:isFocused(cid) then
        return false
    end
    local player = Player(cid)

    if msgcontains(msg, 'task') then
        if s < 1 then
            player:setStorageValue(storage, 1)
            s = 1
        end

        if tasks[s] then
            if player:getStorageValue(tasks[s].questStarted) < 1 then
                if player:getStorageValue(tasks[s].questStorage) < 0 then
                    player:setStorageValue(tasks[s].questStorage, 0)
                end

                player:setStorageValue(tasks[s].questStarted, 1)
                npcHandler:say('You have started the task number ' .. s .. ', in this task you need to kill ' .. tasks[s].killsRequired .. ' ' .. tasks[s].raceName .. '.', cid)
            else
                npcHandler:say('You are currently working on the task to kill ' .. tasks[s].raceName .. '.', cid)
            end
        else
            print("[Warning - Error::Killing in the name of::Tasks config] Task index " .. s .. " does not exist.")
        end

    elseif msgcontains(msg, 'report') then
        if tasks[s] and player:getStorageValue(tasks[s].questStarted) > 0 then
            if player:getStorageValue(tasks[s].questStorage) >= tasks[s].killsRequired then
                npcHandler:say('Great!... You have finished task number ' .. s .. '. Good job.', cid)
                player:setStorageValue(storage, s + 1)

                -- Gerenciamento de Recompensas
                for _, reward in ipairs({"first", "second", "third"}) do
                    local rewardData = tasks[s].rewards[reward]
                    if rewardData.enable then
                        if rewardData.type == "boss" then
                            player:teleportTo(rewardData.values)
                        elseif rewardData.type == "exp" then
                            player:addExperience(rewardData.values)
                        elseif rewardData.type == "item" then
                            player:addItem(rewardData.values[1], rewardData.values[2])
                        elseif rewardData.type == "money" then
                            player:addMoney(rewardData.values)
                        elseif rewardData.type == "storage" then
                            player:setStorageValue(rewardData.values[1], rewardData.values[2])
                        end
                    end
                end
            else
                npcHandler:say('Current ' .. player:getStorageValue(tasks[s].questStorage) .. ' ' .. tasks[s].raceName .. ' killed, you need to kill ' .. tasks[s].killsRequired .. '.', cid)
            end
        else
            npcHandler:say('You have not started any task.', cid)
        end
    end
    return true
end

npcHandler:setCallback(CALLBACK_GREET, onGreet)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())