local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local RELDO = { id.NPC.RELDO_NORMAL, id.NPC.RELDO_WITHBOOK }
local CUPBOARD = { id.Loc.VYVINCUPBOARDSHUT, id.Loc.VYVINCUPBOARDOPEN }
local BLURITE_ROCKS = { id.Loc.MINING_ROCK_BLURITE_LARGE, id.Loc.MINING_ROCK_BLURITE_SMALL_01, id.Loc.MINING_ROCK_BLURITE_SMALL_02 }
local ICE_WARRIORS = { id.NPC.ICEWARRIOR, id.NPC.ICEWARRIOR_LOW_WANDERRANGE }
local ICE_GIANTS =
  { id.NPC.ICEGIANT, id.NPC.ICEGIANT_LOW_WANDERRANGE, id.NPC.ICEGIANT2, id.NPC.ICEGIANT3, id.NPC.ICEGIANT_LOW_WANDERRANGE2 }

local IRON_BARS = 2
local VYVINS_DOOR = wp(2981, 3336, 2)
local LOOKS_AWAY = { west = true, south = true }
local lastSeen = {}

local function vyvinWay(c)
  if lastSeen.x ~= nil and (c.x ~= lastSeen.x or c.z ~= lastSeen.z) then
    local dx, dz = c.x - lastSeen.x, c.z - lastSeen.z
    if math.abs(dx) >= math.abs(dz) then
      lastSeen.way = dx > 0 and "east" or "west"
    else
      lastSeen.way = dz > 0 and "north" or "south"
    end
  end
  lastSeen.x, lastSeen.z = c.x, c.z
  return lastSeen.way
end

---@class ThurgoStep: NpcStep
---@field private _menu string
---@field private _cape Requirement
local ThurgoStep = setmetatable({}, { __index = NpcStep })
ThurgoStep.__index = ThurgoStep

---@param menu string # the options after "Something else.", which is 2 or, with the smithing cape ahead of it, 3
---@param cape Requirement
---@return self
function ThurgoStep:chat(menu, cape)
  self._menu = menu
  self._cape = cape
  return self
end

function ThurgoStep:getActiveText()
  local base = NpcStep.getActiveText(self)
  if base == nil or self._cape == nil then return base end
  local first = self._cape:check() and 3 or 2
  return base .. " (Chat " .. first .. self._menu .. ")"
end

---@class CupboardStep: LocStep
---@field private _room Zone
---@field private _door CoordGrid
local CupboardStep = setmetatable({}, { __index = LocStep })
CupboardStep.__index = CupboardStep

---@param room Zone
---@param door CoordGrid
---@return self
function CupboardStep:watchedBy(room, door)
  self._room = room
  self._door = door
  return self
end

---@return NPCEntity?
function CupboardStep:vyvin()
  local best, bestD
  for _, npc in ipairs(NPCList.ByName("Sir Vyvin") or {}) do
    local c = npc.coordGrid
    if c.level == self._room.level then
      local d = math.max(math.abs(c.x - self._door.x), math.abs(c.z - self._door.z))
      if bestD == nil or d < bestD then
        best, bestD = npc, d
      end
    end
  end
  return best
end

---@return string
function CupboardStep:vyvinReport()
  local npc = self:vyvin()
  if npc == nil then return "Sir Vyvin is nowhere near. Search it now." end
  local c = npc.coordGrid
  if not self._room:contains(c) then return "Sir Vyvin is out of his room. Search it now." end
  if c.x == self._door.x and c.z == self._door.z then return "Sir Vyvin is behind the door. Search it now." end
  local way = vyvinWay(c)
  if way == nil then return "Wait, Sir Vyvin has not moved yet. Search once he walks west or south, or leaves the room." end
  if LOOKS_AWAY[way] then return "Sir Vyvin is walking " .. way .. ". Search it now." end
  return "Wait, Sir Vyvin is walking " .. way .. ". Search once he walks west or south, or leaves the room."
end

function CupboardStep:getActiveText()
  local base = LocStep.getActiveText(self)
  if base == nil then return nil end
  return base .. " " .. self:vyvinReport()
end

---@class TheKnightsSword: QuestHelper
local TheKnightsSword = QuestHelper:new("The Knight's Sword", "KNIGHTS_SWORD")

function TheKnightsSword:setupRequirements()
  self.redberryPie = ItemRequirement:new("Redberry pie", id.Obj.REDBERRY_PIE):setHighlightInInventory(true)
  self.ironBars = ItemRequirement:new("Iron bar", id.Obj.IRON_BAR, IRON_BARS):setHighlightInInventory(true)
  self.bluriteOre = ItemRequirement:new("Blurite ore", id.Obj.BLURITE_ORE):setHighlightInInventory(true)
  self.portrait = ItemRequirement:new("Portrait", id.Obj.KNIGHTS_PORTRAIT):setHighlightInInventory(true)
  self.bluriteSword = ItemRequirement:new("Blurite sword", id.Obj.FALADIAN_SWORD):setHighlightInInventory(true)
  self.varrockTeleport = ItemRequirement:new("A teleport to Varrock", id.Obj.POH_TABLET_VARROCKTELEPORT)
  self.faladorTeleports = ItemRequirement:new("Teleports to Falador", id.Obj.POH_TABLET_FALADORTELEPORT, 3)
  self.rimmingtonTablets = ItemRequirement:new("Rimmington tablets, for Thurgo and the cave", id.Obj.POH_TABLET_RIMMINGTONTELEPORT, 2)

  self.itemReqs = { self.redberryPie, self.ironBars }
  self.recommended = { self.varrockTeleport, self.faladorTeleports, self.rimmingtonTablets }
  self.miningReq = SkillRequirement:new(SkillType.MINING, 10, true)
  self.smithingCape = SkillRequirement:new(SkillType.SMITHING, 99, false)
  self.iceWarriors = Combat:new("Ice warriors", ICE_WARRIORS, 57)
  self.iceGiants = Combat:new("Ice giants", ICE_GIANTS, 53)

  self.onTheFirstFloor = ZoneRequirement:new(self.castleFirstFloor, false, "On the castle's first floor")
  self.onTheSecondFloor = ZoneRequirement:new(self.castleSecondFloor, false, "At the top of the stairs")
  self.inTheBluriteCave = ZoneRequirement:new(self.bluriteCave, false, "In the cave under the cliff")
end

function TheKnightsSword:setupZones()
  self.castleFirstFloor = Zone:new(wp(2954, 3328, 1), wp(2997, 3353, 1))
  self.castleSecondFloor = Zone:new(wp(2980, 3331, 2), wp(2986, 3346, 2))
  self.vyvinsRoom = Zone:new(wp(2981, 3334, 2), wp(2986, 3336, 2))
  self.bluriteCave = Zone:new(wp(2979, 9538, 0), wp(3069, 9602, 0))
end

function TheKnightsSword:setupSteps()
  local squire = wp(2978, 3341, 0)
  local thurgo = wp(3000, 3145, 0)

  self.talkToTheSquire = NpcStep:new(self, "Talk to the Squire in Falador Castle's courtyard. (Chat 1-1-2-1)", id.NPC.SQUIRE, squire)
    :addDialogStep("Chat")
    :addDialogStep("And how is life as a squire?")
    :addDialogStep("I can make a new sword if you like...")
    :addDialogStep("So would these dwarves make another one?")
    :addDialogStep("Accept Quest")
  self.talkToReldo = NpcStep:new(
    self,
    "Talk to Reldo in Varrock Castle's library. (Chat 3) Take off a ring of charos first, or the option is missing.",
    RELDO,
    wp(3211, 3494, 0)
  ):addDialogStep("What do you know about the Imcando dwarves?")
  self.talkToThurgo = ThurgoStep
    :new(self, "Talk to Thurgo south of Port Sarim and give him a redberry pie.", id.NPC.THURGO, thurgo, self.redberryPie)
    :chat("-2", self.smithingCape)
    :addDialogStep("Something else.")
    :addDialogStep("Would you like some redberry pie?")
  self.talkToThurgoAgain =
    ThurgoStep:new(self, "Talk to Thurgo again.", id.NPC.THURGO, thurgo):chat("", self.smithingCape):addDialogStep("Something else.")
  self.talkToTheSquireAgain = NpcStep:new(self, "Talk to the Squire in Falador Castle's courtyard. (Chat 1)", id.NPC.SQUIRE, squire)
    :addDialogStep("Chat")

  self.climbTheLadder =
    LocStep:new(self, "Climb up the east ladder in Falador Castle.", id.Loc.FAI_FALADOR_CASTLE_LADDER_UP, wp(2994, 3341, 0))
  self.climbTheStairs =
    LocStep:new(self, "Go up the staircase west of the ladder on the 1st floor.", id.Loc.FAI_FALADOR_CASTLE_STAIRS, wp(2984, 3337, 1))
  self.searchTheCupboard = CupboardStep
    :new(self, "Open and search the cupboard in Sir Vyvin's room, south of the stairs.", CUPBOARD, wp(2984, 3336, 2))
    :watchedBy(self.vyvinsRoom, VYVINS_DOOR)
  self.givePortraitToThurgo = ThurgoStep:new(self, "Bring Thurgo the portrait.", id.NPC.THURGO, thurgo, self.portrait)
    :chat("", self.smithingCape)
    :addDialogStep("Something else.")

  self.enterTheDungeon = LocStep:new(
    self,
    "Climb down the trapdoor on the hill east of Thurgo's house. Ice giants and ice warriors attack on the way.",
    id.Loc.FAI_TRAPDOOR,
    wp(3008, 3150, 0),
    self.ironBars
  )
  self.mineBlurite = LocStep:new(self, "Mine a blurite ore in the eastern cavern.", BLURITE_ROCKS, wp(3050, 9565, 0))
  self.climbOutOfTheCave =
    LocStep:new(self, "Climb back up the ladder you came down.", id.Loc.DI2_LADDER_BASE, wp(3008, 9550, 0), self.bluriteOre)
  self.bringThurgoTheOre =
    ThurgoStep:new(self, "Return to Thurgo with a blurite ore and two iron bars.", id.NPC.THURGO, thurgo, self.bluriteOre, self.ironBars)
      :chat("", self.smithingCape)
      :addDialogStep("Something else.")
  self.returnTheSword =
    NpcStep:new(self, "Return to the Squire with the sword to finish the quest. (Chat 1)", id.NPC.SQUIRE, squire, self.bluriteSword)
      :addDialogStep("Chat")

  self.questComplete = DetailedStep:new(self, "Quest complete!")

  self.findThePortrait = ConditionalStep:new(self, self.climbTheLadder)
  self.findThePortrait:addStep(self.portrait, self.givePortraitToThurgo)
  self.findThePortrait:addStep(self.onTheSecondFloor, self.searchTheCupboard)
  self.findThePortrait:addStep(self.onTheFirstFloor, self.climbTheStairs)

  self.makeTheSword = ConditionalStep:new(self, self.enterTheDungeon)
  self.makeTheSword:addStep(self.bluriteSword, self.returnTheSword)
  self.makeTheSword:addStep(Logic.AND(self.bluriteOre, self.inTheBluriteCave), self.climbOutOfTheCave)
  self.makeTheSword:addStep(self.bluriteOre, self.bringThurgoTheOre)
  self.makeTheSword:addStep(self.inTheBluriteCave, self.mineBlurite)
end

function TheKnightsSword:loadSteps()
  local steps = {}
  steps[0] = self.talkToTheSquire
  steps[1] = self.talkToReldo
  steps[2] = self.talkToThurgo
  steps[3] = self.talkToThurgoAgain
  steps[4] = self.talkToTheSquireAgain
  steps[5] = self.findThePortrait
  steps[6] = self.makeTheSword
  steps[7] = self.questComplete

  return steps
end

function TheKnightsSword:getRequiredItems() return self.itemReqs end
function TheKnightsSword:getRecommendedItems() return self.recommended end
function TheKnightsSword:getSkillRequirements() return { self.miningReq } end
function TheKnightsSword:getCombatRequirements() return { self.iceWarriors, self.iceGiants } end
function TheKnightsSword:getGeneralRequirements() return {} end

function TheKnightsSword:getSections()
  return {
    Section:new("Starting off", { self.talkToTheSquire, self.talkToReldo }),
    Section:new("Finding an Imcando", { self.talkToThurgo, self.talkToThurgoAgain }, { self.redberryPie }),
    Section:new("Find the portrait", {
      self.talkToTheSquireAgain,
      self.climbTheLadder,
      self.climbTheStairs,
      self.searchTheCupboard,
    }),
    Section:new("Making the sword", {
      self.givePortraitToThurgo,
      self.enterTheDungeon,
      self.mineBlurite,
      self.climbOutOfTheCave,
      self.bringThurgoTheOre,
    }, { self.ironBars }),
    Section:new("Return the sword", { self.returnTheSword, self.questComplete }),
  }
end

function TheKnightsSword:getRewards()
  return {
    Rewards.questPoints(1),
    Rewards.experience(SkillType.SMITHING, 12725),
    Rewards.unlock("The ability to smelt blurite ore and smith blurite bars"),
  }
end

return TheKnightsSword
