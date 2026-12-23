local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local wp = Coords.worldPoint

local VARROCK_START_GUARD = id.NPC.QUEST_FORT_INTRO_START_GUARD_MULTI
local FORT_PORTAL = { id.Loc.QUEST_FORT_INTRO_START_ZOMBIE_EVENT_MULTI, id.Loc.QUEST_FORT_INTRO_ZOMBIE_EVENT_START_LOC }
local BILL_AT_THE_FORT =
  { id.NPC.QUEST_FORT_INTRO_BILL_EVENT_SAVED, id.NPC.PLAYER_FORT_MANAGEMENT_NPC_MULTI, id.NPC.PLAYER_FORT_MANAGEMENT_NPC }

---@param names string[]
---@return integer[]
local function hotspotLocs(names)
  local ids = { id.Loc.PLAYER_FORT_BUILDING_LOC, id.Loc.PLAYER_FORT_BUILDING_LOC_OPTIMAL }
  for _, name in ipairs(names) do
    ids[#ids + 1] = id.Loc["PLAYER_FORT_BUILDING_" .. name]
  end
  return ids
end

local workshopHotspots = {}
for i = 1, 6 do
  workshopHotspots[i] = "WORKSHOP_HOTSPOT_" .. i .. "_MULTI"
end
local HOTSPOTS = hotspotLocs(workshopHotspots)
local OPTIMAL_HOTSPOT = id.Loc.PLAYER_FORT_BUILDING_LOC_OPTIMAL

local FRAMES = 8
local WORKSHOP_SEGMENTS = 6
local BRICKS_PER_SEGMENT = 4
local LOGS_PER_FRAME = 12

local FORTIFICATIONS = {
  {
    name = "Front gate",
    built = "GATE_MAIN",
    section = "FRONT_GATE",
    segments = 6,
    planks = 10,
    spots = { { 3307, 3532 }, { 3300, 3532 } },
  },
  {
    name = "Rear gate",
    built = "GATE_REAR",
    section = "REAR_GATE",
    segments = 6,
    planks = 10,
    spots = { { 3283, 3574 }, { 3289, 3574 } },
  },
  { name = "West wall", built = "WALL_1", section = "WALL_SECTION_1", segments = 10, spots = { { 3275, 3545 }, { 3275, 3565 } } },
  { name = "North-west wall", built = "WALL_2", section = "WALL_SECTION_2", segments = 5, spots = { { 3277, 3567 }, { 3280, 3573 } } },
  {
    name = "North wall section 1",
    built = "WALL_3",
    section = "WALL_SECTION_3",
    segments = 10,
    spots = { { 3292, 3575 }, { 3299, 3575 }, { 3306, 3575 } },
  },
  {
    name = "North wall section 2",
    built = "WALL_4",
    section = "WALL_SECTION_4",
    segments = 10,
    spots = { { 3312, 3575 }, { 3318, 3575 }, { 3325, 3575 } },
  },
  { name = "North-east wall", built = "WALL_5", section = "WALL_SECTION_5", segments = 5, spots = { { 3334, 3567 }, { 3331, 3571 } } },
  { name = "East wall", built = "WALL_6", section = "WALL_SECTION_6", segments = 10, spots = { { 3334, 3566 }, { 3334, 3553 } } },
  {
    name = "South-east wall",
    built = "WALL_7",
    section = "WALL_SECTION_7",
    segments = 5,
    spots = { { 3332, 3542 }, { 3328, 3538 }, { 3325, 3535 } },
  },
  { name = "South wall section 1", built = "WALL_8", section = "WALL_SECTION_8", segments = 5, spots = { { 3317, 3532 }, { 3309, 3532 } } },
  { name = "South wall section 2", built = "WALL_9", section = "WALL_SECTION_9", segments = 5, spots = { { 3295, 3532 }, { 3293, 3532 } } },
  {
    name = "South-west wall",
    built = "WALL_10",
    section = "WALL_SECTION_10",
    segments = 5,
    spots = { { 3277, 3542 }, { 3284, 3537 }, { 3285, 3534 } },
  },
}

local WALL_SEGMENTS, PLANKS = WORKSHOP_SEGMENTS, 0
for _, f in ipairs(FORTIFICATIONS) do
  WALL_SEGMENTS = WALL_SEGMENTS + f.segments
  PLANKS = PLANKS + (f.planks or 0)
end

---@class NewFoundations: QuestHelper
local NewFoundations = QuestHelper:new("New Foundations", "QUEST_FORT_INTRO")

function NewFoundations:setupRequirements()
  self.planks = ItemRequirement:new("Planks", id.Obj.WOODPLANK, PLANKS)
  self.wallSegments = ItemRequirement:new("Stone wall segments", id.Obj.CONSTRUCTION_WALL_SEGMENT_STONE, WALL_SEGMENTS)
  self.frames = ItemRequirement:new("Wooden frames", id.Obj.CONSTRUCTION_FRAME_BASIC, FRAMES)
  self.workshopSegments = ItemRequirement:new("Stone wall segments", id.Obj.CONSTRUCTION_WALL_SEGMENT_STONE, WORKSHOP_SEGMENTS)
    :setHighlightInInventory(true)
  self.workshopFrames = ItemRequirement:new("Wooden frames", id.Obj.CONSTRUCTION_FRAME_BASIC, FRAMES):setHighlightInInventory(true)
  self.limestoneBricks = ItemRequirement:new(
    "Limestone bricks, four to a wall segment at the stonecutter",
    id.Obj.LIMESTONEBRICK,
    WALL_SEGMENTS * BRICKS_PER_SEGMENT
  )
  self.logs = ItemRequirement:new("Logs, twelve to a frame through the sawmill and workbench", id.Obj.LOGS, FRAMES * LOGS_PER_FRAME)
  self.archTeleport = ItemRequirement:new("Archaeology teleport to the Infernal Source, a short run from the fort", id.Obj.ARCH_TELETAB)
  self.amuletOfGlory = ItemRequirement:new("Amulet of glory for Draynor Village", id.Obj.AMULET_OF_GLORY)

  self.itemReqs = { self.planks, self.wallSegments, self.frames }
  self.recommended = { self.limestoneBricks, self.logs, self.archTeleport, self.amuletOfGlory }
  self.zombies = Combat:new("10 armoured zombies", id.NPC.QUEST_FORT_INTRO_ZOMBIE_CHALLENGE_NPC, 21)

  self.inTheThroneRoom = LocRequirement:new("Inside the throne room", id.Loc.QUEST_FORT_INTRO_THRONE_ROOM_EXIT)
  self.inTheFight = LocRequirement:new("Inside the fort with the zombies", id.Loc.QUEST_FORT_INTRO_ZOMBIE_EVENT_EXIT)
  self.workshopBuilt = VarRequirement:new("PLAYER_FORT_BUILDING_WORKSHOP", 1, ">=")
  self.hotspotsUp = LocRequirement:new("Construction hotspots are up", HOTSPOTS)

  self.fortifications = {}
  for i, f in ipairs(FORTIFICATIONS) do
    local hotspots = {}
    for n = 1, #f.spots do
      hotspots[n] = VarRequirement:new("PLAYER_FORT_BUILDING_" .. f.section .. "_HOTSPOT_" .. n, 1, ">=")
    end
    self.fortifications[i] = {
      built = VarRequirement:new("PLAYER_FORT_FORT_" .. f.built, 1, ">="),
      hotspots = hotspots,
      started = Logic.OR(table.unpack(hotspots)),
    }
  end

  local built = { self.workshopBuilt }
  local gatesBuilt = {}
  for i, f in ipairs(FORTIFICATIONS) do
    built[#built + 1] = self.fortifications[i].built
    if f.planks then gatesBuilt[#gatesBuilt + 1] = self.fortifications[i].built end
  end
  self.frames:setConditionToHide(self.workshopBuilt)
  self.logs:setConditionToHide(self.workshopBuilt)
  self.planks:setConditionToHide(Logic.AND(table.unpack(gatesBuilt)))
  self.wallSegments:setConditionToHide(Logic.AND(table.unpack(built)))
  self.limestoneBricks:setConditionToHide(Logic.AND(table.unpack(built)))
end

function NewFoundations:unbuilt()
  local segments = self.workshopBuilt:check() and 0 or WORKSHOP_SEGMENTS
  local planks = 0
  for i, f in ipairs(FORTIFICATIONS) do
    if not self.fortifications[i].built:check() then
      segments = segments + f.segments
      planks = planks + (f.planks or 0)
    end
  end
  return segments, planks
end

function NewFoundations:tick()
  QuestHelper.tick(self)
  local segments, planks = self:unbuilt()
  if self.wallSegments.qty ~= segments then
    self.wallSegments:setQuantity(segments)
    self.limestoneBricks:setQuantity(segments * BRICKS_PER_SEGMENT)
  end
  if self.planks.qty ~= planks then self.planks:setQuantity(planks) end
end

function NewFoundations:setupSteps()
  local blueprints = wp(3287, 3555, 0)
  local bill = wp(3285, 3557, 0)

  self.talkToTheGuard =
    NpcStep:new(self, "Talk to the guard outside the throne room in Varrock Palace and listen in.", VARROCK_START_GUARD, wp(3218, 3473, 0))
      :addDialogStep("Yes")
  self.talkToRoald =
    NpcStep:new(self, "Go through the door and talk to King Roald.", id.NPC.QUEST_FORT_INTRO_KING_ROALD_CUTSCENE, wp(3221, 3471, 0))
      :addDialogStep("Accept Quest")
  self.startTheQuest = ConditionalStep:new(self, self.talkToTheGuard)
  self.startTheQuest:addStep(self.inTheThroneRoom, self.talkToRoald)
  self.signUp = NpcStep:new(self, "After the cutscene, talk to King Roald.", id.NPC.QUEST_FORT_INTRO_KING_ROALD_CUTSCENE, wp(3221, 3471, 0))
    :addDialogStep("No.")
    :addDialogStep("Sign me up!")

  self.goToTheFort = LocStep
    :new(
      self,
      "Follow the King's Road north-east out of Varrock to the fort site by the Wilderness wall and click the portal there. Bring combat gear.",
      FORT_PORTAL,
      wp(3304, 3524, 0)
    )
    :addDialogStep("Yes.")
  self.defeatTheZombies = NpcStep:new(self, "Defeat the armoured zombies.", id.NPC.QUEST_FORT_INTRO_ZOMBIE_CHALLENGE_NPC)
  self.talkToBill = NpcStep:new(self, "Talk to Bill north of the well.", id.NPC.QUEST_FORT_INTRO_BILL_EVENT_SAVED, wp(3298, 3571, 0))
  self.saveBill = ConditionalStep:new(self, self.goToTheFort)
  self.saveBill:addStep(self.inTheFight, self.defeatTheZombies)

  self.planTheWorkshop = LocStep:new(
    self,
    "Check the plans at the Fort Forinthry blueprints, the table behind the bank chest, and start the Workshop. It takes 8 wooden frames and 6 stone wall segments.",
    id.Loc.PLAYER_FORT_BUILDING_CENTRAL_LOC,
    blueprints,
    self.workshopFrames,
    self.workshopSegments
  )
  self.buildTheWorkshop = LocStep:new(
    self,
    "Build the Workshop at the sparkling optimal hotspot. It moves now and then, so follow it for the best experience.",
    OPTIMAL_HOTSPOT,
    blueprints
  )
  self.talkToBillAtTheBlueprints = NpcStep:new(self, "Talk to Bill by the blueprints.", BILL_AT_THE_FORT, bill)
  self.raiseTheWorkshop = ConditionalStep:new(self, self.planTheWorkshop)
  self.raiseTheWorkshop:addStep(self.workshopBuilt, self.talkToBillAtTheBlueprints)
  self.raiseTheWorkshop:addStep(self.hotspotsUp, self.buildTheWorkshop)

  self.talkToAster = NpcStep:new(
    self,
    "Talk to Aster at the tables outside the Blue Moon Inn in Varrock.",
    { id.NPC.QUEST_FORT_INTRO_TOWNHALL_NPC_MULTI, id.NPC.QUEST_FORT_INTRO_TOWNHALL_NPC },
    wp(3215, 3405, 0)
  )
  self.talkToSiv = NpcStep:new(
    self,
    "Talk to Overseer Siv in the middle of Gunnarsgrunn.",
    { id.NPC.QUEST_FORT_INTRO_COMMAND_CENTRE_NPC_MULTI, id.NPC.QUEST_FORT_INTRO_COMMAND_CENTRE_NPC },
    wp(3080, 3421, 0)
  )
  self.talkToFatherFlint = NpcStep:new(
    self,
    "Talk to Father Flint in the Draynor Village market.",
    { id.NPC.QUEST_FORT_INTRO_CHAPEL_NPC_MULTI, id.NPC.QUEST_FORT_INTRO_CHAPEL_NPC },
    wp(3081, 3249, 0)
  )

  self.talkToBillAboutTheWalls = NpcStep:new(self, "Head back to the fort and talk to Bill.", BILL_AT_THE_FORT, bill)
  self.talkToBillToFinish = NpcStep:new(self, "With every gate and wall up, talk to Bill and pick your title.", BILL_AT_THE_FORT, bill)

  self.planSteps, self.buildSteps, self.wallSteps = {}, {}, {}
  for i, f in ipairs(FORTIFICATIONS) do
    local takes = f.segments .. " stone wall segments"
    if f.planks then takes = takes .. " and " .. f.planks .. " planks" end
    self.planSteps[i] = LocStep:new(
      self,
      "Plan the " .. f.name .. " at the blueprints, " .. takes .. ".",
      id.Loc.PLAYER_FORT_BUILDING_CENTRAL_LOC,
      blueprints
    )
    local tiles = {}
    for n, spot in ipairs(f.spots) do
      tiles[n] = wp(spot[1], spot[2], 0)
    end
    self.buildSteps[i] = LocStep:new(self, "Build the " .. f.name .. " at the sparkling hotspot.", OPTIMAL_HOTSPOT, tiles[1])
      :addCoords(tiles)
    self.wallSteps[i] = ConditionalStep:new(self, self.planSteps[i], "Build the " .. f.name .. ", " .. takes .. ".")
    self.wallSteps[i]:addStep(self.fortifications[i].started, self.buildSteps[i])
  end

  self.buildTheWalls = ConditionalStep:new(self, self.talkToBillToFinish)
  for i, f in ipairs(self.fortifications) do
    self.buildTheWalls:addStep(Logic.AND(f.started, Logic.NOT(f.built)), self.wallSteps[i])
  end
  for i, f in ipairs(self.fortifications) do
    self.buildTheWalls:addStep(Logic.NOT(f.built), self.wallSteps[i])
  end

  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function NewFoundations:loadSteps()
  local steps = {}
  steps[0] = self.startTheQuest
  steps[5] = self.signUp
  steps[10] = self.signUp
  steps[15] = self.saveBill
  steps[20] = self.talkToBill
  steps[25] = self.raiseTheWorkshop
  steps[30] = self.talkToBillAtTheBlueprints
  steps[35] = self.talkToAster
  steps[40] = self.talkToSiv
  steps[45] = self.talkToFatherFlint
  steps[50] = self.talkToBillAboutTheWalls
  steps[55] = self.buildTheWalls
  steps[60] = self.buildTheWalls
  steps[65] = self.questComplete

  return steps
end

function NewFoundations:getRequiredItems() return self.itemReqs end
function NewFoundations:getRecommendedItems() return self.recommended end
function NewFoundations:getSkillRequirements() return {} end
function NewFoundations:getCombatRequirements() return { self.zombies } end
function NewFoundations:getGeneralRequirements() return {} end

function NewFoundations:getSections()
  ---@type Step[]
  local fortifying = { self.talkToBillAboutTheWalls }
  for _, step in ipairs(self.wallSteps) do
    fortifying[#fortifying + 1] = step
  end
  fortifying[#fortifying + 1] = self.talkToBillToFinish
  fortifying[#fortifying + 1] = self.questComplete

  return {
    Section:new("Starting off", { self.talkToTheGuard, self.talkToRoald, self.signUp }),
    Section:new("Saving Bill", { self.goToTheFort, self.defeatTheZombies, self.talkToBill }),
    Section:new("Building the Workshop", {
      self.planTheWorkshop,
      self.buildTheWorkshop,
      self.talkToBillAtTheBlueprints,
    }, { self.workshopFrames, self.workshopSegments }),
    Section:new("Recruiting help", { self.talkToAster, self.talkToSiv, self.talkToFatherFlint }),
    Section:new("Fortifying the fort", fortifying, { self.planks, self.wallSegments }),
  }
end

function NewFoundations:getRewards()
  return {
    Rewards:questPoints(1),
    Rewards:new("Fort Forinthry and its facilities"),
    Rewards:new("The Duke, Duchess and Dux titles"),
  }
end

return NewFoundations
