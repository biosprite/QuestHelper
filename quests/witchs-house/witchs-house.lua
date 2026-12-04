local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local GARDEN_UNLOCKED = 3
local EXPERIMENT_DEAD = 6

local HARVEYS_SPOT = wp(2924, 3355, 0)
local BALL = wp(2928, 3361, 0)
local HARVEY = { id.NPC.BALLBOY, id.NPC.BALLBOY_MULTI, id.NPC.BALLBOY_WITH_BALL }
local EXPERIMENT = { id.NPC.SHAPESHIFTERGLOB, id.NPC.SHAPESHIFTERSPIDER, id.NPC.SHAPESHIFTERBEAR, id.NPC.SHAPESHIFTERWOLF }
local CRATES = { id.Loc.GRIM_2017_WITCH_BASEMENT_CRATE_01, id.Loc.GRIM_2017_WITCH_BASEMENT_CRATE_02 }
local GATE = { id.Loc.SHOCKGATEL, id.Loc.SHOCKGATER }
local CUPBOARD = { id.Loc.MAGNETCBSHUT, id.Loc.MAGNETCBOPEN }
local MOUSE_HOLE = { id.Loc.WITCHMOUSEHOLE, id.Loc.WH_WITCHMOUSEHOLE, id.Loc.GRIM_WITCHMOUSEHOLE }

local SOUTH_ROW = 3360
local NORTH_ROW = 3366
local COVER = {
  { SOUTH_ROW, 2896, 2901 },
  { SOUTH_ROW, 2907, 2909 },
  { SOUTH_ROW, 2915, 2917 },
  { SOUTH_ROW, 2921, 2925 },
  { NORTH_ROW, 2900, 2906 },
  { NORTH_ROW, 2911, 2913 },
  { NORTH_ROW, 2918, 2920 },
  { NORTH_ROW, 2924, 2925 },
}
local GAPS = {
  { SOUTH_ROW, 2902, 2906 },
  { SOUTH_ROW, 2910, 2914 },
  { SOUTH_ROW, 2918, 2920 },
  { NORTH_ROW, 2907, 2910 },
  { NORTH_ROW, 2914, 2917 },
  { NORTH_ROW, 2921, 2923 },
}
local UNSAFE = { colour = 0xFF0000, fill = 0xFF0000, lineWidth = 2, cross = true, blocksRoute = true }
local SAFE = { colour = 0x00FF00, fill = 0x00FF00, lineWidth = 2 }
local DOORSTEP = wp(2894, 3365, 0)
local EAST_END = wp(2925, 3360, 0)
local SHED_ROUTE = { DOORSTEP, wp(2894, 3360, 0), EAST_END, wp(2925, 3364, 0) }
local FOUNTAIN_ROUTE = { DOORSTEP, wp(2894, 3360, 0), EAST_END, wp(2925, 3366, 0), wp(2901, 3366, 0), wp(2901, 3368, 0) }
local TURN_WEST = 2898
local TURN_EAST = 2922
local lastSeen = {}

local function noraWay(her)
  if lastSeen.x ~= nil and her.x ~= lastSeen.x then lastSeen.way = her.x > lastSeen.x and "east" or "west" end
  lastSeen.x = her.x
  if her.x <= TURN_WEST or her.x >= TURN_EAST then return nil end
  return lastSeen.way
end

local function gapTiles()
  local tiles = {}
  for _, g in ipairs(GAPS) do
    for x = g[2], g[3] do
      tiles[#tiles + 1] = wp(x, g[1], 0)
    end
  end
  return tiles
end
local GAP_TILES = gapTiles()

local function underCover(at)
  for _, c in ipairs(COVER) do
    if at.z == c[1] and at.x >= c[2] and at.x <= c[3] then return true end
  end
  return false
end

local function nora()
  for _, npc in ipairs(NPCList.ByName("Nora T. Hagg") or {}) do
    if npc.coordGrid.level == 0 then return npc end
  end
  return nil
end

local function behindHer(x, her, way) return (way == "east" and x < her.x) or (way == "west" and x > her.x) end

local function gapMarks()
  local witch = nora()
  local her, way = nil, nil
  if witch ~= nil then
    her = witch.coordGrid
    way = noraWay(her)
  end
  local marks = {}
  for i, tile in ipairs(GAP_TILES) do
    local passed = her ~= nil and behindHer(tile.x, her, way)
    marks[i] = { coord = tile, opts = passed and SAFE or UNSAFE }
  end
  return marks
end

local function noraReport()
  local witch = nora()
  if witch == nil then return "Nora T. Hagg is not about." end
  local her = witch.coordGrid
  local way = noraWay(her)
  local at = Player.GetEntity().coordGrid

  local where = way and "Nora is at " .. her.x .. " walking " .. way or "Nora is turning at " .. her.x
  if underCover(at) then return "You are behind a hedge. " .. where .. ". Move on once her back is to you." end
  if way == nil then return where .. ". Stay behind a hedge until she walks off." end
  if behindHer(at.x, her, way) then return where .. ", her back to you. Move." end
  return where .. ", looking your way. Get behind a hedge."
end

---@class WitchsHouse: QuestHelper
local WitchsHouse = QuestHelper:new("Witch's House", "WITCHS_HOUSE")

function WitchsHouse:setupZones()
  self.house = Zone:new(wp(2893, 3366, 0), wp(2899, 3376, 0))
  self.basement = Zone:new(wp(2762, 9753, 0), wp(2776, 9760, 0))
  self.cupboardEnd = Zone:new(wp(2762, 9753, 0), wp(2770, 9760, 0))
  self.gardenSouth = Zone:new(wp(2893, 3359, 0), wp(2925, 3365, 0))
  self.gardenNorth = Zone:new(wp(2900, 3365, 0), wp(2925, 3376, 0))
  self.shed = Zone:new(wp(2927, 3361, 0), wp(2930, 3367, 0))
end

function WitchsHouse:setupRequirements()
  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")
  self.houseKey = ItemRequirement:new("House key", id.Obj.WITCHES_DOORKEY):setHighlightInInventory(true)
  self.gloves = ItemRequirement:new("Leather gloves", id.Obj.LEATHER_GLOVES):includeWorn():setHighlightInInventory(true)
  self.glovesWorn = ItemRequirement:new("Leather gloves", id.Obj.LEATHER_GLOVES):equipped()
  self.magnet = ItemRequirement:new("Magnet", id.Obj.MAGNET):setHighlightInInventory(true)
  self.cheese = ItemRequirement:new("Cheese", id.Obj.CHEESE):setHighlightInInventory(true)
  self.shedKey = ItemRequirement:new("Shed key", id.Obj.WITCHES_SHEDKEY):setHighlightInInventory(true)
  self.ball = ItemRequirement:new("Ball", id.Obj.BALL):setHighlightInInventory(true)

  self.itemReqs = { self.gloves, self.cheese }

  self.inTheHouse = ZoneRequirement:new(self.house, false, "In the witch's house")
  self.inTheBasement = ZoneRequirement:new(self.basement, false, "In the basement")
  self.atTheCupboardEnd = ZoneRequirement:new(self.cupboardEnd, false, "Past the gate")
  self.inTheGarden = ZoneRequirement:new({ self.gardenSouth, self.gardenNorth }, false, "In the garden")
  self.inTheShed = ZoneRequirement:new(self.shed, false, "In the shed")
  self.mouseOut = NpcRequirement:new("The mouse is out", { id.NPC.WITCHRAT }, self.house)
  self.gardenUnlocked = VarRequirement:new("BALLQUEST", GARDEN_UNLOCKED, ">=")
  self.shedEntered = Logic.ONCEAND(self.inTheShed)
  self.experimentDead = VarRequirement:new("BALLQUEST", EXPERIMENT_DEAD, ">=")
end

local function toTheHouse(self, goal)
  local s = ConditionalStep:new(self, self.lookUnderThePot)
  s:addStep(self.inTheHouse, goal)
  s:addStep(self.inTheBasement, self.climbUp)
  s:addStep(self.inTheGarden, self.goThroughTheBackDoor)
  s:addStep(self.houseKey, self.enterTheHouse)
  return s
end

local function watchNora(helper, step, route)
  local line = { route }
  local render, activeText = step.render, step.getActiveText

  function step:markGaps()
    local sneaking = helper.inTheGarden:check() or helper.inTheShed:check()
    self.routes = sneaking and line or {}
    self.markedTiles = sneaking and gapMarks() or {}
  end

  function step:render(overlay)
    self:markGaps()
    render(self, overlay)
  end

  function step:getActiveText()
    local text = activeText(self)
    if text == nil or not helper.inTheGarden:check() then return text end
    return text .. " " .. noraReport()
  end

  return step
end

local function toTheGarden(self, atTheShed, inTheGarden)
  local s = ConditionalStep:new(self, self.lookUnderThePot)
  s:addStep(self.inTheShed, atTheShed)
  s:addStep(self.inTheGarden, inTheGarden)
  s:addStep(self.inTheHouse, self.goThroughTheBackDoor)
  s:addStep(self.inTheBasement, self.climbUp)
  s:addStep(self.houseKey, self.enterTheHouse)
  return s
end

function WitchsHouse:setupSteps()
  self.talkToHarvey = NpcStep
    :new(self, "Talk to Harvey, the crying boy west of Falador, south of the witch's garden.", HARVEY, HARVEYS_SPOT)
    :addDialogStep("What's the matter?")
    :addDialogStep("Accept Quest")

  self.lookUnderThePot =
    LocStep:new(self, "Look under the potted plant by the witch's front door for the house key.", id.Loc.WITCHPOT, wp(2892, 3374, 0))
  self.enterTheHouse = LocStep:new(self, "Enter the witch's house.", id.Loc.WITCHHOUSEDOOR, wp(2893, 3373, 0), self.houseKey)
  self.climbDown = LocStep:new(self, "Go down the stairs in the north-east corner.", id.Loc.GRIM_WITCH_LADDER_DOWN, wp(2899, 3375, 0))
  self.searchTheCrates = LocStep:new(self, "Search the crates until you find a pair of leather gloves.", CRATES, wp(2773, 9755, 0))
    :allowMultipleHighlights(true)
  self.wearTheGloves =
    DetailedStep:new(self, "Wear the leather gloves. Bare or armoured hands get a shock from the gate.", wp(2771, 9756, 0), self.gloves)
  self.openTheGate = LocStep:new(self, "Open the gate with the gloves on.", GATE, wp(2770, 9756, 0), self.glovesWorn)
  self.searchTheCupboard = LocStep:new(self, "Search the cupboard for a magnet.", CUPBOARD, wp(2765, 9756, 0))
  self.climbUp = LocStep:new(self, "Climb back up the stairs.", id.Loc.GRIM_WITCH_LADDER_UP, wp(2774, 9759, 0))
  self.pickUpTheCheese =
    DetailedStep:new(self, "Pick up the cheese from the table in the north-west corner. Do not eat it.", wp(2894, 3376, 0), self.cheese)
      :addTileMarkers(wp(2894, 3376, 0))
  self.useTheCheese =
    LocStep:new(self, "In the small south room, use the cheese on the mouse hole.", MOUSE_HOLE, wp(2895, 3366, 0), self.cheese)
  self.useTheMagnet = NpcStep:new(
    self,
    "Use the magnet on the mouse before it finishes the cheese. It runs back in and unlocks the garden door.",
    id.NPC.WITCHRAT,
    wp(2895, 3366, 0),
    self.magnet
  )
  self.goThroughTheBackDoor =
    LocStep:new(self, "Go through the door in the south wall into the garden.", id.Loc.WITCHBACKDOOR, wp(2894, 3365, 0))
  self.searchTheFountain = watchNora(
    self,
    LocStep:new(
      self,
      "Search the fountain for the shed key. Stay round the outside of the garden. Nora can see you through gaps between the hedges: cross each gap only while her back is to you. If caught, she throws you out.",
      id.Loc.WITCHFOUNTAIN,
      wp(2900, 3369, 0)
    ),
    FOUNTAIN_ROUTE
  )
  self.enterTheShed = watchNora(
    self,
    LocStep:new(
      self,
      "Sneak back east along the line and unlock the shed with the key.",
      id.Loc.WITCHSHEDDOOR,
      wp(2926, 3364, 0),
      self.shedKey
    ),
    SHED_ROUTE
  )
  self.enterTheShedAgain =
    watchNora(self, LocStep:new(self, "Sneak back to the shed. It stays unlocked.", id.Loc.WITCHSHEDDOOR, wp(2926, 3364, 0)), SHED_ROUTE)
  self.fightTheExperiment = NpcStep
    :new(
      self,
      "Try to take the ball. The witch's experiment appears: kill all four of its forms in a row, chicken, spider, bear then wolf. Water spells hit hardest. Leave the ball alone until it is dead.",
      EXPERIMENT,
      BALL
    )
    :addTileMarkers(BALL)
    :addRecommended(self.combatGear)
  self.pickUpTheBall = DetailedStep:new(self, "Pick up the ball.", BALL):addTileMarkers(BALL)
  self.slipPastNora = watchNora(
    self,
    LocStep:new(
      self,
      "Slip back past Nora to the garden door. Caught with the ball, you lose it.",
      id.Loc.WITCHBACKDOOR,
      DOORSTEP,
      self.ball
    ),
    SHED_ROUTE
  )
  self.leaveTheHouse = LocStep:new(self, "Leave by the front door.", id.Loc.WITCHHOUSEDOOR, wp(2893, 3373, 0), self.ball)
  self.handTheBallToHarvey = NpcStep:new(self, "Give Harvey his ball.", HARVEY, HARVEYS_SPOT, self.ball)
  self.ballHome = ConditionalStep:new(self, self.handTheBallToHarvey)
  self.ballHome:addStep(Logic.OR(self.inTheGarden, self.inTheShed), self.slipPastNora)
  self.ballHome:addStep(self.inTheHouse, self.leaveTheHouse)

  self.basementStage = ConditionalStep:new(self, self.lookUnderThePot)
  self.basementStage:addStep(self.atTheCupboardEnd, self.searchTheCupboard)
  self.basementStage:addStep(Logic.AND(self.inTheBasement, self.glovesWorn), self.openTheGate)
  self.basementStage:addStep(Logic.AND(self.inTheBasement, self.gloves), self.wearTheGloves)
  self.basementStage:addStep(self.inTheBasement, self.searchTheCrates)
  self.basementStage:addStep(self.inTheHouse, self.climbDown)
  self.basementStage:addStep(self.inTheGarden, self.goThroughTheBackDoor)
  self.basementStage:addStep(self.houseKey, self.enterTheHouse)
  self.cheeseStage = toTheHouse(self, self.useTheCheese)
  self.tableStage = toTheHouse(self, self.pickUpTheCheese)
  self.fountainStage = toTheGarden(self, self.searchTheFountain, self.searchTheFountain)
  self.shedStage = toTheGarden(self, self.fightTheExperiment, self.enterTheShed)
  self.openShedStage = toTheGarden(self, self.fightTheExperiment, self.enterTheShedAgain)
  self.ballStage = toTheGarden(self, self.pickUpTheBall, self.enterTheShedAgain)

  self.getTheBall = ConditionalStep:new(self, self.basementStage)
  self.getTheBall:addStep(self.ball, self.ballHome)
  self.getTheBall:addStep(self.experimentDead, self.ballStage)
  self.getTheBall:addStep(self.shedEntered, self.openShedStage)
  self.getTheBall:addStep(self.shedKey, self.shedStage)
  self.getTheBall:addStep(self.gardenUnlocked, self.fountainStage)
  self.getTheBall:addStep(Logic.AND(self.magnet, self.mouseOut), self.useTheMagnet)
  self.getTheBall:addStep(Logic.AND(self.magnet, self.cheese), self.cheeseStage)
  self.getTheBall:addStep(self.magnet, self.tableStage)

  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function WitchsHouse:loadSteps()
  local steps = {}
  steps[0] = self.talkToHarvey
  steps[1] = self.getTheBall
  steps[2] = self.getTheBall
  steps[3] = self.getTheBall
  steps[4] = self.getTheBall
  steps[5] = self.getTheBall
  steps[6] = self.getTheBall
  steps[7] = self.questComplete

  return steps
end

function WitchsHouse:getRequiredItems() return self.itemReqs end
function WitchsHouse:getRecommendedItems() return { self.combatGear } end
function WitchsHouse:getSkillRequirements() return {} end
function WitchsHouse:getCombatRequirements() return {} end
function WitchsHouse:getGeneralRequirements() return {} end

function WitchsHouse:getSections()
  return {
    Section:new("Starting off", { self.talkToHarvey }),
    Section:new("Into the house", {
      self.lookUnderThePot,
      self.enterTheHouse,
      self.climbDown,
      self.searchTheCrates,
      self.wearTheGloves,
      self.openTheGate,
      self.searchTheCupboard,
      self.climbUp,
      self.pickUpTheCheese,
      self.useTheCheese,
      self.useTheMagnet,
    }, { self.gloves, self.cheese }),
    Section:new("The garden", {
      self.goThroughTheBackDoor,
      self.searchTheFountain,
      self.enterTheShed,
      self.fightTheExperiment,
      self.enterTheShedAgain,
      self.pickUpTheBall,
    }, {}, { self.combatGear }),
    Section:new("Harvey's ball", { self.slipPastNora, self.leaveTheHouse, self.handTheBallToHarvey, self.questComplete }),
  }
end

function WitchsHouse:getRewards()
  return {
    Rewards:questPoints(4),
    Rewards:experience(SkillType.HITPOINTS, 6325),
  }
end

return WitchsHouse
