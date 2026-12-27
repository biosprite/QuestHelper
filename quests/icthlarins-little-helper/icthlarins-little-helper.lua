local CombatRequirement = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DoorPuzzleStep = require("quests/icthlarins-little-helper/door-puzzle-step")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local Settings = require("src/core/settings")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local WANDERER_AT = wp(3315, 2849, 0)
local SECRET_PASSAGE_AT = wp(3323, 2857, 0)
local PYRAMID_DOOR_AT = wp(3294, 2779, 0)
local SPHINX_AT = wp(3298, 2787, 0)
local HIGH_PRIEST_AT = wp(3311, 2729, 0)
local EMBALMER_AT = wp(3282, 2766, 0)
local CARPENTER_AT = wp(3313, 2771, 0)
local RAETUL_AT = wp(3304, 2789, 0)
local SUNTRAP_AT = wp(3305, 2756, 0)
local SALTY_WATER_AT = wp(3286, 2841, 0)
local PIT_AT = wp(3292, 9194, 0)
local WEST_DOOR_AT = wp(3280, 9199, 0)
local EAST_DOOR_AT = wp(3306, 9199, 0)
local EAST_ROOM_AT = wp(3306, 9196, 0)
local SARCOPHAGUS_AT = wp(3303, 9199, 0)
local EXIT_LADDER_AT = wp(3277, 9172, 0)

local DOOR_RANGE = 5
local SARCOPHAGUS_RANGE = 10
local PIT_HINT = "Avoid the wall crushers and outlined pitfall traps, then jump across the pit (requires at least 20% run energy)."
local RETURN_TO_SOPHANEM_TEXT =
  "Return to Sophanem via the secret passage north-east of the Wanderer's tent (west of the Agility Pyramid; use the Bandit Camp or Al Kharid lodestone)."

-- Safe walking tiles past the wall crushers and pitfall traps in Klenter's Pyramid
local PYRAMID_SAFE_TILES = {
  -- First wall crushers (south corridor, walking east)
  wp(3287, 9170, 0),
  wp(3288, 9170, 0),
  wp(3289, 9170, 0),
  wp(3290, 9171, 0),
  wp(3291, 9171, 0),
  wp(3292, 9170, 0),
  wp(3293, 9170, 0),
  wp(3294, 9171, 0),
  wp(3295, 9171, 0),
  -- Pitfall traps (south corridor, walking east)
  wp(3296, 9171, 0),
  wp(3297, 9171, 0),
  wp(3298, 9171, 0),
  wp(3299, 9171, 0),
  wp(3299, 9170, 0),
  wp(3300, 9170, 0),
  wp(3301, 9170, 0),
  wp(3302, 9170, 0),
  wp(3302, 9171, 0),
  wp(3303, 9171, 0),
  wp(3304, 9171, 0),
  wp(3305, 9171, 0),
  wp(3305, 9170, 0),
  wp(3306, 9170, 0),
  wp(3307, 9170, 0),
  -- Second wall crushers (middle corridor, walking west)
  wp(3304, 9185, 0),
  wp(3303, 9185, 0),
  wp(3302, 9185, 0),
  wp(3301, 9185, 0),
  wp(3301, 9184, 0),
  wp(3300, 9184, 0),
  wp(3299, 9184, 0),
}

-- Pitfall traps along the south corridor of Klenter's Pyramid
local PYRAMID_PITFALL_TILES = {
  wp(3297, 9170, 0),
  wp(3298, 9170, 0),
  wp(3300, 9171, 0),
  wp(3301, 9171, 0),
  wp(3303, 9170, 0),
  wp(3304, 9170, 0),
  wp(3306, 9171, 0),
  wp(3307, 9171, 0),
}

local WANDERER_NPCS = {
  id.NPC.ICS_LITTLE_MULTI_WANDERER,
  id.NPC.ICS_LITTLE_REDHEADLADY,
  id.NPC.ICS_LITTLE_REDHEADLADY_NORMEYES,
}
local HIGH_PRIEST_NPCS = {
  id.NPC.ICS_LITTLE_HIPRIEST_TOWN,
  id.NPC.ICS_LITTLE_HIPRIEST_VIS,
  id.NPC.ICS_LITTLE_HIPRIEST,
}
local SECRET_PASSAGE_LOCS = { id.Loc.ICS_LITTLE_ENTRANCE_MULTI, id.Loc.ICTHAL_ENTRANCE_OPEN }
local SALTY_WATER_LOCS = { id.Loc.ICTHALARINS_WATERS_EDGE_OPPABLE, id.Loc.ICTHALARINS_WATERS_EDGE }
local POTDROP_LOCS = { id.Loc.ICS_LITTLE_POTDROP_MULTI, id.Loc.ICS_LITTLE_POTDROP }
local SARCOPHAGUS_LOCS = { id.Loc.ICS_SARCOPHIGI_DOOR_2, id.Loc.DESERTTREASURE_SARCOPHIGI_WALL }
local SALT_OBJS = { id.Obj.SLAYER_SALT_SHAKER, id.Obj.SLAYER_BAG_OF_SALT, id.Obj.ICS_LITTLE_PILEOFSALT }

local CATS = {
  id.Obj.KITTENOBJECT,
  id.Obj.KITTENOBJECT_LIGHT,
  id.Obj.KITTENOBJECT_BROWN,
  id.Obj.KITTENOBJECT_BLACK,
  id.Obj.KITTENOBJECT_BROWNGREY,
  id.Obj.KITTENOBJECT_BLUEGREY,
  id.Obj.GROWNCATOBJECT,
  id.Obj.GROWNCATOBJECT_LIGHT,
  id.Obj.GROWNCATOBJECT_BROWN,
  id.Obj.GROWNCATOBJECT_BLACK,
  id.Obj.GROWNCATOBJECT_BROWNGREY,
  id.Obj.GROWNCATOBJECT_BLUEGREY,
  id.Obj.OVERGROWNCATOBJECT,
  id.Obj.OVERGROWNCATOBJECT_LIGHT,
  id.Obj.OVERGROWNCATOBJECT_BROWN,
  id.Obj.OVERGROWNCATOBJECT_BLACK,
  id.Obj.OVERGROWNCATOBJECT_BROWNGREY,
  id.Obj.OVERGROWNCATOBJECT_BLUEGREY,
  id.Obj.LAZYCATOBJECT,
  id.Obj.LAZYCATOBJECT_LIGHT,
  id.Obj.LAZYCATOBJECT_BROWN,
  id.Obj.LAZYCATOBJECT_BLACK,
  id.Obj.LAZYCATOBJECT_BROWNGREY,
  id.Obj.LAZYCATOBJECT_BLUEGREY,
  id.Obj.WILEYCATOBJECT,
  id.Obj.WILEYCATOBJECT_LIGHT,
  id.Obj.WILEYCATOBJECT_BROWN,
  id.Obj.WILEYCATOBJECT_BLACK,
  id.Obj.WILEYCATOBJECT_BROWNGREY,
  id.Obj.WILEYCATOBJECT_BLUEGREY,
  id.Obj.KITTENOBJECT_HELL,
  id.Obj.GROWNCATOBJECT_HELL,
  id.Obj.OVERGROWNCATOBJECT_HELL,
  id.Obj.LAZYCATOBJECT_HELL,
  id.Obj.WILEYCATOBJECT_HELL,
  id.Obj.KITTENOBJECT_SWEPT_PURPLE,
  id.Obj.GROWNCATOBJECT_SWEPT_PURPLE,
  id.Obj.OVERGROWNCATOBJECT_SWEPT_PURPLE,
  id.Obj.LAZYCATOBJECT_SWEPT_PURPLE,
  id.Obj.WILEYCATOBJECT_SWEPT_PURPLE,
}

local CAT_SET = {} ---@type table<integer, true>
for _, catId in ipairs(CATS) do
  CAT_SET[catId] = true
end

local function isCatFollowing()
  local v = var.VarPlayer.FOLLOWER_OBJ
  local val = v and v.value
  if type(val) ~= "number" and val ~= nil then
    val = (val --[[@as ObjType]]).id
  end
  return val ~= nil and CAT_SET[val] == true
end

---@class CatFollower: Requirement
local CatFollower = setmetatable({}, Requirement)
CatFollower.__index = CatFollower

---@param text string
---@return CatFollower
function CatFollower:new(text) return Requirement.new(self, text) end

function CatFollower:indeterminate() return var.VarPlayer.FOLLOWER_OBJ == nil end

function CatFollower:_check() return isCatFollowing() end

---@class CatRequirement: ItemRequirement
local CatRequirement = setmetatable({}, ItemRequirement)
CatRequirement.__index = CatRequirement

function CatRequirement:totalCount(includeInventory, sources)
  local total, toolbelt = ItemRequirement.totalCount(self, includeInventory, sources)
  if isCatFollowing() then return (total or 0) + 1, toolbelt end
  return total, toolbelt
end

---@class StageRequirement: Requirement
---@field helper QuestHelper
---@field minStage integer
---@field maxStage integer
local StageRequirement = setmetatable({}, Requirement)
StageRequirement.__index = StageRequirement

---@param helper QuestHelper
---@param minStage integer
---@param maxStage integer?
---@return StageRequirement
function StageRequirement:new(helper, minStage, maxStage)
  local r = Requirement.new(self, "")
  r.helper = helper
  r.minStage = minStage
  r.maxStage = maxStage or minStage
  return r
end

function StageRequirement:indeterminate() return self.helper._currentVarValue == nil end

function StageRequirement:_check()
  local v = self.helper._currentVarValue
  return v ~= nil and v >= self.minStage and v <= self.maxStage
end

local CANOPIC_JARS = {
  {
    key = "het",
    name = "Het",
    varValue = 1,
    obj = id.Obj.ICS_LITTLE_CANOPIC_JAR_LIVER,
    pots = { id.Loc.ICS_LITTLE_POT_LIVER_MULTI, id.Loc.ICS_LITTLE_POT_LIVER },
    npc = id.NPC.ICS_LITTLE_HET,
    level = 56,
    style = "melee (can be safespotted behind the table)",
    at = wp(3286, 9194, 0),
  },
  {
    key = "crondis",
    name = "Crondis",
    varValue = 4,
    obj = id.Obj.ICS_LITTLE_CANOPIC_JAR_LUNGS,
    pots = { id.Loc.ICS_LITTLE_POT_LUNGS_MULTI, id.Loc.ICS_LITTLE_POT_LUNGS },
    npc = id.NPC.ICS_LITTLE_CRONDIS,
    level = 57,
    style = "magic and melee (use Protect from Magic)",
    at = wp(3286, 9195, 0),
  },
  {
    key = "scabaras",
    name = "Scabaras",
    obj = id.Obj.ICS_LITTLE_CANOPIC_JAR_STOMACH,
    pots = { id.Loc.ICS_LITTLE_POT_STOMACH_MULTI, id.Loc.ICS_LITTLE_POT_STOMACH },
    npc = id.NPC.ICS_LITTLE_SCABARAS,
    level = 58,
    style = "melee (can be safespotted behind the table)",
    at = wp(3286, 9196, 0),
  },
  {
    key = "apmeken",
    name = "Apmeken",
    obj = id.Obj.ICS_LITTLE_CANOPIC_JAR_INTESTINES,
    pots = { id.Loc.ICS_LITTLE_POT_INTESTINES_MULTI, id.Loc.ICS_LITTLE_POT_INTESTINES },
    npc = id.NPC.ICS_LITTLE_APMEKEN,
    level = 56,
    style = "magic and melee (use Protect from Magic)",
    at = wp(3286, 9193, 0),
  },
}

local JAR_OBJS = {} ---@type integer[]
local ALL_POT_LOCS = {} ---@type integer[]
local APPARITION_NPCS = {} ---@type integer[]
for _, jar in ipairs(CANOPIC_JARS) do
  JAR_OBJS[#JAR_OBJS + 1] = jar.obj
  APPARITION_NPCS[#APPARITION_NPCS + 1] = jar.npc
  for _, locId in ipairs(jar.pots) do
    ALL_POT_LOCS[#ALL_POT_LOCS + 1] = locId
  end
end

local function secretPassageStep(helper, text, ...) return LocStep:new(helper, text, SECRET_PASSAGE_LOCS, SECRET_PASSAGE_AT, ...):addTele() end

local function pyramidDoorStep(helper, text, ...)
  return LocStep:new(helper, text, id.Loc.ICTHALARINS_TEMPLE_DOOR, PYRAMID_DOOR_AT, ...):setMaxRange(DOOR_RANGE)
end

local function pitStep(helper, text, ...)
  local warning = Settings.get("warningColour") >> 8
  return LocStep:new(helper, text, id.Loc.ICS_LITTLE_PIT_TO, PIT_AT, ...)
    :addTiles(PYRAMID_SAFE_TILES)
    :addTiles(PYRAMID_PITFALL_TILES, { colour = warning, fill = warning, lineWidth = 2 })
end

local function westDoorStep(helper, text)
  return LocStep:new(helper, text, id.Loc.ICTHALARINS_ANCIENT_TEMPLE_DOOR, WEST_DOOR_AT):setMaxRange(DOOR_RANGE)
end

local function eastDoorStep(helper, text)
  return LocStep:new(helper, text, id.Loc.ICTHALARINS_ANCIENT_TEMPLE_DOOR, EAST_DOOR_AT):setMaxRange(DOOR_RANGE)
end

local function exitLadderStep(helper, text) return LocStep:new(helper, text, id.Loc.ICS_LADDER, EXIT_LADDER_AT):setMaxRange(DOOR_RANGE) end

local function highPriestStep(helper, text, ...) return NpcStep:new(helper, text, HIGH_PRIEST_NPCS, HIGH_PRIEST_AT, ...) end

local function sphinxStep(helper, text, ...) return NpcStep:new(helper, text, id.NPC.ICS_LITTLE_SPHINX, SPHINX_AT, ...) end

local function carpenterStep(helper, text, ...) return NpcStep:new(helper, text, id.NPC.ICS_LITTLE_CARPENTER, CARPENTER_AT, ...) end

---@class IcthlarinsLittleHelper: QuestHelper
local IcthlarinsLittleHelper = QuestHelper:new("Icthlarin's Little Helper", "ICS_LITTLE_HELPER")

function IcthlarinsLittleHelper:setupZones()
  self.soph = Zone:new(wp(3264, 2690, 0), wp(3327, 2815, 0))
  self.pyramid = Zone:new(wp(3273, 9170, 0), wp(3314, 9204, 0))
  self.westRoom = Zone:new(wp(3276, 9192, 0), wp(3287, 9198, 0))
  self.eastRoom = Zone:new(wp(3300, 9192, 0), wp(3311, 9198, 0))
  self.northHall = Zone:new(wp(3276, 9195, 0), wp(3311, 9204, 0))
end

function IcthlarinsLittleHelper:setupRequirements()
  self.givenSalt = VarRequirement:new("ICS_GOTSALT", 1)
  self.givenSap = VarRequirement:new("ICS_GOTSAP", 1)
  self.givenLinen = VarRequirement:new("ICS_GOTLINEN", 1)
  self.givenCarpenterLogs = VarRequirement:new("ICS_LITTLE_CARPENTER_MULTI", 1)
  self.suntrapHasSalt = VarRequirement:new("ICS_SUNTRAPGOTSALT", 1)

  self.catCarried = ItemRequirement:new("Any cat or kitten", CATS):setDisplayItemId(id.Obj.GROWNCATOBJECT)
  self.catToDrop =
    ItemRequirement:new("Any cat or kitten", CATS):setDisplayItemId(id.Obj.GROWNCATOBJECT):setHighlightInInventory(true):setRightClick()
  self.catFollowing = CatFollower:new("Any cat or kitten following you")
  self.cat = CatRequirement:new("Any cat or kitten", CATS):setDisplayItemId(id.Obj.GROWNCATOBJECT)
  self.catForSphinx = self.cat:copy():setNote("If you lost your cat, get a new kitten from Gertrude west of Varrock.")

  self.salt = ItemRequirement:new("Salt (salt shaker, bag of salt, or pile of salt)", SALT_OBJS)
    :includeToolBelt("TOOLBELT_SALT_BAG")
    :hideConditioned(self.givenSalt)
  self.saltOrBucket = ItemRequirement:new("Salt shaker, bag of salt, pile of salt, or an empty bucket", {
    id.Obj.SLAYER_SALT_SHAKER,
    id.Obj.SLAYER_BAG_OF_SALT,
    id.Obj.ICS_LITTLE_PILEOFSALT,
    id.Obj.ICS_LITTLE_SALTWATERBUCKET,
    id.Obj.BUCKET_EMPTY,
  })
    :includeToolBelt("TOOLBELT_SALT_BAG")
    :hideConditioned(self.givenSalt, self.suntrapHasSalt)
  self.bucket = ItemRequirement:new("Empty bucket", id.Obj.BUCKET_EMPTY)
  self.bucketOfSaltwater = ItemRequirement:new("Bucket of salty water", id.Obj.ICS_LITTLE_SALTWATERBUCKET)
  self.bucketOfSaltwaterHighlighted = self.bucketOfSaltwater:copy():setHighlightInInventory(true)

  self.linen = ItemRequirement:new("Linen", id.Obj.ICS_LITTLE_LINEN):hideConditioned(self.givenLinen)
  self.coins30 = ItemRequirement:new("Coins", id.Obj.COINS, 30):includeMoneyPouch():hideConditioned(self.givenLinen)
  self.linenOrCoins = Logic.OR("Linen or 30 coins to buy from Raetul", self.linen, self.coins30):hideConditioned(self.givenLinen)

  self.willowLogs = ItemRequirement:new("Willow logs", id.Obj.WILLOW_LOGS, 1):hideConditioned(self.givenCarpenterLogs)
  self.willowLogs.countOfOne = true
  self.bucketOfSap = ItemRequirement:new("Bucket of sap", id.Obj.ICS_LITTLE_SAP_BUCKET, 1)
    :setTooltip("Use a bucket on an evergreen or acadia tree (a knife on your tool belt works).")
    :hideConditioned(self.givenSap)
  self.bucketOfSap.countOfOne = true

  self.sphinxsToken = ItemRequirement:new("Sphinx's token", id.Obj.ICS_LITTLE_SPHINXSTATUE)
    :setTooltip("You can get another from the Sphinx in Sophanem.")
  self.jar = ItemRequirement:new("Canopic jar", JAR_OBJS)
  self.jarHighlighted = self.jar:copy():setHighlightInInventory(true)

  self.holySymbol = ItemRequirement:new("Holy symbol", id.Obj.ICS_LITTLE_HOLY_SYMBOL)
    :setTooltip("You can get another from the Carpenter in Sophanem.")
  self.unholySymbol = ItemRequirement:new("Unholy symbol", id.Obj.ICS_LITTLE_UNHOLY_SYMBOL)
  self.unholySymbolHighlighted = self.unholySymbol:copy():setHighlightInInventory(true)

  self.emptyInvSpot = FreeInventorySlotRequirement:new(1)
  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")
  self.food = Requirement:new("Food"):setGearPreference("food")
  self.prayerPotions = Requirement:new("Prayer potions")
  self.antipoison = Requirement:new("Antipoison")
  self.desertHeat = Requirement:new("Desert heat protection (e.g. waterskins)")

  self.itemReqs = {
    self.cat,
    self.saltOrBucket,
    self.linenOrCoins,
    self.willowLogs,
    self.bucketOfSap,
  }

  self.recommendedItems = {
    self.combatGear,
    self.food,
    self.prayerPotions,
    self.antipoison,
    self.desertHeat,
  }

  self.combatReqs = {
    CombatRequirement:new("Apparition (Apmeken, Het, Crondis, or Scabaras)", APPARITION_NPCS, 58),
    CombatRequirement:new("Possessed Priest", id.NPC.ICS_LITTLE_POSSESSEDPRIEST, 56),
  }
end

function IcthlarinsLittleHelper:setupConditions()
  self.inSoph = ZoneRequirement:new(self.soph)
  self.inPyramid = ZoneRequirement:new(self.pyramid)
  self.inWestRoom = ZoneRequirement:new(self.westRoom)
  self.inEastRoom = ZoneRequirement:new(self.eastRoom)
  self.inNorthPyramid = ZoneRequirement:new({ self.northHall, self.westRoom, self.eastRoom })

  self.entranceOpen = VarRequirement:new("ICS_ENT_OPEN", 1)
  self.puzzleOpen = WidgetRequirement:new("static", id.Component.ICTHALARINS_TILE_GAME__ICS_1, true, false)
  self.givenToken = VarRequirement:new("ICS_GIVENSPHINXSTATUE", 1)
  self.apparitionNearby = NpcRequirement:new("Apparition", APPARITION_NPCS, self.westRoom)

  self.jarAssigned = {}
  self.hasJarItem = {}
  self.rememberedJars = {}
  for _, jar in ipairs(CANOPIC_JARS) do
    local carried = ItemRequirement:new("Canopic jar of " .. jar.name, jar.obj)
    local remembered = self:remember("jar-" .. jar.key, carried)
    self.hasJarItem[jar.key] = carried
    self.rememberedJars[#self.rememberedJars + 1] = remembered
    if jar.varValue then
      self.jarAssigned[jar.key] = Logic.OR(VarRequirement:new("ICS_LITTLE_JAR_MULTI", jar.varValue), remembered)
    else
      self.jarAssigned[jar.key] = remembered
    end
  end

  self.talkedToEmbalmer = VarRequirement:new("ICS_METEMBALMER", 1)
  self.givenEmbalmerAllItems = VarRequirement:new("ICS_LITTLE_EMBALMER_MULTI", 7)
  self.talkedToCarpenter = VarRequirement:new("ICS_METCARPENTER", 1)

  self.givenOrHaveLinen = Logic.OR(self.linen, self.givenLinen)
  self.givenOrHaveSalt = Logic.OR(self.salt, self.givenSalt)
  self.needsSaltWater = Logic.AND(
    self.talkedToEmbalmer,
    self.givenOrHaveLinen,
    Logic.NOT(self.givenOrHaveSalt),
    Logic.NOT(self.bucketOfSaltwater),
    Logic.NOT(self.suntrapHasSalt)
  )

  self.possessedPriestNearby = NpcRequirement:new("Possessed Priest", id.NPC.ICS_LITTLE_POSSESSEDPRIEST)
  self.priestSpawned = self:remember("priest-spawned", self.possessedPriestNearby)
  self.atSphinxStage = StageRequirement:new(self, 5)

  local catOwned = self.catCarried:copy():alsoCheckBank()
  self.catBanked = Logic.AND(Logic.NOT(self.cat), catOwned)
  self.needsDropCat = Logic.AND(self.catCarried, Logic.NOT(self.catFollowing))
end

---Creates a "return to Sophanem" step that stays hidden unless the player is in `[minStage, maxStage]` and outside Sophanem and the pyramid.
---@param minStage integer
---@param maxStage integer
---@param extraVisible Requirement? Optional extra condition for visibility
---@param ... Requirement Optional item requirements for the step
---@return LocStep
function IcthlarinsLittleHelper:returnStep(minStage, maxStage, extraVisible, ...)
  local cond = Logic.AND(StageRequirement:new(self, minStage, maxStage), Logic.NOT(self.inSoph), Logic.NOT(self.inPyramid))
  if extraVisible then cond = Logic.AND(cond, extraVisible) end
  return secretPassageStep(self, RETURN_TO_SOPHANEM_TEXT, ...):setVisibleWhen(cond)
end

---Ensures the player withdraws a banked cat before heading to Sophanem, and drops a carried cat once in Sophanem before doing `sophStep`.
---@param enterStep Step
---@param sophStep Step
---@param owner Step
---@param visibleWhen Requirement? When set, gates the recovery steps as sidebar rows instead of substeps of `owner`
---@return ConditionalStep, Step, Step
function IcthlarinsLittleHelper:withCat(enterStep, sophStep, owner, visibleWhen)
  local withdraw = DetailedStep:new(self, "Withdraw a cat or kitten from a bank.", nil, self.catCarried)
  local dropCat = DetailedStep:new(self, "Drop your cat or kitten so it follows you.", nil, self.catToDrop)
  local dropInSoph = Logic.AND(self.inSoph, self.needsDropCat)
  if visibleWhen then
    withdraw:setVisibleWhen(Logic.AND(visibleWhen, self.catBanked))
    dropCat:setVisibleWhen(Logic.AND(visibleWhen, dropInSoph))
  else
    owner:addSubSteps(withdraw, dropCat)
  end
  local flow =
    ConditionalStep:new(self, enterStep):addStep(self.catBanked, withdraw):addStep(dropInSoph, dropCat):addStep(self.inSoph, sophStep)
  return flow, withdraw, dropCat
end

function IcthlarinsLittleHelper:setupSteps()
  self.talkToWanderer = NpcStep:new(
    self,
    "Talk to the Wanderer north of Sophanem (west of the Agility Pyramid) with your cat following you.",
    WANDERER_NPCS,
    WANDERER_AT
  )
    :addDialogStep("Why?", "Accept quest", "Tell me about Sophanem.")
    :addTele()

  self.talkToWandererAgain = NpcStep:new(self, "Talk to the Wanderer again and ask her about Sophanem.", WANDERER_NPCS, WANDERER_AT)
    :addDialogStep("Tell me about Sophanem.")
    :addTele()

  self.enterRock = secretPassageStep(self, "Enter the secret passage north-east of the Wanderer's tent to enter Sophanem.")

  self.returnForMemory = self:returnStep(3, 4)
  self.returnForJar = self:returnStep(5, 13)
  self.returnForCeremony =
    self:returnStep(14, 15, Logic.NOT(self.needsSaltWater), self.bucketOfSap, self.saltOrBucket, self.linenOrCoins, self.willowLogs)
  self.returnForRitual = self:returnStep(16, 25)

  self.openPyramidDoorFirst = pyramidDoorStep(
    self,
    "Open the northern door (with a cat hieroglyph) of Klenter's Pyramid in Sophanem. Note which canopic jar is in your backpack."
  )

  self.jumpPit = pitStep(self, "Follow the pyramid passage. " .. PIT_HINT)

  self.openWestDoor = westDoorStep(self, "Open the western doorway to start the door puzzle.")

  self.solveDoorPuzzle = PuzzleWrapperStep:new(
    self,
    DoorPuzzleStep:new(self),
    "Flip all 25 tiles onto their gold sides to unlock the door. Clicking a tile flips it and its surrounding 8 tiles."
  )
  self.openWestDoor:addSubSteps(self.solveDoorPuzzle)

  self.talkToSphinx = sphinxStep(
    self,
    "Talk to the Sphinx in Sophanem with your cat following you, and answer her riddle with '9.'.",
    self.emptyInvSpot
  ):addDialogStep("I need help.", "Okay, that sounds fair.", "9.", "Totally positive.")

  self.getAnotherToken = sphinxStep(
    self,
    "Get your Sphinx's token from a bank, or talk to the Sphinx in Sophanem with your cat following you for a replacement.",
    self.emptyInvSpot
  ):addDialogStep("I need help.")

  self.talkToHighPriest =
    highPriestStep(self, "Talk to the High Priest in the Temple of Icthlarin in southern Sophanem.", self.sphinxsToken)
  self.talkToHighPriestWithoutToken = highPriestStep(self, "Talk to the High Priest in the Temple of Icthlarin in southern Sophanem.")
  self.talkToHighPriest:addSubSteps(self.getAnotherToken, self.talkToHighPriestWithoutToken)

  self.openPyramidDoor = pyramidDoorStep(self, "With combat gear ready and your cat following you, open the door to Klenter's Pyramid.")

  self.jumpPitAgain = pitStep(self, "Navigate through the pyramid again. " .. PIT_HINT)

  self.enterWestRoom = westDoorStep(self, "Open the western doorway to enter the burial room.")

  self.killApparition = NpcStep:new(
    self,
    "Kill the apparition that spawned. Het and Scabaras can be safespotted behind the table; use Protect from Magic against Crondis and Apmeken.",
    APPARITION_NPCS,
    wp(3282, 9195, 0)
  )

  self.pickUpAnyJar = LocStep:new(
    self,
    "Take the canopic jar matching the one you had earlier, then defeat the apparition that spawns.",
    ALL_POT_LOCS,
    wp(3286, 9195, 0)
  )
  self.pickUpAnyJarAgain = LocStep:new(self, "Pick up your canopic jar again.", ALL_POT_LOCS, wp(3286, 9195, 0), self.emptyInvSpot)
  self.returnAnyJar = LocStep:new(
    self,
    "Return the canopic jar by clicking the glowing empty spot where you took it from.",
    POTDROP_LOCS,
    wp(3286, 9195, 0),
    self.jarHighlighted
  )

  self.pickUpJarSteps = {}
  self.pickUpJarAgainSteps = {}
  self.returnJarSteps = {}
  for _, jar in ipairs(CANOPIC_JARS) do
    local pick = LocStep:new(
      self,
      formatStr(
        "Attempt to take the Canopic jar of {}, then kill the level {} apparition. It attacks with {}.",
        jar.name,
        jar.level,
        jar.style
      ),
      jar.pots,
      jar.at
    )
    local pickAgain = LocStep:new(self, formatStr("Pick up the Canopic jar of {}.", jar.name), jar.pots, jar.at, self.emptyInvSpot)
    local ret = LocStep:new(
      self,
      formatStr("Click the glowing spot to return the Canopic jar of {}.", jar.name),
      POTDROP_LOCS,
      jar.at,
      self.jarHighlighted
    )

    self.pickUpJarSteps[jar.key] = pick
    self.pickUpJarAgainSteps[jar.key] = pickAgain
    self.returnJarSteps[jar.key] = ret

    self.pickUpAnyJar:addSubSteps(pick)
    self.pickUpAnyJarAgain:addSubSteps(pickAgain)
    self.returnAnyJar:addSubSteps(ret)
  end
  self.pickUpAnyJar:addSubSteps(self.killApparition)

  self.leaveWestRoom = westDoorStep(self, "Open the western doorway to exit the room and end the flashback.")
  self.reenterWestRoom = westDoorStep(self, "Open the western doorway to go back into the burial room.")
  self.exitWestRoomAfterReturn = westDoorStep(self, "Open the western doorway to return to the pyramid entrance.")
  self.leavePyramid = exitLadderStep(self, "Climb the ladder to leave Klenter's Pyramid."):addSubSteps(self.exitWestRoomAfterReturn)

  self.returnToHighPriest = highPriestStep(self, "Return to the High Priest in the Temple of Icthlarin."):addDialogStep("Sure, no problem.")

  self.talkToEmbalmer = NpcStep:new(
    self,
    "Talk to the Embalmer at The Spice is Right, north-west of the temple.",
    id.NPC.ICS_LITTLE_EMBALMER,
    EMBALMER_AT,
    self.saltOrBucket,
    self.bucketOfSap
  )

  self.buyLinen = NpcStep:new(
    self,
    "Talk to Raetul near the Sphinx to buy linen for 30 coins.",
    id.NPC.ICS_LITTLE_LINEN1,
    RAETUL_AT,
    self.coins30,
    self.emptyInvSpot
  )

  local needsGatherSalt = Logic.NOT(self.givenOrHaveSalt)

  self.fillBucketWithWater = LocStep
    :new(
      self,
      "Collect salty water from the river bay north of Sophanem with an empty bucket (or use a salt shaker on your tool belt / bag of salt).",
      SALTY_WATER_LOCS,
      SALTY_WATER_AT,
      self.bucket
    )
    :addTele()
    :setVisibleWhen(needsGatherSalt)

  self.pourSaltwater = LocStep:new(
    self,
    "Search the suntrap centre piece south-east of Klenter's Pyramid (or use the bucket of salty water on it) to evaporate the water.",
    id.Loc.ICTHALARINS_SUNTRAP_CENTRE,
    SUNTRAP_AT,
    self.bucketOfSaltwaterHighlighted
  )
    :addIcon(id.Obj.ICS_LITTLE_SALTWATERBUCKET)
    :addDialogStep("Pour your bucket of salty water into the font.")
    :setVisibleWhen(needsGatherSalt)

  self.scrapeSalt = LocStep:new(
    self,
    "Search the suntrap centre piece to scrape out the pile of salt.",
    id.Loc.ICTHALARINS_SUNTRAP_CENTRE,
    SUNTRAP_AT,
    self.emptyInvSpot
  ):addDialogStep("Scrape it out.")
  self.pourSaltwater:addSubSteps(self.scrapeSalt)

  self.talkToEmbalmerAgain = NpcStep:new(
    self,
    "Give the linen, bucket of sap, and salt to the Embalmer.",
    id.NPC.ICS_LITTLE_EMBALMER,
    EMBALMER_AT,
    self.salt,
    self.linen,
    self.bucketOfSap
  )

  self.talkToCarpenter = carpenterStep(self, "Talk to the Carpenter east of Klenter's Pyramid.", self.willowLogs):addDialogStep(
    "Alright, I'll get the wood for you."
  )

  self.talkToCarpenterAgain = carpenterStep(self, "Talk to the Carpenter again to give him the willow logs.", self.willowLogs)

  self.talkToCarpenterOnceMore = carpenterStep(self, "Talk to the Carpenter once more to receive the holy symbol.", self.emptyInvSpot)

  self.getReplacementSymbol = carpenterStep(
    self,
    "Get your holy symbol from a bank, or talk to the Carpenter east of Klenter's Pyramid for a replacement.",
    self.emptyInvSpot
  ):addDialogStep("Actually, there's a slight problem with the holy symbol.")

  self.openPyramidDoorWithSymbol = pyramidDoorStep(
    self,
    "With combat gear ready, your cat following you, and the holy symbol, enter Klenter's Pyramid.",
    self.holySymbol
  ):addSubSteps(self.getReplacementSymbol)

  self.jumpPitWithSymbol = pitStep(self, "Navigate through the pyramid again. " .. PIT_HINT)

  self.enterEastRoom = eastDoorStep(self, "Open the eastern doorway.")

  self.hideUnholySymbol = LocStep:new(
    self,
    "Search any sarcophagus in the east room (or use the unholy symbol on one) to hide the unholy symbol.",
    SARCOPHAGUS_LOCS,
    SARCOPHAGUS_AT,
    self.unholySymbolHighlighted
  )
    :setMaxRange(SARCOPHAGUS_RANGE)
    :addIcon(id.Obj.ICS_LITTLE_UNHOLY_SYMBOL)
    :addDialogStep("Hide the unholy symbol in this sarcophagus.")

  self.leaveEastRoom = eastDoorStep(self, "Open the eastern doorway to exit the room and end the flashback.")
  self.enterEastRoomAgain = eastDoorStep(self, "Re-enter the eastern room to interrupt the ceremony.")

  self.interruptCeremony =
    NpcStep:new(self, "Talk to the High Priest inside the eastern room to interrupt the ceremony.", HIGH_PRIEST_NPCS, EAST_ROOM_AT)

  self.killPriest =
    NpcStep:new(self, "Kill the Possessed Priest (level 56). Use Protect from Magic.", id.NPC.ICS_LITTLE_POSSESSEDPRIEST, EAST_ROOM_AT)

  self.talkToHighPriestInPyramid =
    NpcStep:new(self, "Talk to the High Priest inside the eastern room to trigger the final flashback.", HIGH_PRIEST_NPCS, EAST_ROOM_AT)

  self.enterPyramidAtEnd = pyramidDoorStep(self, "Re-enter Klenter's Pyramid to finish the cutscene with Icthlarin.")

  self.leavePyramidToFinish =
    exitLadderStep(self, "Climb the exit ladder to leave Klenter's Pyramid."):addDialogStep("Yes, return to the high priest in Sophanem.")

  self.exitEastRoomToFinish =
    eastDoorStep(self, "Open the eastern doorway and choose to return directly to the High Priest in Sophanem (or climb the exit ladder).")
      :addDialogStep("Yes, return to the high priest in Sophanem.")
      :addSubSteps(self.leavePyramidToFinish, self.enterPyramidAtEnd)

  self.talkToHighPriestToFinish =
    highPriestStep(self, "Talk to the High Priest in the Temple of Icthlarin to complete the quest.", self.emptyInvSpot)

  -- Conditional step flows
  self.reachSophanem = ConditionalStep:new(self, self.talkToWandererAgain)
    :addStep(self.inSoph, self.openPyramidDoorFirst)
    :addStep(self.entranceOpen, self.enterRock)

  self.firstMemory = ConditionalStep:new(self, self.returnForMemory)
    :addStep(self.puzzleOpen, self.solveDoorPuzzle)
    :addStep(self.inNorthPyramid, self.openWestDoor)
    :addStep(self.inPyramid, self.jumpPit)
    :addStep(self.inSoph, self.openPyramidDoorFirst)

  self.talkToSphinxFlow, self.sphinxWithdrawCat, self.sphinxDropCat =
    self:withCat(self.returnForJar, self.talkToSphinx, self.talkToSphinx, self.atSphinxStage)

  local reclaimToken = self:withCat(self.returnForJar, self.getAnotherToken, self.talkToHighPriest)
  self.talkToHighPriestFlow = ConditionalStep:new(self, self.returnForJar)
    :addStep(Logic.AND(self.inSoph, self.givenToken), self.talkToHighPriestWithoutToken)
    :addStep(Logic.AND(self.inSoph, self.sphinxsToken), self.talkToHighPriest)
    :addStep(Logic.AND(Logic.NOT(self.givenToken), Logic.NOT(self.sphinxsToken)), reclaimToken)

  local enterPyramidWithCat = self:withCat(self.returnForJar, self.openPyramidDoor, self.openPyramidDoor)

  local function buildTakeJarFlow(killed)
    local jarSteps = killed and self.pickUpJarAgainSteps or self.pickUpJarSteps
    local fallbackJar = killed and self.pickUpAnyJarAgain or self.pickUpAnyJar
    local flow = ConditionalStep:new(self, enterPyramidWithCat)
      :addStep(Logic.AND(self.inWestRoom, self.jar), self.leaveWestRoom)
      :addStep(Logic.AND(self.inWestRoom, self.apparitionNearby), self.killApparition)
    for _, jar in ipairs(CANOPIC_JARS) do
      flow:addStep(Logic.AND(self.inWestRoom, self.jarAssigned[jar.key]), jarSteps[jar.key])
    end
    return flow
      :addStep(self.inWestRoom, fallbackJar)
      :addStep(self.inNorthPyramid, self.enterWestRoom)
      :addStep(self.inPyramid, self.jumpPitAgain)
  end

  self.takeTheJar = buildTakeJarFlow(false)
  self.takeTheJarAfterKill = buildTakeJarFlow(true)

  -- The canopic jar is bound to the player's inventory (cannot be dropped, banked, or lost on death),
  -- so stages 12-13 don't need a jar recovery branch; dying routes back via enterPyramidWithCat.
  self.returnTheJar = ConditionalStep:new(self, enterPyramidWithCat):addStep(self.puzzleOpen, self.solveDoorPuzzle)
  for _, jar in ipairs(CANOPIC_JARS) do
    self.returnTheJar:addStep(
      Logic.AND(self.inWestRoom, Logic.OR(self.hasJarItem[jar.key], self.jarAssigned[jar.key])),
      self.returnJarSteps[jar.key]
    )
  end
  self.returnTheJar
    :addStep(self.inWestRoom, self.returnAnyJar)
    :addStep(self.inNorthPyramid, self.reenterWestRoom)
    :addStep(self.inPyramid, self.jumpPitAgain)

  self.afterPlacingJar = ConditionalStep:new(self, self.returnForCeremony)
    :addStep(self.inWestRoom, self.exitWestRoomAfterReturn)
    :addStep(self.inPyramid, self.leavePyramid)
    :addStep(self.inSoph, self.returnToHighPriest)

  self.prepareItems = ConditionalStep:new(self, self.returnForCeremony)
    :addStep(Logic.AND(self.inSoph, self.givenEmbalmerAllItems, self.givenCarpenterLogs), self.talkToCarpenterOnceMore)
    :addStep(Logic.AND(self.inSoph, self.givenEmbalmerAllItems, self.talkedToCarpenter), self.talkToCarpenterAgain)
    :addStep(Logic.AND(self.inSoph, self.givenEmbalmerAllItems), self.talkToCarpenter)
    :addStep(Logic.AND(self.inSoph, self.talkedToEmbalmer, self.givenOrHaveLinen, self.givenOrHaveSalt), self.talkToEmbalmerAgain)
    :addStep(Logic.AND(self.inSoph, self.talkedToEmbalmer, self.givenOrHaveLinen, self.suntrapHasSalt), self.scrapeSalt)
    :addStep(Logic.AND(self.inSoph, self.talkedToEmbalmer, self.givenOrHaveLinen, self.bucketOfSaltwater), self.pourSaltwater)
    :addStep(self.needsSaltWater, self.fillBucketWithWater)
    :addStep(Logic.AND(self.inSoph, self.talkedToEmbalmer), self.buyLinen)
    :addStep(self.inSoph, self.talkToEmbalmer)

  local enterPyramidWithSymbolAndCat = self:withCat(self.returnForRitual, self.openPyramidDoorWithSymbol, self.openPyramidDoorWithSymbol)

  local function ritualFlow(eastStep, northStep)
    return ConditionalStep:new(self, enterPyramidWithSymbolAndCat)
      :addStep(self.inEastRoom, eastStep)
      :addStep(self.inNorthPyramid, northStep)
      :addStep(self.inPyramid, self.jumpPitWithSymbol)
      :addStep(Logic.AND(self.inSoph, Logic.NOT(self.holySymbol)), self.getReplacementSymbol)
  end

  self.inEastRoomRitual = ConditionalStep:new(self, self.interruptCeremony)
    :addStep(self.possessedPriestNearby, self.killPriest)
    :addStep(self.priestSpawned, self.talkToHighPriestInPyramid)

  self.placeSymbol = ritualFlow(self.hideUnholySymbol, self.enterEastRoom)
  self.leaveEastRoomFlow = ritualFlow(self.leaveEastRoom, self.enterEastRoomAgain)
  self.goToRitual = ritualFlow(self.inEastRoomRitual, self.enterEastRoomAgain)

  local function exitPyramidFlow(sophStep)
    return ConditionalStep:new(self, self.returnForRitual)
      :addStep(self.inEastRoom, self.exitEastRoomToFinish)
      :addStep(self.inPyramid, self.leavePyramidToFinish)
      :addStep(self.inSoph, sophStep)
  end

  self.meetIcthlarin = exitPyramidFlow(self.enterPyramidAtEnd)
  self.finishQuest = exitPyramidFlow(self.talkToHighPriestToFinish)
end

function IcthlarinsLittleHelper:loadSteps()
  ---@type table<integer, Step>
  local steps = {
    [0] = self.talkToWanderer,
    [1] = self.reachSophanem,
    [2] = self.reachSophanem,
    [3] = self.firstMemory,
    [4] = self.firstMemory,
    [5] = self.talkToSphinxFlow,
    [6] = self.talkToHighPriestFlow,
    [11] = self.takeTheJarAfterKill,
    [12] = self.returnTheJar,
    [13] = self.returnTheJar,
    [14] = self.afterPlacingJar,
    [15] = self.prepareItems,
    [16] = self.placeSymbol,
    [17] = self.placeSymbol,
    [18] = self.leaveEastRoomFlow,
    [24] = self.meetIcthlarin,
    [25] = self.finishQuest,
  }

  for stage = 7, 10 do
    steps[stage] = self.takeTheJar
  end
  for stage = 19, 23 do
    steps[stage] = self.goToRitual
  end

  return steps
end

function IcthlarinsLittleHelper:getRequiredItems() return self.itemReqs end

function IcthlarinsLittleHelper:getRecommendedItems() return self.recommendedItems end

function IcthlarinsLittleHelper:getCombatRequirements() return self.combatReqs end

function IcthlarinsLittleHelper:getWatchedRequirements()
  if not self.givenSap then return {} end
  local watched = {
    self.givenSalt,
    self.givenSap,
    self.givenLinen,
    self.givenCarpenterLogs,
    self.suntrapHasSalt,
    self.priestSpawned,
  }
  for _, remembered in ipairs(self.rememberedJars or {}) do
    watched[#watched + 1] = remembered
  end
  return watched
end

function IcthlarinsLittleHelper:getSections()
  return {
    Section:new("Starting off", {
      self.talkToWanderer,
      self.talkToWandererAgain,
      self.enterRock,
    }, {
      self.cat,
    }, {
      self.desertHeat,
    }),
    Section:new("Remembering", {
      self.returnForMemory,
      self.openPyramidDoorFirst,
      self.jumpPit,
      self.openWestDoor,
    }, {
      self.emptyInvSpot,
    }, {
      self.food,
      self.antipoison,
    }),
    Section:new("Returning the jar", {
      self.sphinxWithdrawCat,
      self.returnForJar,
      self.sphinxDropCat,
      self.talkToSphinx,
      self.talkToHighPriest,
      self.openPyramidDoor,
      self.jumpPitAgain,
      self.enterWestRoom,
      self.pickUpAnyJar,
      self.pickUpAnyJarAgain,
      self.leaveWestRoom,
      self.reenterWestRoom,
      self.returnAnyJar,
      self.leavePyramid,
    }, {
      self.catForSphinx,
      self.emptyInvSpot,
    }, {
      self.combatGear,
      self.food,
      self.prayerPotions,
      self.antipoison,
    }),
    Section:new("Preparing the ceremony", {
      self.returnForCeremony,
      self.returnToHighPriest,
      self.talkToEmbalmer,
      self.buyLinen,
      self.fillBucketWithWater,
      self.pourSaltwater,
      self.talkToEmbalmerAgain,
      self.talkToCarpenter,
      self.talkToCarpenterAgain,
      self.talkToCarpenterOnceMore,
    }, {
      self.saltOrBucket,
      self.linenOrCoins,
      self.willowLogs,
      self.bucketOfSap,
      self.emptyInvSpot,
    }),
    Section:new("Saving the ceremony", {
      self.returnForRitual,
      self.openPyramidDoorWithSymbol,
      self.jumpPitWithSymbol,
      self.enterEastRoom,
      self.hideUnholySymbol,
      self.leaveEastRoom,
      self.enterEastRoomAgain,
      self.interruptCeremony,
      self.killPriest,
      self.talkToHighPriestInPyramid,
      self.exitEastRoomToFinish,
      self.talkToHighPriestToFinish,
    }, {
      self.cat,
      self.emptyInvSpot,
    }, {
      self.combatGear,
      self.food,
      self.prayerPotions,
      self.antipoison,
    }),
  }
end

function IcthlarinsLittleHelper:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.THIEVING, 4500),
    Reward:experience(SkillType.AGILITY, 4000),
    Reward:experience(SkillType.WOODCUTTING, 4000),
    Reward:item("Catspeak amulet", 1, id.Obj.ICS_LITTLE_AMULET_OF_CATSPEAK),
    Reward:new("Access to the city of Sophanem"),
    Reward:new("Ability to take magic carpet rides to Sophanem and Menaphos"),
  }
end

return IcthlarinsLittleHelper
