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
local Requirement = require("src/requirements/requirement")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local VIOLET_START = { id.NPC.XMAS18_QUEST_VIOLET_START_MULTI, id.NPC.XMAS18_QUEST_VIOLET_START }
local THE_YETIS = { id.NPC.XMAS18_QUEST_YETI_FATHER_HOME, id.NPC.XMAS18_QUEST_YETI_FATHER, id.NPC.XMAS18_QUEST_YETI_MOTHER_HOME }

local BED = { name = "under the bed", locs = { id.Loc.VIB2_BED_MULTI, id.Loc.XMAS18_QUEST_BED } }
local WARDROBE = { name = "in the wardrobe", locs = { id.Loc.VIB2_WARDROBE_MULTI, id.Loc.XMAS18_QUEST_WARDROBE } }
local TOYBOX = { name = "in the toybox", locs = { id.Loc.VIB2_TOYBOX_MULTI, id.Loc.XMAS18_QUEST_TOYBOX } }

local PROP_HUNT = {}
for _, where in ipairs({ BED, WARDROBE, TOYBOX }) do
  for _, loc in ipairs(where.locs) do
    PROP_HUNT[#PROP_HUNT + 1] = loc
  end
end
local FROZEN_BUCKET = { id.Loc.XMAS18_QUEST_FROZEN_BUCKET_MULTI, id.Loc.XMAS18_QUEST_FROZEN_BUCKET }
local MAPLE_TREE = { id.Loc.XMAS18_QUEST_MAPLETREE_UNTAPPED, id.Loc.XMAS18_QUEST_MAPLETREE, id.Loc.XMAS18_QUEST_MAPLETREE_STICKY }
local LEANING_TREE = { id.Loc.XMAS18_QUEST_STUMP, id.Loc.XMAS18_QUEST_STUMP_STICKY }
local CRATE = { id.Loc.XMAS18_QUEST_DISTURBED_SNOW }
local ICY_WATER = { id.Loc.XMAS18_QUEST_ICY_WATER_MULTI, id.Loc.XMAS18_QUEST_ICY_WATER }

local YETI_SIGN = { id.Loc.XMAS18_QUEST_STAGE_3_SIGN, id.Loc.XMAS18_QUEST_STAGE_3_SIGN_ANIMATED }

local VIOLET_ACROSS = {
  id.NPC.XMAS18_QUEST_CATCH_VIOLET,
  id.NPC.XMAS18_QUEST_VIOLET_STAGE_THREE,
  id.NPC.XMAS18_QUEST_VIOLET_FINALE,
}

local SNOWMAN_STAGES = {
  { id.Loc.XMAS18_QUEST_SNOWMAN_BASE, "Build the body out of your snowballs." },
  { id.Loc.XMAS18_QUEST_SNOWMAN, "Add the branches for its arms." },
  { id.Loc.XMAS18_QUEST_SNOWMAN_ARMS, "Add the face with the coal and a carrot." },
  { id.Loc.XMAS18_QUEST_SNOWMAN_ARMS_FACE, "Add the top hat." },
}
local SNOWMEN = {
  id.Loc.XMAS18_QUEST_MELTED_SNOWMAN,
  id.Loc.XMAS18_QUEST_SNOWMAN_COMPLETE,
  id.Loc.XMAS18_QUEST_SNOWMAN_1,
  id.Loc.XMAS18_QUEST_SNOWMAN_2,
  id.Loc.XMAS18_QUEST_SNOWMAN_3,
}
for _, stage in ipairs(SNOWMAN_STAGES) do
  SNOWMEN[#SNOWMEN + 1] = stage[1]
end

local SNOWMAN_STATE_VARS = {
  "XMAS18_QUEST_SNOWMAN_1_STATE",
  "XMAS18_QUEST_SNOWMAN_2_STATE",
  "XMAS18_QUEST_SNOWMAN_3_STATE",
}
local SNOWMAN_STAGE_TEXT = {
  [0] = "Build the body out of your snowballs.",
  [1] = "Add the branches for its arms.",
  [2] = "Add the face with the coal and a carrot.",
  [3] = "Add the top hat.",
}

local JARS = {
  id.Obj.XMAS18_QUEST_FIREFLY_JAR_EMPTY,
  id.Obj.XMAS18_QUEST_FIREFLY_JAR_INPROGRESS,
  id.Obj.XMAS18_QUEST_FIREFLY_JAR_FULL,
}
local VIOLET_OUTSIDE = {
  id.NPC.XMAS18_QUEST_VIOLET_STAGE_ONE,
  id.NPC.XMAS18_QUEST_VIOLET_STAGE_THREE,
  id.NPC.XMAS18_QUEST_VIOLET_HUB,
  id.NPC.XMAS18_QUEST_VIOLET,
}
local PROP_ITEMS = {
  id.Obj.XMAS18_QUEST_PROP_HUNT_SOCKS,
  id.Obj.XMAS18_QUEST_PROP_HUNT_GIZMO,
  id.Obj.XMAS18_QUEST_PROP_HUNT_JAR,
  id.Obj.XMAS18_QUEST_PROP_HUNT_YOYO,
  id.Obj.XMAS18_QUEST_PROP_HUNT_LION,
  id.Obj.XMAS18_QUEST_PROP_HUNT_WITCHBOOK,
  id.Obj.XMAS18_QUEST_PROP_HUNT_MITTENS,
  id.Obj.XMAS18_QUEST_PROP_HUNT_UNICORN,
  id.Obj.XMAS18_QUEST_PROP_HUNT_CARVING,
  id.Obj.XMAS18_QUEST_PROP_HUNT_IRONFIGURE,
  id.Obj.XMAS18_QUEST_PROP_HUNT_SCARF,
  id.Obj.XMAS18_QUEST_PROP_HUNT_CLIMBINGBOOTS,
}

local PROP_OPTIONS = {
  "Socks",
  "Weapon gizmo",
  "Empty jar",
  "Yo-yo",
  "Toy Lion",
  "'How to be a Witch' book",
  "Mittens",
  "Fluffy unicorn",
  "Wooden carving",
  "Iron figure",
  "Scarf",
  "Climbing boots",
}

local PROP_SOURCE = {
  BED,
  BED,
  BED,
  BED,
  WARDROBE,
  WARDROBE,
  WARDROBE,
  WARDROBE,
  TOYBOX,
  TOYBOX,
  TOYBOX,
  TOYBOX,
}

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

---@class SnowmanUnderway: Requirement
local SnowmanUnderway = setmetatable({}, { __index = Requirement })
SnowmanUnderway.__index = SnowmanUnderway

function SnowmanUnderway:check()
  for _, name in ipairs(SNOWMAN_STATE_VARS) do
    local v = var.VarPlayer[name]
    if v ~= nil and type(v.value) == "number" and v.value >= 1 and v.value <= 3 then return true end
  end
  return false
end

function SnowmanUnderway:indeterminate() return false end

---@class FindProp: LocStep
local FindProp = setmetatable({}, { __index = LocStep })
FindProp.__index = FindProp

---@return integer? # 1-based index into the twelve
function FindProp:wantedIndex()
  local v = var.VarPlayer.XMAS18_QUEST_PROP_HUNT_ITEM
  if v == nil or type(v.value) ~= "number" then return nil end
  return v.value
end

---@return integer? objId, table? source
function FindProp:wanted()
  local i = self:wantedIndex()
  if i == nil then return nil, nil end
  return PROP_ITEMS[i], PROP_SOURCE[i]
end

---@return string? # what the client calls the item she is waiting on
function FindProp:wantedName()
  local obj = self:wanted()
  if obj == nil then return nil end
  local cfg = config.Obj.FromID(obj)
  if cfg == nil or cfg.name == nil or cfg.name == "" then return nil end
  return cfg.name
end

function FindProp:getActiveText()
  local _, where = self:wanted()
  if where == nil then return LocStep.getActiveText(self) end

  local named = self:wantedName()
  if named == nil then return "Violet is waiting on something " .. where.name .. "." end
  return "Violet wants the " .. named .. ". It is " .. where.name .. "."
end

function FindProp:getActiveStep()
  local i = self:wantedIndex()
  local option = i ~= nil and PROP_OPTIONS[i] or nil
  self:setDialogSteps(option ~= nil and { option } or {})
  return self
end

function FindProp:resolve()
  local found = LocStep.resolve(self)
  local _, where = self:wanted()
  if where == nil then return found end

  local keep = {}
  for _, loc in ipairs(where.locs) do
    keep[loc] = true
  end
  local out = {}
  for _, e in ipairs(found) do
    if keep[e.configID] then out[#out + 1] = e end
  end
  return out
end

local FIREFLIES_WANTED = 10
local TREES_TO_LIGHT = 4
local GOLEMS_WANTED = 15
local SNOWFALLS_WANTED = 3
local MATERIALS = { snowballs = 25, coal = 7, branches = 2, carrots = 1, hats = 1 }
local ALL_BRANCHES = 6

local MAZE_PATH = {
  wp(5216, 9576, 0),
  wp(5221, 9576, 0),
  wp(5221, 9577, 0),
  wp(5217, 9577, 0),
  wp(5214, 9574, 0),
  wp(5211, 9574, 0),
  wp(5211, 9576, 0),
  wp(5212, 9577, 0),
  wp(5210, 9579, 0),
  wp(5210, 9582, 0),
  wp(5218, 9582, 0),
  wp(5218, 9579, 0),
  wp(5221, 9579, 0),
  wp(5219, 9581, 0),
  wp(5219, 9584, 0),
  wp(5220, 9584, 0),
  wp(5220, 9587, 0),
  wp(5224, 9587, 0),
  wp(5222, 9585, 0),
  wp(5220, 9585, 0),
  wp(5224, 9585, 0),
  wp(5224, 9587, 0),
  wp(5222, 9585, 0),
  wp(5222, 9580, 0),
  wp(5216, 9580, 0),
  wp(5216, 9584, 0),
  wp(5216, 9591, 0),
}

---@class IceMaze: DetailedStep
---@field private _i integer
local IceMaze = setmetatable({}, { __index = DetailedStep })
IceMaze.__index = IceMaze

---@return CoordGrid|integer|nil
function IceMaze:target()
  self._i = self._i or 1
  local want = MAZE_PATH[self._i]
  if want == nil or not Player.IsAvailable() then return want end

  local me = Player.GetEntity().coordGrid
  local there = Coords.resolve(want)
  if me ~= nil and there ~= nil and me.x == there.x and me.z == there.z and me.level == there.level then
    self._i = self._i + 1
    want = MAZE_PATH[self._i]
  end
  return want
end

function IceMaze:getActiveStep()
  local want = self:target()
  self.tileMarkers = want ~= nil and { want } or {}
  return self
end

function IceMaze:getActiveText()
  local want = self:target()
  if want == nil then return "Push Violet onto the last platform." end
  return "Click the marked tile, pushing Violet ahead of you. (" .. self._i .. "/" .. #MAZE_PATH .. ")"
end

---@param base string?
---@param varName string
---@param target integer
---@return string?
local function withCount(base, varName, target)
  local v = var.VarPlayer[varName]
  if base == nil or v == nil or type(v.value) ~= "number" then return base end
  return base .. " (" .. v.value .. "/" .. target .. ")"
end

---@class CountedStep: NpcStep
local CountedStep = setmetatable({}, { __index = NpcStep })
CountedStep.__index = CountedStep

---@param varName string
---@param target integer
---@return self
function CountedStep:counting(varName, target)
  self.countVar = varName
  self.countTarget = target
  return self
end

function CountedStep:getActiveText() return withCount(NpcStep.getActiveText(self), self.countVar, self.countTarget) end

---@class CountedLoc: LocStep
---@field private _finalText string?
local CountedLoc = setmetatable({}, { __index = LocStep })
CountedLoc.__index = CountedLoc

---@param varName string
---@param target integer
---@return self
function CountedLoc:counting(varName, target)
  self.countVar = varName
  self.countTarget = target
  return self
end

---@param text string
---@return self
function CountedLoc:finishing(text)
  self._finalText = text
  return self
end

function CountedLoc:getActiveText()
  local base = LocStep.getActiveText(self)
  local v = var.VarPlayer[self.countVar]
  local onTheLast = v ~= nil and type(v.value) == "number" and v.value == self.countTarget - 1
  if onTheLast and self._finalText ~= nil then base = self._finalText end
  return withCount(base, self.countVar, self.countTarget)
end

---@class GatherStep: LocStep
---@field private _gathering ItemRequirement?
local GatherStep = setmetatable({}, { __index = LocStep })
GatherStep.__index = GatherStep

---@param req ItemRequirement
---@return self
function GatherStep:gathering(req)
  self._gathering = req
  return self
end

function GatherStep:getActiveText()
  local base = LocStep.getActiveText(self)
  if base == nil or self._gathering == nil then return base end
  local n = self._gathering:totalCount()
  if type(n) ~= "number" then return base end
  return base .. " (" .. n .. "/" .. self._gathering.qty .. ")"
end

---@class BuildSnowman: LocStep
local BuildSnowman = setmetatable({}, { __index = LocStep })
BuildSnowman.__index = BuildSnowman

---@return string? stage, integer? which
function BuildSnowman:nextStage()
  for i, name in ipairs(SNOWMAN_STATE_VARS) do
    local v = var.VarPlayer[name]
    if v ~= nil and type(v.value) == "number" then
      local text = SNOWMAN_STAGE_TEXT[v.value]
      if text ~= nil then return text, i end
    end
  end
  return nil, nil
end

function BuildSnowman:getActiveText()
  local stage, which = self:nextStage()
  if stage ~= nil then return "Snowman " .. which .. ": " .. stage end

  local here = {}
  for _, e in ipairs(LocStep.resolve(self)) do
    here[e.configID] = true
  end
  for _, s in ipairs(SNOWMAN_STAGES) do
    if here[s[1]] then return s[2] end
  end
  return LocStep.getActiveText(self)
end

local CHATHEAD = { interfaceId = 1184, staticId = 8 }

local FACE_RANGES = {
  { "sad", 9757, 9768 },
  { "angry", 9781, 9792 },
  { "angry", 35413, 35413 },
  { "laughing", 9840, 9842 },
  { "laughing", 35414, 35415 },
  { "happy", 9843, 9854 },
}

---@return integer? # the chathead's animation, nil when there is no chathead on screen
local function chatheadAnim()
  local c = ui.Interfaces:GetComponent(CHATHEAD.interfaceId, CHATHEAD.staticId)
  if c == nil then return nil end
  return type(c.animID) == "number" and c.animID or -1
end

---@param anim integer
---@return string?
local function faceFor(anim)
  for _, r in ipairs(FACE_RANGES) do
    if anim >= r[2] and anim <= r[3] then return r[1] end
  end
  return nil
end

---@class MatchFace: LocStep
---@field private _face string?
local MatchFace = setmetatable({}, { __index = LocStep })
MatchFace.__index = MatchFace

function MatchFace:getActiveStep()
  local anim = chatheadAnim()
  if anim ~= nil then self._face = faceFor(anim) or self._face end
  self:setDialogSteps(self._face ~= nil and { self._face } or {})
  return self
end

function MatchFace:getActiveText()
  if self._face == nil then return LocStep.getActiveText(self) end
  return "Take icy snow and give the head a " .. self._face .. " face. Five heads come out of one go."
end

local THROWING_PLAN = "I'll throw the heads"

local YETIS_DONE = "tell her the good news"

local TREVOR_COMING = 32
local ATE_THE_FIREFLY = 43
local GOLEMS_OUT = 50
local GOLEMS_HEADED = 55
local ICE_THICKENED = 65
local ACROSS_THE_LAKE = 75
local SLED_ASKED_FOR = 85

local SLED_STEPS = 6

---@class VioletIsBlue: QuestHelper
local VioletIsBlue = QuestHelper:new("Violet is Blue", "XMAS18")

function VioletIsBlue:setupRequirements()
  self.itemReqs = {}
  self.gotTheBucket = VarRequirement:player("XMAS18_QUEST_FROZEN_BUCKET_TAKEN", 1, ">=")
  self.inTheSnowballRun = ZoneRequirement:new(self.largeSnowBallZone, false, "In the snowball run")
  self.atTheSnowballTop = ZoneRequirement:new(self.snowballZoneTop, false, "At the top of the snowball run")

  self.talkedToTheYetis = DialogRequirement:new({ YETIS_DONE }, true, true)

  self.holdingAProp = ItemRequirement:new("One of Violet's things", PROP_ITEMS)
  self.huntDone = VarRequirement:player("XMAS18_QUEST_PROP_HUNT_STAGE", 5, ">=")
  self.itemOutstanding = VarRequirement:player("XMAS18_QUEST_PROP_HUNT_ITEM", 1, ">=")
  self.sheHasAsked = Logic.AND(self.itemOutstanding, Logic.NOT(self.huntDone))
  self.trevorIsComing = VarRequirement:player("XMAS18_QUEST", TREVOR_COMING, ">=")

  self.haveBucket = ItemRequirement:new("Empty bucket", id.Obj.XMAS18_QUEST_EMPTY_BUCKET):setHighlightInInventory(true)
  self.haveLogs = ItemRequirement:new("Maple logs", id.Obj.XMAS18_QUEST_MAPLE_LOGS):setHighlightInInventory(true)
  self.haveSpile = ItemRequirement:new("Spile", id.Obj.XMAS18_QUEST_SPILE):setHighlightInInventory(true)
  self.haveSyrup = ItemRequirement:new("Bucket of syrup", id.Obj.XMAS18_QUEST_MAPLE_SYRUP):setHighlightInInventory(true)
  self.spileIsFitted = LocRequirement:new("The spile is in the tree", { id.Loc.XMAS18_QUEST_MAPLETREE })
  self.firefliesAreOut = NpcNamed:new("Fireflies are about", "Firefly")
  self.haveFullJar = ItemRequirement:new("Jar of fireflies", id.Obj.XMAS18_QUEST_FIREFLY_JAR_FULL):setHighlightInInventory(true)
  self.haveAJar = ItemRequirement:new("A jar", JARS):setHighlightInInventory(true)
  self.haveFirefly = ItemRequirement:new("Firefly", id.Obj.XMAS18_QUEST_FIREFLY):setHighlightInInventory(true)
  self.ateTheFirefly = VarRequirement:player("XMAS18_QUEST", ATE_THE_FIREFLY, ">=")
  self.tenCaught = VarRequirement:player("XMAS18_QUEST_FIREFLIES_CAUGHT", FIREFLIES_WANTED, ">=")
  self.jarIsFull = Logic.OR(self.haveFullJar, self.tenCaught)
  self.treesAreLit = VarRequirement:player("XMAS18_QUEST_LOCS_LIT", TREES_TO_LIGHT, ">=")
  self.golemsAreOut = VarRequirement:player("XMAS18_QUEST", GOLEMS_OUT, ">=")
  self.plannedTheThrow = DialogRequirement:new({ THROWING_PLAN }, true, true)
  self.golemsAllHit = VarRequirement:player("XMAS18_QUEST_GOLEMS_HIT", GOLEMS_WANTED, ">=")
  self.golemsHeadedRung = VarRequirement:player("XMAS18_QUEST", GOLEMS_HEADED, ">=")
  self.inTheSnowmanArea = ZoneRequirement:new(self.buildASnowman, false, "At the melted snowmen")
  self.allSnowfallsSeen = VarRequirement:player("XMAS18_QUEST_SNOWFALLS", SNOWFALLS_WANTED, ">=")
  self.iceIsThick = VarRequirement:player("XMAS18_QUEST", ICE_THICKENED, ">=")
  self.atTheIceMaze = ZoneRequirement:new(self.iceMazeZone, false, "At the ice maze")
  self.haveTheBarrel = ItemRequirement:new("Barrel", id.Obj.XMAS18_QUEST_SNOWMAN_BARREL):setHighlightInInventory(true)
  self.barrelWasTaken = VarRequirement:player("XMAS18_QUEST_SNOWMAN_BARREL_TAKEN", 1, ">=")
  self.violetIsInTheBarrel = Logic.AND(self.barrelWasTaken, Logic.NOT(self.haveTheBarrel))
  self.lakeObjectiveSeen = VarRequirement:player("XMAS18_QUEST_LAKE_OBJECTIVE_SEEN", 1, ">=")

  self.reachedTheFarSide = VarRequirement:player("XMAS18_QUEST", ACROSS_THE_LAKE, ">=")
  self.haveLantern = ItemRequirement:new("Unlit lantern", id.Obj.XMAS18_QUEST_LANTERN)
  self.haveCharcoal = ItemRequirement:new("Charcoal", id.Obj.XMAS18_QUEST_CHARCOAL)
  self.haveBarrelParts = ItemRequirement:new("Barrel parts", id.Obj.XMAS18_QUEST_BARREL_PARTS)
  self.haveRope = ItemRequirement:new("Rope", id.Obj.XMAS18_QUEST_ROPE)
  self.haveYetiSign = ItemRequirement:new("Yeti sign", id.Obj.XMAS18_QUEST_YETI_SIGN)
  self.atTheSled = VarRequirement:player("XMAS18_QUEST", SLED_ASKED_FOR, ">=")
  self.sledStarted = VarRequirement:player("XMAS18_QUEST_STAGE_3_SLED_PROGRESS", 1, ">=")
  self.atTheSledCamp = ZoneRequirement:new(self.sledZone, false, "At the sled camp")
  self.stillGathering = Logic.AND(self.atTheSled, self.atTheSledCamp, Logic.NOT(self.sledStarted))
  self.sledCountIsFull = VarRequirement:player("XMAS18_QUEST_STAGE_3_SLED_PROGRESS", SLED_STEPS, ">=")
  self.sledIsStanding = LocRequirement:new("The sled is built", { id.Loc.XMAS18_QUEST_STAGE_3_SLED_COMPLETE })
  self.sledIsDone = Logic.OR(self.sledCountIsFull, self.sledIsStanding)
  self.snowfallsDone = Logic.OR(self.allSnowfallsSeen, self.iceIsThick)
  self.haveSnowballs = ItemRequirement:new("Snowball", id.Obj.XMAS18_QUEST_SNOWMAN_SNOWBALL, MATERIALS.snowballs)
    :setHighlightInInventory(true)
  self.haveCoal = ItemRequirement:new("Coal", id.Obj.XMAS18_QUEST_SNOWMAN_COAL, MATERIALS.coal):setHighlightInInventory(true)
  self.haveBranches = ItemRequirement:new("Branch", id.Obj.XMAS18_QUEST_SNOWMAN_BRANCH, MATERIALS.branches):setHighlightInInventory(true)
  self.haveCarrot = ItemRequirement:new("Carrot", id.Obj.XMAS18_QUEST_SNOWMAN_CARROT, MATERIALS.carrots):setHighlightInInventory(true)
  self.haveHat = ItemRequirement:new("Top hat", id.Obj.XMAS18_QUEST_SNOWMAN_HAT, MATERIALS.hats):setHighlightInInventory(true)
  self.haveAllBranches = ItemRequirement:new("Branch", id.Obj.XMAS18_QUEST_SNOWMAN_BRANCH, ALL_BRANCHES)
  self.aSnowfallSeen = VarRequirement:player("XMAS18_QUEST_SNOWFALLS", 1, ">=")
  self.nothingRoaredYet = Logic.NOT(self.aSnowfallSeen)
  self.haveCrateItems = Logic.AND(self.haveCoal, self.haveCarrot, self.haveHat)
  self.haveASnowmansWorth = Logic.AND(self.haveSnowballs, self.haveBranches, self.haveCrateItems)

  self.aSnowmanIsFinished = LocRequirement:new("A snowman is finished", { id.Loc.XMAS18_QUEST_SNOWMAN_COMPLETE })
  self.aSnowmanIsUnderway = SnowmanUnderway:new("A snowman is part built")
  self.stillOnTheSnowmen = Logic.AND(self.inTheSnowmanArea, Logic.NOT(self.snowfallsDone))
  self.golemsDone = Logic.OR(self.golemsAllHit, self.golemsHeadedRung)
  self.someTreesLit = VarRequirement:player("XMAS18_QUEST_LOCS_LIT", 1, ">=")
  self.lightingStarted = Logic.OR(self.jarIsFull, self.someTreesLit)

  self.insideTheHouse = LocRequirement:new("Inside the yetis' house", { id.Loc.XMAS18_QUEST_YETI_HOME_DOOR_EXIT })
  self.inVioletsRoom = ZoneRequirement:new(self.VioletsRoom, false, "In Violet's room")
  self.inTheMainRoom = Logic.AND(self.insideTheHouse, ZoneRequirement:new(self.yetisMainRoom, false, "In the yetis' main room"))
  self.inTheFrontYard = ZoneRequirement:new(self.frontYard, false, "In the yetis' front yard")
  self.inTheClearing = ZoneRequirement:new(self.adventureTime, false, "In the clearing past the house")
  self.onThePathNorth = ZoneRequirement:new(self.leaningTreeZone, false, "On the path north")
end

function VioletIsBlue:setupZones()
  self.largeSnowBallZone = Zone:new(wp(4822, 9593, 0), wp(4835, 9683, 0))
  self.snowballZoneTop = Zone:new(wp(4829, 9650, 0), wp(4835, 9663, 0))
  self.yetisMainRoom = Zone:new(wp(5143, 9629, 0), wp(5156, 9640, 0))
  self.VioletsRoom = Zone:new(wp(5140, 9640, 0), wp(5150, 9650, 0))
  self.frontYard = Zone:new(wp(5142, 9615, 0), wp(5167, 9632, 0))
  self.adventureTime = Zone:new(wp(5200, 9610, 0), wp(5222, 9633, 0))
  self.leaningTreeZone = Zone:new(wp(5212, 9632, 0), wp(5220, 9724, 0))
  self.buildASnowman = Zone:new(wp(5198, 9536, 0), wp(5220, 9559, 0))
  self.iceMazeZone = Zone:new(wp(5207, 9558, 0), wp(5225, 9592, 0))
  self.sledZone = Zone:new(wp(4872, 9567, 0), wp(4914, 9642, 0))
end

function VioletIsBlue:setupSteps()
  self.talkToViolet = NpcStep
    :new(self, "Talk to Violet on the southern tip of White Wolf Mountain. (Chat OK)", VIOLET_START, wp(2854, 3459, 0))
    :addDialogStep("Accept Quest")
  self.enterThePortal = LocStep:new(self, "Enter the Land of Snow portal.", id.Loc.XMAS18_QUEST_LAND_OF_SNOW_ENTRANCE, wp(2854, 3462, 0))

  self.runNorthToViolet = DetailedStep:new(self, "Run north towards Violet, and a cutscene will play.")
  self.dodgeTheSnowballs = NpcStep:new(
    self,
    "Dodge the snowballs and run up the hill, sticking to the far west or east side. Take enough hits and the game will offer to make it easier.",
    id.NPC.XMAS18_QUEST_SNOWBALL_LARGE
  )
  self.talkToVioletOnTheHill = NpcStep:new(self, "Talk to Violet.", id.NPC.XMAS18_QUEST_VIOLET_STAGE_ONE)
  self.knockOnTheDoor = LocStep:new(self, "Knock on the door. (Chat 3-1)", id.Loc.XMAS18_QUEST_YETI_HOME_DOOR, wp(5153, 9632, 0))
    :addDialogStep("Break the door down.")
    :addDialogStep("To go on an adventure.")
  self.talkToTheYetis = NpcStep:new(self, "Talk to Trevor or Betty. (Chat 1-1)", THE_YETIS, wp(5153, 9639, 0))
    :addDialogStep("YOU'VE CAPTURED A HUMAN GIRL!")
    :addDialogStep("Yes!")
  self.talkToVioletInside = NpcStep:new(self, "Talk to Violet.", id.NPC.XMAS18_QUEST_VIOLET, wp(5147, 9639, 0))
  self.talkToTheYetisAgain = NpcStep:new(self, "Go back to the main room and speak to Trevor or Betty again.", THE_YETIS, wp(5153, 9639, 0))

  self.findViolettesItems = FindProp:new(
    self,
    "Violet will ask for five items. Search the toybox and the wardrobe, and look under the bed.",
    PROP_HUNT,
    wp(5150, 9638, 0)
  )
  self.leaveTheHouse = LocStep:new(self, "Leave the building. (Chat 1)", id.Loc.XMAS18_QUEST_YETI_HOME_DOOR_EXIT, wp(5153, 9632, 0))
    :addDialogStep("Go on an adventure")
  self.talkToTrevor = NpcStep:new(self, "Speak to Trevor to set off.", id.NPC.XMAS18_QUEST_YETI_FATHER, wp(5153, 9625, 0))
    :addDialogStep("Go on an adventure")

  self.getTheBucket = LocStep:new(self, "Investigate the frozen bucket for an empty bucket.", FROZEN_BUCKET, wp(5213, 9620, 0))
  self.getTheLogs = LocStep:new(self, "Investigate the maple tree twice for maple logs.", MAPLE_TREE, wp(5206, 9617, 0))
  self.makeTheSpile = DetailedStep:new(self, "Investigate the logs in your inventory to make a spile. (Chat 1)", nil, self.haveLogs)
    :addDialogStep("Yes.")
  self.fitTheSpile = LocStep:new(
    self,
    "Investigate a maple tree to fit the spile.",
    id.Loc.XMAS18_QUEST_MAPLETREE_UNTAPPED,
    wp(5206, 9617, 0),
    self.haveSpile
  )
  self.fillTheBucket = LocStep:new(
    self,
    "Use the bucket on the maple tree you spiled for a bucket of syrup.",
    id.Loc.XMAS18_QUEST_MAPLETREE,
    wp(5206, 9617, 0),
    self.haveBucket
  )

  self.askTrevorForAJar =
    NpcStep
      :new(self, "Ask Trevor if he has anything useful. He will hand you an empty jar.", id.NPC.XMAS18_QUEST_YETI_FATHER, wp(5220, 9625, 0))
      :addDialogStep("Do you have anything useful?")
  self.shakeTheBush = LocStep:new(self, "Shake a bush to bring out more fireflies.", id.Loc.XMAS18_QUEST_FIREFLY_BUSH, wp(5218, 9614, 0))
  self.catchTheFireflies = CountedStep:new(self, "Catch the fireflies.", id.NPC.XMAS18_QUEST_FIREFLY, wp(5219, 9617, 0))
    :counting("XMAS18_QUEST_FIREFLIES_CAUGHT", FIREFLIES_WANTED)
  self.giveTheFireflyToViolet = NpcStep:new(self, "Take the firefly back to Violet.", VIOLET_OUTSIDE, wp(5218, 9624, 0), self.haveFirefly)
  self.headUpThePath = DetailedStep:new(self, "Head north up the path towards the dark area.", wp(5212, 9632, 0))
    :addTileMarkers(wp(5212, 9632, 0))
  self.syrupTheTrees = LocStep:new(self, "Check each leaning tree to cover it in syrup.", LEANING_TREE, wp(5213, 9638, 0), self.haveSyrup)
  self.tellVioletThePlan =
    NpcStep:new(self, "Speak to Violet to let the fireflies out as you run the path.", VIOLET_OUTSIDE, wp(5218, 9624, 0))

  self.throwTheHeads = CountedStep:new(
    self,
    "Point out a headless ice golem for Violet to hit. Take more icy snow when you run out.",
    id.NPC.XMAS18_QUEST_HEADLESS_ICE_GOLEM,
    wp(5217, 9670, 0)
  ):counting("XMAS18_QUEST_GOLEMS_HIT", GOLEMS_WANTED)

  self.takeIcySnow = MatchFace:new(
    self,
    "Take icy snow from the pile behind Violet, match the face she suggests.",
    id.Loc.XMAS18_QUEST_ICEY_SNOW,
    wp(5217, 9669, 0)
  )
  self.talkToVioletAboutGolems = NpcStep:new(self, "Speak to Violet now every golem has a head.", VIOLET_OUTSIDE, wp(5211, 9670, 0))

  self.collectSnowballs = GatherStep
    :new(self, "Collect snow from the pile to the south.", id.Loc.XMAS18_QUEST_PILE_OF_SNOW, wp(5209, 9539, 0))
    :gathering(self.haveSnowballs)
  self.searchTheCrate = GatherStep:new(self, "Search the abandoned crates for coal, a top hat and a carrot.", CRATE, wp(5215, 9538, 0))
    :gathering(self.haveCoal)
  self.pruneTheTrees = GatherStep:new(self, "Prune a tree to the west for branches.", id.Loc.XMAS18_QUEST_SNOWMAN_TREE, wp(5204, 9538, 0))
    :gathering(self.haveAllBranches)
  self.buildTheSnowman = BuildSnowman:new(self, "Build one of the melted snowmen.", SNOWMEN, wp(5212, 9547, 0))
  self.talkToVioletToRoar = CountedStep:new(self, "Speak to Violet so she roars at the snowman.", VIOLET_OUTSIDE, wp(5212, 9550, 0))
    :counting("XMAS18_QUEST_SNOWFALLS", SNOWFALLS_WANTED)

  self.followVioletAcrossTheIce = DetailedStep:new(self, "Follow Violet north across the thickened ice.")
  self.talkToVioletAtTheLake = NpcStep:new(self, "Speak to Violet at the frozen lake.", VIOLET_OUTSIDE, wp(5215, 9562, 0))
  self.reachIntoTheWater = LocStep:new(self, "Reach into the icy water on the east shore for a barrel.", ICY_WATER, wp(5222, 9557, 0))
  self.putVioletInTheBarrel =
    NpcStep:new(self, "Speak to Violet so she climbs into the barrel.", VIOLET_OUTSIDE, wp(5215, 9562, 0), self.haveTheBarrel)
  self.pushVioletThroughTheMaze =
    IceMaze:new(self, "Click the marked tile, pushing Violet ahead of you. Right-click her barrel to reset the puzzle if you get stuck.")
  self.talkToVioletAcrossTheIce = NpcStep:new(self, "Speak to Violet. She will ask for a sled.", VIOLET_ACROSS, wp(4890, 9612, 0))

  local iceSpot = wp(4902, 9626, 0)
  local fireSpot = wp(4895, 9637, 0)
  local rottenBarrel = wp(4901, 9606, 0)
  local sledCrate = wp(4883, 9607, 0)
  local yetiSign = wp(4886, 9604, 0)
  local openSpace = wp(4894, 9604, 0)

  self.chipTheIce = LocStep
    :new(self, "Investigate the ice in the pond north-east for a lantern.", id.Loc.XMAS18_QUEST_STAGE_3_ICE_SPOT, iceSpot)
    :addTileMarkers(iceSpot)
  self.searchTheFire = LocStep:new(self, "Investigate the fire to the north for charcoal.", id.Loc.XMAS18_QUEST_STAGE_3_FIRE_SPOT, fireSpot)
    :addTileMarkers(fireSpot)
  self.searchTheRottenBarrel =
    LocStep:new(self, "Investigate the rotten barrel to the east for barrel parts.", id.Loc.XMAS18_QUEST_STAGE_3_SNOW_SKIS, rottenBarrel)
      :addTileMarkers(rottenBarrel)
  self.searchTheSledCrate = LocStep
    :new(self, "Investigate the crate to the west for a rope.", id.Loc.XMAS18_QUEST_STAGE_3_ROPE_SPOT, sledCrate)
    :addTileMarkers(sledCrate)
  self.chopTheYetiSign = LocStep:new(self, "Chop down the yeti village sign, a few steps south of the crate.", YETI_SIGN, yetiSign)
    :addTileMarkers(yetiSign)
  self.buildTheSled = CountedLoc:new(
    self,
    "Investigate the open space, adding a part each time, until the sled is built.",
    id.Loc.XMAS18_QUEST_STAGE_3_SLED_HOTSPOT,
    openSpace
  )
    :counting("XMAS18_QUEST_STAGE_3_SLED_PROGRESS", SLED_STEPS)
    :finishing("Put the charcoal in the lantern to finish the sled.")
    :addTileMarkers(openSpace)
  self.nameTheSled = NpcStep:new(self, "Speak to Violet and give the sled a name. Any name will do.", VIOLET_ACROSS, wp(4890, 9613, 0))

  self.questComplete = DetailedStep:new(self, "Quest complete!")

  self.theQuest = ConditionalStep:new(self, self.enterThePortal)
  self.theQuest:addStep(Logic.AND(self.atTheSled, self.sledIsDone), self.nameTheSled)
  self.theQuest:addStep(Logic.AND(self.reachedTheFarSide, Logic.NOT(self.atTheSled)), self.talkToVioletAcrossTheIce)
  self.theQuest:addStep(Logic.AND(self.stillGathering, Logic.NOT(self.haveLantern)), self.chipTheIce)
  self.theQuest:addStep(Logic.AND(self.stillGathering, Logic.NOT(self.haveCharcoal)), self.searchTheFire)
  self.theQuest:addStep(Logic.AND(self.stillGathering, Logic.NOT(self.haveBarrelParts)), self.searchTheRottenBarrel)
  self.theQuest:addStep(Logic.AND(self.stillGathering, Logic.NOT(self.haveRope)), self.searchTheSledCrate)
  self.theQuest:addStep(Logic.AND(self.stillGathering, Logic.NOT(self.haveYetiSign)), self.chopTheYetiSign)
  self.theQuest:addStep(self.atTheSled, self.buildTheSled)
  self.theQuest:addStep(self.violetIsInTheBarrel, self.pushVioletThroughTheMaze)
  self.theQuest:addStep(Logic.AND(self.atTheIceMaze, self.haveTheBarrel), self.putVioletInTheBarrel)
  self.theQuest:addStep(Logic.AND(self.atTheIceMaze, self.lakeObjectiveSeen), self.reachIntoTheWater)
  self.theQuest:addStep(self.atTheIceMaze, self.talkToVioletAtTheLake)
  self.theQuest:addStep(self.iceIsThick, self.followVioletAcrossTheIce)
  self.theQuest:addStep(Logic.AND(self.stillOnTheSnowmen, self.aSnowmanIsFinished), self.talkToVioletToRoar)
  self.theQuest:addStep(Logic.AND(self.stillOnTheSnowmen, self.aSnowmanIsUnderway), self.buildTheSnowman)
  self.theQuest:addStep(
    Logic.AND(self.stillOnTheSnowmen, self.haveSnowballs, self.haveCrateItems, self.nothingRoaredYet, Logic.NOT(self.haveAllBranches)),
    self.pruneTheTrees
  )
  self.theQuest:addStep(Logic.AND(self.stillOnTheSnowmen, self.haveASnowmansWorth), self.buildTheSnowman)
  self.theQuest:addStep(Logic.AND(self.stillOnTheSnowmen, self.haveSnowballs, self.haveCrateItems), self.pruneTheTrees)
  self.theQuest:addStep(Logic.AND(self.stillOnTheSnowmen, self.haveSnowballs), self.searchTheCrate)
  self.theQuest:addStep(self.stillOnTheSnowmen, self.collectSnowballs)
  self.theQuest:addStep(self.golemsDone, self.talkToVioletAboutGolems)
  self.theQuest:addStep(Logic.AND(self.golemsAreOut, self.plannedTheThrow), self.throwTheHeads)
  self.theQuest:addStep(self.golemsAreOut, self.takeIcySnow)
  self.theQuest:addStep(self.treesAreLit, self.tellVioletThePlan)
  self.theQuest:addStep(Logic.AND(self.lightingStarted, self.onThePathNorth), self.syrupTheTrees)
  self.theQuest:addStep(self.lightingStarted, self.headUpThePath)
  self.theQuest:addStep(Logic.AND(self.ateTheFirefly, self.firefliesAreOut), self.catchTheFireflies)
  self.theQuest:addStep(self.ateTheFirefly, self.shakeTheBush)
  self.theQuest:addStep(self.haveFirefly, self.giveTheFireflyToViolet)
  self.theQuest:addStep(Logic.AND(self.haveAJar, self.firefliesAreOut), self.catchTheFireflies)
  self.theQuest:addStep(self.haveAJar, self.shakeTheBush)
  self.theQuest:addStep(Logic.AND(self.haveSyrup, Logic.NOT(self.haveAJar)), self.askTrevorForAJar)
  self.theQuest:addStep(Logic.AND(self.inTheClearing, self.spileIsFitted), self.fillTheBucket)
  self.theQuest:addStep(Logic.AND(self.inTheClearing, self.haveSpile), self.fitTheSpile)
  self.theQuest:addStep(Logic.AND(self.inTheClearing, self.haveLogs), self.makeTheSpile)
  self.theQuest:addStep(Logic.AND(self.inTheClearing, self.haveBucket), self.getTheLogs)
  self.theQuest:addStep(self.inTheClearing, self.getTheBucket)
  self.theQuest:addStep(Logic.AND(self.insideTheHouse, self.trevorIsComing), self.leaveTheHouse)
  self.theQuest:addStep(Logic.AND(self.inVioletsRoom, self.holdingAProp), self.talkToVioletInside)
  self.theQuest:addStep(Logic.AND(self.inVioletsRoom, self.sheHasAsked), self.findViolettesItems)
  self.theQuest:addStep(self.inVioletsRoom, self.talkToVioletInside)
  self.theQuest:addStep(Logic.AND(self.inTheMainRoom, self.huntDone), self.talkToTheYetisAgain)
  self.theQuest:addStep(Logic.AND(self.inTheMainRoom, self.talkedToTheYetis), self.talkToVioletInside)
  self.theQuest:addStep(self.inTheMainRoom, self.talkToTheYetis)
  self.theQuest:addStep(self.insideTheHouse, self.talkToTheYetis)
  self.theQuest:addStep(Logic.AND(self.inTheFrontYard, Logic.NOT(self.trevorIsComing)), self.knockOnTheDoor)
  self.theQuest:addStep(Logic.AND(self.trevorIsComing, Logic.NOT(self.gotTheBucket)), self.talkToTrevor)
  self.theQuest:addStep(self.atTheSnowballTop, self.talkToVioletOnTheHill)
  self.theQuest:addStep(self.inTheSnowballRun, self.dodgeTheSnowballs)
end

function VioletIsBlue:loadSteps()
  local steps = {}
  steps[0] = self.talkToViolet
  steps[1] = self.theQuest
  steps[2] = self.questComplete

  return steps
end

function VioletIsBlue:getRequiredItems() return self.itemReqs end
function VioletIsBlue:getSkillRequirements() return {} end
function VioletIsBlue:getGeneralRequirements() return {} end

function VioletIsBlue:getSections()
  return {
    Section:new("Into the Land of Snow", { self.talkToViolet, self.enterThePortal, self.runNorthToViolet, self.dodgeTheSnowballs }),
    Section:new("The yetis' house", {
      self.talkToVioletOnTheHill,
      self.knockOnTheDoor,
      self.talkToTheYetis,
      self.talkToVioletInside,
      self.findViolettesItems,
      self.talkToTheYetisAgain,
      self.leaveTheHouse,
      self.talkToTrevor,
    }),
    Section:new("Tapping the maple", {
      self.getTheBucket,
      self.getTheLogs,
      self.makeTheSpile,
      self.fitTheSpile,
      self.fillTheBucket,
    }),
    Section:new("Lighting the way", {
      self.askTrevorForAJar,
      self.shakeTheBush,
      self.catchTheFireflies,
      self.giveTheFireflyToViolet,
      self.headUpThePath,
      self.syrupTheTrees,
      self.tellVioletThePlan,
    }),
    Section:new("The ice golems", {
      self.takeIcySnow,
      self.throwTheHeads,
      self.talkToVioletAboutGolems,
    }),
    Section:new("The snowmen", {
      self.collectSnowballs,
      self.searchTheCrate,
      self.pruneTheTrees,
      self.buildTheSnowman,
      self.talkToVioletToRoar,
      self.followVioletAcrossTheIce,
    }),
    Section:new("Crossing the ice", {
      self.talkToVioletAtTheLake,
      self.reachIntoTheWater,
      self.putVioletInTheBarrel,
      self.pushVioletThroughTheMaze,
    }),
    Section:new("Building the sled", {
      self.talkToVioletAcrossTheIce,
      self.chipTheIce,
      self.searchTheFire,
      self.searchTheRottenBarrel,
      self.searchTheSledCrate,
      self.chopTheYetiSign,
      self.buildTheSled,
      self.nameTheSled,
      self.questComplete,
    }),
  }
end

function VioletIsBlue:getRewards()
  return {
    Rewards.questPoints(1),
    Rewards.item("Lamp of joy", 1, id.Obj.XMAS18_QUEST_XP_LAMP_1),
    Rewards.item("Lamp of wonder", 1, id.Obj.XMAS18_QUEST_XP_LAMP_2),
    Rewards.item("Lamp of laughter", 1, id.Obj.XMAS18_QUEST_XP_LAMP_3),
    Rewards.unlock("The 'Yeti' title"),
  }
end

return VioletIsBlue
