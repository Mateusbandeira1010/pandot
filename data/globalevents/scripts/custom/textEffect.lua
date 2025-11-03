function onThink(interval)
    local effects = {
     {position = Position(998, 1213, 7), effect = 29},
        {position = Position(998, 1215, 7), effect = 29},
        {position = Position(998, 1213, 7), text = "[PREMIUM]", effect = 40, say = true, color = math.random(1,255)},
        {position = Position(1000, 1202, 7), text = "MinGames", effect = 18, say = true, color = math.random(1,255)},
       -- {position = Position(988, 1207, 7), text = "SuperUP", effect = 18, say = true, color = math.random(1,255)},
{position = Position(1037, 1029, 7), text = "Welcome", effect = 18, say = true, color = math.random(1,255)},
{position = Position(1018, 1030, 7), text = "Vip2", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1735, 1648, 14), text = "acesso proxima quest", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1109, 151, 15), text = "acesso proxima quest 5", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1603, 442, 15), text = "acesso quest 9", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1761, 1434, 15), text = "acesso set quest 4", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1843, 1634, 15), text = "acesso set quest3", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1846, 1634, 15), text = "conclua a quest final", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1044, 1020, 7), text = "Critical", effect = 40, say = true, color = math.random(1,255)},
{position = Position(1043, 1020, 7), text = "Dodge", effect = 40, say = true, color = math.random(1,255)},
{position = Position(1041, 1020, 7), text = "Addon", effect = 40, say = true, color = math.random(1,255)},
{position = Position(1042, 1020, 7), text = "Stamina", effect = 40, say = true, color = math.random(1,255)},
--{position = Position(996, 1208, 7), text = "Cities", effect = 18, say = true, color = math.random(1,255)},
{position = Position(995, 1208, 7), text = "Boss", effect = 18, say = true, color = math.random(1,255)},
{position = Position(1017, 1020, 7), text = "Mining", effect = 45, color = math.random(1,255)},
{position = Position(1027, 1030, 7), text = "Castle 24H", effect = 7, say = true, color = math.random(1,255)},
{position = Position(1027, 1029, 7), text = "+House", effect = 7, say = true, color = math.random(1,255)},
{position = Position(1027, 1028, 7), text = "Quest Vip2", effect = 7, say = true, color = math.random(1,255)},
{position = Position(1653, 1108, 8), text = "Back", effect = 45, say = true, color = math.random(1,255)},
{position = Position(1545, 1067, 4), text = "Exit", effect = 1, say = true, color = math.random(1,255)},
{position = Position(1032, 1024, 7), text = "Hunts", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1038, 1018, 7), text = "Donate", effect = 7, say = true, color = math.random(1,255)},
{position = Position(1033, 1024, 7), text = "Trainers", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1028, 1024, 7), text = "Quests", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1033, 1020, 7), text = "roulette", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1031, 1024, 7), text = "Vip1", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1098, 899, 7), text = "Templo", effect = 49, say = false, color = math.random(1,255)},
{position = Position(1027, 1024, 7), text = "Task", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1022, 1020, 7), text = "Edron", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1025, 1020, 7), text = "Roshamuul", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1023, 1020, 7), text = "Venon", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1050, 1024, 7), text = "Forja System", effect = 57, say = false, color = math.random(1,255)},
{position = Position(1023, 1030, 7), text = "Crafting", effect = 49, say = false, color = math.random(1,255)},
{position = Position(1029, 1023, 7), text = "Execise Training", effect = 49, say = false, color = math.random(1,255)},
{position = Position(1031, 1029, 7), text = "", effect = 57, say = true, color = math.random(1,255)},
{position = Position(1024, 1020, 7), text = "Tenebra", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1026, 1024, 7), text = "NPCs", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1052, 1020, 7), text = "Castle 48H", effect = 40, say = true, color = math.random(1,255)},
{position = Position(1054, 1020, 7), text = "Castle 48H ", effect = 40, say = true, color = math.random(1,255)},
{position = Position(479, 1216, 7), text = "Temple", effect = 40, say = true, color = math.random(1,255)},
{position = Position(459, 1377, 7), text = "Temple", effect = 40, say = true, color = math.random(1,255)},
{position = Position(912, 1384, 7), text = "Temple", effect = 40, say = true, color = math.random(1,255)},
{position = Position(791, 1034, 7), text = "Temple", effect = 40, say = true, color = math.random(1,255)},
--{position = Position(477, 1379, 6), text = "Cities", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1047, 1020, 7), text = "Bosses", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1049, 1020, 7), text = "Bosses", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1721, 946, 7), text = "Exit", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1655, 982, 7), text = "Exit", effect = 49, say = true, color = math.random(1,255)},
{position = Position(1019, 1020, 7), text = "Boosted Creature\n ", effect = 30, say = true, color = math.random(1,255)},
{position = Position(1036, 1028, 7), text = "Bonus 1KK", effect = 30, say = true, color = math.random(1,255)},
{position = Position(1038, 1028, 7), text = "Bonus Addon", effect = 30, say = true, color = math.random(1,255)},
{position = Position(1018, 1021, 7), text = "+" .. boostCreature[1].exp .."% EXP", say = true, color = math.random(1,255)},
{position = Position(1019, 1021, 7), text = "+" .. boostCreature[1].loot .."% Loot", say = true, color = math.random(1,255)},
{position = Position(821, 1433, 7), text = "Temple", effect = 40, say = true, color = math.random(1,255)}, 

    -- Alavancas

}

    for i = 1, #effects do
        local settings = effects[i]
        local spectators = Game.getSpectators(settings.position, false, true, 7, 7, 5, 5)
        if #spectators > 0 then
            if settings.text then
                for i = 1, #spectators do
                    if settings.say then
                        spectators[i]:say(settings.text, TALKTYPE_MONSTER_SAY, false, spectators[i], settings.position)
                    else
                        Game.sendAnimatedText(settings.text, settings.position, settings.color)
                    end
                end
            end
            if settings.effect then
                settings.position:sendMagicEffect(settings.effect)
            end
        end
    end
   return true
end
