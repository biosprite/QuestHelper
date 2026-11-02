local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local wp = Coords.worldPoint

---@class WitchsPotion: QuestHelper
local WitchsPotion = QuestHelper:new("Witch's Potion", "WITCHS_POTION")

---@return nil
function WitchsPotion:setupZones() end

---@return nil
function WitchsPotion:setupRequirements()
  self.onion = ItemRequirement:new("Onion", id.Obj.ONION, 1)
  self.eyeOfNewt = ItemRequirement:new("Eye of newt", id.Obj.EYE_OF_NEWT, 1)
  self.burntMeat = ItemRequirement:new("Burnt meat", id.Obj.BURNT_MEAT, 1)
  self.ratSTail = ItemRequirement:new("Rat's tail", id.Obj.RATS_TAIL, 1)
    :setObtainableDuringQuest()
    :setTooltip("Kill a rat in the house west of Hetty after starting the quest, then pick up its tail.")
  self.ratsTail = self.ratSTail
  self.itemReqs = { self.onion, self.burntMeat, self.eyeOfNewt, self.ratSTail }
  self.itemRecs = {}
end

---@return nil
function WitchsPotion:setupSteps()
  self.talkToWitch = NpcStep
    :new(self, "Talk to Hetty in Rimmington.", id.NPC.HETTY, wp(2968, 3205, 0), self.onion, self.eyeOfNewt, self.burntMeat)
    :addDialogStep("I'm looking for work.", "Yes.")
  self.returnToWitch = NpcStep:new(
    self,
    "Bring the ingredients to Hetty.",
    id.NPC.HETTY,
    wp(2968, 3205, 0),
    self.onion,
    self.eyeOfNewt,
    self.burntMeat,
    self.ratSTail
  )
  self.killRat =
    NpcStep:new(self, "Kill a rat in the house to the west for a rat tail.", id.NPC.RAT_INDOORS, wp(2956, 3193, 0), self.ratSTail)
  self.pickUpTail = ObjStep:new(self, "Pick up the rat's tail.", id.Obj.RATS_TAIL, wp(2956, 3191, 0), self.ratSTail)
  self.getIngredients = ConditionalStep:new(self, self.killRat)
    :addStep(self.ratsTail:copy():alsoCheckBank(), self.returnToWitch)
    :addStep(GroundItemRequirement:new(id.Obj.RATS_TAIL), self.pickUpTail)
  self.drinkPotion = LocStep:new(
    self,
    "Drink from the cauldron to finish off the quest.",
    { id.Loc.HETTYCAULDRON, id.Loc.HETTYCAULDRON_NORMAL, id.Loc.HETTYCAULDRON_DRINK },
    wp(2967, 3205, 0)
  ):addCoords({ wp(2967, 3205, 0) })
end

---@return table<integer, Step>
function WitchsPotion:loadSteps()
  return {
    [0] = self.talkToWitch,
    [1] = self.getIngredients,
    [2] = self.drinkPotion,
  }
end

---@return Requirement[]
function WitchsPotion:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function WitchsPotion:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function WitchsPotion:getSkillRequirements() return {} end

---@return Section[]
function WitchsPotion:getSections()
  return {
    Section:new("Starting off", { self.talkToWitch }, {}, {}),
    Section:new("Getting a rat's tail", { self.killRat, self.pickUpTail }, {}, {}),
    Section:new(
      "Make the potion",
      { self.returnToWitch, self.drinkPotion },
      { self.ratSTail, self.onion, self.burntMeat, self.eyeOfNewt },
      {}
    ),
  }
end

---@return Reward[]
function WitchsPotion:getRewards() return { Reward:questPoints(1), Reward:experience(SkillType.MAGIC, 325) } end

return WitchsPotion
