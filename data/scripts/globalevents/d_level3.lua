local positionTop = Position(32350, 32224, 7)
local columnName = "level"

local resultP = db.storeQuery("SELECT name, " .. columnName .. ", lookType, lookHead, lookBody, lookLegs, lookFeet, lookAddons FROM players WHERE group_id < 3 AND id >= 7 ORDER BY " .. columnName .. " DESC LIMIT 1 OFFSET 2")

if resultP then
    local namePlayer = result.getString(resultP, "name")
    local skillPlayerRaw = result.getString(resultP, columnName)
    local skillPlayer = skillPlayerRaw or "0"

    if skillPlayer == "8" then
        namePlayer = "Onix Server"
    end

    local stringName = "3# " .. namePlayer .. " - LvL [" .. tostring(skillPlayer) .. "]"
    local mType = Game.createMonsterType(stringName)
    local monster = {}

    monster.description = stringName
    monster.experience = 0
    monster.outfit = {
        lookType = result.getString(resultP, "lookType"),
        lookHead = result.getString(resultP, "lookHead"),
        lookBody = result.getString(resultP, "lookBody"),
        lookLegs = result.getString(resultP, "lookLegs"),
        lookFeet = result.getString(resultP, "lookFeet"),
        lookAddons = result.getString(resultP, "lookAddons"),
        lookMount = 0,
    }

    result.free(resultP)

    monster.health = 15000
    monster.maxHealth = 15000
    monster.race = "blood"
    monster.corpse = 6042
    monster.speed = 0
    monster.manaCost = 220

    monster.changeTarget = {
        interval = 4000,
        chance = 0,
    }

    monster.strategiesTarget = {
        nearest = 100,
    }

    monster.flags = {
        summonable = false,
        attackable = false,
        hostile = false,
        convinceable = false,
        pushable = false,
        rewardBoss = false,
        illusionable = false,
        canPushItems = false,
        canPushCreatures = false,
        staticAttackChance = 90,
        targetDistance = 1,
        runHealth = 0,
        healthHidden = false,
        isBlockable = false,
        canWalkOnEnergy = false,
        canWalkOnFire = false,
        canWalkOnPoison = false,
    }

    monster.light = {
        level = 0,
        color = 0,
    }

    monster.voices = {
        interval = 5000,
        chance = 0,
        { text = "Gokgoooook", yell = false },
        { text = "Cluck Cluck", yell = false },
    }

    monster.loot = {}

    monster.defenses = {
        defense = 5,
        armor = 1,
    }

    monster.elements = {
        { type = COMBAT_PHYSICALDAMAGE, percent = 0 },
        { type = COMBAT_ENERGYDAMAGE, percent = 0 },
        { type = COMBAT_EARTHDAMAGE, percent = 0 },
        { type = COMBAT_FIREDAMAGE, percent = 0 },
        { type = COMBAT_LIFEDRAIN, percent = 0 },
        { type = COMBAT_MANADRAIN, percent = 0 },
        { type = COMBAT_DROWNDAMAGE, percent = 0 },
        { type = COMBAT_ICEDAMAGE, percent = 0 },
        { type = COMBAT_HOLYDAMAGE, percent = 0 },
        { type = COMBAT_DEATHDAMAGE, percent = 0 },
    }

    monster.immunities = {
        { type = "paralyze", condition = false },
        { type = "outfit", condition = false },
        { type = "invisible", condition = false },
        { type = "bleed", condition = false },
    }

    mType:register(monster)

    local topLevelsOTServ_3 = GlobalEvent("topLevelsOTServ_3")
    function topLevelsOTServ_3.onStartup()
        Game.createMonster(stringName, positionTop)
    end
    topLevelsOTServ_3:register()
end
