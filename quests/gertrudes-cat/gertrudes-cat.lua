local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local FLUFFS = id.NPC.GERTRUDESCAT

---@class GertrudesCat: QuestHelper
local GertrudesCat = QuestHelper:new("Gertrude's Cat", "GERTRUDES_CAT")

---@return nil
function GertrudesCat:setupZones() self.fluffsRoom = Zone:new(wp(3185, 3412, 1), wp(3189, 3415, 1)) end

---@return nil
function GertrudesCat:setupRequirements()
  self.doogleLeaves = ItemRequirement:new("Doogle leaves", id.Obj.DOOGLELEAVES, 1)
  self.rawSardine = ItemRequirement:new("Raw sardine", id.Obj.RAW_SARDINE, 1)
  self.doogleSardine = ItemRequirement:new("Doogle sardine", id.Obj.SEASONED_SARDINE, 1)
    :setTooltip("Use doogle leaves on a raw sardine. If Fluffs will not eat it, ask Gertrude about doogle sardines.")
  self.coins100 = ItemRequirement:new("Coins", id.Obj.COINS, 100):includeMoneyPouch()
  self.bucketOfMilk = ItemRequirement:new("Bucket of milk", id.Obj.BUCKET_MILK, 1)
  self.kittens = ItemRequirement:new("Three little kittens", id.Obj.QIP_GERTRUDE_MULTIPLE_KITTENS, 1):setTooltip(
    "Search the jiggling crate in the ruins east of Fluffs' house. Lost kittens return to a crate, which may change."
  )
  self.upstairs = ZoneRequirement:new(self.fluffsRoom)
  self.reunionCutscene = VarRequirement:new("CUTSCENE_VAR", 423)
  self.needsNewCrate = Logic.AND(VarRequirement:new("FLUFFS", 4), VarRequirement:new("FLUFFS_CRATE_TRACKER", 0), Logic.NOT(self.kittens))
  self.itemReqs = { self.bucketOfMilk, self.coins100, self.rawSardine }
end

---@return nil
function GertrudesCat:setupSteps()
  self.startQuest =
    NpcStep:new(self, "Talk to Gertrude northwest of the Varrock lodestone and accept the quest.", id.NPC.GERTRUDE, wp(3151, 3410, 0))
  self.pickupDoogle =
    ObjStep:new(self, "Pick up doogle leaves behind Gertrude's house.", id.Obj.DOOGLELEAVES, wp(3156, 3401, 0), self.doogleLeaves)
  self.makeDoogleSardine = DetailedStep:new(
    self,
    "Use doogle leaves on a raw sardine to make a doogle sardine.",
    nil,
    self.doogleLeaves:copy():setHighlightInInventory(true),
    self.rawSardine:copy():setHighlightInInventory(true)
  )
  self.prepareSardine = ConditionalStep:new(self, self.pickupDoogle):addStep(self.doogleLeaves, self.makeDoogleSardine)
  self.talkToChildren = NpcStep:new(
    self,
    "Talk to Shilop or Wilough in Varrock Square and pay 100 coins to learn where Fluffs is.",
    { id.NPC.WILOUGH, id.NPC.SHILOP },
    wp(3220, 3435, 0),
    self.coins100
  ):addDialogStep("What will make you tell me?", "Okay then, I'll pay.")
  self.findPlayground = ConditionalStep:new(self, self.prepareSardine):addStep(self.doogleSardine, self.talkToChildren)
  self.climbForMilk = LocStep:new(
    self,
    "Enter the abandoned house by Varrock's west wall, between the smithing workshop and tanner. Climb the ladder.",
    id.Loc.FAI_VARROCK_LADDER,
    wp(3187, 3415, 0),
    self.bucketOfMilk
  ):addCoords(wp(3187, 3415, 0))
  self.giveMilk = NpcStep:new(
    self,
    "Use a bucket of milk on Fluffs. Continue the dialogue without skipping it.",
    FLUFFS,
    wp(3187, 3414, 1),
    self.bucketOfMilk:copy():setHighlightInInventory(true)
  ):addIcon(id.Obj.BUCKET_MILK)
  self.feedMilk = ConditionalStep:new(self, self.climbForMilk):addStep(self.upstairs, self.giveMilk)
  self.climbForSardine = LocStep:new(
    self,
    "Climb the ladder in the abandoned house by Varrock's west wall to return to Fluffs.",
    id.Loc.FAI_VARROCK_LADDER,
    wp(3187, 3415, 0),
    self.doogleSardine
  ):addCoords(wp(3187, 3415, 0))
  self.giveSardine = NpcStep:new(
    self,
    "Use the doogle sardine on Fluffs. Continue the dialogue without skipping it.",
    FLUFFS,
    wp(3185, 3413, 1),
    self.doogleSardine:copy():setHighlightInInventory(true)
  ):addIcon(id.Obj.SEASONED_SARDINE)
  self.feedSardine = ConditionalStep:new(self, self.climbForSardine)
    :addStep(self.upstairs, self.giveSardine)
    :addStep(Logic.NOT(self.doogleSardine), self.prepareSardine)
  self.climbDownForKittens = LocStep:new(
    self,
    "Climb down the ladder, then search the jiggling crate in the ruined building directly east.",
    id.Loc.FAI_VARROCK_LADDERTOP,
    wp(3187, 3415, 1)
  ):addCoords(wp(3187, 3415, 1))
  self.searchCrates = DetailedStep:new(
    self,
    "Search the jiggling crate in the ruins directly east of Fluffs' house for the three little kittens. The crate can change.",
    wp(3194, 3411, 0)
  )
  self.searchFirstCrate = LocStep:parent(
    self,
    "Search the jiggling crate in the ruins east of Fluffs' house for the three little kittens.",
    id.Loc.QIP_GERTRUDE_CRATE1,
    wp(3194, 3411, 0)
  ):addCoords(wp(3194, 3411, 0))
  self.searchSecondCrate = LocStep:parent(
    self,
    "Search the jiggling crate in the ruins east of Fluffs' house for the three little kittens.",
    id.Loc.QIP_GERTRUDE_CRATE2,
    wp(3196, 3411, 0)
  ):addCoords(wp(3196, 3411, 0))
  self.searchThirdCrate = LocStep:parent(
    self,
    "Search the jiggling crate in the ruins east of Fluffs' house for the three little kittens.",
    id.Loc.QIP_GERTRUDE_CRATE3,
    wp(3194, 3414, 0)
  ):addCoords(wp(3194, 3414, 0))
  self.findCrate = ConditionalStep:new(self, self.searchCrates)
    :addStep(VarRequirement:new("FLUFFS_CRATE_TRACKER", 1), self.searchFirstCrate)
    :addStep(VarRequirement:new("FLUFFS_CRATE_TRACKER", 2), self.searchSecondCrate)
    :addStep(VarRequirement:new("FLUFFS_CRATE_TRACKER", 3), self.searchThirdCrate)
  self.climbWithKittens = LocStep:new(
    self,
    "Climb the ladder in Fluffs' house with the three little kittens.",
    id.Loc.FAI_VARROCK_LADDER,
    wp(3187, 3415, 0),
    self.kittens
  ):addCoords(wp(3187, 3415, 0))
  self.giveKittens = NpcStep:new(
    self,
    "Use the three little kittens on Fluffs. You may need to use them twice. Watch the full cutscene and continue all dialogue.",
    FLUFFS,
    wp(3187, 3413, 1),
    self.kittens:copy():setHighlightInInventory(true)
  ):addIcon(id.Obj.QIP_GERTRUDE_MULTIPLE_KITTENS)
  self.watchReunion = DetailedStep
    :new(self, "Watch Fluffs reunite with her kittens and continue all dialogue. Do not skip or interrupt the cutscene.")
    :setVisibleWhen(self.reunionCutscene)
  self.climbToRetry = LocStep:new(
    self,
    "The reunion has not completed. Climb back up to Fluffs to find the kittens again.",
    id.Loc.FAI_VARROCK_LADDER,
    wp(3187, 3415, 0)
  )
    :addCoords(wp(3187, 3415, 0))
    :setVisibleWhen(self.needsNewCrate)
  self.talkToFluffsAgain = NpcStep:new(
    self,
    "Talk to Fluffs again, then search the jiggling crate for her kittens and repeat the reunion without skipping the cutscene.",
    FLUFFS,
    wp(3188, 3414, 1)
  ):setVisibleWhen(self.needsNewCrate)
  self.reuniteKittens = ConditionalStep:new(self, self.findCrate)
    :addStep(self.reunionCutscene, self.watchReunion)
    :addStep(Logic.AND(self.kittens, self.upstairs), self.giveKittens)
    :addStep(self.kittens, self.climbWithKittens)
    :addStep(Logic.AND(self.needsNewCrate, self.upstairs), self.talkToFluffsAgain)
    :addStep(self.needsNewCrate, self.climbToRetry)
    :addStep(self.upstairs, self.climbDownForKittens)
  self.climbDownToFinish = LocStep:new(
    self,
    "Climb down the ladder and return to Gertrude northwest of the Varrock lodestone.",
    id.Loc.FAI_VARROCK_LADDERTOP,
    wp(3187, 3415, 1)
  )
    :addCoords(wp(3187, 3415, 1))
    :setVisibleWhen(self.upstairs)
  self.finishQuest =
    NpcStep:new(self, "Return to Gertrude northwest of the Varrock lodestone to complete the quest.", id.NPC.GERTRUDE, wp(3151, 3410, 0))
  self.finishUp = ConditionalStep:new(self, self.finishQuest)
    :addStep(self.reunionCutscene, self.watchReunion)
    :addStep(self.upstairs, self.climbDownToFinish)
  self.searchCrates:addSubSteps(self.searchFirstCrate, self.searchSecondCrate, self.searchThirdCrate)
end

---@return table<integer, Step>
function GertrudesCat:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.findPlayground,
    [2] = self.feedMilk,
    [3] = self.feedSardine,
    [4] = self.reuniteKittens,
    [5] = self.finishUp,
  }
end

---@return Requirement[]
function GertrudesCat:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function GertrudesCat:getRecommendedItems() return {} end

---@return Requirement[]
function GertrudesCat:getSkillRequirements() return {} end

---@return Section[]
function GertrudesCat:getSections()
  return {
    Section:new("Starting out", { self.startQuest, self.pickupDoogle, self.makeDoogleSardine, self.talkToChildren }, self.itemReqs),
    Section:new(
      "Fluffs' hiding place",
      { self.climbForMilk, self.giveMilk, self.climbForSardine, self.giveSardine },
      { self.bucketOfMilk, self.doogleSardine }
    ),
    Section:new("Reunite the kittens", {
      self.climbDownForKittens,
      self.searchCrates,
      self.climbWithKittens,
      self.giveKittens,
      self.watchReunion,
      self.climbToRetry,
      self.talkToFluffsAgain,
    }),
    Section:new("Finish the quest", { self.climbDownToFinish, self.finishQuest }),
  }
end

---@return Reward[]
function GertrudesCat:getRewards()
  return {
    Reward:questPoints(1),
    Reward:item("Cooking XP lamp (1,525 XP)", 1, id.Obj.GERTRUDES_CAT_REWARD_COOKING_LAMP),
    Reward:item("Pet kitten", 1, id.Obj.KITTENOBJECT_BROWN),
    Reward:item("Chocolate cake", 1, id.Obj.CHOCOLATE_CAKE),
    Reward:item("Stew", 1, id.Obj.STEW),
    Reward:new("Ability to raise kittens."),
  }
end

return GertrudesCat
