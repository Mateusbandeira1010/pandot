GMFullLightOnEquipItem = true
closedWorld = false
showMonsterExiva = true
antiBot = true
guildLeaderSquare = true
pvpBalance = true
pushCruzado = true

monsterBonusHealth = 0.5
monsterBonusSpeed = 0.02
monsterBonusDamage = 0.02

bankSystem = true

accountManager = false
namelockManager = false
newPlayerChooseVoc = true
newPlayerSpawnPosX = 1037
newPlayerSpawnPosY = 1029
newPlayerSpawnPosZ = 7
newPlayerTownId = 1
newPlayerLevel = 10
newPlayerPremiumDays = 5
newPlayerMagicLevel = 0
generateAccountNumber = false
generateAccountSalt = false
separateViplistPerCharacter = false
vipListDefaultLimit = 20
vipListDefaultPremiumLimit = 100


-- Party System
experienceShareRadiusX = 30
experienceShareRadiusY = 30
experienceShareRadiusZ = 1
experienceShareLevelDifference = 2 / 3
extraPartyExperienceLimit = 20
extraPartyExperiencePercent = 5
experienceShareActivity = 10 * 60 * 1000



worldType = "pvp"
hotkeyAimbotEnabled = true
protectionLevel = 80
killsToRedSkull = 150
killsToBlackSkull = 200
pzLocked = 30000
removeChargesFromRunes = false
removeChargesFromPotions = false
removeWeaponAmmunition = false
removeWeaponCharges = false
timeToDecreaseFrags = 24 * 60 * 60 * 1000
whiteSkullTime = 10 * 1000
stairJumpExhaustion = 1000
experienceByKillingPlayers = false
expFromPlayersLevelRange = 100

spoofEnabled = false
spoofDailyMinPlayers = 1
spoofDailyMaxPlayers = 2050
spoofNoiseInterval = 1000
spoofNoise = 0
spoofTimezone = -1
spoofInterval = 1
spoofChangeChance = 70
spoofIncrementChange = 100

ip = "127.0.0.1"
bindOnlyGlobalAddress = false
loginProtocolPort = 7171
gameProtocolPort = 7172
statusProtocolPort = 7171
maxPlayers = 1200
motd = "Bem-vindo ao IglanOT!"
onePlayerOnlinePerAccount = true
allowClones = false
allowWalkthrough = true
serverName = "IglanOT"
statusTimeout = 5000
replaceKickOnLogin = true
maxPacketsPerSecond = 100000
packetCompression = true

deathLosePercent = -1

housePriceEachSQM = 9098
houseRentPeriod = "weekly"

timeBetweenActions = 200
timeBetweenExActions = 200

mapName = "town"
mapAuthor = "wellington"

marketOfferDuration = 30 * 24 * 60 * 60
premiumToCreateMarketOffer = true
checkExpiredMarketOffersEachMinutes = 60
maxMarketOffersAtATimePerPlayer = 100

-- MySQL
mysqlHost = "127.0.0.1"
mysqlUser = "root"
mysqlPass = ""
mysqlDatabase = "imortusot"
mysqlPort = 3306
mysqlSock = ""


allowChangeOutfit = true
freePremium = false
kickIdlePlayerAfterMinutes = 15
maxMessageBuffer = 4
emoteSpells = true
classicEquipmentSlots = true
classicAttackSpeed = true
showScriptsLogInConsole = false
showOnlineStatusInCharlist = false

serverSaveNotifyMessage = true
serverSaveNotifyDuration = 5
serverSaveCleanMap = false
serverSaveClose = false
serverSaveShutdown = true

experienceStages = {
	{ minlevel = 1, maxlevel = 200, multiplier = 15 },
	{ minlevel = 201, maxlevel = 250, multiplier = 10 },
	{ minlevel = 251, maxlevel = 300, multiplier = 5.9 },
	{ minlevel = 301, maxlevel = 350, multiplier = 5.5 },
	{ minlevel = 351, maxlevel = 400, multiplier = 4.1 },
	{ minlevel = 401, maxlevel = 450, multiplier = 3.1 },
	{ minlevel = 451, maxlevel = 500, multiplier = 2.1 },
	{ minlevel = 501, maxlevel = 550, multiplier = 1.1 },
	{ minlevel = 551, maxlevel = 600, multiplier =  1 },
	{ minlevel = 601, maxlevel = 670, multiplier = 0.5 },
	{ minlevel = 601, multiplier = 1 },
	
}

rateExp = 5
rateSkill = 3
rateSpeed = 1.0 -- Aumenta a velocidade base dos jogadores em 20%
rateLoot = 2
rateMagic = 3
rateSpawn = 2
spawnMultiplier = 1

-- removeOnDespawn will remove the monster if true or teleport it back to its spawn position if false
deSpawnRange = 2
deSpawnRadius = 50
removeOnDespawn = true

staminaSystem = true

warnUnsafeScripts = true
convertUnsafeScripts = true

defaultPriority = "high"
startupDatabaseOptimization = false

ownerName = "Movie, Felipe & Crypter"
ownerEmail = ""
url = ""
location = "Brazil"
