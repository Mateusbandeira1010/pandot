local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)
local talkState = {}
local moneyTo = {}
local playerTo = {}

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

local function isValidMoney(money)
    return tonumber(money) and money > 0 and money < 999999999
end

function creatureSayCallback(cid, type, msg)
    local player = Player(cid)
    if not player or not npcHandler:isFocused(cid) then
        return false
    end

    if msgcontains(msg, 'help') or msgcontains(msg, 'offer') then
        npcHandler:say("I can help you check your {balance}, {deposit} money, {withdraw} it, or {transfer} money to another player.", cid)
        talkState[cid] = 0

    -- Balance
    elseif msgcontains(msg, 'balance') then
        npcHandler:say("Your account balance is " .. player:getBankBalance() .. " gold.", cid)
        talkState[cid] = 0

    -- Deposit
    elseif msgcontains(msg, 'deposit all') then
        moneyTo[cid] = player:getMoney()
        if moneyTo[cid] < 1 then
            npcHandler:say("You don't have any money to deposit.", cid)
        else
            npcHandler:say("Would you like to deposit " .. moneyTo[cid] .. " gold?", cid)
            talkState[cid] = 2
        end
    elseif msgcontains(msg, 'deposit') then
        npcHandler:say("Please tell me how much gold you would like to deposit.", cid)
        talkState[cid] = 1
    elseif talkState[cid] == 1 then
        moneyTo[cid] = tonumber(msg)
        if isValidMoney(moneyTo[cid]) then
            npcHandler:say("Would you like to deposit " .. moneyTo[cid] .. " gold?", cid)
            talkState[cid] = 2
        else
            npcHandler:say("That is not a valid amount to deposit.", cid)
            talkState[cid] = 0
        end
    elseif talkState[cid] == 2 then
        if msgcontains(msg, 'yes') then
            if player:removeMoney(moneyTo[cid]) then
                player:setBankBalance(player:getBankBalance() + moneyTo[cid])
                npcHandler:say("You have deposited " .. moneyTo[cid] .. " gold. Your new balance is " .. player:getBankBalance() .. " gold.", cid)
            else
                npcHandler:say("You don't have enough money.", cid)
            end
        elseif msgcontains(msg, 'no') then
            npcHandler:say("As you wish.", cid)
        end
        talkState[cid] = 0

    -- Withdraw
    elseif msgcontains(msg, 'withdraw') then
        npcHandler:say("Please tell me how much gold you would like to withdraw.", cid)
        talkState[cid] = 6
    elseif talkState[cid] == 6 then
        moneyTo[cid] = tonumber(msg)
        if isValidMoney(moneyTo[cid]) then
            npcHandler:say("Would you like to withdraw " .. moneyTo[cid] .. " gold?", cid)
            talkState[cid] = 7
        else
            npcHandler:say("That is not a valid amount to withdraw.", cid)
            talkState[cid] = 0
        end
    elseif talkState[cid] == 7 then
        if msgcontains(msg, 'yes') then
            if player:getBankBalance() >= moneyTo[cid] then
                if player:addMoney(moneyTo[cid]) then
                    player:setBankBalance(player:getBankBalance() - moneyTo[cid])
                    npcHandler:say("Here is your " .. moneyTo[cid] .. " gold. Your new balance is " .. player:getBankBalance() .. " gold.", cid)
                else
                    npcHandler:say("You can't carry that much money.", cid)
                end
            else
                npcHandler:say("You don't have enough money in your account.", cid)
            end
        elseif msgcontains(msg, 'no') then
            npcHandler:say("As you wish.", cid)
        end
        talkState[cid] = 0

    -- Transfer
    elseif msgcontains(msg, 'transfer') then
        npcHandler:say("Please tell me the amount of gold you would like to transfer.", cid)
        talkState[cid] = 11
    elseif talkState[cid] == 11 then
        moneyTo[cid] = tonumber(msg)
        if isValidMoney(moneyTo[cid]) then
            npcHandler:say("Who would you like to transfer " .. moneyTo[cid] .. " gold to?", cid)
            talkState[cid] = 12
        else
            npcHandler:say("That is not a valid amount to transfer.", cid)
            talkState[cid] = 0
        end
    elseif talkState[cid] == 12 then
        playerTo[cid] = msg
        if player:getName() == playerTo[cid] then
            npcHandler:say("You cannot transfer money to yourself.", cid)
            talkState[cid] = 0
        elseif Player(playerTo[cid]) then
            npcHandler:say("Do you want to transfer " .. moneyTo[cid] .. " gold to " .. playerTo[cid] .. "?", cid)
            talkState[cid] = 13
        else
            npcHandler:say("That player does not exist.", cid)
            talkState[cid] = 0
        end
    elseif talkState[cid] == 13 then
        if msgcontains(msg, 'yes') then
            if player:getBankBalance() >= moneyTo[cid] then
                player:setBankBalance(player:getBankBalance() - moneyTo[cid])
                local recipient = Player(playerTo[cid])
                recipient:setBankBalance(recipient:getBankBalance() + moneyTo[cid])
                npcHandler:say("You have transferred " .. moneyTo[cid] .. " gold to " .. playerTo[cid] .. ".", cid)
            else
                npcHandler:say("You don't have enough money in your account.", cid)
            end
        elseif msgcontains(msg, 'no') then
            npcHandler:say("As you wish.", cid)
        end
        talkState[cid] = 0
    end
    return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())