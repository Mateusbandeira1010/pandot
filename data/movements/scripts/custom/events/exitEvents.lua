function onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	
	-- Battlefield
	BATTLEFIELD:removePlayer(player:getId())

	-- SafeZone
	player:setStorageValue(SAFEZONE.storage, 0)
	SAFEZONE:removePlayer(player:getId())
	
	-- Verifica se CACHE_GAMEPLAYERS é uma tabela
	CACHE_GAMEPLAYERS = CACHE_GAMEPLAYERS or {}
	if type(CACHE_GAMEPLAYERS) ~= "table" then
		print("CACHE_GAMEPLAYERS não é uma tabela ou não foi inicializada.")
		return true
	end

	-- SnowBall
	for pos, players in ipairs(CACHE_GAMEPLAYERS) do
		if player:getId() == players then
			table.remove(CACHE_GAMEPLAYERS, pos)
			return true
		end
	end

	-- General
	player:sendTextMessage(MESSAGE_INFO_DESCR, "You left the event.")
	player:setStorageValue(STORAGEVALUE_EVENTS, 0)
	player:teleportTo(player:getTown():getTemplePosition())
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
end