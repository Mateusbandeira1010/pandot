local exhaustTime = 3 -- Tempo de exaustão em segundos
local lastUse = {} -- Armazena o último uso do comando por jogador

function onSay(cid, words, param)
  local playerId = cid
  local currentTime = os.time()

  -- Verifica se o jogador já usou o comando recentemente
  if lastUse[playerId] and (currentTime - lastUse[playerId]) < exhaustTime then
    doPlayerSendCancel(playerId, "Você precisa esperar " .. exhaustTime .. " segundos antes de usar o comando novamente.")
    return true
  end

  -- Atualiza o último uso do comando para o jogador
  lastUse[playerId] = currentTime

  -- Verifica quanto dinheiro o jogador tem
  local playerMoney = getPlayerMoney(cid)

  if playerMoney > 0 then
    -- Remove o dinheiro do jogador
    doPlayerRemoveMoney(cid, playerMoney)

    -- Adiciona o valor ao saldo bancário do jogador
    local currentBalance = getPlayerBalance(cid)
    doPlayerSetBalance(cid, currentBalance + playerMoney)

    -- Envia a mensagem de confirmação
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, 
      "Alright, you have added the amount of " .. playerMoney .. " gold to your balance. You can withdraw your money anytime you want to.")
  else
    -- Se o jogador não tem dinheiro
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You don't have any money to deposit.")
  end

  return true
end