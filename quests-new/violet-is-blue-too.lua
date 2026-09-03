local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest")
local Requirement = require("src/requirements/requirement")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local POSTIE_PETE = { id.NPC.VIB2_POSTIE_PETE_MULTI, id.NPC.VIB2_POSTIE_PETE }
local POSTY = { id.NPC.VIB2_SNOW_IMP_POSTY_MULTI, id.NPC.VIB2_SNOW_IMP_POSTY }
local POSTY_IN_TOWN = id.NPC.VIB2_YETI_TOWN_SNOW_IMP_POSTY
local VIOLET = { id.NPC.VIB2_VIOLET, id.NPC.VIB2_VIOLET_BUCKETHEAD }
local THE_YETIS = { id.NPC.VIB2_YETI_FATHER_HOME, id.NPC.VIB2_YETI_MOTHER_HOME }
local YARD_IMPS = { id.NPC.VIB2_SNOW_IMP_1, id.NPC.VIB2_SNOW_IMP_2 }
local BRAD = id.NPC.VIB2_YETI_TOWN_FIXUP_HUB_NPC_1
local SUSI = id.NPC.VIB2_YETI_TOWN_FIXUP_HUB_NPC_2
local TIMOTHY = id.NPC.VIB2_YETI_TOWN_FIXUP_HUB_NPC_3
local THE_ASSISTANTS = { BRAD, SUSI, TIMOTHY }
local TAYLOR = id.NPC.VIB2_SNOW_IMP_CHRISTMAS_TREE_FARM
local HAL = { id.NPC.VIB2_YETI_TOWN_SNOW_IMPLING_TALKOP, id.NPC.VIB2_YETI_TOWN_SNOW_IMPLING }

local CLAUS_FIRST_NAMES = {
  "BORIS",
  "BENNY",
  "BARRY",
  "MARIUS",
  "MARVIN",
  "MURRAY",
  "NORRIS",
  "DENNIS",
  "MARCUS",
  "RASMUS",
  "FREDDIE",
  "CHARLIE",
  "MURPHY",
  "MORRIS",
  "MAGNUS",
}
local THE_CLAUS_IMP = { id.NPC.VIB2_SNOW_IMP_CLAUS }
for _, first in ipairs(CLAUS_FIRST_NAMES) do
  THE_CLAUS_IMP[#THE_CLAUS_IMP + 1] = id.NPC["VIB2_" .. first .. "_CLAUS"]
end

local PORTAL = id.Loc.XMAS18_QUEST_LAND_OF_SNOW_ENTRANCE
local HOUSE_DOOR = id.Loc.XMAS18_QUEST_YETI_HOME_DOOR
local YARD_GATE = id.Loc.XMAS18_QUEST_YETI_HOME_GATE
local CHEST = { id.Loc.VIB2_HOUSE_CHEST_SEARCHABLE_MULTI, id.Loc.VIB2_HOUSE_CHEST_SEARCHABLE }
local RUG = { id.Loc.VIB2_HOUSE_CARPET_SEARCHABLE_MULTI, id.Loc.VIB2_HOUSE_CARPET_SEARCHABLE }
local FIREPLACE = { id.Loc.VIB2_HOUSE_FIREPLACE_SEARCHABLE_MULTI, id.Loc.VIB2_HOUSE_FIREPLACE_SEARCHABLE }
local FISH_BARREL = { id.Loc.VIB2_HOUSE_FISHBARREL_SEARCHABLE_MULTI, id.Loc.VIB2_HOUSE_FISHBARREL_SEARCHABLE }
local FARM_CHEST = { id.Loc.VIB2_VIOLETS_QUEST_TREASURE_CHEST, id.Loc.VIB2_VIOLETS_QUEST_TREASURE_CHEST_OPEN }
local WONKY_TREE = { id.Loc.VIB2_YETI_TOWN_FIXUP_UGLY_TREE_MULTI, id.Loc.VIB2_YETI_TOWN_FIXUP_UGLY_TREE }
local TOWN_TREE = {
  id.Loc.VIB2_YETI_TOWN_FIXUP_CHRISTMAS_TREE,
  id.Loc.VIB2_YETI_TOWN_FIXUP_UGLY_TREE,
  id.Loc.VIB2_YETI_TOWN_FIXUP_UGLY_TREE_MAKEOVER_STEP_1,
  id.Loc.VIB2_YETI_TOWN_FIXUP_UGLY_TREE_MAKEOVER_STEP_2,
  id.Loc.VIB2_YETI_TOWN_FIXUP_UGLY_TREE_MAKEOVER_STEP_3,
}
local SANTAS_LIST = { id.Loc.VIB2_SANTAS_NAUGHTY_N_NICE_LIST_MULTI, id.Loc.VIB2_SANTAS_NAUGHTY_N_NICE_LIST }
local VIOLETS_DOOR = id.Loc.VIB2_VIOLETS_HOUSE_DOOR

local DOORS = {
  {
    var = "VIB2_YETI_TOWN_FIXUP_DOOR_1_MULTI",
    knock = id.Loc.VIB2_YETI_TOWN_FIXUP_1_DOOR,
    bare = id.Loc.VIB2_YETI_TOWN_FIXUP_DOOR_1_UNDECORATED,
    at = wp(5029, 9849, 0),
  },
  {
    var = "VIB2_YETI_TOWN_FIXUP_DOOR_2_MULTI",
    knock = id.Loc.VIB2_YETI_TOWN_FIXUP_2_DOOR,
    bare = id.Loc.VIB2_YETI_TOWN_FIXUP_DOOR_2_UNDECORATED,
    at = wp(5042, 9830, 0),
  },
  {
    var = "VIB2_YETI_TOWN_FIXUP_DOOR_3_MULTI",
    knock = id.Loc.VIB2_YETI_TOWN_FIXUP_3_DOOR,
    bare = id.Loc.VIB2_YETI_TOWN_FIXUP_DOOR_3_UNDECORATED,
    at = wp(5013, 9824, 0),
  },
  {
    var = "VIB2_YETI_TOWN_FIXUP_DOOR_4_MULTI",
    knock = id.Loc.VIB2_YETI_TOWN_FIXUP_4_DOOR,
    bare = id.Loc.VIB2_YETI_TOWN_FIXUP_DOOR_4_UNDECORATED,
    at = wp(5018, 9844, 0),
  },
}
local LAMPPOSTS = {
  { var = "VIB2_YETI_TOWN_FIXUP_LAMP_MULTISTATE_1", at = wp(5023, 9825, 0) },
  { var = "VIB2_YETI_TOWN_FIXUP_LAMP_MULTISTATE_2", at = wp(5029, 9814, 0) },
  { var = "VIB2_YETI_TOWN_FIXUP_LAMP_MULTISTATE_3", at = wp(5029, 9839, 0) },
  { var = "VIB2_YETI_TOWN_FIXUP_LAMP_MULTISTATE_4", at = wp(5019, 9850, 0) },
  { var = "VIB2_YETI_TOWN_FIXUP_LAMP_MULTISTATE_5", at = wp(5037, 9828, 0) },
}
local BARE_LAMPPOST = id.Loc.YETI_LAMPOST_WOOD_1X1_V2_OP

local KNOCKABLE_DOORS = {}
local BARE_DOORS = {}
for i, door in ipairs(DOORS) do
  KNOCKABLE_DOORS[i] = door.knock
  BARE_DOORS[i] = door.bare
end
local BARE_SPOTS = { BARE_LAMPPOST }
for _, loc in ipairs(BARE_DOORS) do
  BARE_SPOTS[#BARE_SPOTS + 1] = loc
end

local DOOR_UNKNOCKED = 1
local DOOR_BARE = 4
local LAMPPOST_BARE = 1

local TREE_WONKY = 1
local TREE_DONE = 4
local LAUNCHES = 3

---@class NpcNamed: Requirement
---@field npcName string
local NpcNamed = setmetatable({}, { __index = Requirement })
NpcNamed.__index = NpcNamed

---@param text string
---@param name string
---@return NpcNamed
function NpcNamed:new(text, name)
  local r = Requirement.new(self, text)
  r.npcName = name
  return r
end

function NpcNamed:check()
  local found = NPCList.ByName(self.npcName)
  return found ~= nil and #found > 0
end

function NpcNamed:indeterminate() return not Player.IsAvailable() end

---@class NpcStepByName: NpcStep
---@field private _names string[]?
local NpcStepByName = setmetatable({}, { __index = NpcStep })
NpcStepByName.__index = NpcStepByName

---@return string[] # every display name behind the ids, not just the first
function NpcStepByName:targetNames()
  if self._names ~= nil then return self._names end

  local seen, names = {}, {}
  for _, cfgId in ipairs(self.npcIds) do
    local cfg = config.NPC.FromID(cfgId)
    local name = cfg ~= nil and cfg.name or nil
    if name ~= nil and name ~= "" and not seen[name] then
      seen[name] = true
      names[#names + 1] = name
    end
  end
  self._names = names
  return names
end

function NpcStepByName:findByName()
  local origin = self:resolvedCoord()
  local range = self.maxRoamRange or 48
  local out = {}
  for _, name in ipairs(self:targetNames()) do
    for _, npc in ipairs(NPCList.ByName(name) or {}) do
      local d = origin and math.max(math.abs(npc.coordGrid.x - origin.x), math.abs(npc.coordGrid.z - origin.z)) or 0
      if d <= range then out[#out + 1] = { npc = npc, d = d } end
    end
  end
  table.sort(out, function(a, b) return a.d < b.d end)
  return out
end

---@class PickAssistant: NpcStepByName
---@field private _offers { id: integer, done: Requirement }[]
local PickAssistant = setmetatable({}, { __index = NpcStepByName })
PickAssistant.__index = PickAssistant

---@param npcId integer
---@param done Requirement
---@return self
function PickAssistant:offering(npcId, done)
  self._offers = self._offers or {}
  self._offers[#self._offers + 1] = { id = npcId, done = done }
  return self
end

function PickAssistant:getActiveStep()
  local ids = {}
  for _, offer in ipairs(self._offers or {}) do
    if not offer.done:check() then ids[#ids + 1] = offer.id end
  end
  self.npcIds = ids
  self._names = nil
  return self
end

---@param spot table
---@param pending integer
---@return boolean
local function stillPending(spot, pending)
  local v = var.VarPlayer[spot.var]
  return v ~= nil and v.value == pending
end

---@class TownStep: LocStep
---@field private _rounds { spots: table[], pending: integer, label: string }[]
local TownStep = setmetatable({}, { __index = LocStep })
TownStep.__index = TownStep

---@param spots table[]
---@param pending integer
---@param label string
---@return self
function TownStep:wanting(spots, pending, label)
  self._rounds = self._rounds or {}
  self._rounds[#self._rounds + 1] = { spots = spots, pending = pending, label = label }
  return self
end

function TownStep:getActiveStep()
  local marks = {}
  for _, round in ipairs(self._rounds or {}) do
    for _, spot in ipairs(round.spots) do
      if stillPending(spot, round.pending) then marks[#marks + 1] = spot.at end
    end
  end
  self.tileMarkers = marks
  return self
end

function TownStep:getActiveText()
  local base = LocStep.getActiveText(self)
  if base == nil or self._rounds == nil then return base end

  local counts = {}
  for _, round in ipairs(self._rounds) do
    local done = 0
    for _, spot in ipairs(round.spots) do
      if not stillPending(spot, round.pending) then done = done + 1 end
    end
    counts[#counts + 1] = done .. "/" .. #round.spots .. " " .. round.label
  end
  return base .. " (" .. table.concat(counts, ", ") .. ")"
end

---@class LaunchStep: DetailedStep
local LaunchStep = setmetatable({}, { __index = DetailedStep })
LaunchStep.__index = LaunchStep

function LaunchStep:getActiveText()
  local base = DetailedStep.getActiveText(self)
  local v = var.VarPlayer.VIB2_YETI_TOWN_FIXUP_CHRISTMAS_TREE_STATE
  if base == nil or v == nil or type(v.value) ~= "number" then return base end

  local flown = math.max(0, math.min(LAUNCHES, v.value - TREE_WONKY))
  return base .. " (" .. flown .. "/" .. LAUNCHES .. ")"
end

---@class VioletIsBlueToo: QuestHelper
local VioletIsBlueToo = QuestHelper:new("Violet is Blue Too", "VIB2")

function VioletIsBlueToo:setupRequirements()
  self.itemReqs = {}
  self.violetIsBlue = QuestRequirement:new("XMAS18", "Violet is Blue")

  self.atPostysSpot = ZoneRequirement:new(self.postysSpot, false, "At Posty's letters")
  self.onTheHill = ZoneRequirement:new(self.theHill, false, "On the hill below Violet's house")
  self.haveLetters = ItemRequirement:new("Letters from Violet", id.Obj.VIB2_QUEST_LETTER_BUNDLE)
  self.reachedTheHouse = VarRequirement:player("VIB2_QUEST_MAIN", 15, ">=")
  self.lettersReceived = Logic.OR(self.haveLetters, self.reachedTheHouse)

  self.inTheFrontYard = ZoneRequirement:new(self.frontYard, false, "In the yetis' front yard")
  self.knocked = VarRequirement:player("VIB2_QUEST_MAIN", 20, ">=")
  self.yetisGreeted = VarRequirement:player("VIB2_QUEST_MAIN", 25, ">=")

  self.cluesBegun = VarRequirement:player("VIB2_QUEST_MAIN", 30, ">=")
  self.rugIsNext = VarRequirement:player("VIB2_CLUE_GAME_PROGRESS", 1, ">=")
  self.fireplaceIsNext = VarRequirement:player("VIB2_CLUE_GAME_PROGRESS", 2, ">=")
  self.barrelIsNext = VarRequirement:player("VIB2_CLUE_GAME_PROGRESS", 3, ">=")
  self.cluesSolved = VarRequirement:player("VIB2_QUEST_MAIN", 35, ">=")
  self.impsAreOut = NpcNamed:new("Snow imps are about", "Snow imp")
  self.impsSpoken = VarRequirement:player("VIB2_QUEST_MAIN", 40, ">=")

  self.reachedTheFarm = VarRequirement:player("VIB2_QUEST_MAIN", 45, ">=")
  self.atTheFarm = ZoneRequirement:new(self.abandonedFarm, false, "At the abandoned farm")
  self.chestIsOpen = LocRequirement:new("The chest is open", { id.Loc.VIB2_VIOLETS_QUEST_TREASURE_CHEST_OPEN })

  self.inYetiTown = VarRequirement:player("VIB2_QUEST_MAIN", 60, ">=")

  self.bradAsked = VarRequirement:player("VIB2_YETI_TOWN_BRAD_SPOKEN_TO", 1, ">=")
  self.bradSpokenTwice = VarRequirement:player("VIB2_YETI_TOWN_BRAD_SPOKEN_TO", 2, ">=")
  self.bradThanked = DialogRequirement:new({ "help out the other assistants", "not exactly being a looker" }, true, true)
  self.bradDone = Logic.OR(self.bradSpokenTwice, self.bradThanked)
  self.taylorAsked = VarRequirement:player("VIB2_YETI_TOWN_FIXUP_TAYLOR_SPOKEN_TO", 1, ">=")
  self.treeObtained = VarRequirement:player("VIB2_YETI_TOWN_UGLY_TREE_OBTAINED", 1, ">=")
  self.onTheTree = Logic.AND(self.bradAsked, Logic.NOT(self.bradDone))

  self.susiAsked = VarRequirement:player("VIB2_YETI_TOWN_SUSI_SPOKEN_TO", 1, ">=")
  self.susiSentUsDecorating = VarRequirement:player("VIB2_YETI_TOWN_SUSI_SPOKEN_TO", 2, ">=")
  self.susiSpokenThrice = VarRequirement:player("VIB2_YETI_TOWN_SUSI_SPOKEN_TO", 3, ">=")
  self.susiThanked = DialogRequirement:new({ "helped out all of us" }, true, true)
  self.susiDone = Logic.OR(self.susiSpokenThrice, self.susiThanked)
  self.allCollected = VarRequirement:player("VIB2_YETI_TOWN_ALL_DECORATIONS_COLLECTED", 1, ">=")
  self.decoratingFlag = VarRequirement:player("VIB2_YETI_TOWN_DECORATING", 1, ">=")
  self.decorating = Logic.OR(self.decoratingFlag, self.susiSentUsDecorating)
  self.allPutUp = VarRequirement:player("VIB2_YETI_TOWN_ALL_DECORATIONS_PUTUP", 1, ">=")
  self.onTheDecorations = Logic.AND(self.susiAsked, Logic.NOT(self.susiDone))

  self.postyIsAbout = NpcNamed:new("Posty is in town", "Posty")
  self.timothyThanked = VarRequirement:player("VIB2_YETI_TOWN_TIMOTHY_SPOKEN_TO", 2, ">=")
  self.postyHasAsked = VarRequirement:player("VIB2_YETI_TOWN_FIXUP_SANTA_LIST_CLUE_PROGRESS", 1, ">=")
  self.elizabethTold = VarRequirement:player("VIB2_YETI_TOWN_FIXUP_SANTA_LIST_CLUE_PROGRESS", 2, ">=")
  self.peterTold = VarRequirement:player("VIB2_YETI_TOWN_FIXUP_SANTA_LIST_CLUE_PROGRESS", 3, ">=")
  self.mozzieTold = VarRequirement:player("VIB2_YETI_TOWN_FIXUP_SANTA_LIST_CLUE_PROGRESS", 4, ">=")
  self.nealTold = VarRequirement:player("VIB2_YETI_TOWN_FIXUP_SANTA_LIST_CLUE_PROGRESS", 5, ">=")
  self.listInHand = VarRequirement:player("VIB2_YETI_TOWN_FIXUP_SANTA_LIST_CLUE_PROGRESS", 6, ">=")
  self.listReturned = VarRequirement:player("VIB2_YETI_TOWN_FIXUP_SANTA_LIST_CLUE_PROGRESS", 7, ">=")
  self.timothyDone = Logic.OR(self.timothyThanked, self.listReturned)
  self.onTheList = Logic.AND(self.postyHasAsked, Logic.NOT(self.timothyDone))
  self.postyIsShouting = Logic.AND(self.inYetiTown, self.postyIsAbout, Logic.NOT(self.postyHasAsked), Logic.NOT(self.timothyDone))

  self.allTasksDone = Logic.AND(self.bradDone, self.susiDone, self.timothyDone)

  self.treeDecorateBegun = VarRequirement:player("VIB2_YETI_TOWN_TREE_DECORATE_BEGUN", 1, ">=")
  self.haveImpling = ItemRequirement:new("Snow impling", id.Obj.VIB2_YETI_TOWN_SNOW_IMPLING):setHighlightInInventory(true)
  self.treeIsDone = VarRequirement:player("VIB2_YETI_TOWN_FIXUP_CHRISTMAS_TREE_STATE", TREE_DONE, ">=")
  self.treeWasAdmired = DialogRequirement:new({ "celebrate with some more fireworks" }, true, true)

  self.inTheNorthYard = ZoneRequirement:new(self.northYard, false, "Outside Violet's house")
  self.inTheNorthHouse = ZoneRequirement:new(self.northHouse, false, "Inside Violet's house")
  self.violetIsFollowing = DialogRequirement:new({ "I'll follow you" }, true, true)
end

function VioletIsBlueToo:setupZones()
  self.postysSpot = Zone:new(wp(4828, 9600, 0), wp(4835, 9612, 0))
  self.theHill = Zone:new(wp(4822, 9593, 0), wp(4835, 9683, 0))
  self.frontYard = Zone:new(wp(5141, 9610, 0), wp(5165, 9632, 0))
  self.abandonedFarm = Zone:new(wp(5011, 9925, 0), wp(5038, 9960, 0))
  self.northYard = Zone:new(wp(5142, 9935, 0), wp(5167, 9951, 0))
  self.northHouse = Zone:new(wp(5140, 9952, 0), wp(5157, 9972, 0))
end

function VioletIsBlueToo:setupSteps()
  self.talkToPostiePete =
    NpcStep
      :new(self, "Talk to Postie Pete at the Land of Snow portal, north-west of the Taverley lodestone.", POSTIE_PETE, wp(2856, 3458, 0))
      :addDialogStep("Accept quest")
  self.enterThePortal = LocStep:new(self, "Enter the Land of Snow portal.", PORTAL, wp(2854, 3462, 0)):addDialogStep("Violet is Blue Too.")
  self.talkToPosty = NpcStep:new(self, "Talk to Posty by the stacks of letters.", POSTY, wp(4828, 9605, 0)):addDialogStep("I remember him.")
  self.goUpTheHill = DetailedStep:new(self, "Head north up the hill to Violet's house.", wp(4832, 9655, 0))

  self.knockOnTheDoor = LocStep:new(self, "Knock on the door.", HOUSE_DOOR, wp(5154, 9632, 0))
  self.talkToTheYetis = NpcStepByName:new(self, "Talk to Betty or Trevor.", THE_YETIS, wp(5153, 9639, 0))
  self.talkToVioletInHerRoom = NpcStep:new(self, "Talk to Violet in her room, north-west of Betty and Trevor.", VIOLET, wp(5143, 9646, 0))
  self.searchTheChest = LocStep:new(self, "Search the chest on the east side of the main room.", CHEST, wp(5155, 9637, 0))
  self.searchTheRug = LocStep:new(self, "Search the rug in Violet's room.", RUG, wp(5144, 9643, 0))
  self.searchTheFireplace = LocStep:new(self, "Search the fireplace on the west side of the main room.", FIREPLACE, wp(5141, 9631, 0))
  self.searchTheFishBarrel = LocStep:new(self, "Search the barrel of fish under the stairs.", FISH_BARREL, wp(5145, 9639, 0))
    :addDialogStep("What should we do?")
  self.followVioletOut = LocStep:new(self, "Follow Violet out into the yard.", HOUSE_DOOR, wp(5154, 9632, 0))
    :addDialogStep("What should we do?")
  self.talkToVioletInTheYard = NpcStep:new(self, "Talk to Violet in the yard and keep your eyes shut.", VIOLET, wp(5153, 9623, 0))
  self.talkToASnowImp = NpcStep:new(self, "Talk to either snow imp.", YARD_IMPS, wp(5153, 9617, 0))
  local yardGate = wp(5153, 9614, 0)
  self.walkToTheGate =
    LocStep:new(self, "Leave through the gate at the bottom of the yard; you will arrive at the abandoned farm.", YARD_GATE, yardGate)
      :addTileMarkers(yardGate)

  self.openTheChest = LocStep:new(self, "Open the chest by the farmhouse door.", FARM_CHEST, wp(5024, 9937, 0))
  self.talkToTheFreedImp = NpcStepByName:new(self, "Talk to the snow imp you let out.", THE_CLAUS_IMP, wp(5020, 9937, 0))
    :addDialogStep("At least you got out before Christmas.")

  self.pickAnAssistant =
    PickAssistant
      :new(self, "Talk to one of the assistants around the tree: Brad, Susi or Timothy. Any order.", THE_ASSISTANTS, wp(5024, 9832, 0))
      :offering(BRAD, self.bradDone)
      :offering(SUSI, self.susiDone)
      :offering(TIMOTHY, self.timothyDone)
      :addDialogStep("How can we help out?")

  self.talkToTaylor =
    NpcStep:new(self, "Cross the bridge north of town and head west to the tree farm. Talk to Taylor.", TAYLOR, wp(4989, 9870, 0))
  self.pickTheWonkyTree = LocStep:new(self, "Inspect the wonky tree on the west side of the farm.", WONKY_TREE, wp(4974, 9872, 0))
  self.returnToBrad = NpcStep:new(self, "Go back to Brad in the town centre.", BRAD, wp(5028, 9836, 0))

  self.knockOnDoors = TownStep:new(self, "Knock on the doors around town for decorations.", KNOCKABLE_DOORS, wp(5027, 9832, 0))
    :wanting(DOORS, DOOR_UNKNOCKED, "houses")
  self.knockOnDoors:setMaxDistance(60)
  self.talkToSusiAgain = NpcStep:new(self, "Take the decorations back to Susi.", SUSI, wp(5028, 9828, 0))
  self.decorateTheTown = TownStep:new(self, "Decorate the bare lampposts and doors around town.", BARE_SPOTS, wp(5027, 9832, 0))
    :wanting(LAMPPOSTS, LAMPPOST_BARE, "lampposts")
    :wanting(DOORS, DOOR_BARE, "houses")
  self.decorateTheTown:setMaxDistance(60)
  self.talkToSusiToFinish = NpcStep:new(self, "Tell Susi the town is decorated.", SUSI, wp(5028, 9828, 0))

  self.talkToPostyInTown = NpcStep:new(self, "Talk to Posty, who comes running in shouting for help.", POSTY_IN_TOWN, wp(5023, 9838, 0))
  self.talkToElizabeth = NpcStep:new(self, "Talk to Elizabeth, west of the tree.", id.NPC.VIB2_YETI_TOWN_LIST_NPC_1, wp(5009, 9836, 0))
  self.talkToPeter = NpcStep:new(self, "Talk to Peter, east of the tree.", id.NPC.VIB2_YETI_TOWN_LIST_NPC_2, wp(5035, 9837, 0))
  self.talkToMozzie = NpcStep:new(self, "Talk to Mozzie in the south-east of town.", id.NPC.VIB2_YETI_TOWN_LIST_NPC_3, wp(5049, 9813, 0))
  self.talkToNeal =
    NpcStep:new(self, "Talk to Neal in the house on the hill, south of town.", id.NPC.VIB2_YETI_TOWN_LIST_NPC_4, wp(5026, 9806, 0))
  local listSpot = wp(5030, 9804, 0)
  self.takeTheList = LocStep:new(self, "Take Santa's list from outside the east window of the house.", SANTAS_LIST, listSpot)
    :addTileMarkers(listSpot)
  self.returnTheList = NpcStep:new(self, "Take the list back to Posty, north of the tree.", POSTY_IN_TOWN, wp(5023, 9838, 0))

  self.talkToTheImp = NpcStepByName:new(self, "Talk to the snow imp you freed, north of the tree.", THE_CLAUS_IMP, wp(5024, 9837, 0))
  self.talkToHal =
    NpcStepByName:new(self, "Talk to Hal the snow impling, south-west of the tree. He climbs into your backpack.", HAL, wp(5017, 9828, 0))
  local launchSpot = wp(5024, 9811, 0)
  self.launchTheImpling = LaunchStep:new(
    self,
    "Go up the hill south of the centre, staying outside the house, and launch the snow impling from your backpack.",
    launchSpot,
    self.haveImpling
  ):addTileMarkers(launchSpot)
  self.admireTheTree = LocStep:new(self, "Admire the tree.", TOWN_TREE, wp(5023, 9831, 0))
  self.talkToTheImpToLeave = NpcStepByName:new(self, "Talk to the snow imp or Violet to head home.", THE_CLAUS_IMP, wp(5024, 9836, 0))

  self.talkToVioletAtHome = NpcStep:new(self, "Talk to Violet outside her house.", VIOLET, wp(5153, 9951, 0))
  self.knockAtHome = LocStep:new(self, "Knock on the door.", VIOLETS_DOOR, wp(5154, 9952, 0))
  self.talkToBettyAndTrevor = NpcStepByName:new(self, "Talk to Betty or Trevor.", THE_YETIS, wp(5150, 9959, 0))

  self.questComplete = DetailedStep:new(self, "Quest complete!")

  self.theQuest = ConditionalStep:new(self, self.enterThePortal)
  self.theQuest:addStep(self.inTheNorthHouse, self.talkToBettyAndTrevor)
  self.theQuest:addStep(Logic.AND(self.inTheNorthYard, self.violetIsFollowing), self.knockAtHome)
  self.theQuest:addStep(self.inTheNorthYard, self.talkToVioletAtHome)
  self.theQuest:addStep(Logic.AND(self.treeIsDone, self.treeWasAdmired), self.talkToTheImpToLeave)
  self.theQuest:addStep(self.treeIsDone, self.admireTheTree)
  self.theQuest:addStep(self.haveImpling, self.launchTheImpling)
  self.theQuest:addStep(self.treeDecorateBegun, self.talkToHal)
  self.theQuest:addStep(self.allTasksDone, self.talkToTheImp)
  self.theQuest:addStep(Logic.AND(self.onTheTree, self.treeObtained), self.returnToBrad)
  self.theQuest:addStep(Logic.AND(self.onTheTree, self.taylorAsked), self.pickTheWonkyTree)
  self.theQuest:addStep(self.onTheTree, self.talkToTaylor)
  self.theQuest:addStep(Logic.AND(self.onTheDecorations, self.allPutUp), self.talkToSusiToFinish)
  self.theQuest:addStep(Logic.AND(self.onTheDecorations, self.decorating), self.decorateTheTown)
  self.theQuest:addStep(Logic.AND(self.onTheDecorations, self.allCollected), self.talkToSusiAgain)
  self.theQuest:addStep(self.onTheDecorations, self.knockOnDoors)
  self.theQuest:addStep(Logic.AND(self.onTheList, self.listInHand), self.returnTheList)
  self.theQuest:addStep(Logic.AND(self.onTheList, self.nealTold), self.takeTheList)
  self.theQuest:addStep(Logic.AND(self.onTheList, self.mozzieTold), self.talkToNeal)
  self.theQuest:addStep(Logic.AND(self.onTheList, self.peterTold), self.talkToMozzie)
  self.theQuest:addStep(Logic.AND(self.onTheList, self.elizabethTold), self.talkToPeter)
  self.theQuest:addStep(self.onTheList, self.talkToElizabeth)
  self.theQuest:addStep(self.postyIsShouting, self.talkToPostyInTown)
  self.theQuest:addStep(self.inYetiTown, self.pickAnAssistant)
  self.theQuest:addStep(Logic.AND(self.atTheFarm, self.chestIsOpen), self.talkToTheFreedImp)
  self.theQuest:addStep(self.atTheFarm, self.openTheChest)
  self.theQuest:addStep(Logic.AND(self.impsSpoken, Logic.NOT(self.reachedTheFarm)), self.walkToTheGate)
  self.theQuest:addStep(Logic.AND(self.cluesSolved, self.impsAreOut), self.talkToASnowImp)
  self.theQuest:addStep(Logic.AND(self.cluesSolved, self.inTheFrontYard), self.talkToVioletInTheYard)
  self.theQuest:addStep(self.cluesSolved, self.followVioletOut)
  self.theQuest:addStep(Logic.AND(self.cluesBegun, self.barrelIsNext), self.searchTheFishBarrel)
  self.theQuest:addStep(Logic.AND(self.cluesBegun, self.fireplaceIsNext), self.searchTheFireplace)
  self.theQuest:addStep(Logic.AND(self.cluesBegun, self.rugIsNext), self.searchTheRug)
  self.theQuest:addStep(self.cluesBegun, self.searchTheChest)
  self.theQuest:addStep(self.yetisGreeted, self.talkToVioletInHerRoom)
  self.theQuest:addStep(self.knocked, self.talkToTheYetis)
  self.theQuest:addStep(self.inTheFrontYard, self.knockOnTheDoor)
  self.theQuest:addStep(Logic.AND(self.lettersReceived, self.onTheHill), self.goUpTheHill)
  self.theQuest:addStep(self.atPostysSpot, self.talkToPosty)
end

function VioletIsBlueToo:loadSteps()
  -- Very Functional when other vars are used.
  local steps = {}
  steps[0] = self.talkToPostiePete
  for v = 1, 99 do
    steps[v] = self.theQuest
  end
  steps[100] = self.questComplete

  return steps
end

function VioletIsBlueToo:getRequiredItems() return self.itemReqs end
function VioletIsBlueToo:getQuestRequirements() return { self.violetIsBlue } end
function VioletIsBlueToo:getSkillRequirements() return {} end
function VioletIsBlueToo:getGeneralRequirements() return {} end

function VioletIsBlueToo:getSections()
  return {
    Section:new("Postie Pete's problem", { self.talkToPostiePete, self.enterThePortal, self.talkToPosty, self.goUpTheHill }),
    Section:new("A game of clues", {
      self.knockOnTheDoor,
      self.talkToTheYetis,
      self.talkToVioletInHerRoom,
      self.searchTheChest,
      self.searchTheRug,
      self.searchTheFireplace,
      self.searchTheFishBarrel,
      self.followVioletOut,
      self.talkToVioletInTheYard,
      self.talkToASnowImp,
      self.walkToTheGate,
    }),
    Section:new("The abandoned farm", { self.openTheChest, self.talkToTheFreedImp }),
    Section:new("Yeti town", { self.pickAnAssistant }),
    Section:new("Brad and the tree", { self.talkToTaylor, self.pickTheWonkyTree, self.returnToBrad }),
    Section:new("Susi and the decorations", {
      self.knockOnDoors,
      self.talkToSusiAgain,
      self.decorateTheTown,
      self.talkToSusiToFinish,
    }),
    Section:new("Santa's list", {
      self.talkToPostyInTown,
      self.talkToElizabeth,
      self.talkToPeter,
      self.talkToMozzie,
      self.talkToNeal,
      self.takeTheList,
      self.returnTheList,
    }),
    Section:new("Decorating the tree", {
      self.talkToTheImp,
      self.talkToHal,
      self.launchTheImpling,
      self.admireTheTree,
      self.talkToTheImpToLeave,
    }),
    Section:new("Home again", { self.talkToVioletAtHome, self.knockAtHome, self.talkToBettyAndTrevor, self.questComplete }),
  }
end

function VioletIsBlueToo:getRewards()
  return {
    Rewards.questPoints(1),
    Rewards.item("Lamp of joy", 1, id.Obj.VIB2_QUEST_XP_LAMP_1),
    Rewards.item("Lamp of wonder", 1, id.Obj.VIB2_QUEST_XP_LAMP_2),
    Rewards.item("Lamp of laughter", 1, id.Obj.VIB2_QUEST_XP_LAMP_3),
    Rewards.item("Fairylight whip", 1, id.Obj.VIB2_FAIRYLIGHT_WHIP),
    Rewards.item("Fairylight necklace", 1, id.Obj.VIB2_FAIRYLIGHT_NECKLACE),
    Rewards.unlock("Fairylight whip and necklace cosmetic overrides"),
  }
end

return VioletIsBlueToo
