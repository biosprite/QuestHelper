local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local WidgetStep = require("src/steps/widget")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local FlagColourRequirement = require("quests/ghosts-ahoy/flag-colour")
local SignatureCount = require("quests/ghosts-ahoy/signature-count")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local VELORINA_AT = wp(3677, 3510, 0)
local NECROVARUS_AT = wp(3661, 3514, 0)
local BARRIER_AT = wp(3659, 3508, 0)
local TRAPDOORS = { id.Loc.AHOY_TRAPDOOR, id.Loc.AHOY_TRAPDOOR_OPEN }
local TRAPDOOR_AT = wp(3653, 3519, 0)
local SLIME_POOL_AT = wp(3682, 9888, 0)
local NETTY_AT = wp(3461, 3557, 0)
local NETTY = { id.NPC.AHOY_CRONE, id.NPC.AHOY_CRONE_MULTI }
local FIRES = { id.Loc.BONFIRE_LOGS, id.Loc.FIRE }
local SWAMP_TREES = {
  id.Loc.SWAMP_IMP_TREE_01,
  id.Loc.SWAMP_IMP_TREE_01_VINES,
  id.Loc.SWAMP_IMP_TREE_02,
  id.Loc.SWAMP_IMP_TREE_02_VINES,
  id.Loc.SWAMP_IMP_TREE_03,
  id.Loc.SWAMP_IMP_TREE_03_VINES,
}
local SHIP_LADDER = id.Loc.AHOY_GHOSTSHIP_LADDER
local SHIP_LADDER_TOP = id.Loc.AHOY_GHOSTSHIP_LADDERTOP
local SHIP_ENTRANCE_AT = wp(3612, 3544, 0)
local OLD_MAN = { id.NPC.AHOY_OLDMAN, id.NPC.AHOY_OLDMAN_MULTI }
local CHEST_LOCKED = id.Loc.AHOY_CHEST_LOCKED
local CHESTS_UNLOCKED = { id.Loc.AHOY_CHEST_CLOSED, id.Loc.AHOY_CHEST_OPEN }
local CABIN_CHEST_AT = wp(3619, 3545, 1)
local LOBSTER_CHEST_AT = wp(3618, 3542, 0)
local BOOK_DIG_AT = wp(3803, 3530, 0)
local MAST = id.Loc.AHOY_MAST
local MAST_AT = wp(3619, 3543, 2)
local AK_HARANU = { id.NPC.AHOY_AKHARANU, id.NPC.AHOY_AKHARANU_MULTI }
local AK_HARANU_AT = wp(3689, 3491, 0)
local ROBIN_AT = wp(3673, 3489, 0)

local VELORINA_ANSWER = "Do you know where this woman can be found?"

local FLAG_PARTS = {
  { key = "top", name = "Top half", seen = "top half of the flag is coloured", dyed = "dye the top of the flag" },
  {
    key = "bottom",
    name = "Bottom half",
    seen = "bottom half of the flag is coloured",
    dyed = "dye the bottom of the flag",
  },
  { key = "skull", name = "Skull emblem", seen = "skull emblem is coloured", dyed = "dye the skull emblem" },
}
local FLAG_COLOURS = {
  { key = "red", name = "Red", dye = id.Obj.REDDYE },
  { key = "blue", name = "Blue", dye = id.Obj.BLUEDYE },
  { key = "yellow", name = "Yellow", dye = id.Obj.YELLOWDYE },
  { key = "orange", name = "Orange", dye = id.Obj.ORANGEDYE, mix = { "red", "yellow" } },
  { key = "green", name = "Green", dye = id.Obj.GREENDYE, mix = { "blue", "yellow" } },
  { key = "purple", name = "Purple", dye = id.Obj.PURPLEDYE, mix = { "red", "blue" } },
}

---@class GhostsAhoy: QuestHelper
local GhostsAhoy = QuestHelper:new("Ghosts Ahoy", "GHOSTS_AHOY")

function GhostsAhoy:setupRequirements()
  self.ghostSpeak = ItemRequirement:new("Ghostspeak amulet", id.Obj.AMULET_OF_GHOSTSPEAK):includeWorn()
  self.ghostSpeakWorn = self.ghostSpeak:copy():equipped():setHighlightInInventory(true)

  self.ectoTokens = VarRequirement:new("CURRENCY_ECTO_TOKEN", 6, ">=", nil, "6 Ecto-tokens in your currency pouch, or a charter ship")
  self.tollTokens = VarRequirement:new("CURRENCY_ECTO_TOKEN", 2, ">=", nil, "2 Ecto-tokens in your currency pouch")

  self.bucketOfSlime = ItemRequirement:new("Bucket of slime", id.Obj.BUCKET_ECTOPLASM):setHighlightInInventory(true)
  self.twoBucketsOfSlime = ItemRequirement:new("Bucket of slime", id.Obj.BUCKET_ECTOPLASM, 2)

  self.nettleTea = ItemRequirement:new("Nettle tea", id.Obj.BOWL_NETTLETEA):setHighlightInInventory(true)
  self.bowlOfWater = ItemRequirement:new("Bowl of water", id.Obj.BOWL_WATER):setHighlightInInventory(true)
  self.nettles = ItemRequirement:new("Nettles", id.Obj.NETTLES_PICKED):setHighlightInInventory(true)
  self.nettleWater = ItemRequirement:new("Nettle-water", id.Obj.BOWL_NETTLEWATER):setHighlightInInventory(true)
  self.logs = ItemRequirement:new("Logs", id.Obj.LOGS):setHighlightInInventory(true)
  self.porcelainCup = ItemRequirement:new("Porcelain cup", id.Obj.CHINACUP_EMPTY):setHighlightInInventory(true)
  self.cupOfTea = ItemRequirement:new("Cup of tea", id.Obj.CHINACUP_OF_NETTLETEA):setHighlightInInventory(true)
  self.milkyTea = ItemRequirement:new("Cup of milky tea", id.Obj.CHINACUP_OF_NETTLETEA_MILKY)
  self.bucketOfMilk = ItemRequirement:new("Bucket of milk", id.Obj.BUCKET_MILK):setHighlightInInventory(true)
  self.silk = ItemRequirement:new("Silk", id.Obj.SILK):setHighlightInInventory(true)
  self.thread = ItemRequirement:new("Thread", id.Obj.THREAD)
  self.modelShip = ItemRequirement:new("Model ship", id.Obj.AHOY_TOY_BOAT):setHighlightInInventory(true)

  self.gloves = ItemRequirement:new("Leather gloves", id.Obj.LEATHER_GLOVES):includeWorn():setHighlightInInventory(true)
  self.glovesWorn = self.gloves:copy():equipped()
  self.teaSupplies = Logic.OR("Nettle tea, or a bowl of water and leather gloves", self.nettleTea, Logic.AND(self.bowlOfWater, self.gloves))
  self.hasCupAndTea = Logic.AND(self.porcelainCup, self.nettleTea)

  self.fireNearby = LocRequirement:new("A fire nearby", FIRES):addRange(15)

  self.nettyAskedForTea = VarRequirement:new("AHOY_SUBQUEST_NETTLETEA", 1)
  self.nettyGaveCup = VarRequirement:new("AHOY_SUBQUEST_NETTLETEA", 2)
  self.nettyGaveModelShip = VarRequirement:new("AHOY_SUBQUEST_TOYBOAT", 1, ">=")

  self.oldManHasShip = VarRequirement:new("AHOY_SUBQUEST_TOYBOAT", 2, ">=")
  self.cabinChestUnlocked = VarRequirement:new("AHOY_SUBQUEST_TOYBOAT", 3, ">=")
  self.lobsterKilled = VarRequirement:new("AHOY_KILLED_LOBSTER", 1)
  self.lobsterNearby = NPCRequirement:new("Giant lobster", id.NPC.GIANT_LOBSTER)

  self.chestKey = ItemRequirement:new("Chest key", id.Obj.AHOY_CHEST_KEY):setHighlightInInventory(true)
  self.mapScrap1 = ItemRequirement:new("Map scrap", id.Obj.AHOY_MAP_SCRAP_1):setHighlightInInventory(true)
  self.mapScrap2 = ItemRequirement:new("Map scrap", id.Obj.AHOY_MAP_SCRAP_2):setHighlightInInventory(true)
  self.mapScrap3 = ItemRequirement:new("Map scrap", id.Obj.AHOY_MAP_SCRAP_3):setHighlightInInventory(true)
  self.completeMap = ItemRequirement:new("Map", id.Obj.AHOY_MAP_COMPLETE)
  self.hasCabinAndLobsterScraps = Logic.AND(self.mapScrap1, self.mapScrap2)
  self.hasAllScraps = Logic.AND(self.mapScrap1, self.mapScrap2, self.mapScrap3)

  self.spade = ItemRequirement:new("Spade (in your backpack, not the tool belt)", id.Obj.SPADE):setHighlightInInventory(true)
  self.bookOfHaricanto = ItemRequirement:new("Book of Haricanto", id.Obj.AHOY_BOOK_OF_HARICANTO)

  self.oakLongbow = ItemRequirement:new("Oak longbow", id.Obj.OAK_LONGBOW)
  self.signedBow = ItemRequirement:new("Signed oak longbow", id.Obj.OAK_LONGBOW_SIGNED)
  self.translationManual = ItemRequirement:new("Translation manual", id.Obj.AHOY_TRANSLATION_MANUAL)
  self.coins = ItemRequirement:new("Coins (25 per game of Rune-Draw)", id.Obj.COINS, 1000):includeMoneyPouch()

  self.bowStarted = VarRequirement:new("AHOY_SUBQUEST_BOW", 1, ">=")
  self.bowFourWins = VarRequirement:new("AHOY_SUBQUEST_BOW", 6)
  self.bowSigned = VarRequirement:new("AHOY_SUBQUEST_BOW", 7)
  self.haveManual = VarRequirement:new("AHOY_SUBQUEST_BOW", 8, ">=")
  self.runedrawWins = {}
  for win = 1, 4 do
    self.runedrawWins[win] = VarRequirement:new("AHOY_SUBQUEST_BOW", 2 + win, ">=", nil, ("Win game %d of 4"):format(win))
  end

  self.runedrawOpen = WidgetRequirement:new("static", { id.Component.AHOY_RUNEDRAW__BOARD }, true, false)
  local runedrawResult = WidgetTextRequirement:new(
    "interface",
    { id.Interface.AHOY_RUNEDRAW },
    { "won", "lost", "win", "lose" },
    true,
    false
  )
  self.runedrawOver = Logic.AND(self.runedrawOpen, runedrawResult)

  self.repairedShip = ItemRequirement:new("Repaired model ship", id.Obj.AHOY_TOY_BOAT_REPAIRED)
  self.repairedShipToDye = self.repairedShip:copy():setHighlightInInventory(true)
  self.windIsLow = VarRequirement:new("AHOY_WINDSPEED", 1)

  self.dyes, self.dyeSupplies = {}, {}
  for _, colour in ipairs(FLAG_COLOURS) do
    local name = colour.name .. " dye"
    self.dyes[colour.key] = ItemRequirement:new(name, colour.dye):setHighlightInInventory(true)
    if not colour.mix then self.dyeSupplies[#self.dyeSupplies + 1] = ItemRequirement:new(name, colour.dye, 3) end
  end

  self.flagKnown, self.flagDyed = {}, {}
  for _, part in ipairs(FLAG_PARTS) do
    local seen = FlagColourRequirement:new(part.name .. " colour found", part.seen, "seen-" .. part.key, self.questConfigName)
    local dyed = FlagColourRequirement:new(part.name .. " dyed", part.dyed, "dyed-" .. part.key, self.questConfigName)
    self.flagKnown[part.key] = seen
    self.flagDyed[part.key] = dyed:is(seen)
  end
  self.flagAllKnown = Logic.AND(self.flagKnown.top, self.flagKnown.bottom, self.flagKnown.skull)
  self.flagAllDyed = Logic.AND(self.flagDyed.top, self.flagDyed.bottom, self.flagDyed.skull)

  self.itemReqs = {
    self.ghostSpeak,
    self.ectoTokens,
    self.teaSupplies,
    self.bucketOfMilk,
    self.silk,
    self.thread,
    self.spade,
    self.oakLongbow,
    self.coins,
    table.unpack(self.dyeSupplies),
  }
  self.itemRecs = { self.bucketOfSlime }

  self.skillReqs = {
    SkillRequirement:new(SkillType.AGILITY, 25, false),
    SkillRequirement:new(SkillType.COOKING, 20, false),
  }

  self.plainBedsheet = ItemRequirement:new("Bedsheet", id.Obj.AHOY_BEDSHEET):setHighlightInInventory(true)
  self.slimyBedsheet = ItemRequirement:new("Slimy bedsheet", id.Obj.AHOY_BEDSHEETGREEN):includeWorn():setHighlightInInventory(true)
  self.slimyBedsheetWorn = self.slimyBedsheet:copy():equipped()
  self.canSlimeBedsheet = Logic.AND(self.plainBedsheet, self.bucketOfSlime)
  self.petition = ItemRequirement:new("Petition form", id.Obj.AHOY_PETITION)
  self.boneKey = ItemRequirement:new("Bone key", id.Obj.AHOY_BONE_KEY):setHighlightInInventory(true)
  self.robes = ItemRequirement:new("Robes of Necrovarus", id.Obj.AHOY_ROBES_OF_NECROVARUS)
  self.enchantedAmuletWorn =
    ItemRequirement:new("Enchanted ghostspeak amulet", id.Obj.AMULET_OF_GHOSTSPEAK_ENCHANTED):equipped():setHighlightInInventory(true)

  self.petitionStarted = VarRequirement:new("AHOY_SIGNATURECOUNTER", 1, ">=")
  self.petitionDelivered = VarRequirement:new("AHOY_SIGNATURECOUNTER", 31)
  self.signatures = SignatureCount:new("Petition signatures", "AHOY_SIGNATURECOUNTER", 10)
  self.templeDoorUnlocked = VarRequirement:new("AHOY_TEMPLEDOOR_UNLOCKED", 1)
  self.robesForNetty = Logic.OR(self.robes, VarRequirement:new("AHOY_GIVEN_ROBES", 1))

  self.morytaniaAccess = VarRequirement:new("MORYTANIA_ENTRY_ALLOWED", 1, "==", nil, "Ability to enter Morytania")
end

function GhostsAhoy:setupZones()
  self.inTown = ZoneRequirement:new({
    Zone:new(wp(3653, 3457, 0), wp(3720, 3507, 0)),
    Zone:new(wp(3650, 3462, 0), wp(3652, 3470, 0)),
    Zone:new(wp(3670, 3508, 0), wp(3681, 3511, 0)),
    Zone:new(wp(3673, 3512, 0), wp(3681, 3513, 0)),
    Zone:new(wp(3676, 3514, 0), wp(3681, 3516, 0)),
  })

  self.inCellarTop = ZoneRequirement:new(Zone:new(wp(3660, 9870, 3), wp(3700, 9895, 3)))
  self.inCellarUpper = ZoneRequirement:new(Zone:new(wp(3660, 9870, 2), wp(3700, 9895, 2)))
  self.inCellarLower = ZoneRequirement:new(Zone:new(wp(3660, 9870, 1), wp(3700, 9895, 1)))
  self.inCellarBottom = ZoneRequirement:new(Zone:new(wp(3660, 9870, 0), wp(3700, 9895, 0)))

  self.onShipDeck = ZoneRequirement:new(Zone:new(wp(3600, 3530, 1), wp(3630, 3555, 1)))
  self.onShipRoof = ZoneRequirement:new(Zone:new(wp(3600, 3530, 2), wp(3630, 3555, 2)))
  self.onShipLower = ZoneRequirement:new(Zone:new(wp(3610, 3535, 0), wp(3630, 3555, 0)))

  self.onRockPath = ZoneRequirement:new(Zone:new(wp(3590, 3546, 0), wp(3609, 3570, 0)))
  self.atRock1 = ZoneRequirement:new(Zone:new(wp(3599, 3550, 0), wp(3602, 3552, 0)))
  self.atRock2 = ZoneRequirement:new(Zone:new(wp(3595, 3552, 0), wp(3597, 3554, 0)))
  self.atRock3 = ZoneRequirement:new(Zone:new(wp(3595, 3556, 0), wp(3597, 3559, 0)))
  self.atRock4 = ZoneRequirement:new(Zone:new(wp(3597, 3561, 0), wp(3599, 3564, 0)))
  self.atRockChest = ZoneRequirement:new(Zone:new(wp(3601, 3562, 0), wp(3609, 3568, 0)))

  self.onDragontoothIsland = ZoneRequirement:new(Zone:new(wp(3780, 3515, 0), wp(3825, 3570, 0)))

  self.inTempleUpstairs = ZoneRequirement:new(Zone:new(wp(3650, 3508, 1), wp(3675, 3530, 1)))
end

function GhostsAhoy:setupSteps()
  ---@return LocStep
  local function enterTownStep()
    return LocStep:parent(
      self,
      "Pay the 2 Ecto-token toll at the energy barrier to enter Port Phasmatys, or arrive by charter ship.",
      id.Loc.AHOY_TOWN_BARRIER,
      BARRIER_AT,
      self.ghostSpeakWorn,
      self.tollTokens
    )
  end

  ---@param step Step
  ---@param row Step?
  local function insideTown(step, row)
    local enter = enterTownStep()
    row = row or step
    row:addSubSteps(enter)
    return ConditionalStep:new(self, enter):addStep(self.inTown, step)
  end
  ---@param step Step
  ---@param row Step?
  local function outsideTown(step, row)
    local leave =
      LocStep:parent(self, "Leave Port Phasmatys through the energy barrier. Leaving is free.", id.Loc.AHOY_TOWN_BARRIER, BARRIER_AT)
    row = row or step
    row:addSubSteps(leave)
    return ConditionalStep:new(self, step):addStep(self.inTown, leave)
  end

  ---@param trapdoor Step
  ---@param atPool Step
  ---@param row Step?
  local function toSlimePool(trapdoor, atPool, row)
    local top = LocStep:new(self, "Climb down the stairs to the next level.", id.Loc.AHOY_CAVERN_STAIRS_TOP, wp(3689, 9887, 3))
    local upper = LocStep:new(self, "Climb down the stairs to the next level.", id.Loc.AHOY_CAVERN_STAIRS_TOP, wp(3672, 9887, 2))
    local lower = LocStep:new(self, "Climb down the stairs to the bottom level.", id.Loc.AHOY_CAVERN_STAIRS_TOP, wp(3684, 9887, 1))
    row = row or trapdoor
    row:addSubSteps(top, upper, lower, atPool)
    return outsideTown(trapdoor, row)
      :addStep(self.inCellarTop, top)
      :addStep(self.inCellarUpper, upper)
      :addStep(self.inCellarLower, lower)
      :addStep(self.inCellarBottom, atPool)
  end

  ---@param step Step
  ---@param row Step?
  local function onMainDeck(step, row)
    local enter = DetailedStep:new(self, "Go inside the shipwreck just north of Alice's farm.", SHIP_ENTRANCE_AT)
    local fromRoof = LocStep:new(self, "Climb down the ladder from the top deck.", SHIP_LADDER_TOP, wp(3615, 3541, 2))
    local fromLowest = LocStep:new(self, "Climb up the ladder to the main deck.", SHIP_LADDER, wp(3613, 3543, 0))
    row = row or step
    row:addSubSteps(enter, fromRoof, fromLowest)
    return ConditionalStep:new(self, enter)
      :addStep(self.onShipDeck, step)
      :addStep(self.onShipRoof, fromRoof)
      :addStep(self.onShipLower, fromLowest)
  end
  ---@param step Step
  ---@param row Step?
  local function onLowestLevel(step, row)
    local fromDeck = LocStep:new(self, "Climb down the ladder to the lowest level of the ship.", SHIP_LADDER_TOP, wp(3613, 3543, 1))
    row = row or step
    row:addSubSteps(fromDeck)
    return ConditionalStep:new(self, onMainDeck(fromDeck, row)):addStep(self.onShipLower, step)
  end

  ---@param step Step
  local function upstairs(step)
    local climb =
      LocStep:new(self, "Climb the staircase in the Ectofuntus building.", id.Loc.AHOY_TOWER_STAIRS_LV1_WITHWALL, wp(3666, 3518, 0))
    step:addSubSteps(climb)
    return outsideTown(ConditionalStep:new(self, climb):addStep(self.inTempleUpstairs, step), step)
  end
  ---@param step Step
  ---@return LocStep
  local function downstairsFor(step)
    local climbDown = LocStep:new(self, "Climb back down the staircase.", id.Loc.AHOY_TOWER_STAIRS_LV1_TOP, wp(3666, 3521, 1))
    step:addSubSteps(climbDown)
    return climbDown
  end

  self.enterTown = enterTownStep()
  self.talkToVelorina = NpcStep:new(
    self,
    "Talk to Velorina in the northernmost building of Port Phasmatys, just east of the entrance.",
    id.NPC.AHOY_VELORINA,
    VELORINA_AT,
    self.ghostSpeakWorn
  ):addDialogStep("Why, what is the matter?", "Yes, I do. It is a very sad story.", "Accept Quest")
  self.startQuest = ConditionalStep:new(self, self.enterTown):addStep(self.inTown, self.talkToVelorina)

  self.talkToNecrovarus = NpcStep:new(
    self,
    "Talk to Necrovarus at the Ectofuntus, just north of the town.",
    id.NPC.AHOY_NECROVARUS,
    NECROVARUS_AT,
    self.ghostSpeakWorn
  )
  self.goToNecrovarus = outsideTown(self.talkToNecrovarus)

  self.openTrapdoor = LocStep:new(
    self,
    "Open and climb down the trapdoor west of the Ectofuntus to get two buckets of slime for later in the quest. You don't need to bring buckets.",
    TRAPDOORS,
    TRAPDOOR_AT
  )
  self.collectSlime = LocStep:new(
    self,
    "Use the pool of slime twice to collect two buckets of slime.",
    id.Loc.AHOY_NEW_GREEN_FLOOR,
    SLIME_POOL_AT,
    self.twoBucketsOfSlime
  )
  self.getSlime = toSlimePool(self.openTrapdoor, self.collectSlime)

  self.ascendBottom = LocStep:new(self, "Climb back up the stairs.", id.Loc.AHOY_CAVERN_STAIRS, wp(3684, 9887, 0))
  self.ascendLower = LocStep:new(self, "Climb back up the stairs.", id.Loc.AHOY_CAVERN_STAIRS, wp(3672, 9887, 1))
  self.ascendUpper = LocStep:new(self, "Climb back up the stairs.", id.Loc.AHOY_CAVERN_STAIRS, wp(3689, 9887, 2))
  self.climbLadder = LocStep:new(self, "Climb the ladder back to the surface.", id.Loc.AHOY_LADDER_FROM_CELLAR, wp(3668, 9888, 3))
  self.returnToVelorina = NpcStep:new(self, "Return to Velorina in Port Phasmatys.", id.NPC.AHOY_VELORINA, VELORINA_AT, self.ghostSpeakWorn)
    :addDialogStep(VELORINA_ANSWER)
  self.bringSlimeBack = ConditionalStep:new(self, insideTown(self.returnToVelorina))
    :addStep(self.inCellarBottom, self.ascendBottom)
    :addStep(self.inCellarLower, self.ascendLower)
    :addStep(self.inCellarUpper, self.ascendUpper)
    :addStep(self.inCellarTop, self.climbLadder)

  local enoughSlime = Logic.OR(self.twoBucketsOfSlime, Logic.AND(self.bucketOfSlime, Logic.NOT(self.inCellarBottom)))
  self.visitVelorinaAgain = ConditionalStep:new(self, self.getSlime):addStep(enoughSlime, self.bringSlimeBack)

  self.wearGloves = DetailedStep:new(self, "Wear the leather gloves, or the nettles will sting you.", nil, self.gloves)
    :addDialogStep(VELORINA_ANSWER)
  self.pickNettles = LocStep:new(
    self,
    "Pick nettles just east of the Canifis lodestone; a spare helps if the tea boils over. You'll also need a bowl of water.",
    id.Loc.NETTLES,
    wp(3524, 3512, 0),
    self.glovesWorn
  ):addDialogStep(VELORINA_ANSWER)
  self.makeNettleWater = DetailedStep:new(self, "Use the nettles on a bowl of water.", nil, self.nettles, self.bowlOfWater)
  self.chopLogs = LocStep:new(self, "Chop a swamp tree south of Netty's house for logs.", SWAMP_TREES, wp(3477, 3549, 0))
  self.lightLogs = DetailedStep:new(self, "Light the logs.", nil, self.logs)
  self.boilNettleWater = LocStep:new(
    self,
    "Use the nettle-water on a fire. It can boil over, leaving an empty bowl; if so, you'll need to start the tea again.",
    FIRES,
    nil,
    self.nettleWater
  )

  self.talkToNetty = NpcStep:new(self, "Talk to Netty in her house on the east side of the Slayer Tower.", NETTY, NETTY_AT)
    :addDialogStep(VELORINA_ANSWER, "I'm here about Necrovarus.")
  self.getCup = NpcStep:new(self, "Bring the nettle tea to Netty for a porcelain cup.", NETTY, NETTY_AT, self.nettleTea)
    :addDialogStep("I'm here about Necrovarus.")
  self.pourTea = DetailedStep:new(self, "Use the nettle tea on the porcelain cup.", nil, self.nettleTea, self.porcelainCup)
  self.addMilk = DetailedStep:new(self, "Use the bucket of milk on the cup of tea.", nil, self.bucketOfMilk, self.cupOfTea)
  self.giveTea = NpcStep:new(self, "Give Netty the cup of milky tea.", NETTY, NETTY_AT, self.milkyTea)
    :addDialogStep("I'm here about Necrovarus.", "You are doing so much for me - is there anything I can do for you?")
  self.askForModelShip = NpcStep:new(self, "Ask Netty if there's anything you can do for her.", NETTY, NETTY_AT)
    :addDialogStep("You are doing so much for me - is there anything I can do for you?")
  self.repairModelShip = DetailedStep:new(self, "Use the silk on the model ship to repair it.", nil, self.silk, self.thread, self.modelShip)

  local teaToMake = Logic.NOR(self.nettleTea, self.cupOfTea, self.milkyTea)
  self.pickNettles:setVisibleWhen(teaToMake)
  self.makeNettleWater:setVisibleWhen(teaToMake)
  self.boilNettleWater:setVisibleWhen(teaToMake)

  self.boilTea = ConditionalStep:new(self, self.chopLogs):addStep(self.fireNearby, self.boilNettleWater):addStep(self.logs, self.lightLogs)
  self.makeTea = ConditionalStep:new(self, ConditionalStep:new(self, self.wearGloves):addStep(self.glovesWorn, self.pickNettles))
    :addStep(self.nettleWater, self.boilTea)
    :addStep(self.nettles, self.makeNettleWater)

  self.visitNetty = ConditionalStep:new(self, self.makeTea):addStep(self.nettleTea, self.talkToNetty)
  self.collectCup = ConditionalStep:new(self, self.makeTea):addStep(self.nettleTea, self.getCup)
  self.prepareTea = ConditionalStep:new(self, self.makeTea)
    :addStep(self.milkyTea, self.giveTea)
    :addStep(self.cupOfTea, self.addMilk)
    :addStep(self.hasCupAndTea, self.pourTea)

  self.getHelp =
    ConditionalStep:new(self, self.visitNetty):addStep(self.nettyGaveCup, self.prepareTea):addStep(self.nettyAskedForTea, self.collectCup)

  self.boardShip = LocStep:new(
    self,
    "Go inside the shipwreck just north of Alice's farm and climb the ladder.",
    SHIP_LADDER,
    wp(3613, 3543, 0),
    self.repairedShip
  )
  self.climbToRoof = LocStep:new(self, "Climb the ladder on the outer cabin wall up to the top deck.", SHIP_LADDER, wp(3615, 3541, 1))

  local knownParts = { self.flagKnown.top, self.flagKnown.bottom, self.flagKnown.skull }
  self.waitForWind = LocStep:new(
    self,
    "Wait for the windspeed at the top of the screen to drop to Low. You can only see the flag then.",
    MAST,
    MAST_AT,
    table.unpack(knownParts)
  )
  self.searchMast = LocStep:new(
    self,
    "Search the mast while the wind is low. Keep searching until you've seen all three parts of the flag.",
    MAST,
    MAST_AT,
    table.unpack(knownParts)
  )
  self.watchTheFlag = ConditionalStep:new(self, self.waitForWind):addStep(self.windIsLow, self.searchMast)

  local mixDyes = {}
  for _, colour in ipairs(FLAG_COLOURS) do
    if colour.mix then
      local first, second = colour.mix[1], colour.mix[2]
      mixDyes[colour.key] = DetailedStep:new(
        self,
        ("Use the %s dye on the %s dye to make %s dye."):format(first, second, colour.key),
        nil,
        self.dyes[first],
        self.dyes[second]
      ):addDialogStep(("Mix %s and %s dyes."):format(first, second), ("Mix %s and %s dyes."):format(second, first))
    end
  end

  self.dyeParts = {}
  for _, part in ipairs(FLAG_PARTS) do
    local dyeText = "Dye the " .. part.name:lower() .. " of the model ship's flag."
    local dyePart = DetailedStep:new(self, dyeText, nil, self.repairedShipToDye)
    local choosePart = ConditionalStep:new(self, dyePart, dyeText)
    for _, colour in ipairs(FLAG_COLOURS) do
      local useDye = DetailedStep:new(
        self,
        ("Use the %s dye on the model ship and choose '%s'."):format(colour.key, part.name),
        nil,
        self.dyes[colour.key],
        self.repairedShipToDye
      ):addDialogStep(part.name)

      local step = useDye ---@type Step
      if colour.mix then step = ConditionalStep:new(self, mixDyes[colour.key]):addStep(self.dyes[colour.key], useDye) end
      choosePart:addStep(self.flagKnown[part.key]:is(colour.key), step)
    end
    self.dyeParts[part.key] = choosePart
  end

  self.dyeFlag = ConditionalStep:new(self, self.dyeParts.skull)
    :addStep(Logic.NOT(self.flagDyed.top), self.dyeParts.top)
    :addStep(Logic.NOT(self.flagDyed.bottom), self.dyeParts.bottom)

  self.talkToOldMan = NpcStep:new(
    self,
    "Show the dyed model ship to the old man in the captain's cabin, through the door on the main deck.",
    OLD_MAN,
    wp(3619, 3541, 1),
    self.repairedShip
  ):addDialogStep("Is this your toy boat?")
  self.showModelShip = onMainDeck(self.talkToOldMan)

  self.unlockCabinChest =
    LocStep:new(self, "Use the chest key on the chest in the captain's cabin.", CHEST_LOCKED, CABIN_CHEST_AT, self.chestKey)
  self.takeCabinScrap = LocStep:new(self, "Open the chest in the captain's cabin to take a map scrap.", CHEST_LOCKED, CABIN_CHEST_AT)

  self.searchForLobster = LocStep:new(
    self,
    "Open and search the second chest from the east along the south wall of the lowest level. A giant lobster jumps out of it.",
    CHESTS_UNLOCKED,
    LOBSTER_CHEST_AT
  ):addCoords({ LOBSTER_CHEST_AT })
  self.killLobster =
    NpcStep:new(self, "Kill the giant lobster (level 42). You can safespot it by moving all the way east.", id.NPC.GIANT_LOBSTER)
  self.takeLobsterScrap = LocStep
    :new(self, "Search the chest the lobster came from again to take a map scrap.", CHESTS_UNLOCKED, LOBSTER_CHEST_AT)
    :addCoords({ LOBSTER_CHEST_AT })
  self.findLobsterScrap = ConditionalStep:new(self, self.searchForLobster)
    :addStep(self.lobsterKilled, self.takeLobsterScrap)
    :addStep(self.lobsterNearby, self.killLobster)

  self.crossGangplank = LocStep:new(
    self,
    "Cross the gangplank at the north-west of the main deck, then jump along the rocks to the chest at the end. A failed jump will hurt you.",
    id.Loc.AHOY_GANGPLANK_SHIPWRECK_ON,
    wp(3605, 3546, 1)
  )
  ---@param n integer
  ---@param coord CoordGrid
  local function jumpTo(n, coord)
    return LocStep:new(self, ("Jump to rock %d of 5."):format(n), id.Loc.AHOY_ROCK_INVISIBLE, coord):addCoords({ coord })
  end
  self.jumpToRock1 = jumpTo(1, wp(3602, 3550, 0))
  self.jumpToRock2 = jumpTo(2, wp(3597, 3552, 0))
  self.jumpToRock3 = jumpTo(3, wp(3595, 3556, 0))
  self.jumpToRock4 = jumpTo(4, wp(3597, 3561, 0))
  self.jumpToRock5 = jumpTo(5, wp(3601, 3564, 0))
  self.takeRockScrap =
    LocStep:new(self, "Open and search the chest at the end of the rocks to take a map scrap.", CHESTS_UNLOCKED, wp(3606, 3564, 0))

  self.findRockScrap = ConditionalStep:new(self, onMainDeck(self.crossGangplank))
    :addStep(self.atRockChest, self.takeRockScrap)
    :addStep(self.atRock4, self.jumpToRock5)
    :addStep(self.atRock3, self.jumpToRock4)
    :addStep(self.atRock2, self.jumpToRock3)
    :addStep(self.atRock1, self.jumpToRock2)
    :addStep(self.onRockPath, self.jumpToRock1)

  self.combineScraps =
    DetailedStep:new(self, "Use one map scrap on another to piece the three together.", nil, self.mapScrap1, self.mapScrap2, self.mapScrap3)

  self.sailToIsland = NpcStep:new(
    self,
    "Right-click the ghost captain with the smaller boat on the south-east docks and choose 'Travel (Dragontooth Island)'.",
    id.NPC.AHOY_GHOST_CAPTAIN_1,
    wp(3703, 3487, 0),
    self.ghostSpeakWorn,
    self.completeMap,
    self.spade
  )
  local digAtMarkedTile =
    DetailedStep
      :new(self, "Stand on the marked tile and dig with the spade in your backpack to find the book of Haricanto.", BOOK_DIG_AT, self.spade)
      :addTileMarkers(BOOK_DIG_AT)
  local followMapDirections = DetailedStep:new(
    self,
    "Read the map and follow its directions on Dragontooth Island, then dig with your spade where they end to find the book of Haricanto.",
    nil,
    self.completeMap:copy():setHighlightInInventory(true),
    self.spade
  )
  self.digForBook = PuzzleWrapperStep:new(self, digAtMarkedTile, followMapDirections)
  self.sailBack = NpcStep:new(
    self,
    "Right-click the ghost captain and choose 'Travel (Dragontooth Island)' to return to Port Phasmatys.",
    id.NPC.AHOY_GHOST_CAPTAIN_1,
    wp(3792, 3560, 0),
    self.ghostSpeakWorn
  )
  self.fetchBook = insideTown(self.sailToIsland):addStep(self.onDragontoothIsland, self.digForBook)

  self.askAkHaranu = NpcStep:new(
    self,
    "Talk to Ak-Haranu, the trader near the docks in Port Phasmatys, about translating the book.",
    AK_HARANU,
    AK_HARANU_AT,
    self.bookOfHaricanto,
    self.oakLongbow
  ):addDialogStep("Okay, wait here - I'll get you your bow.")
  self.playRunedraw = NpcStep
    :new(
      self,
      "Talk to Robin in the inn and play Rune-Draw until you've won four games. Clicking Draw every round until someone draws a death rune is easiest. Talk to him again after each game.",
      id.NPC.AHOY_ROBIN,
      ROBIN_AT,
      self.oakLongbow,
      self.coins,
      table.unpack(self.runedrawWins)
    )
    :addDialogStep("Talk about something else.", "Yes, I'll give you a game.")
  self.clickDraw = WidgetStep:new(self, "Click Draw until someone draws the death rune.", id.Component.AHOY_RUNEDRAW__RUNEDRAW_BTN_DRAW)
  self.closeRunedraw =
    WidgetStep:new(self, "The game is over. Close it, then talk to Robin again.", id.Component.AHOY_RUNEDRAW__CLOSEBUTTON)
  self.runedraw =
    ConditionalStep:new(self, self.playRunedraw):addStep(self.runedrawOver, self.closeRunedraw):addStep(self.runedrawOpen, self.clickDraw)
  self.collectSignedBow = NpcStep:new(self, "Talk to Robin again to get your signed oak longbow.", id.NPC.AHOY_ROBIN, ROBIN_AT)
    :addDialogStep("Talk about something else.")
  self.bringBowBack =
    NpcStep:new(self, "Bring the signed oak longbow back to Ak-Haranu for the translation manual.", AK_HARANU, AK_HARANU_AT, self.signedBow)

  self.askInnkeeper = NpcStep:new(
    self,
    "Ask the ghost innkeeper in the inn for a job to get a bedsheet. Don't give the sheet to Robin if he asks for it.",
    id.NPC.AHOY_GHOST_INNKEEPER,
    wp(3678, 3499, 0),
    self.ghostSpeakWorn
  ):addDialogStep("Do you have any jobs I can do?", "Yes, I'd be delighted.")
  self.slimeBedsheet = DetailedStep:new(self, "Use the bucket of slime on the bedsheet.", nil, self.bucketOfSlime, self.plainBedsheet)
  self.slimeTrapdoor = LocStep:new(
    self,
    "Open and climb down the trapdoor west of the Ectofuntus to dip the bedsheet in the pool of slime.",
    TRAPDOORS,
    TRAPDOOR_AT,
    self.plainBedsheet
  )
  self.dipBedsheet =
    LocStep:new(self, "Use the bedsheet on the pool of slime.", id.Loc.AHOY_NEW_GREEN_FLOOR, SLIME_POOL_AT, self.plainBedsheet)
  self.prepareBedsheet = ConditionalStep:new(self, insideTown(self.askInnkeeper))
    :addStep(self.canSlimeBedsheet, self.slimeBedsheet)
    :addStep(self.plainBedsheet, toSlimePool(self.slimeTrapdoor, self.dipBedsheet, self.slimeBedsheet))

  self.talkToGravingas = NpcStep:new(
    self,
    "Talk to Gravingas, just west of the inn, for a petition form.",
    { id.NPC.PROTESTER_GHOSTSPEAK_MULTI, id.NPC.PROTESTER_STANDARDSPEAK_MULTI, id.NPC.AHOY_GHOST_PROTESTOR },
    wp(3660, 3499, 0),
    self.ghostSpeakWorn
  ):addDialogStep("After hearing Velorina's story I will be happy to help out.")
  self.wearBedsheet = DetailedStep:new(self, "Wear the slimy bedsheet so the ghosts will trust you.", nil, self.slimyBedsheet)
  self.askVillagers = NpcStep:new(
    self,
    "Ask ghost villagers around town to sign the petition. If one refuses, try another; if one asks for Ecto-tokens, just talk to them again.",
    id.NPC.AHOY_GHOST_VILLAGER,
    nil,
    self.slimyBedsheetWorn,
    self.signatures
  )
  self.removeBedsheet =
    DetailedStep:new(self, "Take off the slimy bedsheet; the barrier won't let you through wearing it.", nil, self.slimyBedsheetWorn)
  self.deliverPetition = NpcStep:new(
    self,
    "Give the petition to Necrovarus at the Ectofuntus, just north of the town.",
    id.NPC.AHOY_NECROVARUS,
    NECROVARUS_AT,
    self.ghostSpeakWorn,
    self.petition
  )
  self.takeBoneKey = ObjStep:new(self, "Pick up the bone key Necrovarus dropped.", id.Obj.AHOY_BONE_KEY, wp(3661, 3516, 0))
  self.unlockRobesDoor =
    LocStep:new(self, "Use the bone key on the door of the south-west room.", id.Loc.AHOY_HARBOUR_DOOR, wp(3656, 3514, 1), self.boneKey)
  self.searchCoffin = LocStep:new(
    self,
    "Open the door, then open and search the coffin for the robes of Necrovarus.",
    { id.Loc.AHOY_COFFIN, id.Loc.AHOY_COFFIN_OPEN },
    wp(3659, 3513, 1)
  )

  self.bringItemsToNetty = NpcStep
    :new(
      self,
      "Bring the robes, the book of Haricanto and the translation manual to Netty, in her house on the east side of the Slayer Tower. Keep the ghostspeak amulet on.",
      NETTY,
      NETTY_AT,
      self.robes,
      self.bookOfHaricanto,
      self.translationManual,
      self.ghostSpeakWorn
    )
    :addDialogStep("I'm here about Necrovarus.")
  self.visitNettyWithRobes = ConditionalStep:new(self, self.bringItemsToNetty)
    :addStep(self.inTempleUpstairs, downstairsFor(self.bringItemsToNetty))

  self.deliverFullPetition = ConditionalStep:new(self, outsideTown(self.deliverPetition))
    :addStep(self.slimyBedsheetWorn, self.removeBedsheet)
  self.gatherSignatures = ConditionalStep:new(self, self.prepareBedsheet)
    :addStep(self.slimyBedsheetWorn, insideTown(self.askVillagers))
    :addStep(self.slimyBedsheet, self.wearBedsheet)
  self.getPetition = ConditionalStep:new(self, self.prepareBedsheet):addStep(self.slimyBedsheet, insideTown(self.talkToGravingas))

  self.startRevolution = ConditionalStep:new(self, self.getPetition)
    :addStep(self.robesForNetty, self.visitNettyWithRobes)
    :addStep(self.templeDoorUnlocked, upstairs(self.searchCoffin))
    :addStep(self.boneKey, upstairs(self.unlockRobesDoor))
    :addStep(self.petitionDelivered, self.takeBoneKey)
    :addStep(self.signatures, self.deliverFullPetition)
    :addStep(self.petitionStarted, self.gatherSignatures)

  self.translateBook = ConditionalStep:new(self, insideTown(self.askAkHaranu))
    :addStep(self.haveManual, self.startRevolution)
    :addStep(self.bowSigned, insideTown(self.bringBowBack))
    :addStep(self.bowFourWins, insideTown(self.collectSignedBow, self.playRunedraw))
    :addStep(self.bowStarted, insideTown(self.runedraw, self.playRunedraw))
  self.returnWithBook = ConditionalStep:new(self, self.translateBook):addStep(self.onDragontoothIsland, self.sailBack)

  self.collectMap = ConditionalStep:new(self, onMainDeck(self.unlockCabinChest))
    :addStep(self.bowStarted, self.translateBook)
    :addStep(self.bookOfHaricanto, self.returnWithBook)
    :addStep(self.completeMap, self.fetchBook)
    :addStep(self.hasAllScraps, self.combineScraps)
    :addStep(self.hasCabinAndLobsterScraps, self.findRockScrap)
    :addStep(self.mapScrap1, onLowestLevel(self.findLobsterScrap, self.searchForLobster))
    :addStep(self.cabinChestUnlocked, onMainDeck(self.takeCabinScrap))

  self.commandNecrovarus = NpcStep:new(
    self,
    "Wearing the enchanted ghostspeak amulet, command Necrovarus at the Ectofuntus to let the ghosts pass on.",
    id.NPC.AHOY_NECROVARUS,
    NECROVARUS_AT,
    self.enchantedAmuletWorn
  ):addDialogStep("Let any ghost who so wishes pass on into the next world.")
  self.persuadeNecrovarus = outsideTown(self.commandNecrovarus):addStep(self.inTempleUpstairs, downstairsFor(self.commandNecrovarus))

  self.enterTownFree = LocStep:parent(
    self,
    "Pass through the energy barrier into Port Phasmatys. There's no toll any more.",
    id.Loc.AHOY_TOWN_BARRIER,
    BARRIER_AT
  )
  self.finishWithVelorina = NpcStep:new(self, "Tell Velorina the good news to finish the quest.", id.NPC.AHOY_VELORINA, VELORINA_AT)
  self.finishQuest = ConditionalStep:new(self, self.enterTownFree):addStep(self.inTown, self.finishWithVelorina)

  self.sortOutFlag = ConditionalStep:new(self, self.boardShip)
    :addStep(self.flagAllDyed, self.showModelShip)
    :addStep(self.flagAllKnown, self.dyeFlag)
    :addStep(self.onShipRoof, self.watchTheFlag)
    :addStep(self.onShipDeck, self.climbToRoof)

  self.getModelShip = ConditionalStep:new(self, self.askForModelShip)
    :addStep(self.oldManHasShip, self.collectMap)
    :addStep(self.repairedShip, self.sortOutFlag)
    :addStep(self.nettyGaveModelShip, self.repairModelShip)

  self.returnToVelorina:addSubSteps(self.ascendBottom, self.ascendLower, self.ascendUpper, self.climbLadder)
  self.pickNettles:addSubSteps(self.wearGloves)
  self.boilNettleWater:addSubSteps(self.chopLogs, self.lightLogs)
  self.slimeBedsheet:addSubSteps(self.slimeTrapdoor)
  self.giveTea:addSubSteps(self.askForModelShip)
  self.waitForWind:addSubSteps(self.searchMast)
  self.searchForLobster:addSubSteps(self.killLobster, self.takeLobsterScrap)
  self.crossGangplank:addSubSteps(self.jumpToRock1, self.jumpToRock2, self.jumpToRock3, self.jumpToRock4, self.jumpToRock5)
  self.playRunedraw:addSubSteps(self.clickDraw, self.closeRunedraw, self.collectSignedBow)
  self.finishWithVelorina:addSubSteps(self.enterTownFree)
end

function GhostsAhoy:loadSteps()
  local steps = {}

  steps[0] = self.startQuest
  steps[1] = self.goToNecrovarus
  steps[2] = self.visitVelorinaAgain
  steps[3] = self.getHelp
  steps[4] = self.getModelShip
  steps[5] = self.persuadeNecrovarus
  steps[6] = self.persuadeNecrovarus
  steps[7] = self.finishQuest

  return steps
end

function GhostsAhoy:getCombatRequirements()
  return {
    Combat:new("Giant lobster", id.NPC.GIANT_LOBSTER, 42),
  }
end

function GhostsAhoy:getRequiredItems() return self.itemReqs end

function GhostsAhoy:getRecommendedItems() return self.itemRecs end

function GhostsAhoy:getSkillRequirements() return self.skillReqs end

function GhostsAhoy:getGeneralRequirements() return { self.morytaniaAccess } end

function GhostsAhoy:getSections()
  return {
    Section:new("Ghostly trouble", {
      self.enterTown,
      self.talkToVelorina,
      self.talkToNecrovarus,
      self.openTrapdoor,
      self.returnToVelorina,
    }, { self.ghostSpeak, self.ectoTokens }, { self.bucketOfSlime }),
    Section:new("Getting help", {
      self.pickNettles,
      self.makeNettleWater,
      self.boilNettleWater,
      self.talkToNetty,
      self.getCup,
      self.pourTea,
      self.addMilk,
      self.giveTea,
      self.repairModelShip,
    }, { self.teaSupplies, self.bucketOfMilk, self.silk, self.thread }),
    Section:new("The map", { self.boardShip, self.climbToRoof }, self.dyeSupplies),
    Section:new("Dyeing the ship", {
      self.waitForWind,
      self.dyeParts.top,
      self.dyeParts.bottom,
      self.dyeParts.skull,
    }, self.dyeSupplies),
    Section:new("Collecting the map scraps", {
      self.talkToOldMan,
      self.unlockCabinChest,
      self.takeCabinScrap,
      self.searchForLobster,
      self.crossGangplank,
      self.takeRockScrap,
      self.combineScraps,
    }),
    Section:new("Dragontooth Island", {
      self.sailToIsland,
      self.digForBook,
      self.sailBack,
    }, { self.completeMap, self.spade, self.ghostSpeak }),
    Section:new("Translation", {
      self.askAkHaranu,
      self.playRunedraw,
      self.bringBowBack,
    }, { self.bookOfHaricanto, self.oakLongbow, self.coins }),
    Section:new("Revolution", {
      self.askInnkeeper,
      self.slimeBedsheet,
      self.talkToGravingas,
      self.wearBedsheet,
      self.askVillagers,
      self.removeBedsheet,
      self.deliverPetition,
      self.takeBoneKey,
      self.unlockRobesDoor,
      self.searchCoffin,
    }, { self.ghostSpeak }, { self.bucketOfSlime }),
    Section:new("Persuasion techniques", {
      self.bringItemsToNetty,
      self.commandNecrovarus,
      self.finishWithVelorina,
    }, { self.robes, self.bookOfHaricanto, self.translationManual }),
  }
end

function GhostsAhoy:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.PRAYER, 2400),
    Reward:new("Free passage into Port Phasmatys"),
    Reward:item("Ectophial (a reusable teleport to the Ectofuntus)", 1, id.Obj.ECTOPHIAL),
  }
end

return GhostsAhoy
