local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")

local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local C = CoordGrid.new

---@class ClockTower: QuestHelper
local ClockTower = QuestHelper:new("Clock Tower", "CLOCK_TOWER")

function ClockTower:setupRequirements()
  self.basementReq = ZoneRequirement:new(self.basement)
  self.notBasementReq = ZoneRequirement:new(self.basement, true)
  self.towerGroundFloorReq = ZoneRequirement:new(self.towerGroundFloor)

  self.blackCogZoneReq = ZoneRequirement:new(self.blackCogZone)
  self.redCogZoneReq = ZoneRequirement:new(self.redCogZone)
  self.whiteCogZoneReq = ZoneRequirement:new(self.whiteCogZone)
  self.blueCogZoneReq = ZoneRequirement:new(self.blueCogZone)

  self.notBlueZoneReq = ZoneRequirement:new(self.notBlueZone)
  self.outsideTowerReq = ZoneRequirement:new(self.outsideTower)
  self.towerLevel1Req = ZoneRequirement:new(self.towerLevel1)
  self.towerLevel2Req = ZoneRequirement:new(self.towerLevel2)

  self.ratPrisonReq = ZoneRequirement:new(self.ratPrison)

  self.waterReq = ItemRequirement:new("Bucket of water (or ice gloves)", { id.Obj.BUCKET_WATER, id.Obj.ICE_GLOVES }):includeWorn()
end

function ClockTower:setupZones()
  self.basement = Coords.Zone:new(C(0, 40, 151, 1, 0), C(0, 40, 149, 62, 58))
  self.towerGroundFloor = Coords.Zone:new(C(0, 40, 50, 4, 45), C(0, 40, 50, 13, 39))

  self.blackCogZone = Coords.Zone:new(C(0, 40, 150, 45, 51), C(0, 40, 150, 53, 34))
  self.redCogZone = Coords.Zone:new(C(0, 40, 150, 35, 17), C(0, 40, 150, 21, 6))
  self.blueCogZone = Coords.Zone:new(C(0, 40, 150, 15, 30), C(0, 40, 150, 11, 33))

  self.notBlueZone = Coords.Zone:new(C(0, 40, 150, 5, 38), C(0, 40, 151, 50, 0))
  self.outsideTower = Coords.Zone:new(C(0, 40, 50, 26, 20), C(0, 40, 50, 2, 52))
  self.towerLevel1 = Coords.Zone:new(C(1, 40, 50, 13, 45), C(1, 40, 50, 4, 39))
  self.towerLevel2 = Coords.Zone:new(C(2, 40, 50, 13, 45), C(2, 40, 50, 4, 39))

  self.ratPrison = Coords.Zone:new(C(0, 40, 150, 32, 60), C(0, 40, 150, 19, 54))
  self.whiteCogZone = Coords.Zone:new(C(0, 40, 150, 14, 58), C(0, 40, 150, 18, 55))
end

function ClockTower:setupSteps()
  local kojo = id.NPC.BROTHER_KOJO
  local doorLoc = id.Loc.DI2_CASTLESINGLEDOORL

  self.step0 = NpcStep:new(self, "Speak to Brother Kojo at the Clock Tower, located South of Ardougne", kojo, C(0, 40, 50, 9, 49))

  local goInBasement = LocStep:new(self, "Go into the central room and down the ladder.", id.Loc.LADDER_CELLAR, C(0, 40, 50, 6, 42))
    :setMaxRange(1)
  self.goInBasement = goInBasement

  local basementLadderCoord = C(0, 40, 150, 6, 42)
  local goOutBasement = LocStep:new(self, "Go out of the basement.", id.Loc.DI2_LADDER_BASE, basementLadderCoord)
    :addCoords(basementLadderCoord)

  do
    local doorPos = C(0, 40, 150, 21, 51)
    local default = LocStep:new(self, "Go through the door closest to the grey tile and go east.", doorLoc, doorPos):setMaxRange(1)
    self.blackStep1 = default
    local cond = ConditionalStep:new(self, default)
    cond:addStep(self.notBasementReq, goInBasement)

    local blackStep3 = LocStep
      :new(self, "Put the black cog on the spindle next to the ladder.", id.Loc.CLOCKPOLE_BLACK, C(0, 40, 150, 10, 42))
      :setHeightOffset(0)
      :addIcon(id.Obj.BLACKCOG)
    cond:addStep(ItemRequirement:new("Black cog", id.Obj.BLACKCOG), blackStep3)
    self.blackStep3 = blackStep3

    local blackStep2 = ObjStep:new(self, "Pick up the black cog in the fire.", id.Obj.BLACKCOG, C(0, 40, 150, 53, 39), self.waterReq)
    self.blackStep2 = blackStep2
    cond:addStep(self.blackCogZoneReq, blackStep2)

    local continue = LocStep:new(self, "Walk all the way east.", doorLoc, C(0, 40, 150, 53, 39)):setMaxDistance(2)
    cond:addStep(Logic.NOT(LocRequirement:new("Grey Door opened", doorLoc):addRange(1, doorPos)), continue)
    default:addSubSteps(continue)

    self.step1 = cond
  end

  do
    local redCogReq = ItemRequirement:new("Red cog", id.Obj.REDCOG)
    local doorPos = C(0, 40, 150, 21, 48)
    local default = LocStep:new(self, "Go through the door closest to the red tile and go south.", doorLoc, doorPos):setMaxRange(1)
    self.redStep1 = default
    local cond = ConditionalStep:new(self, default)

    local deliverRedDefault = DetailedStep:new(self, "Go back to the central room of the clock tower.", C(0, 40, 50, 8, 43))
    local deliverRed = ConditionalStep:new(self, deliverRedDefault, "Go up to the ground floor and put the red cog on the red spindle.")

    local hangRed =
      LocStep:new(self, "Put the red cog on the red spindle on the ground floor.", id.Loc.CLOCKPOLE_RED, C(0, 40, 50, 8, 43), redCogReq)
        :setHeightOffset(0)
        :addCoords(C(0, 40, 50, 8, 43))
        :addIcon(id.Obj.REDCOG)
    deliverRed:addStep(self.towerGroundFloorReq, hangRed)
    deliverRed:addStep(self.basementReq, goOutBasement:copy())

    cond:addStep(redCogReq, deliverRed)
    cond:addStep(self.notBasementReq, goInBasement)

    self.redStep3 = deliverRed

    local redStep2 = ObjStep:new(self, "Pick up the red cog near the ogres.", id.Obj.REDCOG, C(0, 40, 150, 23, 13))
    self.redStep2 = redStep2
    cond:addStep(self.redCogZoneReq, redStep2)

    local continue = LocStep:new(self, "Walk all the way south.", doorLoc, C(0, 40, 150, 23, 13)):setMaxDistance(2)
    cond:addStep(Logic.NOT(LocRequirement:new("Grey Door opened", doorLoc):addRange(1, doorPos)), continue)
    default:addSubSteps(continue)

    self.step2 = cond
  end

  do
    local blueCogReq = ItemRequirement:new("Blue cog", id.Obj.BLUECOG)

    local default =
      LocStep:new(self, "Go south of the Ardougne Zoo, near the camels, and down the ladder.", id.Loc.LADDER_CELLAR, C(0, 40, 50, 61, 61))
        :addCoords(C(0, 40, 50, 61, 61))
    self.blueStep1 = default
    local cond = ConditionalStep:new(self, default)

    local goOut = goOutBasement:copy()
    cond:addStep(self.notBlueZoneReq, goOut)
    default:addSubSteps(goOut)

    local deliverBlueDefault = DetailedStep:new(self, "Go back to the central room of the clock tower.", C(0, 40, 50, 12, 41))
    local deliverBlue = ConditionalStep:new(
      self,
      deliverBlueDefault,
      "Exit the basement with the nearby ladder, go to the first floor of the clock tower and put the blue cog on the blue spindle."
    )
    deliverBlue:addStep(
      self.blueCogZoneReq,
      LocStep:new(self, "Exit using the nearby ladder.", id.Loc.DI2_LADDER_BASE):addCoords(C(0, 40, 150, 12, 31))
    )
    deliverBlue:addStep(
      self.towerGroundFloorReq,
      LocStep:new(self, "Take the stairs to the first floor.", id.Loc.SPIRALSTAIRS, C(0, 40, 50, 12, 41))
    )
    deliverBlue:addStep(
      self.towerLevel1Req,
      LocStep:new(self, "Put the blue cog on the blue spindle.", id.Loc.CLOCKPOLE_BLUE, C(1, 40, 50, 9, 40))
        :setHeightOffset(0)
        :addCoords(C(1, 40, 50, 9, 40))
        :addIcon(id.Obj.BLUECOG)
    )
    self.blueStep4 = deliverBlue

    cond:addStep(blueCogReq, deliverBlue)

    local blueStep3 = ObjStep:new(self, "Pick up the blue cog.", id.Obj.BLUECOG, C(0, 40, 150, 14, 33))
    self.blueStep3 = blueStep3
    cond:addStep(self.blueCogZoneReq, blueStep3)

    local blueStep2 = LocStep:new(self, "Follow the path and push the wall at the end.", id.Loc.SECRETDOOR2, C(0, 40, 150, 16, 31))
    self.blueStep2 = blueStep2
    cond:addStep(self.basementReq, blueStep2)

    self.step3 = cond
  end

  do
    local doorPos = C(0, 40, 150, 16, 51)
    local poisonReq = ItemRequirement:new("Rat Poison", id.Obj.RAT_POISON)
    local shouldFlickLeverB = LocRequirement:new("Lever B not switched", id.Loc.CTLEVERB2)
    local shouldFlickLeverA = Logic.NOT(LocRequirement:new("Lever A switched", id.Loc.CTLEVERA2))
    local whiteCogReq = ItemRequirement:new("White cog", id.Obj.WHITECOG)

    local default = LocStep
      :new(self, "Go through the door closest to the white tile and go west to pick up the rat poison.", doorLoc, doorPos)
      :setMaxRange(1)
    local cond = ConditionalStep:new(self, default)
    self.whiteStep2 = default

    local deliverWhiteDefault = DetailedStep:new(self, "Go back to the central room of the clock tower.", C(0, 40, 50, 12, 41))
    local deliverWhite = ConditionalStep:new(
      self,
      deliverWhiteDefault,
      "Climb to the second floor of the clock tower and use the white cog on the white spindle."
    )
    self.whiteStep7 = deliverWhite

    deliverWhite:addStep(
      self.whiteCogZoneReq,
      LocStep:new(self, "Go up the nearby ladder.", id.Loc.DI2_LADDER_BASE):addCoords(C(0, 40, 150, 16, 55))
    )
    deliverWhite:addStep(self.basementReq, goOutBasement:copy())

    deliverWhite:addStep(
      self.towerGroundFloorReq,
      LocStep:new(self, "Take the stairs to the top floor.", id.Loc.SPIRALSTAIRS, C(0, 40, 50, 12, 41))
    )
    deliverWhite:addStep(self.towerLevel1Req, LocStep:new(self, "Take the stairs to the top floor.", id.Loc.SPIRALSTAIRSMIDDLE))
    deliverWhite:addStep(
      self.towerLevel2Req,
      LocStep:new(self, "Put the white cog on the white spindle.", id.Loc.CLOCKPOLE_WHITE)
        :addCoords(C(2, 40, 50, 7, 41))
        :setHeightOffset(0)
        :addIcon(id.Obj.WHITECOG)
    )
    cond:addStep(whiteCogReq, deliverWhite)

    local goDown1 = LocStep:new(self, "Go down the staircase again.", id.Loc.SPIRALSTAIRSMIDDLE)
    cond:addStep(self.towerLevel1Req, goDown1)

    local goDown2 = LocStep:new(self, "Go down the staircase again.", id.Loc.SPIRALSTAIRSTOP)
    cond:addStep(self.towerLevel2Req, goDown2)

    local goDown3 = goInBasement:copy()
    goDown3:addSubSteps(goDown1, goDown2)
    self.whiteStep1 = goDown3
    cond:addStep(self.notBasementReq, goDown3)

    local pickupCog = ObjStep:new(self, "Go through the gate and pick up the white cog.", id.Obj.WHITECOG)
    cond:addStep(self.whiteCogZoneReq, pickupCog)

    local goThrough = LocStep:new(self, "Go through the gate and pick up the white cog.", id.Loc.CTRATGATEC, C(0, 40, 150, 19, 56))
    self.whiteStep6 = goThrough
    cond:addStep(VarRequirement:new("CLOCKTOWER_WHITECOG", 1), goThrough)
    goThrough:addSubSteps(pickupCog)

    local flickLeverA = LocStep:new(self, "Go east in the hallway and flick the western lever.", id.Loc.CTLEVERA, C(0, 40, 150, 31, 61))
    self.whiteStep4 = flickLeverA
    cond:addStep(Logic.AND(poisonReq, shouldFlickLeverA), flickLeverA)

    local flickLeverB = LocStep:new(self, "Go east in the hallway and flick the western lever.", id.Loc.CTLEVERB2, C(0, 40, 150, 31, 61))
    flickLeverA:addSubSteps(flickLeverB)
    cond:addStep(Logic.AND(poisonReq, shouldFlickLeverB), flickLeverB)

    local putPoison = LocStep:new(
      self,
      "Go through the gates and use the rat poison on the food through.",
      id.Loc.CTFOODTROUGH,
      C(0, 40, 150, 26, 55),
      poisonReq
    ):addIcon(id.Obj.RAT_POISON)
    self.whiteStep5 = putPoison
    cond:addStep(poisonReq, putPoison)

    local pickupPoison = ObjStep:new(self, "Walk west and pick up the rat poison.", id.Obj.RAT_POISON, C(0, 40, 150, 4, 62)):setForceArrow()
    cond:addStep(Logic.NOT(LocRequirement:new("White Door opened", doorLoc):addRange(1, doorPos)), pickupPoison)
    self.whiteStep3 = pickupPoison

    self.step4 = cond
  end

  do
    local default = NpcStep:new(self, "Report back to Brother Kojo on the ground floor of the Clock Tower.", kojo, C(0, 40, 50, 8, 48))
    local cond = ConditionalStep:new(self, default, "Report back to Brother Kojo on the ground floor of the Clock Tower.")
    cond:addStep(self.towerLevel2Req, LocStep:new(self, "Go back to the ground floor.", id.Loc.SPIRALSTAIRSTOP))
    cond:addStep(self.towerLevel1Req, LocStep:new(self, "Go back to the ground floor.", id.Loc.SPIRALSTAIRSMIDDLE))
    self.step5 = cond
  end
end

function ClockTower:loadSteps()
  local steps = {}
  steps[0] = self.step0
  steps[1] = self.step1
  steps[2] = self.step2
  steps[3] = self.step3
  steps[4] = self.step4
  steps[5] = self.step5

  return steps
end

function ClockTower:getRequiredItems() return { self.waterReq } end

function ClockTower:getSections()
  return {
    Section:new("Getting started", { self.step0, self.goInBasement }),
    Section:new("Black cog", { self.blackStep1, self.blackStep2, self.blackStep3 }, { self.waterReq }),
    Section:new("Red cog", { self.redStep1, self.redStep2, self.redStep3 }),
    Section:new("Blue cog", { self.blueStep1, self.blueStep2, self.blueStep3, self.blueStep4 }),
    Section:new(
      "White cog",
      { self.whiteStep1, self.whiteStep2, self.whiteStep3, self.whiteStep4, self.whiteStep5, self.whiteStep6, self.whiteStep7 }
    ),
    Section:new("Finishing up", { self.step5 }),
  }
end

function ClockTower:getRewards()
  return {
    Reward:questPoints(1),
    Reward:item("Coins", 500),
  }
end

return ClockTower
