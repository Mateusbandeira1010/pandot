local config = {
	storage = 30060, -- Storage para verificar se o jogador pode pegar novamente.
	actionId = 15157, -- action id do baú.
	timeToReward = 24, -- Tempo em horas pra pegar o bau novamente.
	itemsList = {
	
		{id = 9971, count = 100, chance = 90}, 
		{id = 5957, count = 1, chance = 90},
		{id = 1429, count = 2, chance = 90},
		{id = 2091, count = 1, chance = 20},
		{id = 2092, count = 1, chance = 20},
		{id = 56728, count = 3, chance = 45},
		{id = 56727, count = 3, chance = 55},
		{id = 2346, count = 2, chance = 89},
		{id = 9693, count = 1, chance = 50},
		{id = 9020, count = 50, chance = 50},
	},
}

local function generateItemList()
	local finalList = {}
	for _, item in ipairs(config.itemsList) do
		local itemRand = math.random(100) -- random chance for each individual item listed in the list
		if itemRand <= item.chance then
			finalList[#finalList + 1] = item -- insert item into a new index of finalList
		end
	end
	return finalList
end

local function getMinutes(seconds)
	return math.floor(seconds/60)
end

local rewardChest = Action()

function rewardChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local generateList = generateItemList()
	while #generateList == 0 do
		generateList = generateItemList()
	end

	if player:getStorageValue(config.storage) > os.time() then
		--print(player:getStorageValue(config.storage))
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format("You need wait more %d minutes to take this again!", getMinutes(player:getStorageValue(config.storage) - os.time())))
		return false
	end

	for _, item in ipairs(generateList) do
		if player:addItem(item.id, item.count) then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format('Congratulations, you won %d %s(s).', item.count, ItemType(item.id):getName()))
			player:setStorageValue(config.storage, os.time() + config.timeToReward * 60 * 60)
			return true
		end
	end

	return true
end

rewardChest:aid(config.actionId)
rewardChest:register()
