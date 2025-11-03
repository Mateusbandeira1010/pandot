local outfits = {
    -- Configuração
    dollID = 9693, -- Altere isso para o ID do item que representa o boneco (doll) do outfit

    -- Mensagens da janela principal (A primeira janela que o jogador vê)
    mainTitle = "Escolha um outfit",
    mainMsg = "Você receberá ambos os addons, bem como o outfit que escolher.",

    -- Janela de item já obtido (A janela que aparece quando o jogador já possui o addon)
    ownedTitle = "Ops!",
    ownedMsg = "Você já possui este addon. Por favor, escolha outro.",

    -- Nenhum boneco na mochila (A janela que aparece quando o jogador não possui o boneco do outfit na mochila)
    dollTitle = "Ops!",
    dollMsg = "O boneco do addon deve estar em sua mochila.",
-- End Config
	-- Outfit Table
	[1] = {name = "Citizen", male = 128, female = 136},
	[2] = {name = "Hunter", male = 129, female = 137},
	[3] = {name = "Mage", male = 130, female = 138},
	[4] = {name = "Knight", male = 131, female = 139},
	[5] = {name = "Noble", male = 132, female = 140},
	[6] = {name = "Summoner", male = 133, female = 141},
	[7] = {name = "Warrior", male = 134, female = 142},
	[8] = {name = "Barbarian", male = 143, female = 147},
	[9] = {name = "Druid", male = 144, female = 148},
	[10] = {name = "Wizard", male = 145, female = 149},
	[11] = {name = "Oriental", male = 146, female = 150},
	[12] = {name = "Pirate", male = 151, female = 155},
	[13] = {name = "Assassin", male = 152, female = 156},
	[14] = {name = "Beggar", male = 153, female = 157},
	[15] = {name = "Shaman", male = 154, female = 158},
}
 
function onUse(player, item, fromPosition, itemEx, toPosition, isHotkey)
    player:sendAddonWindow(outfits)
    return true
end