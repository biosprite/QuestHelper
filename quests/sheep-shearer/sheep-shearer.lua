local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone
local HAND_IN_DIALOG = "I have some balls of wool for you."

---@class SheepShearer: QuestHelper
local SheepShearer = QuestHelper:new("Sheep Shearer", "SHEEP_SHEARER")

---@return nil
function SheepShearer:setupZones() self.castleSecond = Zone:new(wp(3200, 3205, 1), wp(3220, 3232, 1)) end

---@return nil
function SheepShearer:setupRequirements()
  self.ballsOfWool20 = ItemRequirement:new("Balls of wool", id.Obj.BALL_OF_WOOL, 20)
  self.ballOfWool = ItemRequirement:new("Ball Of Wool", id.Obj.BALL_OF_WOOL, 1)
  self.wool20 = ItemRequirement:new("Wool or balls of wool", { id.Obj.WOOL, id.Obj.BALL_OF_WOOL }, 20)
  self.items = ItemRequirement:new("Items", { id.Obj.WOOL, id.Obj.BALL_OF_WOOL }, 1)
  self.shears = ItemRequirement:new("Shears", id.Obj.SHEARS, 1):includeToolBelt("TOOLBELT_SHEARS")
  self.rawWool = ItemRequirement:new("Raw wool", id.Obj.WOOL)
  self.handingIn = WidgetTextRequirement:new(
    "interface",
    { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE },
    { HAND_IN_DIALOG },
    true,
    false
  )
  self.itemReqs = { self.ballsOfWool20, self.shears }
  self.itemRecs = {}
end

---@return nil
function SheepShearer:setupSteps()
  self.startQuest = NpcStep
    :new(self, "Talk to Fred the Farmer north of Lumbridge to start the quest.", id.NPC.FRED_THE_FARMER, wp(3206, 3291, 0))
    :addDialogStep("I'm looking for a quest.", "Yes, okay. I can do that.", "Yes.")
  self.climbStairsDown =
    LocStep:new(self, "Climb down the staircase.", id.Loc.FAI_LUMBRIDGE_SPIRAL_STAIRS_MIDDLE, wp(3204, 3207, 1), self.ballsOfWool20)
      :addCoords({ wp(3204, 3207, 1) })
      :addDialogStep("Climb down the stairs.")
  self.turnInBalls = NpcStep:new(
    self,
    "Bring Fred your balls of wool (UNNOTED) to progress the quest.",
    id.NPC.FRED_THE_FARMER,
    wp(3206, 3291, 0),
    self.ballsOfWool20
  ):addDialogStep(HAND_IN_DIALOG)
  self.spinBalls = LocStep:new(self, "Spin your wool into balls.", id.Loc.SPINNINGWHEEL_UPDATE, wp(3209, 3212, 1), self.wool20)
    :addCoords({ wp(3209, 3212, 1) })
  self.climbStairsUp = LocStep:new(
    self,
    "Climb the Lumbridge Castle staircase to spin your wool into balls.",
    id.Loc.FAI_LUMBRIDGE_SPIRAL_STAIRS_BOTTOM,
    wp(3204, 3207, 0),
    self.wool20
  ):addCoords({ wp(3204, 3207, 0) })
  self.shearSheep = NpcStep:new(self, "Shear sheep in the nearby field.", id.NPC.SHEEP, wp(3194, 3291, 0), self.shears, self.wool20)
  self.getSheers = ObjStep:new(self, "Pick up the shears in Fred's house.", id.Obj.SHEARS, wp(3190, 3273, 0), self.shears)
  self.craftingBalls = ConditionalStep:new(self, self.getSheers)
    :addStep(Logic.AND(self.ballOfWool, self.handingIn), self.turnInBalls)
    :addStep(
      Logic.AND(Logic.OR(self.ballsOfWool20, Logic.AND(Logic.NOT(self.rawWool), self.ballOfWool)), ZoneRequirement:new(self.castleSecond)),
      self.climbStairsDown
    )
    :addStep(Logic.OR(self.ballsOfWool20, Logic.AND(Logic.NOT(self.rawWool), self.ballOfWool)), self.turnInBalls)
    :addStep(Logic.AND(self.rawWool, ZoneRequirement:new(self.castleSecond)), self.spinBalls)
    :addStep(Logic.OR(self.wool20, Logic.AND(self.items, Logic.NOT(FreeInventorySlotRequirement:new(1)))), self.climbStairsUp)
    :addStep(self.shears, self.shearSheep)
  self:updateWoolNeeded()
end

---@return table<integer, Step>
function SheepShearer:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.craftingBalls,
    [2] = self.craftingBalls,
    [3] = self.craftingBalls,
    [4] = self.craftingBalls,
    [5] = self.craftingBalls,
    [6] = self.craftingBalls,
    [7] = self.craftingBalls,
    [8] = self.craftingBalls,
    [9] = self.craftingBalls,
    [10] = self.craftingBalls,
    [11] = self.craftingBalls,
    [12] = self.craftingBalls,
    [13] = self.craftingBalls,
    [14] = self.craftingBalls,
    [15] = self.craftingBalls,
    [16] = self.craftingBalls,
    [17] = self.craftingBalls,
    [18] = self.craftingBalls,
    [19] = self.craftingBalls,
    [20] = self.craftingBalls,
  }
end

---@return Requirement[]
function SheepShearer:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function SheepShearer:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function SheepShearer:getSkillRequirements() return {} end

---@return Section[]
function SheepShearer:getSections()
  return {
    Section:new(
      "Bring Fred Some Wool",
      { self.startQuest, self.getSheers, self.shearSheep, self.climbStairsUp, self.spinBalls, self.climbStairsDown, self.turnInBalls },
      { self.ballsOfWool20 },
      {}
    ),
  }
end

---@return Reward[]
function SheepShearer:getRewards()
  return { Reward:questPoints(1), Reward:experience(SkillType.CRAFTING, 150), Reward:item("Coins", 60, id.Obj.COINS) }
end

---@return nil
function SheepShearer:updateWoolNeeded()
  local progress = var.VarPlayer.SHEEP.value
  local needed = progress > 1 and math.max(0, 21 - progress) or 20
  self.ballsOfWool20:setQuantity(needed)
  self.wool20:setQuantity(needed)
end

---@return nil
function SheepShearer:tick()
  QuestHelper.tick(self)
  self:updateWoolNeeded()
end

return SheepShearer
